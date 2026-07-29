#!/usr/bin/env bash
# One-click launcher for LearnerGear notes.
# Starts a local Python server (if not already running) and opens the browser.

cd "$(dirname "$0")" || exit 1
PORT="${PORT:-8000}"
URL="http://localhost:$PORT"

# Is a server already up on this port?
if ! curl -s -o /dev/null "$URL"; then
  echo "Starting notes server on $URL ..."
  # python3 preferred, fall back to python
  if command -v python3 >/dev/null 2>&1; then
    python3 -m http.server "$PORT" >/dev/null 2>&1 &
  else
    python -m http.server "$PORT" >/dev/null 2>&1 &
  fi
  # wait until it responds (max ~5s)
  for _ in $(seq 1 25); do
    curl -s -o /dev/null "$URL" && break
    sleep 0.2
  done
else
  echo "Server already running on $URL"
fi

echo "Opening $URL"
xdg-open "$URL" >/dev/null 2>&1 || echo "Open $URL in your browser."
