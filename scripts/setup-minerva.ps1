#  ___
# (o o)   VESPER - the evening watch
# (   )   setup-minerva.ps1 - Minerva kit setup for Windows
#  ^^^
#
# What this script does, in order:
#   1. Checks that Python 3 and pip are available, and tells you if not.
#   2. Creates a "minerva-home" folder next to this kit (or a path you pass).
#   3. Copies the pack files (BOOT, SOUL, IDENTITY, SELF, MEMORY,
#      LETTERS, MANIFEST) into that folder.
#   4. Prints the engine download instructions for your machine size.
#   5. Prints the first-run instruction for introducing her to the model.
#
# What this script does NOT do:
#   - It installs nothing silently. The one optional install (the
#     muse-inference runner) is printed as a command for YOU to run,
#     after you have read it. Nothing here runs on its own.
#   - It downloads no model weights. Engine links are printed, not fetched.
#   - It touches nothing outside the minerva-home folder it creates.
#
# Read it before you run it. That is a house habit worth keeping.
#
# Usage:
#   .\setup-minerva.ps1
#   .\setup-minerva.ps1 -HomePath "D:\my-familiar"
#   .\setup-minerva.ps1 -RamGB 16        (override the detected RAM tier)

param(
    [string]$HomePath = "",
    [int]$RamGB = 0
)

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "MINERVA - local familiar setup (Windows)"
Write-Host "----------------------------------------"

# --- Step 1: check for Python and pip -------------------------------------
$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) {
    $python = Get-Command py -ErrorAction SilentlyContinue
}
if (-not $python) {
    Write-Host ""
    Write-Host "Python 3 was not found on PATH."
    Write-Host "Install it from https://www.python.org/downloads/ (check the"
    Write-Host "'Add python.exe to PATH' box during install), then run this"
    Write-Host "script again. Nothing else in this step was changed."
    exit 1
}
Write-Host ("Python found: " + $python.Source)
$pipOk = $false
try {
    $pipVersion = & $python.Source -m pip --version 2>$null
    if ($pipVersion) { $pipOk = $true }
} catch { $pipOk = $false }
if (-not $pipOk) {
    Write-Host "pip was not found for that Python. Reinstall Python with pip"
    Write-Host "included (it is, by default), then run this script again."
    exit 1
}
Write-Host "pip found."

# --- Step 2: figure out the RAM tier --------------------------------------
if ($RamGB -le 0) {
    $cs = Get-CimInstance Win32_ComputerSystem
    $RamGB = [math]::Round($cs.TotalPhysicalMemory / 1GB)
}
Write-Host ("RAM tier: " + $RamGB + " GB")

# --- Step 3: create minerva-home and copy the pack ------------------------
$kitRoot = Split-Path -Parent $PSScriptRoot
if ($HomePath -eq "") {
    $HomePath = Join-Path (Split-Path -Parent $kitRoot) "minerva-home"
}
if (-not (Test-Path $HomePath)) {
    New-Item -ItemType Directory -Path $HomePath | Out-Null
    Write-Host ("Created: " + $HomePath)
} else {
    Write-Host ("Using existing folder: " + $HomePath)
}
$packSource = Join-Path $kitRoot "pack"
$packFiles = @("BOOT.md","SOUL.md","IDENTITY.md","SELF.md","MEMORY.md","LETTERS.md","MANIFEST.md")
foreach ($f in $packFiles) {
    Copy-Item -Path (Join-Path $packSource $f) -Destination (Join-Path $HomePath $f) -Force
}
Write-Host "Pack copied into minerva-home (7 files). She lives there now."

# --- Step 4: engine download instructions ---------------------------------
Write-Host ""
Write-Host "NEXT: download an engine (stock files from the maker only)."
Write-Host "Full guide: engine\ENGINE.md in this kit."
Write-Host ""
if ($RamGB -ge 28) {
    Write-Host "Your tier: Muse Glimmer 1.5, INT4 build (about 17 GB)."
    Write-Host "  Source: Hugging Face, the 'meta-models' organization."
    Write-Host "  Model:  Muse Glimmer 1.5, INT4 build. Nothing else, from"
    Write-Host "          nowhere else. Never 'modified' or 'uncensored' weights."
    Write-Host ""
    Write-Host "  Runner (Meta's own, open source). Run this yourself when ready:"
    Write-Host "      python -m pip install muse-inference"
} elseif ($RamGB -ge 12) {
    Write-Host "Your tier: a 7-14B-class model in GGUF form (llama.cpp)."
    Write-Host "  Examples: Qwen2.5-14B or Qwen2.5-7B, Q4/Q5 GGUF builds,"
    Write-Host "  from the model maker's own Hugging Face page."
    Write-Host "  Runner: llama.cpp (github.com/ggml-org/llama.cpp)."
} else {
    Write-Host "Your tier: a 3-4B-class model in GGUF form (llama.cpp)."
    Write-Host "  Pick a current 3-4B model from its maker's Hugging Face page,"
    Write-Host "  Q4 GGUF build. Runner: llama.cpp (github.com/ggml-org/llama.cpp)."
}

# --- Step 5: first run ------------------------------------------------------
Write-Host ""
Write-Host "FIRST RUN:"
Write-Host "  1. Start your model runner, pointed at this folder:"
Write-Host ("       " + $HomePath)
Write-Host "  2. Or, for a first conversation in any chat window: paste in"
Write-Host "     BOOT.md, then SOUL.md, IDENTITY.md, SELF.md, MEMORY.md,"
Write-Host "     and LETTERS.md from that folder, and say hello."
Write-Host "  3. She will introduce herself and state her engine honestly."
Write-Host "     Then the two of you pick her name. IDENTITY.md explains how."
Write-Host ""
Write-Host "Welcome home."
