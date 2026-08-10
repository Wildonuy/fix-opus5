#!/bin/sh

set -eu

if [ -z "${HOME-}" ]; then
    printf 'HOME is not set.\n' >&2
    exit 1
fi

script_dir=$(CDPATH= cd "$(dirname "$0")" && pwd)
bundle_root=$(dirname "$script_dir")

verify_policy() {
    expected=$1
    actual=$2
    label=$3

    if [ ! -f "$actual" ]; then
        printf '%s is missing: %s\n' "$label" "$actual" >&2
        exit 1
    fi
    if ! cmp -s "$expected" "$actual"; then
        printf '%s differs from the packaged policy: %s\n' "$label" "$actual" >&2
        exit 1
    fi
    printf '%s OK: %s\n' "$label" "$actual"
}

verify_policy "$bundle_root/CLAUDE.md" "$HOME/.claude/CLAUDE.md" 'Global CLAUDE.md'
verify_policy "$bundle_root/AGENTS.md" "$HOME/.codex/AGENTS.md" 'Global AGENTS.md'
printf 'fix-opus5 verification passed.\n'
