#!/usr/bin/env bash
# Structural checks for readme-craft community blocks (v0.4.0)
set -u
cd "$(dirname "$0")/.." || exit 1

fail=0
check() { # check <label> <command...>
  local label="$1"; shift
  if "$@" >/dev/null 2>&1; then echo "PASS  $label"; else echo "FAIL  $label"; fail=1; fi
}

check "SKILL version is 0.4.0"            grep -q '^version: 0\.4\.0$' SKILL.md
check "community blocks reference exists" test -f references/community-blocks.md
check "SKILL links community-blocks"      grep -q 'references/community-blocks\.md' SKILL.md
check "SKILL defines auto vs opt-in"      grep -q 'Auto blocks' SKILL.md
check "SKILL has opt-in list"             grep -q 'Opt-in blocks' SKILL.md
check "SKILL has Languages rule"          grep -q '## Languages' references/community-blocks.md
check "SKILL has Contributors rule"       grep -q '## Contributors' references/community-blocks.md
check "SKILL has Star History rule"       grep -q '## Star History' references/community-blocks.md
check "SKILL has Support rule"            grep -q '## Support' references/community-blocks.md
check "SKILL has Product Hunt rule"       grep -q 'Product Hunt' references/community-blocks.md
check "README template has contributors"  grep -q 'contrib\.rocks/image?repo=owner/repo' templates/README.md
check "README template has star history"  grep -q 'api\.star-history\.com/svg?repos=owner/repo' templates/README.md
check "README template has support slot"  grep -q 'Optional: Support' templates/README.md
check "skill template has contributors"   grep -q 'contrib\.rocks/image?repo=owner/repo' templates/README-skill.md
check "profile template has support slot" grep -q 'Optional: Support' templates/README-profile.md
check "repo README mentions blocks"       grep -q 'community-blocks\.md' README.md
check "no leftover TODO"                  bash -c '! grep -rn "TODO" SKILL.md templates references'

if [ "$fail" -ne 0 ]; then echo "CHECKS FAILED"; exit 1; fi
echo "ALL CHECKS PASSED"
