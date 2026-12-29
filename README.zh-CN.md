<h1 align="center">readme-craft</h1>

<p align="center">
  <b>把文字堆砌的 README 变成视觉优先、可快速浏览的 GitHub 落地页。</b><br>
  一个以真实 demo GIF、带说明的 Showcase 和改造前后对比为核心的 Agent Skill——去掉合成图标和模板冗余，把深层细节折叠进干净的展开区块。
</p>

<p align="center">
  <a href="./README.md">English</a> · <b>简体中文</b>
</p>

<p align="center">
  <a href="#安装"><img src="https://img.shields.io/badge/Agent_Skills-open_standard-18181b?style=flat-square" alt="Agent Skills open standard"></a>
  <a href="#架构"><img src="https://img.shields.io/badge/Templates-Skill_%C2%B7_App_%C2%B7_CLI-18181b?style=flat-square" alt="Templates for Skill, App, and CLI"></a>
  <a href="#改造前后"><img src="https://img.shields.io/badge/Visuals-GIFs_%26_Showcases-16a34a?style=flat-square" alt="Visuals: GIFs and Showcases"></a>
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-18181b?style=flat-square" alt="MIT license"></a>
</p>

<p align="center">
  <a href="#改造前后">改造前后</a> ·
  <a href="#快速开始">快速开始</a> ·
  <a href="#功能说明">功能说明</a> ·
  <a href="#安装">安装</a> ·
  <a href="#可以尝试的提示词">提示词</a> ·
  <a href="#架构">架构</a>
</p>

<p align="center">
  <img src="./assets/demo.gif" width="820" alt="Animated Before-to-After transformation of gy5563/web-triptych README rendered on GitHub" />
</p>

<p align="center">
  <sub><b>真实 GitHub 改造</b> — <a href="https://github.com/gy5563/web-triptych"><code>gy5563/web-triptych</code></a> 在应用 <code>readme-craft</code> 之前（<code>8c42988</code>）和之后（<code>5830bf1</code>）的对比。<br>没有合成 logo，hero 使用真实 demo GIF，带说明的 2×2 Showcase 网格，以及可折叠的架构 details。</sub>
</p>

---

## 改造前后

<table>
  <tr>
    <td width="50%" valign="top">
      <img src="./assets/before-fold.webp" width="400" alt="Before readme-craft: text-only hero with bullet walls and exposed ASCII tree" /><br>
      <b>Before · 首屏</b><br>
      <sub>大段文字列表和裸露的 ASCII 目录树占满第一屏，没有任何视觉证明。</sub>
    </td>
    <td width="50%" valign="top">
      <img src="./assets/after-fold.webp" width="400" alt="After readme-craft: centered hero, 4 cohesive badges, live demo GIF, and caption" /><br>
      <b>After · 视觉优先的 Hero</b><br>
      <sub>居中标题、4 个克制的徽章、单行锚点导航，以及带说明的真实 demo GIF——没有合成 logo。</sub>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <img src="./assets/before-body.webp" width="400" alt="Before readme-craft: repetitive text-only prerequisites, install blocks, and raw tables" /><br>
      <b>Before · 密集的正文区块</b><br>
      <sub>冗长的纯文字章节迫使访客先读一大段，才能看到项目实际产出什么。</sub>
    </td>
    <td width="50%" valign="top">
      <img src="./assets/after-showcase.webp" width="400" alt="After readme-craft: 2x2 captioned Showcase grid with matched aspect ratios" /><br>
      <b>After · 带说明的 2×2 Showcase</b><br>
      <sub>宽高比统一的画廊紧接着 hero 展示真实输出，内部细节折叠进 <code>&lt;details&gt;</code>。</sub>
    </td>
  </tr>
</table>

<p align="center">
  <sub>完整 GitHub 页面截图：<a href="./assets/before.png">Before（<code>8c42988</code>）</a> · <a href="./assets/after.png">After（<code>5830bf1</code>）</a></sub>
</p>

---

## 快速开始

