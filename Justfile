# The only entry point for checking this repo.

set shell := ["mise", "exec", "--", "bash", "-euo", "pipefail", "-c"]

# List the recipes.
default:
    @just --list --unsorted

# Once per clone: install the tools the locks pin.
init:
    mise install --locked

# Lint the Justfile, the mise setup, the Markdown and the spelling of every tracked file.
check:
    just-helpers check-justfile
    just-helpers check-mise
    rumdl check $(git ls-files '*.md')
    typos $(git ls-files)
