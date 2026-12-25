#!/bin/sh
# Start Pyroclast's server with Muse Glimmer 1.5 30B (UD-Q5_K_M in ~/Desktop/models).
# Extra arguments are passed on to `pyroclast serve`, e.g.: ./glimmer.sh --reserve 3
# Supports Q4_K/Q5_K/Q6_K/Q8_0 Muse Glimmer files (Q4_K_M, INT4, Q4_K_XL and UD-Q5_K_M).
set -eu
cd "$(dirname "$0")"
MODEL="${MUSE_MODEL:-/home/ezzz/Desktop/models/Muse-Glimmer-1.5-30B-UD-Q5_K_M.gguf}"
export PYROCLAST_ROCM="${PYROCLAST_ROCM:-/home/ezzz/.local/opt/rocm/core-10.2}"
exec ./target/release/pyroclast serve --model "$MODEL" --port 8080 "$@"
