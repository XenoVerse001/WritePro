#!/bin/bash

# WritePro Project Zipper
# Creates a clean production-ready zip file

echo "📦 Creating WritePro deployment package..."

# Get project root
PROJECT_ROOT=$(dirname "$(dirname "$(realpath "$0")")")
cd "$PROJECT_ROOT" || exit 1

# Create zip filename with timestamp
TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
ZIP_NAME="writepro-${TIMESTAMP}.zip"

# Exclude patterns
EXCLUDES=(
  ".next"
  "node_modules"
  ".git"
  ".vercel"
  "*.zip"
  ".env*"
  "scripts"
)

# Build the exclude string
EXCLUDE_ARGS=""
for pattern in "${EXCLUDES[@]}"; do
  EXCLUDE_ARGS="$EXCLUDE_ARGS --exclude=$pattern"
done

# Create the zip
zip -r "$ZIP_NAME" . $EXCLUDE_ARGS -x "*.zip" -x "node_modules/*" -x ".next/*"

echo "✅ Created: $ZIP_NAME"
echo "📁 Location: $PROJECT_ROOT/$ZIP_NAME"
echo ""
echo "Ready for deployment!"
