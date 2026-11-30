#!/usr/bin/env bash
# Writes this version's section of CHANGELOG.md to RELEASE_NOTES.md. The packager sends that
# file as the release's changelog (.pkgmeta manual-changelog), so CurseForge, Wago,
# WoWInterface and the GitHub release show only what changed in this version.
#
# The version comes from "## Version:" in ZeldaLoot_Classic.toc, and every ZeldaLoot_Classic*.toc
# must carry the same one. Pass the tag (e.g. v2.5.0) to also check that the tag matches it.
# Fails if CHANGELOG.md has no "### Changes in <version>" section.
#
#   bash tools/release-notes.sh [tag]
set -euo pipefail

toc_version() {
  sed -nE 's/^## Version:[[:space:]]*([0-9][0-9.]*).*/\1/p' "$1" | head -n 1
}

toc=ZeldaLoot_Classic.toc
version=$(toc_version "$toc")
if [[ -z "$version" ]]; then
  echo "::error::No '## Version:' line in $toc"
  exit 1
fi

for other in ZeldaLoot_Classic*.toc; do
  other_version=$(toc_version "$other")
  if [[ "$other_version" != "$version" ]]; then
    echo "::error::$other has '## Version: ${other_version:-(none)}' but $toc has $version"
    exit 1
  fi
done

tag=${1:-}
if [[ -n "$tag" && "$tag" != "v$version" ]]; then
  echo "::error::Tag $tag doesn't match '## Version: $version' in $toc"
  exit 1
fi

# From the version's heading to the next heading of level 1-3 (or the end of the file).
if ! awk -v want="### Changes in $version" '
  { sub(/\r$/, "") }
  !found && $0 == want { found = 1; print; next }
  found && /^(#|##|###) / { exit }
  found { print }
  END { if (!found) exit 1 }
' CHANGELOG.md > RELEASE_NOTES.md; then
  echo "::error::CHANGELOG.md has no '### Changes in $version' section"
  exit 1
fi

echo "Release notes for $version:"
cat RELEASE_NOTES.md
