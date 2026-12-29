<h1 align="center">readme-craft</h1>

<p align="center">
  <b>Turn text-heavy READMEs into visual-first, scannable GitHub landing pages.</b><br>
  An Agent Skill that leads with real demo GIFs, captioned showcases, and before/after comparisons — cutting synthetic logos and template bloat while folding deep internals into clean disclosure blocks.
</p>

<p align="center">
  <b>English</b> · <a href="./README.zh-CN.md">简体中文</a>
</p>

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/Agent_Skills-open_standard-18181b?style=flat-square" alt="Agent Skills open standard"></a>
  <a href="#architecture"><img src="https://img.shields.io/badge/Templates-Skill_%C2%B7_App_%C2%B7_CLI-18181b?style=flat-square" alt="Templates for Skill, App, and CLI"></a>
  <a href="#before--after"><img src="https://img.shields.io/badge/Visuals-GIFs_%26_Showcases-16a34a?style=flat-square" alt="Visuals: GIFs and Showcases"></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-18181b?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <a href="#before--after">Before &amp; After</a> ·
  <a href="#quick-start">Quick Start</a> ·
  <a href="#what-it-does">What It Does</a> ·
  <a href="#install">Install</a> ·
  <a href="#prompts-to-try">Prompts</a> ·
  <a href="#architecture">Architecture</a>
</p>

<p align="center">
  <img src="./assets/demo.gif" width="820" alt="Animated Before-to-After transformation of gy5563/web-triptych README rendered on GitHub" />
</p>

<p align="center">
  <sub><b>Real GitHub refactor</b> — <a href="https://github.com/gy5563/web-triptych"><code>gy5563/web-triptych</code></a> before (<code>8c42988</code>) and after (<code>5830bf1</code>) applying <code>readme-craft</code>.<br>No synthetic logo, real demo GIF in the hero, captioned 2×2 showcase grid, and collapsible architecture details.</sub>
</p>

---

## Before &amp; After

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="./assets/before-fold.webp" width="400" alt="Before readme-craft: text-only hero with bullet walls and exposed ASCII tree" /><br>
      <b>Before · Above the Fold</b><br>
      <sub>Wall of prose bullets and an ASCII directory tree occupy the entire first screen with zero visual proof.</sub>
    </td>
    <td width="50%" valign="top">
      <img src="./assets/after-fold.webp" width="400" alt="After readme-craft: centered hero, 4 cohesive badges, live demo GIF, and caption" /><br>
      <b>After · Visual-First Hero</b><br>
      <sub>Centered title, 4 restrained badges, single-line anchor nav, and a real demo GIF with caption — no synthetic logo.</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="./assets/before-body.webp" width="400" alt="Before readme-craft: repetitive text-only prerequisites, install blocks, and raw tables" /><br>
      <b>Before · Dense Body Sections</b><br>
      <sub>Long text-only sections force visitors to read paragraphs before ever seeing what the project produces.</sub>
    </td>
    <td width="50%" valign="top">
      <img src="./assets/after-showcase.webp" width="400" alt="After readme-craft: 2x2 captioned Showcase grid with matched aspect ratios" /><br>
      <b>After · Captioned 2×2 Showcase</b><br>
      <sub>Matched-aspect gallery demonstrates real outputs immediately below the hero, with internals folded into <code>&lt;details&gt;</code>.</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>Full-page GitHub captures: <a href="./assets/before.png">Before (<code>8c42988</code>)</a> · <a href="./assets/after.png">After (<code>5830bf1</code>)</a></sub>
</p>

---

## Quick Start

