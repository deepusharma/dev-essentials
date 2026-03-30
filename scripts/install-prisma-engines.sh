#!/bin/bash
# Usage: ./scripts/install-prisma-engines.sh /path/to/yourproject

set -e

VERSION="6.19.2"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_PATH="$1"
ZIP_PATH="$SCRIPT_DIR/../node/prisma/$VERSION/linux/prisma-engines-$VERSION-linux.zip"
DEST_PATH="$PROJECT_PATH/node_modules"
EXTRACT_DIR="/tmp/prisma-engines-extract"

if [ -z "$PROJECT_PATH" ]; then
    echo "Usage: ./scripts/install-prisma-engines.sh /path/to/yourproject"
    exit 1
fi

if [ ! -f "$ZIP_PATH" ]; then
    echo "Error: Zip not found: $ZIP_PATH"
    exit 1
fi

echo "Extracting..."
rm -rf "$EXTRACT_DIR" && mkdir -p "$EXTRACT_DIR"
unzip -q "$ZIP_PATH" -d "$EXTRACT_DIR"

[ -d "$EXTRACT_DIR/.prisma" ] && cp -r "$EXTRACT_DIR/.prisma" "$DEST_PATH/"
[ -d "$EXTRACT_DIR/@prisma/engines" ] && mkdir -p "$DEST_PATH/@prisma" && cp -r "$EXTRACT_DIR/@prisma/engines" "$DEST_PATH/@prisma/"

rm -rf "$EXTRACT_DIR"
echo "Done! Now run: cd $PROJECT_PATH && pnpm prisma generate"
