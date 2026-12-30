#!/bin/bash
set -euo pipefail
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
curl --proto '=https' --proto-redir '=https' --retry 2 -fsSL 'https://github.com/toamdou/Xingyao14-OpenCore/releases/download/1.0/Xingyao14-EFI-1.0.zip' -o "$dir/package.zip"
echo 'f028e213221db69581fb84242fce71703466f440c7481d8c437daa416ed379a7  package.zip' | (cd "$dir" && shasum -a 256 -c -)
unzip -q "$dir/package.zip" -d "$dir"
bash "$dir/Xingyao14-EFI-1.0/Install.command" "$@"