Works with any [Agent Skills](https://agentskills.io)-compatible AI agent. Optional **`ffmpeg`** (or `vhs`) when recording and compressing demo GIFs.

```sh
# Install via Agent Skills CLI
npx skills add gy5563/readme-craft
```

Then ask your agent inside any repository:

```text
"Use readme-craft to refactor README.md into a visual-first GitHub landing page with real demos."
```

## What It Does

- **Show before you tell** — Leads the hero fold with a real demo GIF, annotated screenshot, or before/after comparison paired with a `<sub>` caption stating the exact prompt or command.
- **No synthetic logos on skills, CLIs, or libraries** — Skips fabricated icons so the title and real visual demo own the hero; reserves logos strictly for apps with an existing tracked brand icon.
- **Built-in GIF &amp; showcase playbook** — [`references/visual-demos.md`](./references/visual-demos.md) provides 2-pass `ffmpeg` palette commands (`palettegen` + `paletteuse`), sizing targets (`800–840px`, `< 8–10 MB`), and payoff-hold guidelines.
- **Purpose-built templates** — Ships separate starting points for Agent Skills ([`templates/README-skill.md`](./templates/README-skill.md)) and Apps/CLIs/Libraries ([`templates/README.md`](./templates/README.md)).
- **Subtracts template bloat** — Cuts `(back to top)` spam, speculative roadmaps, and boilerplate Fork/PR sections while folding deep architecture and troubleshooting into `<details>` blocks.
- **Evidence-gated community blocks** — Adds `Languages` (≥ 2 significant languages), `Star History` (≥ 20 stars) and `Contributors` (≥ 2 humans) only when the repo data earns them; `Product Hunt` and `Support` badges only from user-supplied URLs, with the rules in [`references/community-blocks.md`](./references/community-blocks.md).

## Visual Format Guide

| Project Type | Best Hero Visual | Supporting Visuals |
| --- | --- | --- |
| **Interactive UI, canvas, or workflow** | Looping demo GIF (`800–840px`, `< 8 MB`) | 2-column captioned Showcase grid |
| **Multi-output generator or skill** | Animated showcase reel GIF or best output | 2-column Showcase comparing distinct outputs |
| **Refactoring or polishing tool** | Before → After animated wipe or comparison | Matched-viewport Before / After table |
| **CLI tool or terminal workflow** | Real terminal command → output GIF (`vhs` / `agg`) | Compact screenshot or before/after diff |
| **Desktop or web app** | Crisp hero screenshot or key interaction GIF | 2–4 captioned screenshots in a 2-column table |

## Install

This repository follows the open [Agent Skills](https://agentskills.io) format.

| Agent | Install Command |
| --- | --- |
| **Skills CLI** | `npx skills add gy5563/readme-craft` |
| **Claude Code** | `git clone https://github.com/gy5563/readme-craft.git $HOME/.claude/skills/readme-craft` |
| **Codex** | `git clone https://github.com/gy5563/readme-craft.git $HOME/.agents/skills/readme-craft` |
| **Generic / Local** | `git clone https://github.com/gy5563/readme-craft.git <your-skills-dir>/readme-craft` |

## Prompts to Try

```text
Use readme-craft to rewrite our README.md into a visual-first landing page and record a real demo GIF.
Polish this Agent Skill's README with readme-craft: remove the synthetic icon, add a 2-column Showcase, and fold internals into <details>.
Audit README.md with readme-craft against our latest commits, verify every command and asset path, and trim template bloat.
```

## Architecture

<details>
<summary><strong>Repository layout</strong></summary>

| Path | Role |
| --- | --- |
| [`SKILL.md`](./SKILL.md) | 5-step README audit, visual strategy, structure rules, pitfalls, and verification gates |
| [`templates/README-skill.md`](./templates/README-skill.md) | No-logo starter template for Agent Skills (Hero GIF/visual, Showcase or Before/After, multi-agent install, Prompts) |
| [`templates/README.md`](./templates/README.md) | General starter template for apps, CLIs, and developer libraries |
| [`templates/README-profile.md`](./templates/README-profile.md) | Fallback starter for personal profile READMEs (`<user>/<user>`), used only after the owner approves a design spec |
| [`references/visual-demos.md`](./references/visual-demos.md) | Format decision matrix, real capture tips, and 2-pass `ffmpeg` GIF recipes |
| [`references/community-blocks.md`](./references/community-blocks.md) | Auto vs opt-in detection gates, `gh api` commands, and badge / chart snippets for Languages, Contributors, Star History, Product Hunt and Support |
| [`scripts/check-community-blocks.sh`](./scripts/check-community-blocks.sh) | Structural checks for the community-block rules, templates and links |
| [`assets/`](./assets) | Live GitHub before/after captures (`before.png`, `after.png`), matched WebP comparison tiles, and `demo.gif` |

</details>

<details>
<summary><strong>Verification gates enforced by the skill</strong></summary>

- No synthetic logo on Agent Skills, CLIs, or libraries (apps use real tracked brand icons only)
- Hero leads with a real visual demo plus a clear `<sub>` caption explaining the prompt or command
- Multi-example grids use 2-column HTML tables (`valign="top"`) with matched aspect ratios and `<b>` titles
- Demo GIFs come from real runs, use 2-pass palettes, pause on the payoff frame, and stay under `8–10 MB`
- Every relative image, GIF, and doc link exists on disk with zero local machine paths or secret leaks
- All install commands, CLI flags, and license links match actual repository files
- Community blocks pass their gates: Languages only with ≥ 2 significant languages, Contributors only with ≥ 2 humans, Star History only at ≥ 20 stars, Product Hunt / Support only from user-supplied URLs

</details>

## Credits

If readme-craft shaped your README, you're welcome to add the credit line — both templates end with it, wrapped in a comment so it can be kept or removed:

```md
Crafted with [readme-craft](https://github.com/gy5563/readme-craft) 👻
```

It's optional: the MIT license lets you use, modify and share the skill freely, with or without the credit.

## License

Distributed under the MIT License. See [LICENSE](./LICENSE) for details.

Crafted with [readme-craft](https://github.com/gy5563/readme-craft) 👻
