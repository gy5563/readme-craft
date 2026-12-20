# Visual Demos & GIF Playbook

Use this reference when deciding what visuals to put in a README and how to record crisp, lightweight real demos.

## 1. Pick the Right Visual Format

| Project Type | Best Hero Visual | Best Supporting Visuals |
| --- | --- | --- |
| **Interactive Web / 3D / Canvas App or Skill** | Looping **demo GIF** showing a real user interaction or guided walkthrough (`820px` wide) + optional link to HD MP4 | 2-column **Showcase** grid of distinct outputs (`.webp` / `.jpg` / `.png`) with bold titles |
| **CLI Tool / Terminal Agent Workflow** | Looping **terminal demo GIF** showing real command → real output | Compact static screenshot or before/after output diff |
| **Visual Generator (design, charts, slides, diagrams)** | Best single showcase output or **animated showcase reel GIF** cycling through real generated artifacts | 2-column **Showcase** grid comparing distinct styles/modes |
| **Refactoring / Polishing / Optimization Tool** | **Before / After** side-by-side comparison table (identical viewport & theme) | Optional GIF scrubbing or stepping through the transformation |
| **Desktop / Mobile App** | Hero screenshot or short interaction **GIF** showing the signature workflow | 2–4 captioned screenshots in a 2-column table |

**Rule of thumb:** Use a **GIF** whenever motion, interaction, progression, or command execution is part of the value proposition. Use **static images** when fine typography, layout detail, or side-by-side comparison matters most.

## 2. Recording Real Demos (Never Fabricate)

Always capture real runs of the actual project:

- **Web / HTML / Browser UIs:**
  - Capture a clean viewport (`1280×800` or `1280×720`) with Playwright, Puppeteer, or headless Chrome CDP, or record a cropped window with macOS `screencapture` / Screen Studio / OBS.
  - For deterministic frame-perfect GIFs (animations, multi-step tours, state switches), step through real states in a script, save sequential PNG frames (`frame-%04d.png`), and encode with `ffmpeg`.
- **CLI / Terminal Workflows:**
  - Prefer [`vhs`](https://github.com/charmbracelet/vhs) (declarative `.tape` scripts → clean `.gif`) or `asciinema rec` + `agg` for razor-sharp terminal typography and reproducible recordings.
  - Keep terminal width around `90–110 cols`, use a high-contrast theme, and trim dead waiting time so the viewer sees the payoff within 2 seconds.
- **Before / After Comparisons:**
  - Capture both states with the **exact same** viewport width, DPR, zoom, and theme (light or dark) so only the real improvement changes.

## 3. Converting Video or Frames to Crisp, Lightweight GIFs

GitHub auto-plays inline GIFs but pages feel sluggish if a GIF exceeds ~10 MB (and GitHub's image proxy can fail on oversized assets). Always use **2-pass palette generation** (`palettegen` + `paletteuse`) for clean colors without banding.

### From MP4 / MOV screen recording

```sh
ffmpeg -y -i demo.mp4 \
  -vf "fps=12,scale=840:-1:flags=lanczos,split[s0][s1];[s0]palettegen=stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=3" \
  -loop 0 assets/demo.gif
```

### From sequential PNG frames (`frame-0001.png`, ...)

```sh
ffmpeg -y -framerate 12 -i frames/frame-%04d.png \
  -vf "scale=840:-1:flags=lanczos,split[s0][s1];[s0]palettegen=stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=3" \
  -loop 0 assets/demo.gif
```

### From a set of key screenshots (slideshow / multi-state reel)

Great for showing 3–5 real outputs (e.g., 3 design directions, light/dark modes, or step-by-step states) in a single hero GIF:

```sh
# 1 frame every 1.8 seconds (framerate = 1/1.8 ≈ 0.556), looping cleanly
ffmpeg -y -framerate 1/1.8 -i slides/slide-%02d.png \
  -vf "scale=840:-1:flags=lanczos,split[s0][s1];[s0]palettegen[p];[s1][p]paletteuse=dither=sierra2_4a" \
  -r 10 -loop 0 assets/showcase-reel.gif
```

### Keeping GIFs Small & Sharp

- **Target size:** `1–6 MB` (hard ceiling `8–10 MB`). If still large, drop `fps` from `12` to `8–10`, reduce width to `760–800px`, trim duration to `8–15s`, or optimize with `gifsicle -O3 --lossy=30`.
- **Pause on the payoff:** Hold the final result frame for `1.5–2.5s` before looping so viewers can actually read the outcome.
- **Pair with HD video when needed:** If a walkthrough is longer than 15–20 seconds or relies on fine detail/audio, embed a concise teaser GIF in the hero and wrap it in a link to a GitHub Release `.mp4`:
  ```html
  <p align="center">
    <a href="https://github.com/owner/repo/releases/download/v1.0.0/demo.mp4">
      <img src="./assets/demo.gif" width="820" alt="Short demo preview" />
    </a>
  </p>
  <p align="center">
    <sub><b>Demo title</b> — built from <code>...</code>.<br>
    <a href="https://github.com/owner/repo/releases/download/v1.0.0/demo.mp4"><b>▶ Watch full HD demo (MP4)</b></a></sub>
  </p>
  ```

## 4. Layout & Quality Checklist

- **Static Showcase images:** Prefer `.webp` or compressed `.jpg`/`.png` at `800–1200px` wide (displayed at `width="380"`–`420"` inside `<td width="50%" valign="top">`) for crisp Retina rendering with fast loads.
- **Uniform aspect ratio per row:** Keep left and right tiles in the same `<tr>` at matching heights so captions align horizontally.
- **Always visually inspect** the final GIF/screenshots (first frame, mid-action frame, final frame) before committing to confirm zero blank frames, clipped UI, or unreadable text.
