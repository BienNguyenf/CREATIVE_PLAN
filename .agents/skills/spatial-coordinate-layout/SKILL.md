---
name: spatial-coordinate-layout
description: >-
  Exact X/Y canvas coordinate placement, optical grid systems, focal-point anchors,
  negative-space budgets, and anti-collision bounding-box math ("cách bố trí tọa độ").
  Use whenever laying out posters, Key Visuals, slide decks, banners, social graphics,
  AI image compositions, or hero sections so every element sits on intentional optical
  coordinates with zero accidental overlap or edge clipping.
---

# Spatial Coordinate Layout (Nghệ Thuật Bố Trí Tọa Độ & Khung Lưới Quang Học)

Never place visual elements "roughly on the left" or "somewhere near the bottom." Map every canvas using **normalized `(X%, Y%)` coordinates** where `(0%, 0%)` is the top-left corner and `(100%, 100%)` is the bottom-right corner.

---

## 1. Fundamental Optical Coordinates

1. **Optical Center vs. Geometric Center:**
   - Geometric center `(50%, 50%)` appears visually low ("sagging") to the human eye.
   - **Optical Center sits at `(50%, 46%)`**. Anchor centered hero symbols, logos, or standalone focal headlines at `Y = 44%–47%`.
2. **Rule-of-Thirds Power Intersections (4 Điểm Vàng Tọa Độ):**
   - **P1 Top-Left `(33.3%, 33.3%)`:** Primary entry anchor for F/Z-pattern headlines or brand lockup.
   - **P2 Top-Right `(66.7%, 33.3%)`:** Counter-balance focal subject (e.g., 3D product, portrait, glowing symbol in split/widescreen layouts).
   - **P3 Bottom-Left `(33.3%, 66.7%)`:** Grounded editorial headline stack in dark/cinematic posters.
   - **P4 Bottom-Right `(66.7%, 66.7%)`:** Terminal action anchor (CTA pill, QR code, signature stamp).
3. **Golden Section (Tỷ Lệ Vàng Phi `φ = 1.618`):**
   - Primary split axis sits at **`X = 38.2%` / `61.8%`** or **`Y = 38.2%` / `61.8%`**.
   - In a widescreen `16:9` Key Visual or Slide: give `0%–54%` (with margin) to typography + negative space, and anchor the visual sculpture center around `(70%–76%, 46%)` so copy and artwork never fight for the middle `50%`.

---

## 2. Format-Specific Coordinate Blueprints

### A. Portrait Poster / Key Visual (`4:5`, `2:3`, `A3/A4`)
- **Safe Frame Box:** `X ∈ [5.5%, 94.5%]`, `Y ∈ [4.5%, 95.5%]` (nothing critical outside this box; background bleeds full `[0%, 100%]`).
- **Header Rail (`Y: 4.5% – 9%`):** Brand mark at `(5.5%, 6.5%)`, edition/date tag at `(94.5%, 6.5%)` right-aligned.
- **Visual Sculpture Zone (`Y: 12% – 62%`):** Focal subject centered at `(58%, 38%)` or `(50%, 36%)`, leaving an intentional dark/quiet luminance pocket below or to the left.
- **Headline & Pillars Zone (`Y: 56% – 85%`):** Display headline anchored left at `X = 5.5%`, max width `X <= 86%`.
- **Footer Metadata & QR Rail (`Y: 88% – 95.5%`):** Metadata bottom-left `(5.5%, 93%)`, CTA/QR bottom-right `(94.5%, 93%)`.

### B. Widescreen Master KV / Slide / Hero (`16:9`)
- **Safe Frame Box:** `X ∈ [5%, 95%]`, `Y ∈ [6%, 94%]`.
- **Asymmetric Phi Split:**
  - **Typography Column:** `X ∈ [5%, 54%]`, vertically centered around optical `Y = 48%`.
  - **Hero Artwork Focal Lock:** Center of visual mass at `(73%, 47%)`, radiating toward edges without crossing densely behind `X < 45%`.
- **Bottom Telemetry / Proof Strip:** `Y ∈ [84%, 93%]`, aligned strictly to the same `X = 5%` left spine.

### C. Vertical Story / Reel / TikTok (`9:16` — `1080×1920`)
- **Platform HUD Exclusion Coordinates (Vùng Cấm Đè Giao Diện):**
  - Top status/profile bar: keep `Y < 11%` free of text.
  - Right interaction column (like/comment/share icons): keep `X > 84%, Y ∈ [45%, 85%]` free of text/logos.
  - Bottom caption/audio drawer: keep `Y > 82%` free of critical copy.
- **Active Safe Design Box for `9:16`:** `X ∈ [7%, 83%]`, `Y ∈ [12%, 80%]`.

---

## 3. Negative-Space Budget & Spine Discipline

1. **Minimum 35%–45% Breathing Space:** At least one-third of the canvas must remain low-detail negative space (calm sky, deep obsidian gradient, clean paper surface). When every coordinate quadrant has high detail, nothing looks premium.
2. **Shared Alignment Spines (Trục Gióng Thống Nhất):**
   - Pick **at most 2 vertical X-spines** (e.g., `X1 = 5.5%` left edge, `X2 = 94.5%` right edge) and snap header, kicker, headline, pillar grid, and footer to those exact X coordinates. Misaligned `4px–12px` drift destroys perceived craftsmanship.
3. **Inter-Group vs. Intra-Group Distance (`2×` Rule):**
   - Distance between separate coordinate clusters must be `>= 2×` the spacing inside a cluster (e.g., `8px` between kicker and headline → `>= 24px` before pillar cards → `>= 40px` before footer rail).

---

## 4. Bounding-Box Collision Audit (Kiểm Định Chống Đè Chữ / Tràn Khung)

Before finalizing any HTML/CSS/SVG poster or UI layout, verify every element's bounding box:
1. **Containment Check:** Every foreground element satisfies `box.left >= safeLeft`, `box.right <= safeRight`, `box.top >= safeTop`, `box.bottom <= safeBottom` at BOTH desktop and narrow (`390px–470px`) container widths.
2. **Container-Query Scaling for Fixed Aspect-Ratio Canvases:** When a poster uses `aspect-ratio: 4/5` or `16/9`, set `container-type: inline-size` on its stage and size internal typography/gaps with `cqw` (or responsive breakpoints) so narrow viewports never push the footer past `Y = 95.5%`.
3. **AI Prompt Coordinate Phrasing:** When prompting AI image generators, specify coordinates explicitly:
   - *"Place the glowing 3D focal subject in the right golden-ratio zone around (72% X, 46% Y), keeping the left 45% of the frame (0%–45% X) as clean, low-detail dark negative space for typography overlay."*
