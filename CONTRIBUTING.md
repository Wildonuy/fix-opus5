# Contributing to fix-opus5

Contributions that improve portability, safety, clarity, or verification are
welcome.

## Before opening a change

1. Search existing issues and pull requests for related work.
2. Open an issue first for changes that alter policy behavior or installation
   locations.
3. Keep changes focused and avoid adding machine-specific paths, credentials,
   personal configuration, telemetry, or hosted-service dependencies.

## Development workflow

1. Create a topic branch from `main`.
2. Make the smallest change that solves the documented problem.
3. Test the affected installer or policy behavior.
4. Update the README when user-visible behavior changes.
5. Submit a pull request using the repository template.

Run the Windows verification after installation with:

```powershell
.\scripts\verify.ps1
```

On Linux or macOS, run:

```sh
./scripts/verify.sh
```

By submitting a contribution, you agree that it may be distributed under the
repository's GPL-3.0-only license.
