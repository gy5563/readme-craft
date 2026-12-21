---
name: readme-craft
description: Use when writing or polishing a README. Visual-first, crisp.
version: 0.2.0
author: Laalaasaur (gy5563), Hermes Agent
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [readme, docs, github, markdown, repository, gif, showcase]
---

# readme-craft

Write or refactor repository `README.md` files into a visual-first, scannable GitHub landing page. Lead with real visual demonstrations (animated GIFs, screenshots, showcases, or before/after comparisons) so visitors understand what the project does in seconds — then back it up with concise install steps, compact tables, and progressive disclosure.

## When to Use

- Creating, shortening, or visually polishing a project's `README.md`
- Turning a text-heavy or dev-oriented README into a clear, demonstration-driven homepage
- Writing READMEs for **Agent Skills**, **apps/UIs**, **CLI tools**, or **developer utilities**
- Don't use for: exhaustive API reference manuals, multi-page docs sites, or internal runbooks

## Core Principles

1. **Show before you tell.** A real demo GIF, annotated screenshot, showcase gallery, or before/after comparison communicates faster than three paragraphs of prose. Put the strongest visual right in the hero fold and place the showcase before long feature lists.
2. **No logos for skills, CLIs, or libraries.** Agent Skills, CLI utilities, and code libraries do **not** need a logo — never fabricate or generate a synthetic icon just to fill a hero slot. Start cleanly with `<h1 align="center">Project Name</h1>`. Only include a logo when the repo is an app or product that *already* has a real, tracked brand icon.
3. **Use real demo GIFs where motion explains.** For interactive UIs, multi-step workflows, CLI/terminal sessions, animations, or visual generators, record a real run and turn it into a crisp, lightweight looping GIF. Never fabricate fake outputs or mockups.
4. **Caption every visual.** A raw image forces the reader to guess. Pair the hero visual with a `<sub>` caption stating the exact prompt/command and what is happening; pair every showcase grid tile with a bold title (and optional one-line note).
5. **Subtract template bloat.** Keep prose tight, use tables for structured specs, and fold deep internals into `<details>` blocks.

## Procedure

### 1. Audit the repo & visual assets

Gather real facts before writing so every claim, command, and asset path is verified:

- Read existing `README.md`, `SKILL.md` (if an Agent Skill), project manifests (`package.json`, `pyproject.toml`, `Cargo.toml`, etc.), and `LICENSE`.
- Inspect repo metadata, recent commits (to catch features missing from the old README), and tracked visual assets:
  ```sh
  git remote -v && git log -n 10 --oneline && git ls-files '*.png' '*.jpg' '*.jpeg' '*.webp' '*.gif' '*.svg' '*.mp4'
  ```
- Check image dimensions with `file <paths>` so hero and grid widths match real assets.
- Classify the repo type: **Agent Skill** (`templates/README-skill.md`) vs. **App / CLI / Library** (`templates/README.md`).

**Done when:** repo type, URL, license, exact install/run commands, recent features, and existing visual assets are confirmed.

### 2. Plan the visual demonstration strategy

Do not settle for a wall-of-text README when the project has tangible output or interactive behavior. Pick the visual format that makes the project easiest to understand (see [`references/visual-demos.md`](./references/visual-demos.md) for recording and GIF conversion commands):

| Scenario | Best Visual Format | Where to Place |
| --- | --- | --- |
| Interactive app, 3D/canvas, browser flow, multi-step workflow, or live CLI/terminal run | **Real demo GIF** (`800–840px` wide, `10–15 fps`, `< 8 MB`) + optional link to HD MP4 | Centered Hero (with `<sub>` caption) |
| Multi-output generator or skill (designs, charts, themes, lessons, mockups) | **Hero demo** + **2-column captioned Showcase grid** (`<td width="50%" valign="top">`) | Hero + `## Showcase` immediately below `---` |
| Refactoring, polishing, formatting, or optimization tool | **Side-by-side Before / After table** (same viewport/scale) | Hero or `## Before & After` right below hero |
| Static desktop/web UI with multiple key screens | **1 Hero screenshot** (`width="840"`) + **2–4 supporting screenshots** in a 2-col table | Hero + `## Showcase` / `## Screenshots` |
| Headless library or pure backend utility | **Real terminal input → output GIF** or concise code snippet + architecture diagram | Hero or `## Quick Start` |

- If tracked visuals already exist, select the sharpest, most self-explanatory one as the hero and group 2–6 supporting examples into a 2-column grid.
- If no visuals exist yet and the project can be run locally, **produce real demonstrations** (run a real example, capture screenshots, or record a short real demo GIF) rather than shipping a text-only README. Always verify generated images/GIFs visually before embedding.

### 3. Build the structure (visual-first, subtract before adding)

Start from [`templates/README-skill.md`](./templates/README-skill.md) for Agent Skills or [`templates/README.md`](./templates/README.md) for apps/CLIs/libraries, and omit any section the repo does not need:

