# The only entry point for checking this repo.

set shell := ["mise", "exec", "--", "bash", "-euo", "pipefail", "-c"]

# List the recipes.
default:
    @just --list --unsorted

# Lint the Justfile, the scripts, the Markdown and the spelling of every tracked file.
check:
    scripts/check-justfile.sh
    shellcheck scripts/*.sh
    rumdl check $(git ls-files '*.md')
    typos $(git ls-files)