适用于任何兼容 [Agent Skills](https://agentskills.io) 的 AI Agent。录制和压缩 demo GIF 时可选安装 **`ffmpeg`**（或 `vhs`）。

```sh
# Install via Agent Skills CLI
npx skills add gy5563/readme-craft
```

然后在任意仓库中对 Agent 说：

```text
"Use readme-craft to refactor README.md into a visual-first GitHub landing page with real demos."
```

## 功能说明

- **先展示再说明** — 在首屏使用真实 demo GIF、带标注的截图或改造前后对比，并配上说明具体 prompt 或命令的 `<sub>` 文案。
- **Skill、CLI 和库不加合成 logo** — 不编造图标，让标题和真实视觉 demo 主导首屏；只有已有真实品牌图标的 App 才保留 logo。
- **内置 GIF 和 Showcase 操作手册** — [`references/visual-demos.md`](./references/visual-demos.md) 提供两遍式 `ffmpeg` 调色板命令（`palettegen` + `paletteuse`）、尺寸目标（`800–840px`、`< 8–10 MB`）以及结尾停留建议。
- **专用模板** — 为 Agent Skills（[`templates/README-skill.md`](./templates/README-skill.md)）和 App/CLI/库（[`templates/README.md`](./templates/README.md)）分别提供起点模板。
- **删减模板冗余** — 去掉 `(back to top)` 刷屏、空泛路线图和 Fork/PR 样板内容，同时把深层架构和故障排查折叠进 `<details>` 区块。
- **数据门槛的社区区块** — 仅在仓库数据达标时添加 `Languages`（≥ 2 种主要语言）、`Star History`（≥ 20 stars）和 `Contributors`（≥ 2 位人类贡献者）；`Product Hunt` 和 `Support` 徽章只使用用户提供的链接，规则见 [`references/community-blocks.md`](./references/community-blocks.md)。

## 视觉格式指南

| 项目类型 | 最佳 Hero 视觉 | 辅助视觉 |
| --- | --- | --- |
| **交互式 UI、canvas 或工作流** | 循环 demo GIF（`800–840px`，`< 8 MB`） | 2 列带说明的 Showcase 网格 |
| **多输出生成器或 skill** | 动画 Showcase 合集 GIF 或最佳输出 | 对比不同输出的 2 列 Showcase |
| **重构或润色工具** | Before → After 动画擦除或对比 | 视口匹配的 Before / After 表格 |
| **CLI 工具或终端工作流** | 真实终端命令 → 输出 GIF（`vhs` / `agg`） | 紧凑截图或前后差异对比 |
| **桌面或 Web App** | 清晰的 hero 截图或关键交互 GIF | 2–4 张带说明的截图，放在 2 列表格中 |

## 安装

本仓库遵循开放的 [Agent Skills](https://agentskills.io) 格式。

| Agent | 安装命令 |
| --- | --- |
| **Skills CLI** | `npx skills add gy5563/readme-craft` |
| **Claude Code** | `git clone https://github.com/gy5563/readme-craft.git $HOME/.claude/skills/readme-craft` |
| **Codex** | `git clone https://github.com/gy5563/readme-craft.git $HOME/.agents/skills/readme-craft` |
| **通用 / 本地** | `git clone https://github.com/gy5563/readme-craft.git <your-skills-dir>/readme-craft` |

## 可以尝试的提示词

```text
用 readme-craft 把我们的 README.md 重写成视觉优先的落地页，并录一段真实 demo GIF。
用 readme-craft 优化这个 Agent Skill 的 README：去掉合成图标，增加 2 列 Showcase，并把内部细节折叠进 <details>。
用 readme-craft 对照最近提交审计 README.md，核对所有命令和资源路径，并删掉模板冗余。
```

## 架构

<details>
<summary><strong>仓库结构</strong></summary>

| 路径 | 作用 |
| --- | --- |
| [`SKILL.md`](./SKILL.md) | 5 步 README 审计、视觉策略、结构规则、常见陷阱和验证门槛 |
| [`templates/README-skill.md`](./templates/README-skill.md) | Agent Skills 的无 logo 起始模板（Hero GIF/视觉、Showcase 或 Before/After、多 Agent 安装、提示词） |
| [`templates/README.md`](./templates/README.md) | App、CLI 和开发库的通用起始模板 |
| [`templates/README-profile.md`](./templates/README-profile.md) | 个人 profile README（`<user>/<user>`）的备用起始模板，仅在 owner 批准设计方案后使用 |
| [`references/visual-demos.md`](./references/visual-demos.md) | 格式决策矩阵、真实截图技巧和两遍式 `ffmpeg` GIF 配方 |
| [`references/community-blocks.md`](./references/community-blocks.md) | 自动 vs opt-in 检测门槛、`gh api` 命令，以及 Languages、Contributors、Star History、Product Hunt 和 Support 的徽章/图表片段 |
| [`scripts/check-community-blocks.sh`](./scripts/check-community-blocks.sh) | 社区区块规则、模板和链接的结构检查 |
| [`assets/`](./assets) | 真实 GitHub 改造前后截图（`before.png`、`after.png`）、匹配的 WebP 对比图块和 `demo.gif` |

</details>

<details>
<summary><strong>Skill 强制执行的验证门槛</strong></summary>

- Agent Skills、CLI 和库不使用合成 logo（App 只使用真实 tracked 品牌图标）
- Hero 以真实视觉 demo 开头，并配有说明 prompt 或命令的清晰 `<sub>` 文案
- 多示例网格使用 2 列 HTML 表格（`valign="top"`），宽高比匹配，并带 `<b>` 标题
- Demo GIF 来自真实运行，使用两遍式调色板，最后一帧停留，体积保持在 `8–10 MB` 以下
- 所有相对图片、GIF 和文档链接都存在于磁盘上，不包含本地机器路径或密钥泄漏
- 所有安装命令、CLI 参数和许可证链接与仓库实际文件匹配
- 社区区块满足门槛：Languages 仅在 ≥ 2 种主要语言时添加，Contributors 仅在 ≥ 2 位人类贡献者时添加，Star History 仅在 ≥ 20 stars 时添加，Product Hunt / Support 仅使用用户提供的 URL

</details>

## 致谢

如果 readme-craft 帮到了你的 README，欢迎加上这行署名——两个模板都以注释形式包含它，可以保留或删除：

```md
Crafted with [readme-craft](https://github.com/gy5563/readme-craft) 👻
```

这是可选的：MIT 许可证允许你自由使用、修改和分享这个 skill，保留或不保留署名都可以。

## 许可证

本项目基于 MIT License 发布，详情见 [LICENSE](./LICENSE)。

Crafted with [readme-craft](https://github.com/gy5563/readme-craft) 👻
