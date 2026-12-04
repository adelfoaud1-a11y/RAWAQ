#!/usr/bin/env bash
# Rawaq cinematic video maker (sanad toolchain)
# Turns one catalog image into a 1080p cinematic MP4 (slow zoom + fades).
# Usage: ./make_video.sh INPUT.png OUTPUT.mp4 [SECONDS] [ZOOM]
# Needs: ffmpeg 8. Free, runs anywhere, no account required.
set -euo pipefail
IN="$1"; OUT="$2"; SECS="${3:-6}"; ZOOM="${4:-0.14}"
FPS=30; FRAMES=$((SECS * FPS))
FADE_OUT_START=$(python3 -c "print(round($SECS-0.7,2))")
ffmpeg -y -loop 1 -framerate $FPS -i "$IN" \
  -vf "scale=-2:2160,zoompan=z='1+${ZOOM}*on/${FRAMES}':x='(iw-iw/zoom)/2':y='(ih-ih/zoom)*0.42':d=1:s=1920x1080:fps=${FPS},fade=t=in:st=0:d=0.7,fade=t=out:st=${FADE_OUT_START}:d=0.7,format=yuv420p" \
  -frames:v $FRAMES -c:v libx264 -crf 20 -preset medium "$OUT"
echo "done: $OUT (${SECS}s, 1920x1080, ${FPS}fps)"
