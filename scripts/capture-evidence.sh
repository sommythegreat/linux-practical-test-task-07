#!/usr/bin/env bash
set -u
[[ "$(uname -s)" == Linux ]] || { echo 'Run on Linux VM.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$repo/evidence"
{ date -u; whoami; hostname; pwd; id; who; } > "$repo/evidence/identity.txt" 2>&1
{ df -h; free -h; uptime; } > "$repo/evidence/resources.txt" 2>&1
{ ip a; hostname; ss -tulnp; } > "$repo/evidence/network.txt" 2>&1
if [[ -d /tmp/practice_dir ]]; then
  { ls -la /tmp/practice_dir; find /tmp/practice_dir -maxdepth 2 -type f -print; grep -n 'Linux' /tmp/practice_dir/*.txt 2>/dev/null || true; } > "$repo/evidence/practice-files.txt"
fi
{ find "$HOME" -type f -name '*.sh' -print 2>/dev/null; } > "$repo/evidence/shell-files.txt"
if [[ -r /var/log/dmesg ]]; then tail -n 10 /var/log/dmesg > "$repo/evidence/dmesg-last10.txt"; else echo '/var/log/dmesg unavailable or not readable on this VM.' > "$repo/evidence/dmesg-last10.txt"; fi
echo 'Captured genuine read-only outputs. Review before publishing.'
