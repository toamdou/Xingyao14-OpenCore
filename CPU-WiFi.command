#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
curl --proto '=https' --proto-redir '=https' --retry 2 -fsSL 'https://github.com/toamdou/Xingyao14-OpenCore/releases/download/1.0/Xingyao14-CPU-1.0.zip' -o "$dir/package.zip"
echo 'e3bc92f4c8c9f4d71c7526184c6d4c502f9318380369f3f02142069b9ed26447  package.zip' | (cd "$dir" && shasum -a 256 -c -)
unzip -q "$dir/package.zip" -d "$dir"
bash "$dir/Xingyao14-CPU-1.0/Install.command" "$@"
