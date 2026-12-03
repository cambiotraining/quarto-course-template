#!/usr/bin/env bash
# Download the course data from Dropbox into course_files/.
# Usage: bash utils/download_course_files.sh   (can be run from any directory)

set -euo pipefail

URL="" # edit this with the public-shared Dropbox URL
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEST="$ROOT/course_files"
ZIP="$DEST/dropbox_data.zip"

# If URL is empty, exit with an error
if [ -z "$URL" ]; then
  echo "Error: URL is empty. Please edit this script and set the URL variable to the public-shared Dropbox URL for the course data." >&2
  exit 1
fi

# Exit if DEST does not exist
if [ ! -d "$DEST" ]; then
  echo "Error: $DEST does not exist. We expect this directory to be present in the repo - did you delete it? If you are running this script from a different directory, please run it from the root of the repo." >&2
  exit 1
fi

# Ask if user wants to keep the zip file after downloading
read -rp "Do you want to keep the downloaded zip file? (y/n): " KEEP_ZIP_RESPONSE
if [ "$KEEP_ZIP_RESPONSE" = "y" ]; then
  KEEP_ZIP=1
else
  KEEP_ZIP=0
fi

echo "Downloading course files to $DEST ..."
if command -v wget >/dev/null 2>&1; then
  wget --continue -O "$ZIP" "$URL"
else
  # macOS doesn't ship wget by default
  curl -L -C - -o "$ZIP" "$URL"
fi

echo "Unzipping ..."
unzip -o -q "$ZIP" -d "$DEST"

if [ "${KEEP_ZIP:-0}" != "1" ]; then
  rm "$ZIP"
fi

echo "Done. Contents of $DEST:"
ls "$DEST"