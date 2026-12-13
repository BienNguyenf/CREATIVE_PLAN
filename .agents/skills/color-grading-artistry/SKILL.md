---
name: color-grading-artistry
description: >-
  Art-director color grading, 60-30-10 chroma distribution, warm-cool split-toning,
  mud-free OKLab/OKLCH gradients, and atmospheric color harmony ("cách đánh màu").
  Use whenever coloring posters, Key Visuals, brand campaigns, AI image prompts,
  slides, or web experiences so colors feel cinematic, cohesive, and emotionally
  resonant rather than flat default hex fills.
---

# Color Grading Artistry (Nghệ Thuật Đánh Màu & Phối Hòa Sắc)

Picking brand hex codes is only token setup. **Color grading ("đánh màu") is how colors interact across light, shadow, space, and atmosphere.** Use this skill on top of `design-context`, `color-palette`, and `better-colors`.

---

## 1. The 60–30–10 Area & Chroma Rule (Phân Bổ Diện Tích & Độ Bão Hòa)

When every element on a canvas is highly saturated, nothing stands out and the piece looks cheap. Control **Chroma (`C` in OKLCH)** by spatial area:

1. **60% Dominant Ground (Nền Khí Quyển — Low Chroma `C: 0.008 – 0.035`):**
   - Never use dead pure `#000000` or sterile `#FFFFFF` everywhere. Infuse the 60% ground with a subtle temperature bias:
     - *Cool Obsidian Tech:* `#090D16` (`oklch(0.15 0.02 260)`)
     - *Warm Editorial Ivory:* `#FAF7F2` (`oklch(0.97 0.012 80)`)
     - *Deep Forest Charcoal:* `#0B1410` (`oklch(0.17 0.02 155)`)
2. **30% Structural Secondary (Khối Bổ Trợ — Controlled Chroma `C: 0.04 – 0.11`):**
   - Tinted cards, horizon mist, secondary typography, architectural frames that bridge the ground and the focal spark.
3. **10% Focal Spark (Điểm Châm Ngòi Thị Giác — Peak Chroma `C: 0.18 – 0.27`):**
   - Reserved strictly for the primary brand accent, primary CTA, and the core visual metaphor (e.g., Viettel Crimson `#EE0033` + Optical Gold `#F59E0B`). Because 90% of the canvas stays chromatically disciplined, this 10% glows like neon without needing gimmicks.

---

## 2. Cinematic Split-Toning (Đánh Màu Tương Phản Nóng – Lạnh Theo Vùng Sáng Tối)

Real cinema and master illustration never tint shadows, midtones, and highlights with the exact same hue:

- **Cool Shadows + Warm Highlights (Classic Cinematic Depth):**
  - Grade deep shadows toward **cool slate/midnight blue/deep indigo** (`H: 235°–265°`), because receding atmosphere naturally scatters cool light.
  - Grade focal highlights toward **warm crimson, amber, gold, or sunlit ivory** (`H: 15°–85°`), because warm wavelengths advance toward the viewer's eye.
  - *Result:* Instant 3D depth — warm focal elements leap forward while cool dark space recedes infinitely.
- **Analogous Hue Bridging (Chuyển Sắc Liền Kề Thay Vì Pha Trực Tiếp Màu Đối Đỉnh):**
  - If transitioning from **Crimson Red (`#EE0033`)** to **Warm Gold (`#FBBF24`)**, pass through **Coral/Vermilion (`#FF5E3A`)** in the middle:
    `linear-gradient(92deg in oklab, #EE0033 0%, #FF5E3A 52%, #FBBF24 100%)`
  - Never interpolate directly across opposite RGB complements (e.g., Red → Cyan or Blue → Yellow in plain sRGB), which produces a dirty gray-brown band at `50%`. Always specify `in oklab` or `in oklch shorter hue` in modern CSS, or insert an intentional mid-stop bridge hue.

---

## 3. Master Color-Grading Archetypes (Bảng Phối Tông Chuẩn Art Direction)

| Archetype | Shadow Tone | Midtone Atmosphere | Highlight / Accent Spark | Emotional Signature |
|-----------|-------------|--------------------|--------------------------|---------------------|
| **Crimson Silicon (Tech Humanism)** | Obsidian Navy `#090D16` | Deep Ruby Slate `#2B0C18` | Signal Crimson `#EE0033` → Amber `#FBBF24` | National pride, 5G/AI energy, human warmth |
| **Heritage Gold & Lacquer (Sơn Mài Đương Đại)** | Deep Lacquer `#140B09` | Warm Espresso `#3B1E14` | Vermilion `#D92B2B` + Burnished Gold `#D4AF37` | Tet / Festival, Vietnamese cultural prestige |
| **Swiss Editorial Crisp** | Warm Ink `#141413` | Stone Mist `#ECEAE4` | Pure Paper `#FAF9F5` + International Vermilion `#E03C31` | Executive reports, architecture, strategy decks |
| **Emerald Sovereign (Green Growth / ESG)** | Deep Pine `#071712` | Mineral Jade `#12382B` | Luminous Mint `#34D399` + Warm Sun `#FDE68A` | Sustainability, agriculture tech, clean energy |

---

## 4. AI Image Prompt Color-Grading Vocabulary

When generating Key Visuals or photography with `image-generator`, include an explicit **Color Grade clause** at the end of the prompt:
- **Good:** *"Color grade: cinematic split-toning with deep obsidian-navy shadows (#090D16), rich ruby midtone bounce, and luminous crimson (#EE0033) to warm golden-amber (#F59E0B) highlights; disciplined 60-30-10 saturation so only the central optical filaments reach peak chroma; subtle fine film grain, zero purple/magenta AI cast."*
- **Avoid:** *"vibrant colorful neon rainbow cyberpunk lighting"* (produces chaotic, amateurish AI saturation soup).

---

## 5. Anti-Banding & Atmospheric Polish in CSS

- **Prevent 8-bit Gradient Banding:** On large dark hero gradients, overlay a `3%–5%` opacity SVG `feTurbulence` fractal noise layer (`pointer-events: none`). It dithers subtle dark tonal transitions into silky print-like smoothness.
- **Colored Ambient Glows, Never Gray Shadows on Accent Elements:** A crimson CTA button casts a diffused crimson-tinted ambient shadow (`box-shadow: 0 14px 32px rgba(200, 0, 43, 0.34)`), simulating real light transmission onto the surface below.

---

## Quality Gate Checklist
- [ ] Does the canvas obey the **60–30–10 chroma budget** (only ~10% at maximum saturation)?
- [ ] Are shadows graded with subtle temperature depth (never flat `#000` + `#333` muddy gray)?
- [ ] Are multi-hue gradients bridged or interpolated `in oklab` / `in oklch` with zero muddy brown/gray midpoint?
- [ ] Do brand colors from `.agents/design-context.md` anchor the focal 10% and interactive CTAs consistently?
