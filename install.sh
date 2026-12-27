#!/bin/sh
set -eu
umask 077
[ "$(uname -s)" = Linux ] || { echo "Use Linux"; exit 1; }
case "$(uname -m)" in
  x86_64) arch=x64; expected=d33923cf42329a613f2f340444ba7f69257e68c14f5bcd0ff55238d867064c0d ;;
  aarch64|arm64) arch=arm64; expected=a5d7a94d0186a7eb3d3567d7e0f31d1b426050f6691bd98102270e00b2ed92e6 ;;
  *) echo "Arquitetura indisponível"; exit 1 ;;
esac
base=${DRAGON_RECORDS_INSTALL:-"$HOME/.local/share/dragon-records"}
bin=${DRAGON_RECORDS_BIN:-"$HOME/.local/bin"}
dest="$base/1.0.0"
name="DragonRecords-Server-1.0.0-Linux-$arch.tar.gz"
mkdir -p "$base" "$bin"
if [ -e "$dest" ]; then echo "Já existe $dest"; exit 1; fi
if [ -e "$bin/dragon-records" ] && [ ! -L "$bin/dragon-records" ]; then echo "Comando já existente"; exit 1; fi
if [ -L "$bin/dragon-records" ]; then
  case "$(readlink "$bin/dragon-records")" in "$base"/*/dragon-records) ;; *) echo "Link já existente"; exit 1 ;; esac
fi
tmp=$(mktemp -d "$base/.install-XXXXXXXX")
curl -fLsS --retry 3 --proto '=https' --proto-redir '=https' "https://github.com/SirusInsano/Dragon-Records/releases/download/v1.0.0/$name" -o "$tmp/$name"
(cd "$tmp" && printf '%s  %s\n' "$expected" "$name" | sha256sum -c -)
mkdir "$tmp/app"
tar -xzf "$tmp/$name" -C "$tmp/app" --no-same-owner
"$tmp/app/dragon-records" help
mv -T "$tmp/app" "$dest"
ln -sfn "$dest/dragon-records" "$bin/dragon-records"
rm -f "$tmp/$name"
rmdir "$tmp"
echo "Instalado. Para criar uma equipe execute $bin/dragon-records init"
