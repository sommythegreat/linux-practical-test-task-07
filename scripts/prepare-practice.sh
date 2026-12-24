#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -s)" == Linux && "$(id -u)" -ne 0 ]] || { echo 'Use a regular account on a Linux lab VM.' >&2; exit 1; }
[[ ! -e /tmp/practice_dir ]] || { echo '/tmp/practice_dir exists. Inspect it before retrying.' >&2; exit 1; }
mkdir /tmp/practice_dir
# Work in the exercise directory to avoid modifying unrelated home files.
cd /tmp/practice_dir
touch demo.txt
printf 'Linux is powerful
' > demo.txt
printf 'echo "Hello Linux"
' > script.sh
chmod u+x,go-x script.sh
printf 'Created /tmp/practice_dir/demo.txt and script.sh. Edit demo.txt in nano or vim yourself.
'
