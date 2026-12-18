#!/bin/sh
# Rebuild every trailer-derived asset on the page from one trailer export.
#
#   scripts/make-media.sh "/path/to/Like Father Trailer V2.mp4"
#
# Needs ffmpeg built with libx264, libvpx-vp9 and libwebp
# (the Homebrew build on a Mac has all three: brew install ffmpeg).
#
# The timecodes below are for "Like Father Trailer V2.mp4" (31.2 s, 3840x2160,
# 23.976 fps). If the cut changes, re-check them: every in/out point sits a
# couple of frames inside a shot so no frame from the next shot leaks in.
set -eu

SRC=${1:?usage: scripts/make-media.sh /path/to/trailer.mp4}
ROOT=$(cd "$(dirname "$0")/.." && pwd)
VID="$ROOT/assets/video"
STILLS="$ROOT/assets/img/stills"
mkdir -p "$VID" "$STILLS"

# ---- Hero loop: about 8.2 s, silent, four calm shots ---------------------------
# hallway payphone -> look-up -> Tracy in the cell -> Officer Baines.
# The bar face-off, the scuffle and the bar fight are left out on purpose:
# the loop plays behind the title and should not open on a fight.
LOOP_FILTER="[0:v]trim=9.47:10.80,setpts=PTS-STARTPTS[a];\
[0:v]trim=5.13:6.92,setpts=PTS-STARTPTS[b];\
[0:v]trim=0.00:2.33,setpts=PTS-STARTPTS[c];\
[0:v]trim=14.00:16.80,setpts=PTS-STARTPTS[d];\
[a][b][c][d]concat=n=4:v=1:a=0,scale=1280:-2:flags=lanczos,format=yuv420p[v]"

ffmpeg -v error -y -i "$SRC" -filter_complex "$LOOP_FILTER" -map "[v]" -an \
  -c:v libx264 -profile:v high -preset slow -crf 22 -movflags +faststart \
  "$VID/hero-loop.mp4"

ffmpeg -v error -y -i "$SRC" -filter_complex "$LOOP_FILTER" -map "[v]" -an \
  -c:v libvpx-vp9 -crf 33 -b:v 0 -row-mt 1 -deadline good -cpu-used 2 \
  "$VID/hero-loop.webm"

# ---- Stills ------------------------------------------------------------------
# name:seconds. hero-poster must stay the loop's first frame (9.47 s) so the
# poster and the first video frame match when the loop starts.
for pair in \
  hero-poster:9.47 \
  cell-turned:0.33 \
  tracy-cell:2.00 \
  tracy-cell-2:0.60 \
  payphone-hall:10.40 \
  payphone-worry:9.90 \
  payphone-brick:3.00 \
  bar:4.30 \
  look-up:5.60 \
  officer:15.20 \
  cell-talk:19.20
do
  name=${pair%%:*}; t=${pair##*:}
  for w in 2000 1000; do
    ffmpeg -v error -y -ss "$t" -i "$SRC" -frames:v 1 \
      -vf "scale=$w:-2:flags=lanczos" -q:v 3 "$STILLS/$name-$w.jpg"
    ffmpeg -v error -y -ss "$t" -i "$SRC" -frames:v 1 \
      -vf "scale=$w:-2:flags=lanczos" -c:v libwebp -quality 78 "$STILLS/$name-$w.webp"
  done
done

# Two stills come from the full short, not the trailer, exported the same way
# from LikeFather_FullPass_V4.mp4: cell-look at 98.43 s (1:38, The Short's
# main image) and hospital at 750.0 s (12:30, the last still in the strip):
#   ffmpeg -ss 750.0 -i LikeFather_FullPass_V4.mp4 -frames:v 1 -vf "scale=W:-2:flags=lanczos" ...
# Re-export it by hand if the cut changes; this script does not touch it.

ls -l "$VID" "$STILLS"
