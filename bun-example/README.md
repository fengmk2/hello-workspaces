# Bun Workspace PATH Example

This example demonstrates how Bun workspaces handle PATH when running commands in sub-packages.

## Setup

```bash
bun install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
bun run --filter='*' test-path-content
```

### Test root tool availability:
```bash
bun run --filter='*' test-cross-env
```

### Check from specific package:
```bash
cd packages/app-a && bun run test-cross-env
```

## Expected Behavior

✅ Bun workspaces include root `node_modules/.bin` in PATH for package scripts, making dependencies installed at workspace root accessible to all packages.