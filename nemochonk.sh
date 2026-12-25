#!/bin/sh
# Start Pyroclast's server with NemoChonk Nano 95B A7B (Unsloth UD-Q8_K_XL).
# Uses models/UD-Q8_K_XL/ together with models/NemoChonk-MTP/ (draft head)
# and models/NemoChonk-llama/ (picture reader).
# Context is capped at 524,288 tokens (512K) by default; override with NEMOCHONK_CTX or --ctx.
set -eu
cd "$(dirname "$0")"
MODEL="${NEMOCHONK_MODEL:-/home/ezzz/Desktop/models/UD-Q8_K_XL}"
CTX="${NEMOCHONK_CTX:-524288}"
export PYROCLAST_ROCM="${PYROCLAST_ROCM:-/home/ezzz/.local/opt/rocm/core-10.2}"
exec ./target/release/pyroclast serve --model "$MODEL" --port 8080 --ctx "$CTX" "$@"
