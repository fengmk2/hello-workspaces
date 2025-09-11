# hello-workspaces

[![Test Workspace PATH Handling](https://github.com/fengmk2/hello-workspaces/actions/workflows/test.yml/badge.svg)](https://github.com/fengmk2/hello-workspaces/actions/workflows/test.yml)

A demo repo to learn all workspaces by so many package managers, with a focus on PATH handling behavior across different workspace tools.

## Overview

This repository contains examples demonstrating how different workspace/monorepo tools handle the PATH environment variable when running commands in sub-projects. Specifically, it shows whether the root project's `node_modules/.bin` is added to PATH, which affects tool availability across the workspace.

## Examples Included

- **[pnpm-example/](./pnpm-example/)** - pnpm workspace configuration with PATH testing
- **[yarn-example/](./yarn-example/)** - Yarn workspace configuration with PATH testing  
- **[npm-example/](./npm-example/)** - npm workspace configuration with PATH testing
- **[bun-example/](./bun-example/)** - Bun workspace configuration with PATH testing
- **[nx-example/](./nx-example/)** - Nx workspace configuration with PATH testing
- **[turborepo-example/](./turborepo-example/)** - Turborepo configuration with PATH testing
- **[lerna-example/](./lerna-example/)** - Lerna workspace configuration with PATH testing
- **[utoo-example/](./utoo-example/)** - utoo workspace configuration with PATH testing

## PATH Handling Comparison

See [PATH-comparison.md](./PATH-comparison.md) for a detailed comparison of how each tool handles PATH when running commands in workspace packages.

## Quick Start

Each example directory contains:
- Root package.json with workspace configuration
- Sub-packages/apps with test scripts
- Scripts to demonstrate PATH behavior

To test any example:
```bash
cd <example-directory>
# Install dependencies with the appropriate package manager
npm install  # or yarn install, pnpm install, bun install
# Run test scripts to verify PATH behavior
npm run test-path-packages  # or equivalent command for each tool
```

### Test All Examples

Run the test script to validate PATH behavior across all available workspace managers:
```bash
./test-all-examples.sh
```

## Key Finding

**All major workspace tools consistently add the root `node_modules/.bin` to PATH when running package scripts**, providing a unified developer experience for tool sharing across workspace packages.
