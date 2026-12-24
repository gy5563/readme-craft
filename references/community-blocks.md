# Community & support blocks

Rules for the six optional trust blocks in a README: **Languages, Product Hunt, Contributors, Star History, Sponsors / Support**. Detect real data with the commands below; never invent numbers, launch URLs, sponsor links or contributor lists.

## Auto vs opt-in

**Auto blocks** — derived from repo facts, gated so they only appear when they flatter the repo:

| Block | Gate | Where |
| --- | --- | --- |
| Languages | Repo has real source code **and** ≥ 2 languages each at ≥ 10% share | `## Languages`, after Features / How It Works |
| Contributors | ≥ 2 human contributors (bots excluded), repo is public | `## Contributors`, near the bottom |
| Star History | `stargazers_count` ≥ 20 | `## Star History`, before Contributors |

**Opt-in blocks** — identity / external accounts / payment links. Only add when the user supplies the link or explicitly confirms. If `.github/FUNDING.yml` exists, read it, pre-fill, and ask once; never add silently.

| Block | Needs from user | Where |
| --- | --- | --- |
| Product Hunt | Launch post URL (`https://www.producthunt.com/posts/...`) | Badge in the hero badge row (no section) |
| Sponsors | GitHub Sponsors login or sponsor wall image | Inside `## Support` (or a separate `## Sponsors` only for a wall image) |
| Support me | Any support URL (Ko-fi, Buy Me a Coffee, PayPal, …) | `## Support` |

If the user did not answer the opt-in question: add the auto blocks, skip the opt-in blocks, and note which links are missing in the final summary.

## Detection commands

Run from anywhere with `gh` authenticated. Replace `owner/repo` with `git remote get-url origin` parsed owner/name.

```sh
# stars, visibility, archived
gh api repos/owner/repo --jq '{stars: .stargazers_count, visibility: .visibility, archived: .archived, fork: .fork}'

# linguist language shares, descending
gh api repos/owner/repo/languages \
  --jq 'to_entries | sort_by(-.value) | (map(.value) | add) as $t | .[] | "\(.key)\t\((.value / $t * 1000 | round) / 10)%"'

# human contributor count (paginated, bots excluded)
gh api --paginate --slurp "repos/owner/repo/contributors?per_page=100" \
  | jq '[.[][] | select(.type != "Bot") | select((.login // "") | test("\\[bot\\]$") | not)] | length'

# existing funding config (opt-in hint only)
test -f .github/FUNDING.yml && cat .github/FUNDING.yml || echo "no FUNDING.yml"
```

Expected outputs: a JSON object; TSV lines like `TypeScript	62.4%`; an integer; YAML or `no FUNDING.yml`.

## Snippets

### Languages

Only when the gate passes (≥ 2 languages at ≥ 10%). Drop rows under 10%; round to one decimal; sort descending. Keep it a plain Markdown table (no external images).

```md
## Languages

| Language | Share |
| --- | --- |
| TypeScript | 62.4% |
| CSS | 21.8% |
| JavaScript | 15.8% |
```

Single-language repos: no section — the primary language already appears in the hero badge or architecture stack.

### Contributors

Gate: ≥ 2 humans, public repo. The image auto-updates as contributors join.

```md
## Contributors

<a href="https://github.com/owner/repo/graphs/contributors">
  <img src="https://contrib.rocks/image?repo=owner/repo" alt="Contributors to owner/repo" />
</a>
```

### Star History

Gate: ≥ 20 stars. Never add for a new repo with a handful of stars (an empty rising line looks worse than none). Only force it if the user explicitly asks.

```md
## Star History

<a href="https://star-history.com/#owner/repo&Date">
  <img src="https://api.star-history.com/svg?repos=owner/repo&type=Date" alt="Star history chart for owner/repo" width="600" />
</a>
```

### Product Hunt

Opt-in; requires a real launch URL. Render as one `flat-square` badge appended to the hero badge row (keep the total badge count ≤ 5; drop a weaker badge if needed). Do not embed the Product Hunt widget script.

```md
[![Product Hunt](https://img.shields.io/badge/Product_Hunt-upvote_daily-DA552F?style=flat-square&logo=producthunt&logoColor=white)](https://www.producthunt.com/posts/your-post-slug)
```

### Support (Sponsors + Support me)

Opt-in. One `## Support` section near the bottom, after Contributors and before License. One calm sentence plus badges; one badge per provided link, neutral dark `#18181b` unless the brand color is meaningful (GitHub Sponsors pink `ea4aaa`, Ko-fi `FF5E5B`, Buy Me a Coffee `FFDD00` with dark text/logo).

```md
## Support

If this project saves you time, consider supporting its maintenance.

[![GitHub Sponsors](https://img.shields.io/badge/Sponsor-GitHub_Sponsors-ea4aaa?style=flat-square&logo=githubsponsors&logoColor=white)](https://github.com/sponsors/owner)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Buy_me_a_coffee-FF5E5B?style=flat-square&logo=kofi&logoColor=white)](https://ko-fi.com/handle)
[![Buy Me a Coffee](https://img.shields.io/badge/Buy_Me_A_Coffee-support-FFDD00?style=flat-square&logo=buymeacoffee&logoColor=black)](https://www.buymeacoffee.com/handle)
```

- Build ONLY the badges the user asked for / configured; never add a guessed Ko-fi or PayPal link.
- A separate `## Sponsors` section is allowed only when the user supplies a sponsor avatar wall image; otherwise keep everything under `## Support`.
- Do not duplicate this in the hero badge row or in a footer.

## Placement summary

Order inside the README (skip any block that does not pass its gate):

```text
Hero (badges may include Product Hunt) → Showcase → Features → Languages → Install / Prompts
→ Reference / Development → Star History → Contributors → Support → License
```
