#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
pkg='Xingyao14-EFI-R48-Offline-1.0.zip'
[[ -f "$pkg" ]] || { echo "请将 $pkg 放在脚本旁，或直接双击解压后的 Install.command。"; exit 1; }
echo 'f98432f63bbbd24efd15f4df7f293f9867626580843c6e3e04dedd9475f04230  Xingyao14-EFI-R48-Offline-1.0.zip' | /usr/bin/shasum -a 256 -c -
dir=$(/usr/bin/mktemp -d)
trap 'rm -rf "$dir"' EXIT
/usr/bin/unzip -q "$pkg" -d "$dir"
/bin/bash "$dir/Xingyao14-EFI-R48-Offline-1.0/Install.command" "$@"
