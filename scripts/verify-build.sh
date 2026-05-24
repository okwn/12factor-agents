#!/bin/bash
# Build verification script for 12factor-agents

set -e

echo "=== 12factor-agents Build Verification ==="

# Check for package.json
if [ ! -f "package.json" ]; then
    echo "Error: package.json not found"
    exit 1
fi

# Check for TypeScript config
if [ ! -f "tsconfig.json" ]; then
    echo "Error: tsconfig.json not found"
    exit 1
fi

# Verify npm is available
if ! command -v npm &> /dev/null; then
    echo "Error: npm not found"
    exit 1
fi

# Install dependencies if node_modules doesn't exist
if [ ! -d "node_modules" ]; then
    echo "Installing dependencies..."
    npm install --silent
fi

# Run build
echo "Running build..."
npm run build

# Verify dist directory was created
if [ ! -d "dist" ]; then
    echo "Error: Build failed - dist directory not created"
    exit 1
fi

echo "=== Build verification PASSED ==="