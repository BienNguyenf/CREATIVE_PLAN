<#
.SYNOPSIS
  PRISM Native Windows PowerShell Dispatcher (audit | index | status | route | park | activate)
  Zero-dependency Windows runtime matching scripts/prism.py across .agents/skills (Tier 1) and .agents/vault (Tier 2).
#>
param(
    [Parameter(Position = 0)]
    [ValidateSet("audit", "index", "status", "route", "park", "activate")]
    [string]$Command = "status",

    [Parameter(Position = 1)]
    [string]$Arg = ""
)

$ErrorActionPreference = "Stop"
$prismDir = Split-Path -Parent $PSScriptRoot
$agentsDir = Split-Path -Parent (Split-Path -Parent $prismDir)
$wsRoot = Split-Path -Parent $agentsDir
$tier1Dir = Join-Path $agentsDir "skills"
$tier2Dir = Join-Path $agentsDir "vault"
$indexJsonPath = Join-Path $agentsDir "prism_index.json"
$hubMdPath = Join-Path $prismDir "references\_INDEX.md"

$stopWords = [System.Collections.Generic.HashSet[string]]::new([string[]]@(
    "a","an","the","and","or","but","if","then","else","for","to","of","in","on","at","by","with","from",
    "into","onto","over","under","is","are","was","were","be","been","being","do","does","did","have","has",
    "can","could","should","would","will","may","might","must","this","that","these","those","it","its",
    "you","your","we","our","use","used","using","when","whenever","where","how","what","which","who","why",
    "all","any","both","each","more","most","other","some","such","not","only","own","same","than","too",
    "very","just","now","also","about","after","before","skill","skills","agent","agents","user","asks",
    "wants","task","tasks","workflow","workflows","file","files","code","project","projects","guide"
), [System.StringComparer]::OrdinalIgnoreCase)

function Get-Tokens([string]$text) {
    $list = New-Object System.Collections.Generic.List[string]
    foreach ($m in [Regex]::Matches($text.ToLowerInvariant(), "[a-z0-9][a-z0-9+#.-]*")) {
        $raw = $m.Value
        $parts = if ($raw.Contains("-") -or $raw.Contains("_")) { @($raw) + ($raw.Replace("_","-") -split "-") } else { @($raw) }
        foreach ($p in $parts) {
            $clean = $p.Trim(".")
            if ($clean.Length -ge 3 -and -not $stopWords.Contains($clean) -and $clean -notmatch '^\d+$') {
                $list.Add($clean)
            }
        }
    }
    return $list
}

