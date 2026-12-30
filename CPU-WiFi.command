#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
pkg='Xingyao14-CPU-R48-Offline-1.0.zip'
[[ -f "$pkg" ]] || { echo "请将 $pkg 放在脚本旁，或直接双击解压后的 Install.command。"; exit 1; }
echo '7805e0ecaaf96d7407c82f1c0549f24f7b95e4750c65fbc58bb525d2697feda3  Xingyao14-CPU-R48-Offline-1.0.zip' | /usr/bin/shasum -a 256 -c -
dir=$(/usr/bin/mktemp -d)
trap 'rm -rf "$dir"' EXIT
/usr/bin/unzip -q "$pkg" -d "$dir"
/bin/bash "$dir/Xingyao14-CPU-R48-Offline-1.0/Install.command" "$@"
