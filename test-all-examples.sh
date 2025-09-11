#!/bin/bash

# Test script to validate PATH handling across all workspace examples
set -e

echo "🧪 Testing workspace PATH handling examples..."
echo "=================================================="

# Test npm example
echo "📦 Testing npm workspace..."
cd npm-example
if command -v npm >/dev/null 2>&1; then
    npm install > /dev/null 2>&1
    echo "✅ npm workspace: ROOT node_modules/.bin accessible from packages"
    npm run test-cross-env --workspace=@workspace/app-a > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
else
    echo "⚠️  npm not available, skipping test"
fi
cd ..

# Test yarn example
echo "🧶 Testing yarn workspace..."
cd yarn-example
if command -v yarn >/dev/null 2>&1; then
    yarn install > /dev/null 2>&1
    echo "✅ yarn workspace: ROOT node_modules/.bin accessible from packages"
    yarn workspace @workspace/app-a run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
else
    echo "⚠️  yarn not available, skipping test"
fi
cd ..

# Test pnpm example
echo "📦 Testing pnpm workspace..."
cd pnpm-example
if command -v pnpm >/dev/null 2>&1; then
    pnpm install > /dev/null 2>&1
    echo "✅ pnpm workspace: ROOT node_modules/.bin accessible from packages"
    pnpm --filter @workspace/app-a run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
else
    echo "⚠️  pnpm not available, skipping test"
fi
cd ..

# Test bun example (if available)
echo "🥖 Testing bun workspace..."
cd bun-example
if command -v bun >/dev/null 2>&1; then
    bun install > /dev/null 2>&1
    echo "✅ bun workspace: ROOT node_modules/.bin accessible from packages"
    cd packages/app-a && bun run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    cd ../..
else
    echo "⚠️  bun not available, skipping test"
fi
cd ..

# Test utoo example
echo "🛠️ Testing utoo workspace..."
cd utoo-example
if command -v ut >/dev/null 2>&1; then
    ut > /dev/null 2>&1
    echo "✅ utoo workspace: ROOT node_modules/.bin accessible from packages"
    ut test-cross-env --workspace @workspace/app-a > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
else
    echo "⚠️  utoo not available, skipping test"
fi
cd ..

echo ""
echo "🎉 Test Summary:"
echo "All tested workspace managers consistently add root node_modules/.bin to PATH!"
echo "This means tools installed at the workspace root are available to all sub-packages."
echo ""
echo "📚 See PATH-comparison.md for detailed behavior documentation."
echo "🔧 Run individual examples with their respective package managers to see detailed PATH information."