function Parse-SkillFile([string]$skillMdPath, [string]$tier) {
    $bytes = [System.IO.File]::ReadAllBytes($skillMdPath)
    $text = [System.Text.Encoding]::UTF8.GetString($bytes)
    $dir = Split-Path -Parent $skillMdPath
    $name = Split-Path -Leaf $dir
    $desc = ""
    $body = $text
    if ($text -match '(?s)^---\r?\n(.*?)\r?\n---\r?\n?(.*)$') {
        $fm = $Matches[1]
        $body = $Matches[2]
        if ($fm -match '(?m)^name:\s*"?([^"\r\n]+)"?') { $name = $Matches[1].Trim() }
        if ($fm -match '(?m)^description:\s*(?:>-|>|\|-|\|)\s*\r?\n((?:[ \t]+.*(?:\r?\n|$))+)') {
            $desc = ($Matches[1] -replace '\s+', ' ').Trim()
        } elseif ($fm -match '(?m)^description:\s*"?([^"\r\n]+)"?') {
            $desc = $Matches[1].Trim()
        }
    }
    $refBytes = 0
    foreach ($sub in @("references","scripts","resources","examples","assets")) {
        $sd = Join-Path $dir $sub
        if (Test-Path $sd) {
            $refBytes += (Get-ChildItem $sd -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
        }
    }
    $totalBytes = $bytes.Length + $refBytes
    $mode = if ($totalBytes -ge 8000) { "SUBAGENT_FIREWALL" } else { "INLINE" }
    $kind = if ($name -in @("prism","skill-creator","skill-creation-walkthrough")) { "meta" }
            elseif ($name -match 'qa|review|audit|checkback|test|orchestrator') { "process" }
            elseif ("$name $desc" -match 'design|typography|color|layout|lighting|poster|ui|visual|motion|video|kinetic') { "design" }
            else { "domain" }

    $sha1 = [System.BitConverter]::ToString([System.Security.Cryptography.SHA1]::Create().ComputeHash($bytes)).Replace("-","").ToLowerInvariant().Substring(0,12)
    $startupTokens = if ($tier -eq "tier1_workspace") { [int][Math]::Round((($desc -split '\s+').Count + ($name -split '-').Count) * 1.35) + 8 } else { 0 }

    return [PSCustomObject]@{
        name           = $name
        tier           = $tier
        path           = $skillMdPath
        rel_path       = $skillMdPath.Substring($wsRoot.Length + 1).Replace('\','/')
        source_hash    = $sha1
        kind           = $kind
        description    = $desc
        core_bytes     = $bytes.Length
        ref_bytes      = [int]$refBytes
        execution_mode = $mode
        startup_tokens = $startupTokens
        line_count     = ($text -split "`r?`n").Count
        tokens         = (Get-Tokens "$name $name $desc $($body.Substring(0, [Math]::Min(1800, $body.Length)))")
    }
}

function Build-PrismIndex {
    $entries = New-Object System.Collections.Generic.List[object]
    if (Test-Path $tier1Dir) {
        foreach ($d in Get-ChildItem $tier1Dir -Directory | Sort-Object Name) {
            $sf = Join-Path $d.FullName "SKILL.md"
            if (Test-Path $sf) { $entries.Add((Parse-SkillFile $sf "tier1_workspace")) }
        }
    }
    if (Test-Path $tier2Dir) {
        foreach ($d in Get-ChildItem $tier2Dir -Directory | Sort-Object Name) {
            $sf = Join-Path $d.FullName "SKILL.md"
            if (Test-Path $sf) { $entries.Add((Parse-SkillFile $sf "tier2_vault")) }
        }
    }

    $nDocs = [Math]::Max($entries.Count, 1)
    $df = @{}
    foreach ($e in $entries) {
        $uniq = [System.Collections.Generic.HashSet[string]]::new([string[]]$e.tokens)
        foreach ($tok in $uniq) {
            $df[$tok] = ($df[$tok] -as [int]) + 1
        }
    }

    $jsonEntries = @()
    foreach ($e in $entries) {
        $tf = @{}
        foreach ($tok in $e.tokens) { $tf[$tok] = ($tf[$tok] -as [int]) + 1 }
        $nameParts = $e.name.Split("-")
        $scored = foreach ($k in $tf.Keys) {
            $idf = [Math]::Log(1.0 + $nDocs / (1.0 + $df[$k]))
            $boost = if ($nameParts -contains $k) { 2.2 } else { 1.0 }
            [PSCustomObject]@{ Score = $tf[$k] * $idf * $boost; Tok = $k }
        }
        $topKw = @($scored | Sort-Object Score -Descending | Select-Object -First 8 -ExpandProperty Tok)
        $jsonEntries += [ordered]@{
            name           = $e.name
            tier           = $e.tier
            kind           = $e.kind
            execution_mode = $e.execution_mode
            path           = $e.rel_path
            source_hash    = $e.source_hash
            core_bytes     = $e.core_bytes
            ref_bytes      = $e.ref_bytes
            keywords       = $topKw
            description    = $e.description
        }
    }

    $payload = [ordered]@{
        schema_version = "1.0"
        total_skills   = $jsonEntries.Count
        tier1_active   = ($jsonEntries | Where-Object { $_.tier -eq "tier1_workspace" }).Count
        tier2_vaulted  = ($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" }).Count
        entries        = $jsonEntries
    }
    [System.IO.File]::WriteAllText($indexJsonPath, ($payload | ConvertTo-Json -Depth 6), (New-Object System.Text.UTF8Encoding($false)))

    # Write ultra-compact Domain-Clustered Hub Index (_INDEX.md) for zero-bloat Portable Routing
    $md = New-Object System.Collections.Generic.List[string]
    $md.Add('# PRISM Compact Hub-and-Spoke Skill Index (`_INDEX.md`)')
    $md.Add('')
    $md.Add("> **Active Tier 1 (``.agents/skills/``):** $($payload.tier1_active) skills | **Cold Vault Tier 2 (``.agents/vault/``):** $($payload.tier2_vaulted) skills (**0 startup tokens**).")
    $md.Add('> Route with: `powershell -File .agents/skills/prism/scripts/prism.ps1 route "<task>"` or open `.agents/vault/<skill>/SKILL.md` (`INLINE` <8KB, `SUBAGENT_FIREWALL` >=8KB).')
    $md.Add('')
    $md.Add('## Cold Vault Domain Clusters (`.agents/vault/<skill>/SKILL.md`)')
    $md.Add("")
    $clusters = [ordered]@{
        "Ad Proposal & Paid Media" = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and $_.name -match '^(ad-|ads-|google-ads|meta-ads|paid-media|cro-|ugc-|influencer|whatsapp|d2c|aso)' } | ForEach-Object { $_.name })
        "Brand Strategy & Identity" = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and $_.name -match '^(brand-|rebranding|personal-brand|target-audience|competitor-|logo-design|b2b-brand)' } | ForEach-Object { $_.name })
        "Event Management Suite"    = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and $_.name -match '^event-' } | ForEach-Object { $_.name })
        "Design, UI/UX & Craft"     = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and $_.name -match '(design|typography|color|layout|better-|canvas-|frontend-|theme-factory|hero-section|infographic|thumbnail|social-media|product-mockup|image-|video-generation|accessibility|usability|ux-|journey-|jtbd)' -and $_.name -notmatch '^scenario-' } | ForEach-Object { $_.name })
        "Scenario Video, Motion, 3D & After Effects" = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and $_.name -match '^scenario' } | ForEach-Object { $_.name })
        "Content, Copy & SEO/AEO/GEO" = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and $_.name -match '^(content-|creative-brief|landing-page-copy|long-form|pillar-|email-|seo-|programmatic-seo|ai-content|dispatch-|documentation-)' } | ForEach-Object { $_.name })
    }
    $assigned = [System.Collections.Generic.HashSet[string]]::new()
    foreach ($cName in $clusters.Keys) {
        $list = $clusters[$cName]
        foreach ($x in $list) { [void]$assigned.Add($x) }
        $md.Add("- **$cName ($($list.Count)):** " + (($list | ForEach-Object { "``$_``" }) -join ", "))
    }
    $other = @($jsonEntries | Where-Object { $_.tier -eq "tier2_vault" -and -not $assigned.Contains($_.name) } | ForEach-Object { $_.name })
    if ($other.Count -gt 0) {
        $md.Add("- **Product, Analytics, Ops & Engineering ($($other.Count)):** " + (($other | ForEach-Object { "``$_``" }) -join ", "))
    }
    [System.IO.File]::WriteAllLines($hubMdPath, $md, (New-Object System.Text.UTF8Encoding($false)))
    return $entries
}

