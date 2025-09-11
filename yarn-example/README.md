# Yarn Workspace PATH Example

This example demonstrates how Yarn workspaces handle PATH when running commands in sub-packages.

## Setup

```bash
yarn install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
yarn workspaces run test-path-content
```

### Test root tool availability:
```bash
yarn workspaces run test-cross-env
```

### Check from specific package:
```bash
yarn workspace @workspace/app-a run test-cross-env
```

## Expected Behavior

✅ Yarn workspaces include the root `node_modules/.bin` in PATH when executing package scripts, making root-level tools accessible from all workspace packages.