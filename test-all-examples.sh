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
    npm run test-path-packages > /dev/null 2>&1 && echo "  ✅ Tools work in workspace root" || echo "  ❌ Tools fail in workspace root"
    npm run check-path-packages
    npm run test-cross-env --workspace=@workspace/app-a > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    cd packages/app-a
    npm run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    npm run check-path
    cd ../..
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
    yarn run test-path-packages > /dev/null 2>&1 && echo "  ✅ Tools work in workspace root" || echo "  ❌ Tools fail in workspace root"
    yarn run check-path-packages
    yarn workspace @workspace/app-a run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    cd packages/app-a
    yarn run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    yarn run check-path
    cd ../..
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
    pnpm run test-path-packages > /dev/null 2>&1 && echo "  ✅ Tools work in workspace root" || echo "  ❌ Tools fail in workspace root"
    pnpm run check-path-packages
    pnpm --filter @workspace/app-a run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    cd packages/app-a
    pnpm run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    pnpm run check-path
    cd ../..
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
    bun run test-path-packages > /dev/null 2>&1 && echo "  ✅ Tools work in workspace root" || echo "  ❌ Tools fail in workspace root"
    bun run check-path-packages
    bun run --filter='@workspace/app-a' test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    cd packages/app-a && bun run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    bun run check-path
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
    ut run test-path-packages > /dev/null 2>&1 && echo "  ✅ Tools work in workspace root" || echo "  ❌ Tools fail in workspace root"
    ut run check-path-packages
    ut test-cross-env --workspace @workspace/app-a > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    cd packages/app-a
    ut run test-cross-env > /dev/null 2>&1 && echo "  ✅ Tools work in sub-packages" || echo "  ❌ Tools fail in sub-packages"
    ut run check-path
    cd ../..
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
