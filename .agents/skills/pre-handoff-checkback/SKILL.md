---
name: pre-handoff-checkback
description: >-
  Mandatory pre-handoff QA and visual check-back protocol ("quy tắc check-back trước khi bàn giao")
  for all posters, Key Visuals, landing pages, slides, banners, and creative copy. Run BEFORE
  delivering any visual or editorial output to catch clipped glyphs (such as background-clip:text
  cutting terminal letter crossbars like T/V/Y), collided Vietnamese diacritics, awkward line
  breaks, text-over-subject collisions, viewport clipping, and cross-file copy drift.
---

# Pre-Handoff Check-Back Protocol (Quy Tắc Kiểm Định Bắt Buộc Trước Khi Bàn Giao)

Never hand over a creative or UI deliverable after a single full-page glance. Execute every check below **before** writing the final delivery message to the user.

---

## 1. Automated DOM & Glyph Clipping Audit (Run in Browser Verification)

Whenever rendering HTML/CSS/SVG typography (posters, slides, hero sections, cards), run this exact geometry audit across **every mode/tab** at both desktop (`1280x900`) and narrow/mobile (`390px–471px`) widths:

```js
(() => {
  const issues = [];
  // 1. Check horizontal document overflow
  if (document.documentElement.scrollWidth > window.innerWidth) {
    issues.push(`Horizontal overflow: ${document.documentElement.scrollWidth} > ${window.innerWidth}`);
  }
  // 2. Check every nowrap / gradient-clipped text element for box clipping
  document.querySelectorAll('h1, h2, h3, [class*="headline"], [class*="gradient"], [class*="accent"], strong').forEach((el) => {
    const cs = getComputedStyle(el);
    if (el.scrollWidth > el.clientWidth + 1) {
      issues.push(`Text wider than box (${el.scrollWidth} > ${el.clientWidth}): "${el.textContent.trim().slice(0, 40)}"`);
    }
    if ((cs.webkitBackgroundClip === 'text' || cs.backgroundClip === 'text') && parseFloat(cs.paddingRight) < 2) {
      issues.push(`Missing right glyph-overhang padding on background-clip:text: "${el.textContent.trim().slice(0, 40)}"`);
    }
  });
  return issues;
})();
```

### Mandatory CSS Rule for Gradient Text (`background-clip: text`)
In Chromium/WebKit, `-webkit-background-clip: text` (especially with `filter: drop-shadow` and negative `letter-spacing`) clips terminal glyph crossbars (`T, V, W, Y, F, Ơ, Ư`) right at the element's border-box edge unless buffered:
```css
.gradient-text-safe {
  display: inline-block; /* or display: block; width: fit-content; */
  padding-inline-end: 0.14em;
  padding-block: 0.08em;
  margin-block: -0.08em;
}
```

---

## 2. Close-Up Visual Crop Check (Soi Cận Cảnh Chữ & Dấu)

Full-page screenshots hide 3–5px glyph defects. Before handoff:
1. Inspect the **first and last letter** of every display headline line (`K...M`, `B...T`) to verify 100% of serifs, crossbars, and strokes are intact.
2. Inspect every **stacked Vietnamese diacritic** (`Ấ, Ẫ, Ệ, Ổ, Ứ, Ự, Ặ`) to verify zero vertical collision with kickers above or lines below.
3. Verify **zero compound-word splits** (`huyết / mạch`, `tỉnh / thành`, `tương / lai`) and **zero 1-word orphan lines**.

---

## 3. Spatial Coordinate & Safe-Frame Audit

1. Verify `0%` overlap between primary typography and the focal subject of the artwork (microchip, product, face, logo).
2. Verify all foreground blocks (`header`, `hero`, `cards`, `footer`, `QR`) sit strictly inside the safe-margin frame / registration corner brackets at every supported aspect ratio (`16:9`, `4:5`, `9:16`) and viewport width.

---

## 4. Cross-File Synchronization Audit

Grep across sibling files (`poster.html`, `index.html`, `.agents/design-context.md`) whenever a headline, theme name, URL, or statistic is updated so zero stale copy survives in `<title>`, `aria-label`, `alt`, FAQ, or footer blocks.
