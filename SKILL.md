---
name: readme-craft
description: Use when writing or polishing a README. Visual-first, crisp.
version: 0.4.0
author: Laalaasaur (gy5563), Hermes Agent
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [readme, docs, github, markdown, repository, gif, showcase, community]
---

# readme-craft

Write or refactor repository `README.md` files into a visual-first, scannable GitHub landing page. Lead with real visual demonstrations (animated GIFs, screenshots, showcases, or before/after comparisons) so visitors understand what the project does in seconds — then back it up with concise install steps, compact tables, and progressive disclosure.

## When to Use

- Creating, shortening, or visually polishing a project's `README.md`
- Turning a text-heavy or dev-oriented README into a clear, demonstration-driven homepage
- Writing READMEs for **Agent Skills**, **apps/UIs**, **CLI tools**, or **developer utilities**
- Writing a GitHub **profile README** in the `<username>/<username>` repo (see Profile READMEs below)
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

#### Community-block audit (auto vs opt-in)

Run the detection commands in [`references/community-blocks.md`](./references/community-blocks.md) while auditing. Classify the six trust blocks:

- **Auto blocks** (evidence-gated, add when the gate passes): **Languages** (code repo with ≥ 2 languages at ≥ 10% share), **Contributors** (≥ 2 human contributors, public repo), **Star History** (≥ 20 stars).
- **Opt-in blocks** (never guess; need a user-supplied link or explicit yes): **Product Hunt** (launch URL → badge in the hero badge row), **Sponsors** + **Support me** (merged into one `## Support` section), plus a separate `## Sponsors` only for a sponsor wall image. If `.github/FUNDING.yml` exists, read it and ask once — do not add silently.

Ask one compact question for missing opt-in inputs ("Product Hunt launch URL or support links? Paste them or say skip."). If the user does not answer, ship the auto blocks, skip the opt-in ones, and list the missing links in the summary.

**Done when:** repo type, URL, license, exact install/run commands, recent features, existing visual assets, and the community-block audit (auto vs opt-in) are confirmed.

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
8. **Community & support blocks** *(only the ones that pass their gate — see [`references/community-blocks.md`](./references/community-blocks.md))*
   - `## Languages` — Markdown table of GitHub linguist shares (≥ 2 languages at ≥ 10%) placed after Features / How It Works; omit for single-language and docs-only repos.
   - `## Star History` — `api.star-history.com` SVG, only when the repo has ≥ 20 stars.
   - `## Contributors` — `contrib.rocks/image?repo=owner/repo`, only when ≥ 2 human contributors on a public repo.
   - `## Support` — opt-in only; one sentence + badges for the links the user actually provided (GitHub Sponsors, Ko-fi, Buy Me a Coffee, …). Product Hunt is a single badge in the hero badge row, not a section.
   - Bottom order: Star History → Contributors → Support → License. Never duplicate Sponsor links in the hero and in `## Support`.

### 4. Cut template bloat

Do **not** include unless explicitly requested:

- Synthetic/auto-generated logos for Agent Skills, CLIs, or libraries
- Repeated `(back to top)` links
- Empty or speculative `Roadmap` checklists
- Generic `Contributing` Fork/PR boilerplate on personal repos
- Filler `Acknowledgments` or `Contact` placeholders
- Long prose sections that repeat what the Hero GIF or Showcase already shows
- Community blocks that fail their gate (a Languages table with one language, a Star History chart for a 5-star repo, a Contributors wall with only the author, any Sponsor / support / Product Hunt badge the user did not confirm)

### 5. Write and verify

Write `README.md`, then verify every item in the checklist below — including inspecting rendered images/GIFs.

### Profile READMEs (`<username>/<username>`)

**Gate — get the owner's design spec before building.** A personal profile README is a design piece, not a project README with different headings. This user is a designer and defines the layout, sections, tone and visual direction themselves. Before creating the `<user>/<user>` repo or writing any file, ask for (or wait for) their spec: layout, sections, tone, whether badges / screenshots / stack tables belong, avatar treatment. Never hand over a self-invented full layout as a finished draft — if they ask you to propose, give a short outline and wait for sign-off before building. The structure below is a fallback for when the owner has approved the direction, not a default to ship.

GitHub only displays a profile README from a public repo named exactly `<username>/<username>` (e.g. `gy5563/gy5563`). Once the design direction is settled, start from [`templates/README-profile.md`](./templates/README-profile.md) and adapt:

- Check whether the repo exists (`gh repo view <user>/<user>`). If not, `git init -b main` in a scratch folder with `README.md` + `assets/`, commit, then `gh repo create <user>/<user> --public --description "Profile README — ..." --source=. --remote=origin --push`.
- Gather facts from canon — the user's portfolio data file, `gh api user`, and `gh repo list <user> --json name,description,primaryLanguage,homepageUrl,isFork,isArchived`. Link only repos that exist; never invent projects, metrics, or stacks.
- Capture real screenshots of the live site for the hero and showcase: `cdp('Emulation.setDeviceMetricsOverride', width=1280, height=800, deviceScaleFactor=1, mobile=False)`, `cdp('Page.bringToFront')`, wait 2–3 s for entrance animations, then `capture_screenshot()`. Compress each PNG to WebP q88 (`ffmpeg -i page.png -c:v libwebp -quality 88 -compression_level 6 page.webp`) and commit under `assets/` — target ~60–90KB per image.
- Copy every `capture_screenshot()` file into `assets/` **immediately after taking it**. The harness writes all screenshots to one shared path per browser, so capturing the next page before copying silently overwrites the previous one.
- If a canvas-heavy site crashes the tab (`tab-crashed`), retry in a fresh named `browser_exec` session (`session="shots"`) and reload the route; a harness tab crash is not a site bug.
- Fallback structure (only after the owner signs off on it): centered hero (avatar `width="96"` + `<h1>` + role + one-line tagline + 3 restrained flat-square badges + text nav) → one 840px hero screenshot with centered `<sub>` caption → `## What I do` bullets → `## Selected work` table (`Project | What it is | Stack`) → 2-col captioned `## Showcase` table → `## Toolbox` table (Front-end / AI workflows / Design / Platforms) → experience folded in `<details>` → centered contact footer. Skip Quick Start, Install and License — profile READMEs have none.
- Verify after pushing: `gh repo view <user>/<user> --json visibility,defaultBranchRef` is PUBLIC on main, and every asset returns 200 from `https://raw.githubusercontent.com/<user>/<user>/main/assets/<file>`.

## Pitfalls

- **Designing a personal profile README without a spec:** the owner treats their profile README as a personal design artifact and will reject and delete a layout they did not ask for. Ask for the design spec (or propose a short outline and get approval) before creating the `<user>/<user>` repo; deleting after the fact also needs an extra GitHub OAuth scope (see `github` skill, `references/repo-management.md`).
- **Unnecessary logos on skills:** Adding a made-up icon to an Agent Skill or CLI makes it look generic and steals above-the-fold space from the actual demo visual. Skip the logo and let the title + demo GIF/screenshot own the hero.
- **Uncaptioned images:** Raw screenshots without a prompt, command, or caption leave readers unsure what they are looking at. Always add a `<sub>` hero caption and `<b>` tile labels.
- **Bloated or blurry GIFs:** Unoptimized GIFs quickly hit 20–50 MB and stall GitHub page loads, while naive conversion creates muddy dithering. Always use 2-pass `ffmpeg` palette generation, cap width at `800–960px` and `10–15 fps`, and keep files under `8 MB` (link an HD MP4 for longer walkthroughs).
- **Broken Markdown inside HTML blocks:** GitHub requires a blank line after `<div align="center">` and `<summary>...</summary>`, and before `</div>` and `</details>`. Without blank lines, headings, tables, and fenced code blocks render as raw text.
- **Broken or untracked media:** Never reference untracked, gitignored, or local absolute paths (`/Users/...`, `/home/...`). Every embedded asset must be committed to the repo (or hosted on a stable release URL).
- **Mismatched grid aspect ratios:** Mixing tall portrait and wide landscape shots in the same 2-column row breaks visual rhythm. Crop or group matching orientations per row.
- **Overwritten screenshots:** `capture_screenshot()` reuses one path per browser session; copy the file out before the next capture or you will silently replace the hero with a later page.
- **Fake or empty social proof:** never add Star History to a repo under 20 stars, never add Contributors with only the author, and never invent a Product Hunt launch URL or a Ko-fi / PayPal link. These blocks are promises about the repo — verify them with `gh api` first.
- **Bot contributors:** the contributors API includes bots (`dependabot[bot]`, `github-actions[bot]`); always filter `type != "Bot"` and `[bot]` logins before deciding a repo has ≥ 2 human contributors.
- **Duplicated support sections:** Sponsors and Support me are one `## Support` section; a separate `## Sponsors` only exists for a sponsor wall image. Delete any old `Support me` footer or hero support badge when adding the section.

## Verification

- [ ] Agent Skills, CLIs, and libraries have **no** synthetic logo; apps only use a real tracked icon
- [ ] Hero leads with a real visual demo (GIF, screenshot, or before/after) plus a clear `<sub>` caption when visuals apply
- [ ] Multi-example visuals sit in a captioned 2-column `<table>` with `valign="top"` and consistent widths
- [ ] Any GIFs come from real runs, loop cleanly, look sharp, and stay lightweight (`< 8–10 MB`)
- [ ] Every relative image, GIF, and doc link exists on disk and is tracked by git (zero local machine paths)
- [ ] All install/CLI commands and flags match the actual repo files and manifests
- [ ] License matches `LICENSE` and repo URL matches `git remote -v`
- [ ] Blank lines surround all Markdown nested inside `<div>` and `<details>`
- [ ] Profile READMEs: repo is `<user>/<user>` and public, every linked repo exists, and `raw.githubusercontent.com/<user>/<user>/main/assets/...` returns 200 for each image
- [ ] Auto community blocks: Languages only when ≥ 2 languages at ≥ 10%; Contributors only for ≥ 2 humans on a public repo; Star History only at ≥ 20 stars
- [ ] Opt-in community blocks: Product Hunt / Support badges exist only from a user-supplied URL or confirmed FUNDING.yml; Product Hunt is a hero-row badge, not a section; Sponsors + Support me are a single `## Support` section with no duplicate badges
- [ ] Community blocks appear in the order Star History → Contributors → Support → License
