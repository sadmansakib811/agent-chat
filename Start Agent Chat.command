#!/bin/bash
# Double-click this file on a Mac to start Agent Chat and open it in your browser.
cd "$(dirname "$0")" || exit 1

# A double-clicked file does not always know where Node.js is installed, so look in the usual places.
for dir in /opt/homebrew/bin /usr/local/bin "$HOME/.volta/bin" "$HOME"/.nvm/versions/node/*/bin; do
  [ -x "$dir/node" ] && PATH="$PATH:$dir"
done

if ! command -v node >/dev/null 2>&1; then
  echo
  echo "  Agent Chat needs Node.js, a free program, and it is not installed yet."
  echo
  echo "  1. A web page opens now. Install the version marked LTS."
  echo "  2. Then double-click \"Start Agent Chat\" again."
  echo
  open "https://nodejs.org/en/download"
  read -n 1 -s -r -p "  Press any key to close this window."
  exit 1
fi

if [ "$(node -p 'Number(process.versions.node.split(".")[0]) >= 18')" != "true" ]; then
  echo
  echo "  Your Node.js is too old for Agent Chat (found $(node -v), needed: 18 or newer)."
  echo "  Install the version marked LTS from the page that opens now, then start again."
  echo
  open "https://nodejs.org/en/download"
  read -n 1 -s -r -p "  Press any key to close this window."
  exit 1
fi

clear
node server.js --open
echo
read -n 1 -s -r -p "Agent Chat has stopped. Press any key to close this window."
