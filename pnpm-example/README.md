# pnpm Workspace PATH Example

This example demonstrates how pnpm workspaces handle PATH when running commands in sub-packages.

## Setup

```bash
pnpm install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
pnpm -r exec npm run test-path-content
```

### Test root tool availability:
```bash
pnpm -r exec npm run test-cross-env
```

### Check from specific package:
```bash
pnpm --filter @workspace/app-a run test-cross-env
```

## Expected Behavior

✅ pnpm adds the workspace root's `node_modules/.bin` to PATH when running package scripts, making root-installed tools available to all workspace packages.