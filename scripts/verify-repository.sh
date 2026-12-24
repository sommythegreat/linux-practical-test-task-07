#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for f in README.md .github/workflows/validate.yml docs/ACTIVITY-GUIDE.md docs/ANSWERS.md docs/COMMANDS-USED.md docs/CHECKLIST.md evidence/README.md screenshots/README.md reference/'LINUX-PRACTICE-TEST-02-TASK 7.pdf' scripts/prepare-practice.sh scripts/capture-evidence.sh; do
 [[ -f "$root/$f" ]] || { echo "Missing: $f" >&2; exit 1; }
done
for dir in 01-navigation 02-editing 03-permissions 04-file-operations 05-users 06-processes 07-disk-search 08-archiving 09-networking 10-monitoring; do
 [[ -f "$root/screenshots/$dir/.gitkeep" ]] || { echo "Missing screenshots/$dir" >&2; exit 1; }
done
bash -n "$root/scripts/prepare-practice.sh" "$root/scripts/capture-evidence.sh"
echo 'Static repository check passed.'
