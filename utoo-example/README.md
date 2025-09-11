# utoo Workspace Example

This example demonstrates how utoo handles PATH environment variable in workspace packages.

## Structure

- Root package.json with workspace configuration
- Two sub-packages (app-a and app-b) with test scripts

## Testing PATH Behavior

```bash
# Install dependencies (if utoo has install command)
utoo install

# Test PATH handling
utoo run test-cross-env
```
