#!/usr/bin/env bash
# Reproduce the factory host on a headless Debian 13 arm64 box (BAND Desktop ships x86_64 only on Linux,
# so it runs under qemu-user binfmt emulation). Needs sudo. Idempotent.
set -euo pipefail
sudo dpkg --add-architecture amd64
sudo apt-get update -q
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -q qemu-user qemu-user-binfmt xvfb openbox xdotool xclip ffmpeg \
  libwebkit2gtk-4.1-0:amd64 libgtk-3-0t64:amd64 libayatana-appindicator3-1:amd64 libc6:amd64
mountpoint -q /proc/sys/fs/binfmt_misc || sudo mount -t binfmt_misc binfmt_misc /proc/sys/fs/binfmt_misc
[ -e /proc/sys/fs/binfmt_misc/qemu-x86_64 ] || sudo sh -c 'cat /usr/lib/binfmt.d/qemu-x86_64.conf > /proc/sys/fs/binfmt_misc/register'
cd /tmp
[ -x /usr/bin/band-desktop ] || {
  curl -fsSL -o band.deb https://downloads.band.ai/desktop/latest/linux/band-amd64.deb
  curl -fsSL -o jam.deb  https://downloads.band.ai/desktop/latest/linux/jam-amd64.deb
  sudo dpkg -i band.deb jam.deb
}
command -v opencode >/dev/null || sudo npm i -g opencode-ai
mkdir -p ~/.config/opencode
cp "$(dirname "$0")/../config/opencode.json" ~/.config/opencode/opencode.json
echo "ok: run scripts/start-factory-host.sh next"
