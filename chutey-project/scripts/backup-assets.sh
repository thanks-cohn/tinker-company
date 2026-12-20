#!/usr/bin/env bash
# Tinker & Co. | Chutey binary archive acquisition (manual execution)
# Run from any directory after cloning thanks-cohn/tinker-company.
# Requires: bash, gh (GitHub CLI), sha256sum, git.
set -euo pipefail
ROOT="$(git rev-parse --show-toplevel)"
DEST="$ROOT/chutey-project"
cd "$DEST"
command -v gh >/dev/null || { echo "GitHub CLI (gh) required" >&2; exit 2; }
command -v sha256sum >/dev/null || { echo "sha256sum required" >&2; exit 2; }
tags=(
  "chute-v2.6.1-main-upgrades-2026-11-03-working"
  "chute-test-20261104-0529-CST"
  "chutey-worker-1142026"
  "chute-windows-v2.6.1-rc1"
  "chute-windows-v2.6.0-rc1"
)
for tag in "${tags[@]}"; do
  scope="archive"
  [[ "$tag" == "chute-v2.6.1-main-upgrades-2026-11-03-working" ]] && scope="stable"
  mkdir -p "$scope/$tag"
  echo "Downloading release: $tag"
  gh release download "$tag" --repo thanks-cohn/chute --dir "$scope/$tag" --clobber
done
echo "Verifying all 19 original uploaded assets against source GitHub digests..."
sha256sum -c SHA256SUMS.txt
echo "SUCCESS: all downloaded asset hashes match GitHub source digests."
echo "Next: inspect git status, stage only chutey-project/stable and chutey-project/archive, commit, push, then verify remote asset digests before editing RELEASE-REGISTRY.json."
echo "No source releases are deleted by this script."