1. **Centered Hero**
   - **Logo:** Omit for Agent Skills, CLIs, and libraries. Only include `<img width="64"`–`72">` for apps/products with an existing tracked brand icon.
   - `<h1 align="center">Project Name</h1>`, bold one-line positioning statement, and 1–2 crisp sentences on what it does.
   - **3–5 cohesive `flat-square` badges** in a restrained palette (e.g., dark neutral `#18181b` + one accent hex). For Agent Skills, highlight supported runtimes/standard, runtime version, and license. Avoid noisy 10-badge stacks or bulky `for-the-badge` banners.
   - Single-line anchor nav (`[Showcase](#showcase) · [Quick Start](#quick-start) · [Install](#install) · ...`).
   - **Hero Visual (`width="820"`–`840"`)**: An animated GIF or key screenshot, followed by a `<sub>` caption explaining the exact prompt/command that produced it and optionally linking to an HD video (`MP4`) if available.
2. **Showcase / Before & After** *(right after the hero when 2+ visuals or a comparison exist)*
   - Use a 2-column HTML `<table>` (`<td width="50%" valign="top">`) with consistent image aspect ratios and a bold caption (`<b>Title</b>`) beneath each image.
   - Link tiles to live demos, example folders, or full-res assets when available.
3. **Quick Start / Install**
   - State prerequisites in one line.
   - Give copy-pasteable install commands (for Agent Skills, include `npx skills add` and/or a compact multi-agent install table + **Prompts to try** block so users know how to trigger it immediately).
4. **Features / How It Works** *(keep brief — visuals already did the heavy lifting)*
   - 4–6 tight `- **Bold lead** — concrete user benefit.` bullets, or a compact comparison table (e.g., modes, engines, output tiers).
5. **Structured Reference Tables**
   - Put CLI flags, keyboard shortcuts, requirements, or config options into Markdown tables instead of prose paragraphs.
6. **Architecture & Development (`<details>`)**
   - Show everyday dev/check commands up front only if relevant to users/contributors.
   - Fold secondary details (directory tree, repository layout, tech stack, OS/sandbox troubleshooting) into `<details><summary><strong>...</strong></summary>` blocks.
7. **License + Bottom Reference Links**
   - One-line license linking to `./LICENSE`.
   - Collect badge URLs and recurring links at the bottom as `[id]: url` reference definitions (or clean centered HTML `<p align="center">` blocks when mixing linked badges/captions).
   - Optional credit: the templates end with a removable `Crafted with [readme-craft](https://github.com/gy5563/readme-craft) 👻` line. Keep it if the user wants to credit the skill; drop it without complaint if they don't — the credit is a courtesy, never a requirement.

### 4. Cut template bloat

Do **not** include unless explicitly requested:

- Synthetic/auto-generated logos for Agent Skills, CLIs, or libraries
- Repeated `(back to top)` links
- Empty or speculative `Roadmap` checklists
- Generic `Contributing` Fork/PR boilerplate on personal repos
- Filler `Acknowledgments` or `Contact` placeholders
- Long prose sections that repeat what the Hero GIF or Showcase already shows

### 5. Write and verify

Write `README.md`, then verify every item in the checklist below — including inspecting rendered images/GIFs.

## Pitfalls

- **Unnecessary logos on skills:** Adding a made-up icon to an Agent Skill or CLI makes it look generic and steals above-the-fold space from the actual demo visual. Skip the logo and let the title + demo GIF/screenshot own the hero.
- **Uncaptioned images:** Raw screenshots without a prompt, command, or caption leave readers unsure what they are looking at. Always add a `<sub>` hero caption and `<b>` tile labels.
- **Bloated or blurry GIFs:** Unoptimized GIFs quickly hit 20–50 MB and stall GitHub page loads, while naive conversion creates muddy dithering. Always use 2-pass `ffmpeg` palette generation, cap width at `800–960px` and `10–15 fps`, and keep files under `8 MB` (link an HD MP4 for longer walkthroughs).
- **Broken Markdown inside HTML blocks:** GitHub requires a blank line after `<div align="center">` and `<summary>...</summary>`, and before `</div>` and `</details>`. Without blank lines, headings, tables, and fenced code blocks render as raw text.
- **Broken or untracked media:** Never reference untracked, gitignored, or local absolute paths (`/Users/...`, `/home/...`). Every embedded asset must be committed to the repo (or hosted on a stable release URL).
- **Mismatched grid aspect ratios:** Mixing tall portrait and wide landscape shots in the same 2-column row breaks visual rhythm. Crop or group matching orientations per row.

## Verification

- [ ] Agent Skills, CLIs, and libraries have **no** synthetic logo; apps only use a real tracked icon
- [ ] Hero leads with a real visual demo (GIF, screenshot, or before/after) plus a clear `<sub>` caption when visuals apply
- [ ] Multi-example visuals sit in a captioned 2-column `<table>` with `valign="top"` and consistent widths
- [ ] Any GIFs come from real runs, loop cleanly, look sharp, and stay lightweight (`< 8–10 MB`)
- [ ] Every relative image, GIF, and doc link exists on disk and is tracked by git (zero local machine paths)
- [ ] All install/CLI commands and flags match the actual repo files and manifests
- [ ] License matches `LICENSE` and repo URL matches `git remote -v`
- [ ] Blank lines surround all Markdown nested inside `<div>` and `<details>`
