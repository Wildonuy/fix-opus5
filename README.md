# Fix Opus 5

> **OPUS 5 IS BROKEN — USE THIS TO FIX IT.**

`fix-opus5` is a portable set of user-level reliability rules for Opus 5,
Claude Code, Codex, and compatible coding-agent workflows. It addresses common
failure modes such as unsupported claims, edits in live checkouts, unnecessary
scope expansion, weak verification, unsafe operations, and excessive agent
delegation.

The rules are plain Markdown. They do not install a model, change model or
reasoning settings, configure authentication, or transmit project data.
Project-local instructions remain authoritative when they are more specific.

## What it installs

- `CLAUDE.md` to `~/.claude/CLAUDE.md`
- `AGENTS.md` to `~/.codex/AGENTS.md`

The installation is user-level and works independently of the current project.
Existing files are never replaced unless the explicit force option is used.
Forced replacement creates a timestamped backup first.
You don't have to use this exact config, or you can add it / mix it with your current one.
The Codex one is completely optional, but if you use Codex to dispatch Opus 5 agents, you should use it.

## Install on Windows

From Command Prompt, PowerShell, or Windows Terminal:

```bat
scripts\install.bat
```

To review the PowerShell entry point directly:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

Use `-Force` to back up and replace different installed policy files.

## Install on Linux, macOS, or another POSIX system

```sh
chmod +x ./scripts/install.sh
./scripts/install.sh
```

Use `--force` to back up and replace different installed policy files.

## Verify

On Windows:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify.ps1
```

On a POSIX system, compare the installed files directly:

```sh
cmp CLAUDE.md "$HOME/.claude/CLAUDE.md"
cmp AGENTS.md "$HOME/.codex/AGENTS.md"
```

Restart existing coding-agent sessions after installation. New sessions can
then load the user-level instructions automatically.

## Context7

This configuration works well with
[Context7](https://github.com/upstash/context7). Context7 can provide current,
version-specific library and API documentation when local project evidence is
not sufficient. Context7 is optional and is not bundled or installed by this
repository.

## License

The source is available under the
[PolyForm Noncommercial License 1.0.0](LICENSE.md). Noncommercial use,
modification, and redistribution are permitted under its terms. Commercial use
requires a separate written license from the copyright holder.

This is a source-available project, not an OSI-approved open-source project,
because commercial use is restricted.

## Contact

For questions, support, or commercial licensing, open a GitHub issue or email
[WildonUyeda@Luminiferous.onmicrosoft.com](mailto:WildonUyeda@Luminiferous.onmicrosoft.com).
