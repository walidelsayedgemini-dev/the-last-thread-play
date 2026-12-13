#!/usr/bin/env bash
# Rebuild only this Pages project, from an exact revision of the editable source repository.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
sha=$(tr -d '\r\n' < "$root/SOURCE_COMMIT")
[[ $sha =~ ^[0-9a-f]{40}$ ]] || { echo 'SOURCE_COMMIT must be a full Git commit SHA.' >&2; exit 1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
if [[ -n ${1:-} ]]; then
  git -C "$1" archive "$sha" | tar x -C "$tmp"
else
  git -C "$tmp" init -q
  git -C "$tmp" fetch -q --depth 1 https://github.com/walidelsayedgemini-dev/the-last-thread.git "$sha"
  git -C "$tmp" checkout -q --detach FETCH_HEAD
fi
cd "$tmp"
git apply "$root/tools/pages-isolation.patch"
pnpm install --frozen-lockfile
pnpm build
python3 - <<'PY'
from pathlib import Path
p=Path('dist/index.html'); url='https://walidelsayedgemini-dev.github.io/the-last-thread-play/'
s=p.read_text().replace('content="./og-image.jpg"', f'content="{url}og-image.jpg"').replace('</head>',f'  <link rel="canonical" href="{url}" />\n    <meta property="og:url" content="{url}" />\n  </head>'); p.write_text(s)
PY
touch dist/.nojekyll
# Keep the old release in place until compilation succeeds. Only the repository's docs folder is generated.
rm -rf "$root/docs"; cp -R dist "$root/docs"
printf 'Built source %s for GitHub Pages.\n' "$sha"
