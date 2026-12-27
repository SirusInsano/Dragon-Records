#!/bin/sh
set -eu
umask 077
[ "$(uname -s)" = Linux ] || { echo "Use Linux"; exit 1; }
case "$(uname -m)" in
  x86_64) arch=x64; expected=302b561d8ff624acc54f1610b82627c331b07043e5600831b756be0313deca35 ;;
  aarch64|arm64) arch=arm64; expected=e4314f603113ac8042fdfe69d989391d94bda86d7c212eb54e327d38c502511a ;;
  *) echo "Arquitetura indisponível"; exit 1 ;;
esac
base=${DRAGON_RECORDS_INSTALL:-"$HOME/.local/share/dragon-records"}
bin=${DRAGON_RECORDS_BIN:-"$HOME/.local/bin"}
dest="$base/1.1.0"
name="DragonRecords-Server-1.1.0-Linux-$arch.tar.gz"
mkdir -p "$base" "$bin"
if [ -e "$dest" ]; then echo "Já existe $dest"; exit 1; fi
if [ -e "$bin/dragon-records" ] && [ ! -L "$bin/dragon-records" ]; then echo "Comando já existente"; exit 1; fi
if [ -L "$bin/dragon-records" ]; then
  case "$(readlink "$bin/dragon-records")" in "$base"/*/dragon-records) ;; *) echo "Link já existente"; exit 1 ;; esac
fi
tmp=$(mktemp -d "$base/.install-XXXXXXXX")
curl -fLsS --retry 3 --proto '=https' --proto-redir '=https' "https://github.com/SirusInsano/Dragon-Records/releases/download/v1.1.0/$name" -o "$tmp/$name"
(cd "$tmp" && printf '%s  %s\n' "$expected" "$name" | sha256sum -c -)
mkdir "$tmp/app"
tar -xzf "$tmp/$name" -C "$tmp/app" --no-same-owner
"$tmp/app/dragon-records" help
mv -T "$tmp/app" "$dest"
ln -sfn "$dest/dragon-records" "$bin/dragon-records"
rm -f "$tmp/$name"
rmdir "$tmp"
echo "Instalado. Para criar uma equipe execute $bin/dragon-records init"
