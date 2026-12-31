#!/bin/sh
set -eu
umask 077
[ "$(uname -s)" = Linux ] || { echo "Use Linux"; exit 1; }
case "$(uname -m)" in
  x86_64) arch=x64; expected=85d6234a433eb7a756f7460df11eb04b02f8061d2e1fee47c627365f8ab2187b ;;
  aarch64|arm64) arch=arm64; expected=80c0867a7bf675ab6cb89a48963de75a20eb563e56387b299c1b6f9141a41079 ;;
  *) echo "Arquitetura indisponível"; exit 1 ;;
esac
base=${DRAGON_RECORDS_INSTALL:-"$HOME/.local/share/dragon-records"}
bin=${DRAGON_RECORDS_BIN:-"$HOME/.local/bin"}
dest="$base/1.2.1"
name="DragonRecords-Server-1.2.1-Linux-$arch.tar.gz"
mkdir -p "$base" "$bin"
if [ -e "$dest" ]; then echo "Já existe $dest"; exit 1; fi
if [ -e "$bin/dragon-records" ] && [ ! -L "$bin/dragon-records" ]; then echo "Comando já existente"; exit 1; fi
if [ -L "$bin/dragon-records" ]; then
  case "$(readlink "$bin/dragon-records")" in "$base"/*/dragon-records) ;; *) echo "Link já existente"; exit 1 ;; esac
fi
tmp=$(mktemp -d "$base/.install-XXXXXXXX")
curl -fLsS --retry 3 --proto '=https' --proto-redir '=https' "https://github.com/SirusInsano/Dragon-Records/releases/download/v1.2.1/$name" -o "$tmp/$name"
(cd "$tmp" && printf '%s  %s\n' "$expected" "$name" | sha256sum -c -)
mkdir "$tmp/app"
tar -xzf "$tmp/$name" -C "$tmp/app" --no-same-owner
"$tmp/app/dragon-records" help
mv -T "$tmp/app" "$dest"
ln -sfn "$dest/dragon-records" "$bin/dragon-records"
rm -f "$tmp/$name"
rmdir "$tmp"
echo "Instalado. Para criar uma equipe execute $bin/dragon-records init"
