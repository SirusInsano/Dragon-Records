#!/bin/sh
set -eu
umask 077
case "$(uname -s)" in
  Linux) os=Linux ;;
  Darwin) os=macOS ;;
  *) echo "Use Linux ou macOS."; exit 1 ;;
esac
case "$(uname -m)" in
  x86_64) arch=x64 ;;
  aarch64|arm64) arch=arm64 ;;
  *) echo "Arquitetura indisponível."; exit 1 ;;
esac
case "$os-$arch" in
  Linux-x64) expected=3213221d089ef4c44c696d3cc03dbb84be387252f72618f325038963a7c210e2 ;;
  Linux-arm64) expected=52eddb31b445342e236e6fed78d1f9c7950bbdcf9aa18b4eaa641fec82aa8ad6 ;;
  macOS-arm64) expected=798a0292d5f94036d4cb3d728a017a24d722de6997106120f1720629574bc3a5 ;;
  macOS-x64) expected=742d9d891c3f4be54ea1629a3b601c3c10cf0f62b0ed8a62feba7c38b777f5c2 ;;
esac
base=${DRAGON_RECORDS_INSTALL:-"$HOME/.local/share/dragon-records"}
bin=${DRAGON_RECORDS_BIN:-"$HOME/.local/bin"}
dest="$base/1.2.2"
name="DragonRecords-Server-1.2.2-$os-$arch.tar.gz"
mkdir -p "$base" "$bin"
if [ -e "$dest" ] || [ -L "$dest" ]; then echo "Já existe $dest"; exit 1; fi
if [ -e "$bin/dragon-records" ] && [ ! -L "$bin/dragon-records" ]; then echo "Comando já existente"; exit 1; fi
if [ -L "$bin/dragon-records" ]; then
  case "$(readlink "$bin/dragon-records")" in "$base"/*/dragon-records) ;; *) echo "Link já existente"; exit 1 ;; esac
fi
tmp=$(mktemp -d "$base/.install-XXXXXXXX")
curl -fLsS --retry 3 --proto '=https' --proto-redir '=https' "https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.2/$name" -o "$tmp/$name"
(
  cd "$tmp"
  if [ "$os" = macOS ]; then
    printf '%s  %s\n' "$expected" "$name" | shasum -a 256 -c -
  else
    printf '%s  %s\n' "$expected" "$name" | sha256sum -c -
  fi
)
mkdir "$tmp/app"
tar -xzf "$tmp/$name" -C "$tmp/app"
"$tmp/app/dragon-records" help
mv "$tmp/app" "$dest"
ln -sfn "$dest/dragon-records" "$bin/dragon-records"
rm -f "$tmp/$name"
rmdir "$tmp"
echo "Instalado. Para criar uma equipe execute $bin/dragon-records init"
