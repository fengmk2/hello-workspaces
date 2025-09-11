# Turborepo Workspace PATH Example

This example demonstrates how Turborepo handles PATH when running commands in sub-projects.

## Setup

```bash
npm install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
turbo run test-path-content
```

### Test root tool availability:
```bash
turbo run test-cross-env
```

### Check from specific app:
```bash
turbo run test-cross-env --filter=@workspace/app-a
```

## Expected Behavior

✅ Turborepo builds on top of the underlying package manager's workspace behavior (npm in this case), inheriting PATH handling that includes root `node_modules/.bin`.