#!/bin/sh

set -eu

force=false
case "${1-}" in
    "") ;;
    -f|--force) force=true ;;
    *)
        printf 'Usage: %s [--force]\n' "$0" >&2
        exit 2
        ;;
esac

if [ "$#" -gt 1 ]; then
    printf 'Usage: %s [--force]\n' "$0" >&2
    exit 2
fi

if [ -z "${HOME-}" ]; then
    printf 'HOME is not set.\n' >&2
    exit 1
fi

script_dir=$(CDPATH= cd "$(dirname "$0")" && pwd)
bundle_root=$(dirname "$script_dir")

sha256_file() {
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$1" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$1" | awk '{print $1}'
    elif command -v openssl >/dev/null 2>&1; then
        openssl dgst -sha256 "$1" | awk '{print $NF}'
    else
        printf 'A SHA-256 tool is required: sha256sum, shasum, or openssl.\n' >&2
        return 1
    fi
}

install_policy() (
    source_file=$1
    destination=$2

    if [ ! -f "$source_file" ]; then
        printf 'Missing policy source: %s\n' "$source_file" >&2
        exit 1
    fi

    destination_dir=$(dirname "$destination")
    mkdir -p "$destination_dir"

    if [ -e "$destination" ]; then
        source_hash=$(sha256_file "$source_file")
        destination_hash=$(sha256_file "$destination")
        if [ "$source_hash" = "$destination_hash" ]; then
            printf 'Already current: %s\n' "$destination"
            exit 0
        fi
        if [ "$force" != true ]; then
            printf 'Refusing to replace differing policy: %s. Review it or rerun with --force.\n' "$destination" >&2
            exit 1
        fi
        stamp=$(date -u '+%Y%m%dT%H%M%SZ')
        backup="${destination}.pre-fix-opus5.${stamp}.bak"
        if [ -e "$backup" ]; then
            backup="${backup}.$$"
        fi
        cp "$destination" "$backup"
        printf 'Backup: %s\n' "$backup"
    fi

    temporary=$(mktemp "${destination}.incoming.XXXXXX")
    trap 'rm -f "$temporary"' 0 HUP INT TERM
    cp "$source_file" "$temporary"
    if [ "$(sha256_file "$source_file")" != "$(sha256_file "$temporary")" ]; then
        printf 'Temporary policy hash mismatch: %s\n' "$destination" >&2
        exit 1
    fi
    mv -f "$temporary" "$destination"
    trap - 0 HUP INT TERM
    printf 'Installed: %s\n' "$destination"
)

install_policy "$bundle_root/CLAUDE.md" "$HOME/.claude/CLAUDE.md"
install_policy "$bundle_root/AGENTS.md" "$HOME/.codex/AGENTS.md"
