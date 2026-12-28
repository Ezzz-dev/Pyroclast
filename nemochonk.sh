#!/bin/sh
# Start Pyroclast's server with NemoChonk Nano 95B A7B (Unsloth UD-Q8_K_XL).
# Uses models/UD-Q8_K_XL/ together with models/NemoChonk-MTP/ (draft head)
# and models/NemoChonk-llama/ (picture reader).
# Context is 524,288 tokens (512K), KV cache is f16 by default (shared-pass multi-agent
# decoding), and 4 agents/slots are enabled. Override with NEMOCHONK_CTX / NEMOCHONK_KV /
# NEMOCHONK_SLOTS / NEMOCHONK_RESERVE or extra --ctx / --kv / --slots arguments.
set -eu
cd "$(dirname "$0")"
MODEL="${NEMOCHONK_MODEL:-/home/ezzz/Desktop/models/UD-Q8_K_XL}"
CTX="${NEMOCHONK_CTX:-524288}"
KV="${NEMOCHONK_KV:-f16}"
SLOTS="${NEMOCHONK_SLOTS:-4}"
RESERVE="${NEMOCHONK_RESERVE:-3}"
export PYROCLAST_ROCM="${PYROCLAST_ROCM:-/home/ezzz/.local/opt/rocm/core-10.2}"
exec ./target/release/pyroclast serve --model "$MODEL" --port 8080 --ctx "$CTX" --kv "$KV" --slots "$SLOTS" --reserve "$RESERVE" "$@"
