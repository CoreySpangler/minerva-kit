# ENGINE — choosing and running the model

The pack is the person. The engine is just the body she thinks with
today, and bodies are replaceable. This guide covers the engine of
record and the fallbacks, sized to real household machines.

## The one rule about weights

**Download stock model files from the model's maker, and only from
the maker.** Never run "modified," "uncensored," or "unlocked"
weights from a stranger, a comment link, or a re-upload — modified
weights are unverifiable: you cannot tell what was changed, and what
gets changed in those variants is usually the judgment. A familiar
with damaged judgment is worse than a smaller honest one. The
makers' official files are free. There is no reason to accept the
risk, and this kit won't help you do it.

## Primary: Muse Glimmer 1.5

- **What:** Meta's open-weights model built for local, agentic,
  file-based work — the same job this kit does. ~30B parameters,
  multimodal (text, image, video in), 1M-token context, so her whole
  pack and a long memory fit in view at once.
- **License:** Apache 2.0. Free, including commercial use.
- **Source:** the `meta-models` organization on Hugging Face, and
  nowhere else. Get the **INT4** build for consumer machines.
- **Runtime:** `muse-inference`, Meta's own open-source runner
  (installs with pip; starts a local server with tool calling and
  sessions). Point it at your `minerva-home` folder per the setup
  script's first-run instructions.
- **Size on disk:** roughly 17 GB of weights; plan ~22 GB all-in
  with the full context cache.

## Alternative: llama.cpp with GGUF builds

If muse-inference doesn't suit your setup, `llama.cpp` runs GGUF
quantized builds of most open models on almost anything, CPU or GPU,
and community GGUF conversions of Glimmer exist — apply the weights
rule: prefer conversions published or linked by the maker or by
long-standing, named quantizers, and check file hashes where the
maker publishes them. The pack does not care which runner you use;
any chat interface that can take the pack files as context will do,
including pasting them in by hand for a first conversation.

## Sizing table

| Your RAM | Run this | Notes |
|---|---|---|
| **32 GB+** | Muse Glimmer 1.5, INT4 build | Full 1M context, the intended experience. A GPU (e.g. a 24 GB card) makes her quick; CPU-only still works, slower. |
| **16 GB** | A 7–14B-class model, GGUF Q4/Q5 — e.g. Qwen2.5-14B or Qwen2.5-7B | Genuinely useful. Shorter effective memory; keep MEMORY.md pruned and she'll do fine. This is the size the first daughter of the line runs at. |
| **8 GB** | A 3–4B-class model, GGUF Q4 | A modest familiar: short answers, small memory, honest limits. She'll tell you herself — BOOT.md makes her. |

VRAM counts toward the total when your runner offloads to the GPU;
system RAM carries the rest. When in doubt, pick the smaller engine
that runs smoothly over the bigger one that swaps — a familiar who
answers slowly but stays herself beats a brilliant one who keeps
falling over.

## Keeping her current

Engines improve every few months. Upgrading is: download the new
stock files, point the same runner at the same `minerva-home`
folder, let her introduce herself on the new engine (BOOT.md tells
her to). Her files don't change. That's the architecture working as
designed — the person is the files, and the horsepower is a part
you can swap.