switch ($Command) {
    "index" {
        $all = Build-PrismIndex
        $t1 = @($all | Where-Object { $_.tier -eq "tier1_workspace" })
        $t2 = @($all | Where-Object { $_.tier -eq "tier2_vault" })
        Write-Output "Indexed $($all.Count) total skills -> Tier 1 Active: $($t1.Count) | Tier 2 Cold Vault: $($t2.Count) (0 startup tokens)"
        Write-Output "Saved: $indexJsonPath and $hubMdPath"
    }
    "status" {
        $t1 = @(Get-ChildItem $tier1Dir -Directory -ErrorAction SilentlyContinue)
        $t2 = @(Get-ChildItem $tier2Dir -Directory -ErrorAction SilentlyContinue)
        Write-Output "=== PRISM Skill Topology ($wsRoot) ==="
        Write-Output "Tier 1 Active (.agents/skills) : $($t1.Count) skills -> $($t1.Name -join ', ')"
        Write-Output "Tier 2 Cold Vault (.agents/vault): $($t2.Count) skills (0 startup token tax, 100% routable)"
    }
    "audit" {
        $all = Build-PrismIndex
        $t1 = @($all | Where-Object { $_.tier -eq "tier1_workspace" })
        $t2 = @($all | Where-Object { $_.tier -eq "tier2_vault" })
        $activeTokens = ($t1 | Measure-Object -Property startup_tokens -Sum).Sum
        $savedTokens = ($t2 | ForEach-Object { [int][Math]::Round((($_.description -split '\s+').Count + ($_.name -split '-').Count) * 1.35) + 8 } | Measure-Object -Sum).Sum
        $sdoPass = @($t1 | Where-Object { $_.description -match '^Use when\b' -and $_.description.Length -le 350 }).Count
        $cliffFail = @($t1 | Where-Object { $_.core_bytes -gt 20000 }).Count
        Write-Output "=== PRISM Forensic Audit Report ==="
        Write-Output "Total Indexed Skills          : $($all.Count) ($($t1.Count) Active Tier-1 + $($t2.Count) Cold Vault Tier-2)"
        Write-Output "Active Startup Token Tax      : $activeTokens tokens (Saved $savedTokens tokens/turn via Cold Vault = $([Math]::Round($savedTokens * 100.0 / ($activeTokens + $savedTokens), 1))% reduction!)"
        Write-Output "Tier-1 SDO 'Use when' (<350c) : $sdoPass / $($t1.Count) PASS"
        Write-Output "Tier-1 >20KB Compaction Cliff : $cliffFail violations"
    }
    "route" {
        if (-not (Test-Path $indexJsonPath)) { [void](Build-PrismIndex) }
        $idx = Get-Content $indexJsonPath -Raw -Encoding UTF8 | ConvertFrom-Json
        $qTokens = @(Get-Tokens $Arg)
        $scored = foreach ($e in $idx.entries) {
            $sc = 0.0
            $ev = @()
            if ($Arg.ToLowerInvariant().Contains($e.name.ToLowerInvariant())) { $sc += 12.0; $ev += "name:$($e.name)" }
            $nameParts = $e.name.Split("-")
            $descToks = @(Get-Tokens $e.description)
            foreach ($qt in $qTokens) {
                $hit = $false
                if ($nameParts -contains $qt) { $sc += 3.2; $hit = $true }
                if ($e.keywords -contains $qt) { $sc += 2.0; $hit = $true }
                elseif ($descToks -contains $qt) { $sc += 1.0; $hit = $true }
                if ($hit) { $ev += $qt }
            }
            if ($sc -ge 3.0) {
                [PSCustomObject]@{ Entry = $e; Score = [Math]::Round($sc, 2); Evidence = ($ev | Select-Object -Unique) }
            }
        }
        $top = @($scored | Sort-Object Score -Descending | Select-Object -First 3)
        if ($top.Count -eq 0) {
            Write-Output "[PRISM Route] No specialist skill exceeded threshold for: $Arg"
        } else {
            $p = $top[0]
            $kb = [Math]::Round(($p.Entry.core_bytes + $p.Entry.ref_bytes) / 1024.0, 1)
            Write-Output "[PRISM Route Card] Matched ``$($p.Entry.name)`` (score=$($p.Score), tier=$($p.Entry.tier), mode=$($p.Entry.execution_mode), weight=${kb}KB, evidence=$($p.Evidence -join ','))"
            Write-Output "-> Primary Skill: Read ``$($p.Entry.path)``"
            if ($top.Count -gt 1) {
                Write-Output "-> Runner-up    : ``$($top[1].Entry.name)`` (``$($top[1].Entry.path)``, score=$($top[1].Score))"
            }
            if ($p.Entry.execution_mode -eq "SUBAGENT_FIREWALL") {
                Write-Output "-> Subagent Firewall Recommended (>=8KB): Delegate heavy reference reading via invoke_subagent when running deep multi-step execution."
            }
        }
    }
    "park" {
        if ($Arg -eq "prism") { throw "Cannot park prism itself." }
        $src = Join-Path $tier1Dir $Arg
        $dst = Join-Path $tier2Dir $Arg
        if (-not (Test-Path $src)) { throw "Skill '$Arg' is not in Tier 1 (.agents/skills)." }
        Move-Item $src $dst -Force
        [void](Build-PrismIndex)
        Write-Output "Parked '$Arg' into Cold Vault (.agents/vault/$Arg) -> 0 startup tokens."
    }
    "activate" {
        $src = Join-Path $tier2Dir $Arg
        $dst = Join-Path $tier1Dir $Arg
        if (-not (Test-Path $src)) { throw "Skill '$Arg' not found in Cold Vault (.agents/vault)." }
        Move-Item $src $dst -Force
        [void](Build-PrismIndex)
        Write-Output "Activated '$Arg' into Tier 1 (.agents/skills/$Arg)."
    }
}
