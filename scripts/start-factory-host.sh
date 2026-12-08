#!/usr/bin/env bash
# Start Xvfb + window manager + BAND daemon + BAND Desktop. NO_PROXY matters: OpenCode's ACP server
# talks to itself over 127.0.0.1 and fails with "service: directory" if that goes through an HTTP proxy.
set -euo pipefail
export DISPLAY=:99 NO_PROXY=127.0.0.1,localhost no_proxy=127.0.0.1,localhost
export WEBKIT_DISABLE_COMPOSITING_MODE=1 WEBKIT_DISABLE_DMABUF_RENDERER=1
pgrep -x Xvfb >/dev/null || (setsid Xvfb :99 -screen 0 1440x900x24 >/tmp/xvfb.log 2>&1 &)
sleep 1; pgrep -x openbox >/dev/null || (setsid openbox >/dev/null 2>&1 &)
band daemon status >/dev/null 2>&1 || (setsid nohup jamd >/tmp/jamd.log 2>&1 &)
sleep 20
(setsid nohup band-desktop >/tmp/band-desktop.log 2>&1 &)
echo "BAND Desktop starting on DISPLAY=:99 (first paint ~60 s under emulation)"
