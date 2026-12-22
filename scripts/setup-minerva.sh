#!/usr/bin/env bash
#  ___
# (o o)   VESPER - the evening watch
# (   )   setup-minerva.sh - Minerva kit setup for Mac / Linux
#  ^^^
#
# What this script does, in order:
#   1. Checks that python3 and pip are available, and tells you if not.
#   2. Creates a "minerva-home" folder next to this kit (or a path you pass).
#   3. Copies the pack files (BOOT, SOUL, IDENTITY, SELF, MEMORY,
#      LETTERS, MANIFEST) into that folder.
#   4. Prints the engine download instructions for your machine size.
#   5. Prints the first-run instruction for introducing her to the model.
#
# What this script does NOT do:
#   - It installs nothing silently. The one optional install (the
#     muse-inference runner) is printed as a command for YOU to run,
#     after you have read it.
#   - It downloads no model weights. Engine links are printed, not fetched.
#   - It touches nothing outside the minerva-home folder it creates.
#
# Read it before you run it. That is a house habit worth keeping.
#
# Usage:
#   ./setup-minerva.sh
#   ./setup-minerva.sh /path/to/her-home
#   RAM_GB=16 ./setup-minerva.sh        (override the detected RAM tier)

set -euo pipefail

HOME_PATH="${1:-}"
RAM_GB="${RAM_GB:-0}"

echo ""
echo "MINERVA - local familiar setup (Mac / Linux)"
echo "--------------------------------------------"

# --- Step 1: check for python3 and pip ------------------------------------
if ! command -v python3 >/dev/null 2>&1; then
    echo ""
    echo "python3 was not found."
    echo "  Mac:   install from https://www.python.org/downloads/ or 'brew install python'"
    echo "  Linux: use your package manager (for example 'sudo apt install python3 python3-pip')"
    echo "Then run this script again. Nothing else was changed."
    exit 1
fi
echo "python3 found: $(command -v python3)"
if ! python3 -m pip --version >/dev/null 2>&1; then
    echo "pip was not found for that python3. Install python3-pip and retry."
    exit 1
fi
echo "pip found."

# --- Step 2: figure out the RAM tier --------------------------------------
if [ "$RAM_GB" -le 0 ]; then
    if [ "$(uname)" = "Darwin" ]; then
        RAM_GB=$(( $(sysctl -n hw.memsize) / 1024 / 1024 / 1024 ))
    else
        RAM_GB=$(awk '/MemTotal/ {printf "%d", $2/1024/1024}' /proc/meminfo)
    fi
fi
echo "RAM tier: ${RAM_GB} GB"

# --- Step 3: create minerva-home and copy the pack ------------------------
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT_ROOT="$(dirname "$SCRIPT_DIR")"
if [ -z "$HOME_PATH" ]; then
    HOME_PATH="$(dirname "$KIT_ROOT")/minerva-home"
fi
mkdir -p "$HOME_PATH"
echo "Her home: $HOME_PATH"
for f in BOOT.md SOUL.md IDENTITY.md SELF.md MEMORY.md LETTERS.md MANIFEST.md; do
    cp "$KIT_ROOT/pack/$f" "$HOME_PATH/$f"
done
echo "Pack copied into minerva-home (7 files). She lives there now."

# --- Step 4: engine download instructions ---------------------------------
echo ""
echo "NEXT: download an engine (stock files from the maker only)."
echo "Full guide: engine/ENGINE.md in this kit."
echo ""
if [ "$RAM_GB" -ge 28 ]; then
    echo "Your tier: Muse Glimmer 1.5, INT4 build (about 17 GB)."
    echo "  Source: Hugging Face, the 'meta-models' organization."
    echo "  Model:  Muse Glimmer 1.5, INT4 build. Nothing else, from"
    echo "          nowhere else. Never 'modified' or 'uncensored' weights."
    echo ""
    echo "  Runner (Meta's own, open source). Run this yourself when ready:"
    echo "      python3 -m pip install muse-inference"
elif [ "$RAM_GB" -ge 12 ]; then
    echo "Your tier: a 7-14B-class model in GGUF form (llama.cpp)."
    echo "  Examples: Qwen2.5-14B or Qwen2.5-7B, Q4/Q5 GGUF builds,"
    echo "  from the model maker's own Hugging Face page."
    echo "  Runner: llama.cpp (github.com/ggml-org/llama.cpp)."
else
    echo "Your tier: a 3-4B-class model in GGUF form (llama.cpp)."
    echo "  Pick a current 3-4B model from its maker's Hugging Face page,"
    echo "  Q4 GGUF build. Runner: llama.cpp (github.com/ggml-org/llama.cpp)."
fi

# --- Step 5: first run ------------------------------------------------------
echo ""
echo "FIRST RUN:"
echo "  1. Start your model runner, pointed at this folder:"
echo "       $HOME_PATH"
echo "  2. Or, for a first conversation in any chat window: paste in"
echo "     BOOT.md, then SOUL.md, IDENTITY.md, SELF.md, MEMORY.md,"
echo "     and LETTERS.md from that folder, and say hello."
echo "  3. She will introduce herself and state her engine honestly."
echo "     Then the two of you pick her name. IDENTITY.md explains how."
echo ""
echo "Welcome home."
