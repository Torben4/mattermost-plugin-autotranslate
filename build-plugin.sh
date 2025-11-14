#!/bin/bash
set -e

echo "======================================"
echo "Mattermost Autotranslate Plugin Build"
echo "======================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check prerequisites
echo "Checking prerequisites..."

if ! command -v go &> /dev/null; then
    echo -e "${RED}✗ Go is not installed${NC}"
    echo "Please install Go 1.15 or higher from https://golang.org/dl/"
    exit 1
fi
echo -e "${GREEN}✓ Go found: $(go version)${NC}"

if ! command -v npm &> /dev/null; then
    echo -e "${RED}✗ npm is not installed${NC}"
    echo "Please install Node.js and npm from https://nodejs.org/"
    exit 1
fi
echo -e "${GREEN}✓ npm found: v$(npm --version)${NC}"

if ! command -v make &> /dev/null; then
    echo -e "${RED}✗ make is not installed${NC}"
    echo "Please install make"
    exit 1
fi
echo -e "${GREEN}✓ make found${NC}"

echo ""
echo "======================================"
echo "Building plugin..."
echo "======================================"
echo ""

# Clean previous builds
echo "Cleaning previous builds..."
make clean

# Build the plugin
echo ""
echo "Running make dist..."
echo ""
make dist

# Check if build was successful
if [ -f "dist/autotranslate-"*.tar.gz ]; then
    PLUGIN_FILE=$(ls dist/autotranslate-*.tar.gz)
    PLUGIN_SIZE=$(du -h "$PLUGIN_FILE" | cut -f1)

    echo ""
    echo "======================================"
    echo -e "${GREEN}✓ Build successful!${NC}"
    echo "======================================"
    echo ""
    echo "Plugin file: $PLUGIN_FILE"
    echo "Size: $PLUGIN_SIZE"
    echo ""
    echo "Next steps:"
    echo "1. Upload the plugin to your Mattermost server:"
    echo "   System Console → Plugins → Plugin Management → Upload"
    echo ""
    echo "2. Configure AWS credentials:"
    echo "   System Console → Plugins → Autotranslate"
    echo ""
    echo "3. Users can enable auto-translation with:"
    echo "   /autotranslate on"
    echo "   /autotranslate target <language>"
    echo ""
else
    echo ""
    echo "======================================"
    echo -e "${RED}✗ Build failed!${NC}"
    echo "======================================"
    echo ""
    echo "Please check the error messages above."
    exit 1
fi
