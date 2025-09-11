# Lerna Workspace PATH Example

This example demonstrates how Lerna handles PATH when running commands in sub-packages.

## Setup

```bash
npm install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
lerna run test-path-content
```

### Test root tool availability:
```bash
lerna run test-cross-env
```

### Check from specific package:
```bash
lerna run test-cross-env --scope=@workspace/app-a
```

## Expected Behavior

✅ Lerna adds root `node_modules/.bin` to PATH when running package scripts, making root dependencies available to all packages in the workspace.