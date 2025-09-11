# npm Workspace PATH Example

This example demonstrates how npm workspaces handle PATH when running commands in sub-packages.

## Setup

```bash
npm install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
npm run test-path-content --workspaces
```

### Test root tool availability:
```bash
npm run test-cross-env --workspaces
```

### Check from specific package:
```bash
npm run test-cross-env --workspace=@workspace/app-a
```

## Expected Behavior

✅ npm workspaces automatically add the root `node_modules/.bin` to PATH when running scripts in workspace packages, allowing tools installed at the workspace root to be used by all packages.