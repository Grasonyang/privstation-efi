#!/bin/bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

run_shell_syntax() {
    local found=0
    local script=""

    while IFS= read -r script; do
        found=1
        echo "bash -n ${script#${REPO_DIR}/}"
        bash -n "${script}"
    done < <(find "${REPO_DIR}" -type f -name "*.sh" -not -path "${REPO_DIR}/.git/*" | sort)

    if [[ "${found}" -eq 0 ]]; then
        echo "no shell scripts found"
    fi
}

run_shellcheck() {
    local scripts=()

    if ! command -v shellcheck >/dev/null 2>&1; then
        echo "shellcheck not installed; skipping"
        return 0
    fi

    while IFS= read -r script; do
        scripts+=("${script}")
    done < <(find "${REPO_DIR}" -type f -name "*.sh" -not -path "${REPO_DIR}/.git/*" | sort)

    if [[ "${#scripts[@]}" -eq 0 ]]; then
        return 0
    fi

    shellcheck "${scripts[@]}"
}

run_shell_syntax
run_shellcheck

