set positional-arguments
set shell := ["bash", "-euo", "pipefail", "-c"]

default:
    @just --list

# Create a dated talk with the existing interactive helper.
new:
    python3 -B scripts/create_file.py

# Preview a Marp deck in the browser.
preview deck="":
    @source="$PWD/README.md"; cd {{quote(invocation_directory())}}; \
        npx @marp-team/marp-cli --preview "${1:-$source}"

# Render a deck to the ignored output folder.
build deck="":
    @mkdir -p out
    @source="$PWD/README.md"; out="$PWD/out"; cd {{quote(invocation_directory())}}; \
        deck=${1:-$source}; npx @marp-team/marp-cli "$deck" --output "$out/$(basename -- "$deck" .md).html"

check:
    git diff --check HEAD -- '*.md'
