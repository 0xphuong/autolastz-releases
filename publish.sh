#!/usr/bin/env bash
# Publish AutoLastZ: publish.sh <version> <AutoLastZ-Setup-<version>.exe> [app CHANGELOG.md]
# 1) GitHub Release v<version> + installer  2) versions.json + CHANGELOG.md  3) commit, push.
set -euo pipefail
VER=${1:?version, e.g. 2.10.0}
EXE=${2:?path to AutoLastZ-Setup-<version>.exe}
APP_CHANGELOG=${3:-"$(dirname "$0")/../Last Z Survival Shooter/CHANGELOG.md"}
cd "$(dirname "$0")"
[[ -f "$EXE" ]] || { echo "file not found: $EXE" >&2; exit 1; }
[[ "$(basename "$EXE")" == "AutoLastZ-Setup-$VER.exe" ]] || { echo "file name must be AutoLastZ-Setup-$VER.exe" >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "gh is not logged in (gh auth login)" >&2; exit 1; }

SHA=$(shasum -a 256 "$EXE" | cut -d' ' -f1)
SIZE=$(stat -f%z "$EXE" 2>/dev/null || stat -c%s "$EXE")
DATE=$(date +%F)
REPO=0xphuong/autolastz-releases
URL="https://github.com/$REPO/releases/download/v$VER/AutoLastZ-Setup-$VER.exe"
ANCHOR="$(echo "$VER" | tr -d .)--$DATE"

# Extract this version's notes from the app changelog (from "## [VER]" up to the next "## [").
NOTES=$(awk -v v="## [$VER]" 'index($0,v)==1{p=1;next} p&&/^## \[/{exit} p' "$APP_CHANGELOG")
[[ -n "$NOTES" ]] || { echo "no [$VER] section in $APP_CHANGELOG" >&2; exit 1; }

echo "== Release v$VER ($SIZE bytes, sha256 $SHA)"
if gh release view "v$VER" -R "$REPO" >/dev/null 2>&1; then
  gh release upload "v$VER" "$EXE" -R "$REPO" --clobber
else
  gh release create "v$VER" "$EXE" -R "$REPO" --title "AutoLastZ $VER" --notes "$NOTES"
fi

echo "== versions.json"
python3 - "$VER" "$DATE" "$URL" "$SHA" "$SIZE" "$ANCHOR" <<'PY'
import json, sys
ver, date, url, sha, size, anchor = sys.argv[1:]
p = "versions.json"; d = json.load(open(p, encoding="utf-8"))
a = d["products"]["autolastz"]
a.update(latest=ver, released_at=date, download_url=url, sha256=sha, size=int(size),
         changelog_url=f"https://github.com/0xphuong/autolastz-releases/blob/main/CHANGELOG.md#{anchor}")
json.dump(d, open(p, "w", encoding="utf-8"), ensure_ascii=False, indent=2); open(p, "a").write("\n")
PY

echo "== CHANGELOG.md"
{
  printf '# Changelog — AutoLastZ\n\nMirror of the changelog of AutoLastZ (a bot for the PC client of *Last Z: Survival Shooter*). Installers for each\nversion are on [Releases](https://github.com/0xphuong/autolastz-releases/releases); the app reads [`versions.json`](versions.json) to update itself.\n\n'
  awk 'f{print} /^## \[/{if(!f){f=1;print}}' "$APP_CHANGELOG"
} > CHANGELOG.md

git add versions.json CHANGELOG.md
git commit -m "feat: AutoLastZ v$VER" >/dev/null
git push origin main
echo "== Done: $URL"
