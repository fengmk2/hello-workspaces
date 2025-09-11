# Workspace PATH Handling Comparison

This document compares how different workspace managers handle PATH environment variable when running commands in sub-projects, specifically whether the root project's `node_modules/.bin` is added to PATH.

## Overview

When working with workspace/monorepo tools, one important consideration is how tools installed at the root level are made available to sub-projects. This affects whether dependencies installed at the workspace root can be used directly in scripts running within individual packages.

## PATH Handling by Tool

### 1. npm workspaces

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- When running scripts in workspace packages, npm automatically adds the root `node_modules/.bin` to PATH
- Tools installed at the workspace root are available to all packages
- Command: `npm run <script> --workspace=<package>`

**Example**:
```bash
cd npm-example
npm install
npm run test-path-packages
```

### 2. yarn workspaces

**PATH Behavior**: ❌ **Root node_modules/.bin is NOT accessible in sub-packages**

- Yarn workspaces (v4+) do not include the root `node_modules/.bin` in PATH when running scripts from within sub-packages
- Root-level tools are only accessible when running via `yarn workspace <package> run <script>` from the root
- Tools fail when running scripts directly from sub-package directories
- Command: `yarn workspace <package> run <script>` (works from root) vs `yarn run <script>` (fails from sub-package)

**Example**:
```bash
cd yarn-example
yarn install
yarn run test-path-packages
```

### 3. pnpm workspaces

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- pnpm adds the workspace root's `node_modules/.bin` to PATH when running package scripts
- Tools installed with `-w` flag are available to all workspace packages
- Command: `pnpm -r exec <command>` or `pnpm --filter <package> run <script>`

**Example**:
```bash
cd pnpm-example
pnpm install
pnpm run test-path-packages
```

### 4. bun workspaces

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- Bun workspaces include root `node_modules/.bin` in PATH for package scripts
- Dependencies installed at workspace root are accessible to all packages
- Command: `bun run --filter='*' <script>`

**Example**:
```bash
cd bun-example
bun install
bun run test-path-packages
```

### 5. Nx

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- Nx inherits npm's workspace behavior for PATH handling
- Root-level tools are available when running Nx targets
- Command: `nx run <project>:<target>` or `nx run-many --target=<target>`

**Example**:
```bash
cd nx-example
npm install
nx run-many --target=test-cross-env --all
```

### 6. Turborepo

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- Turborepo builds on top of the underlying package manager's workspace behavior
- Uses npm/yarn/pnpm workspaces underneath, inheriting their PATH behavior
- Command: `turbo run <task>`

**Example**:
```bash
cd turborepo-example
npm install
turbo run test-cross-env
```

### 7. Lerna

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- Lerna adds root `node_modules/.bin` to PATH when running package scripts
- Root dependencies are available to all packages
- Command: `lerna run <script>`

**Example**:
```bash
cd lerna-example
npm install
lerna run test-cross-env
```

### 8. utoo

**PATH Behavior**: ✅ **Root node_modules/.bin IS added to PATH**

- utoo adds the workspace root's `node_modules/.bin` to PATH when running package scripts
- Tools installed with `-w` flag are available to all workspace packages
- Command: `ut run <script>` `ut <script> --workspace path_or_name` `ut`

**Example**:
```bash
cd utoo-example
utoo install
utoo -r exec cross-env NODE_ENV=test echo "Testing from $npm_package_name"
```

## Summary

| Tool | Root node_modules/.bin in PATH | Notes |
|------|--------------------------------|-------|
| npm workspaces | ✅ Yes | Native workspace support |
| yarn workspaces | ❌ No (in sub-packages) | Only works when run from root directory |
| pnpm workspaces | ✅ Yes | Native workspace support |
| bun workspaces | ✅ Yes | Native workspace support |
| Nx | ✅ Yes | Inherits from npm workspaces |
| Turborepo | ✅ Yes | Inherits from underlying package manager |
| Lerna | ✅ Yes | Manages PATH explicitly |
| utoo | ✅ Yes | Native workspace support |

## Key Insights

1. **Mixed Behavior**: Most workspace tools add the root `node_modules/.bin` to PATH, but yarn workspaces (v4+) has limitations
2. **Developer Experience**: Different tools provide different developer experiences - yarn requires running commands from the root directory
3. **Dependency Sharing**: Root-level tools can be shared across all packages in most workspace managers, with yarn being the exception
4. **Best Practice**: When using yarn workspaces, run package scripts from the root directory using `yarn workspace <package> run <script>`

## utoo Workspace Support

The utoo command line tool follows the same pattern as other major workspace managers, ensuring consistent behavior for developers who use utoo in their monorepo projects.

## Testing PATH Behavior

Each example includes scripts to verify PATH behavior:

- `check-path`: Shows the current PATH
- `check-root-bin`: Verifies access to root node_modules/.bin
- `test-cross-env`: Tests execution of a root-installed tool
- `test-path-content`: Filters PATH to show node_modules/.bin entries

## Running the Examples

To test any example:

1. Navigate to the example directory
2. Install dependencies using the appropriate package manager
3. Run the test scripts to verify PATH behavior

```bash
# For npm example
cd npm-example
npm install
npm run test-path-packages

# For pnpm example
cd pnpm-example
pnpm install
pnpm -r exec npm run test-cross-env

# For yarn example (must run from root directory)
cd yarn-example
yarn install
yarn workspace @workspace/app-a run test-cross-env  # Works from root
cd packages/app-a
yarn run test-cross-env  # Fails - tools not in PATH
