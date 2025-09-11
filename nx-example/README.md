# Nx Workspace PATH Example

This example demonstrates how Nx workspaces handle PATH when running commands in sub-projects.

## Setup

```bash
npm install
```

## Testing PATH Behavior

### Check if root node_modules/.bin is in PATH:
```bash
nx run-many --target=test-path-content --all
```

### Test root tool availability:
```bash
nx run-many --target=test-cross-env --all
```

### Check from specific project:
```bash
nx run app-a:test-cross-env
```

## Expected Behavior

✅ Nx inherits npm's workspace behavior for PATH handling, making root-level tools available when running Nx targets in sub-projects.