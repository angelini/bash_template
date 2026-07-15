#!/usr/bin/env bash

set -euo pipefail
IFS=$'\n\t'

[[ -n "${DEBUG:-}" ]] && set -x

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck disable=SC2034
readonly SCRIPT_DIR

log() {
    printf '%(%H:%M:%S)T - %s\n' -1 "$*" >&2
}

error() {
    printf '%(%H:%M:%S)T - ERROR: %s\n' -1 "$*" >&2
    exit "${2:-1}"
}

TMP_DIR="$(mktemp -d)"
readonly TMP_DIR

cleanup() {
    local exit_code=$?
    rm -rf "${TMP_DIR}"
    exit "${exit_code}"
}

trap cleanup EXIT
trap 'error "Unexpected failure at line ${LINENO}" 70' ERR

main() {
    log "hello world"
}

main "$@"
