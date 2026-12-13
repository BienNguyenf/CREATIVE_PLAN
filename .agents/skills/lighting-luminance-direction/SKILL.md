---
name: lighting-luminance-direction
description: >-
  Perceptual brightness, 3-value luminance hierarchy, cinematic multi-point lighting,
  exposure keys, and legibility scrims ("độ sáng & điều phối ánh sáng"). Use whenever
  directing AI-generated visuals, Key Visual posters, hero backgrounds, dark/light UI
  surfaces, or product mockups so focal subjects glow with dimensional depth and
  typography maintains effortless contrast.
---

# Lighting & Luminance Direction (Nghệ Thuật Độ Sáng & Điều Phối Ánh Sáng)

Color gets the credit, **but luminance (độ sáng / sắc độ) does 80% of the visual work**. If a design fails when converted to grayscale (the **Squint Test**), no amount of color tweaking will save it.

---

## 1. The 3-Value Luminance Budget (Kiểm Định Nheo Mắt / Squint Test)

Assign every composition to a deliberate **Exposure Key** using perceptual lightness `L` (in OKLCH `0.00` pure black → `1.00` pure white):

| Exposure Key | Ground / Field (`60%–70%` area) | Midground Support (`20%–25%` area) | Focal Peak (`5%–15%` area) | Best For |
|--------------|----------------------------------|-------------------------------------|----------------------------|----------|
| **Low-Key / Chiaroscuro** | Deep Dark (`L: 0.08 – 0.16`) | Rich Mid-Dark (`L: 0.25 – 0.45`) | Luminous Highlight (`L: 0.85 – 0.99`) | Flagship Tech (5G/AI), Luxury, Cinema, Stage Keynotes |
| **High-Key Editorial** | Bright Air (`L: 0.93 – 0.99`) | Soft Surface (`L: 0.82 – 0.89`) | Crisp Ink Anchor (`L: 0.12 – 0.22`) | Minimalist Brand Books, Health, Modern B2B SaaS, Print |
| **Twilight / Dramatic Mid** | Deep Dusk (`L: 0.18 – 0.28`) | Layered Horizon (`L: 0.38 – 0.55`) | Radiant Core (`L: 0.88 – 0.98`) | National Campaigns, Master OOH Billboards, Event Posters |

### Mandatory Separation Rule (`|ΔL|`)
- **Primary Focal Subject / Headline vs. Immediate Background:** `|ΔL| >= 0.45` (WCAG contrast `>= 4.5:1` for body, `>= 7:1` ideal for hero copy).
- **Avoid the "Muddy Midtone Trap":** Never place `L = 0.55` text or graphics over an `L = 0.42` background — everything flattens into lifeless gray.

---

## 2. Multi-Point Cinematic Lighting Setup (Cho AI Prompts & 3D/Visual Staging)

Never write vague lighting words like *"nice lighting"* or *"bright"* in image generation prompts. Specify **direction (azimuth & elevation), quality (hard vs. diffused), and ratio**:

1. **Key Light (Ánh sáng chính):**
   - Direction: `35°–45°` camera-left or camera-right, `40°` elevation (Rembrandt / commercial modeling).
   - Quality: Large diffused octabox for smooth luxury/editorial gradients, or crisp directional beam for bold tech/architectural drama.
2. **Fill Light & Contrast Ratio (Ánh sáng phụ & Tỷ lệ tương phản):**
   - `1:2` Fill Ratio: Clean, approachable, optimistic B2C lifestyle.
   - `1:4` Fill Ratio: Sculpted editorial depth with readable shadow detail.
   - `1:8` Fill Ratio: Dramatic keynote / flagship hardware / hero reveal (deep shadows, high mystery).
3. **Rim / Backlight / Kicker (Ánh sáng ven tách nền — QUAN TRỌNG NHẤT TRÊN NỀN TỐI):**
   - Place a crisp rim light at `135°–160°` behind the subject (`1–2 stops` brighter than Key Light). This carves a razor-sharp luminous contour separating dark hair, microchips, packaging, or silhouettes from a dark background.
4. **Practical / Internal Emissive Light (Nguồn sáng tự thân):**
   - Optical fibers, screen glow, neon filaments, sun-flare horizon. Always show **light interaction** on nearby surfaces (subtle red/amber bounce light on adjacent edges and atmosphere), otherwise glowing objects look pasted-on.

---

## 3. Luminance Scrims & Vignettes for Typography (Lớp Đệm Sáng Cho Chữ)

Never slap a flat `rgba(0,0,0,0.5)` rectangle across a whole photograph — it kills the highlights of the artwork while still leaving bright hotspots bleeding behind the letters. Use **Directional Multi-Stop Luminance Ramps**:

```css
/* Protects left/bottom typography zone at L ≈ 0.10 while letting right focal artwork shine at 100% brightness */
.luminance-scrim {
  background:
    /* Directional text-zone protection */
    linear-gradient(
      90deg,
      rgba(9, 13, 22, 0.94) 0%,
      rgba(9, 13, 22, 0.78) 38%,
      rgba(9, 13, 22, 0.25) 68%,
      rgba(9, 13, 22, 0.05) 100%
    ),
    /* Vertical top/bottom anchor vignette */
    linear-gradient(
      180deg,
      rgba(9, 13, 22, 0.80) 0%,
      rgba(9, 13, 22, 0.10) 35%,
      rgba(9, 13, 22, 0.88) 100%
    );
}
```

### Surface Elevation by Luminance (Dark UI & Cards)
- On dark canvases, light comes from **above**: higher/closer surfaces are slightly lighter in `L` (`L: 0.10` canvas → `L: 0.15` card → `L: 0.20` popover) with a subtle top-edge specular highlight (`border-top: 1px solid rgba(255,255,255,0.16)`), rather than heavy black drop-shadows that disappear on dark backgrounds.

---

## Quality Gate Checklist
- [ ] **Squint / Grayscale Test:** If you squint at 25% zoom, is there ONE unmistakable brightest (or darkest) focal anchor?
- [ ] Are highlights clean (`L > 0.90`) without blowing out text legibility, and are shadows rich (`L: 0.07–0.14`) rather than washed-out milky gray?
- [ ] Does dark-background subject artwork have a clear **Rim Light** separating its silhouette from the background?
- [ ] Is every text block backed by a smooth directional luminance pocket achieving `>= 4.5:1` measured contrast?
