#!/usr/bin/env bash
# render wrapper: use local PlantUML if present, otherwise run PlantUML via Docker.
# Falls back to a remote PlantUML server only if local and Docker are unavailable.
#
# Dependencies:
# - Optional: local `plantuml` on PATH
# - Fallback: `docker` on PATH and a working Docker daemon
# - Last resort: remote PlantUML server (default https://kroki.io)
#
# Behavior:
# - Passes all arguments through to PlantUML unchanged.
# - Mounts the current working directory into the container so relative paths work.
# - Prints clear error messages for common failure modes.

set -euo pipefail

SELF_NAME="${0##*/}"

die() {
  printf '%s: %s\n' "$SELF_NAME" "$*" >&2
  exit 1
}

have() { command -v "$1" >/dev/null 2>&1; }

# If a real plantuml exists and this script isn't shadowing itself (PATH recursion), use it.
if have plantuml; then
  # Resolve the first plantuml found in PATH (might be this wrapper if named plantuml).
  PLANTUML_PATH="$(command -v plantuml || true)"
  if [[ -n "${PLANTUML_PATH}" && "${PLANTUML_PATH}" != "$0" ]]; then
    exec plantuml "$@"
  fi
fi

use_docker=true
if ! have docker; then
  use_docker=false
elif ! docker info >/dev/null 2>&1; then
  use_docker=false
fi

if "$use_docker"; then
  # Workdir mount: handle paths with spaces, and ensure we're mounting an existing directory.
  WORKDIR="${PWD}"
  [[ -d "$WORKDIR" ]] || die "Current directory does not exist: $WORKDIR"

  # If user passes '-' (stdin) patterns, they must also pass -pipe, but that's PlantUML behavior.
  # We don't override; just provide a hint on a common mistake.
  for arg in "$@"; do
    if [[ "$arg" == "-" ]]; then
      printf '%s: note: reading from stdin requires -pipe (example: cat file.puml | %s -tsvg -pipe > out.svg)\n' \
        "$SELF_NAME" "$SELF_NAME" >&2
      break
    fi
  done

  IMAGE="${PLANTUML_DOCKER_IMAGE:-plantuml/plantuml:latest}"

  # Pull image if missing (avoid noisy pull output unless needed)
  if ! docker image inspect "$IMAGE" >/dev/null 2>&1; then
    printf '%s: PlantUML image not found locally, pulling %s...\n' "$SELF_NAME" "$IMAGE" >&2
    docker pull "$IMAGE" >/dev/null || die "Failed to pull Docker image: $IMAGE"
  fi

  # Run PlantUML in Docker.
  # -i is needed to support -pipe/stdin use-cases.
  exec docker run --rm -i \
    -v "$WORKDIR":/work -w /work \
    "$IMAGE" "$@"
fi

# Remote fallback (last resort)
SERVER_URL="${PLANTUML_SERVER_URL:-https://kroki.io}"
FORMAT="png"
PIPE_MODE=false
INPUT_FILE=""

for arg in "$@"; do
  case "$arg" in
    -tpng) FORMAT="png" ;;
    -tsvg) FORMAT="svg" ;;
    -pipe) PIPE_MODE=true ;;
    -*)
      ;;
    *)
      if [[ -n "$INPUT_FILE" ]]; then
        die "Remote fallback supports a single input file."
      fi
      INPUT_FILE="$arg"
      ;;
  esac
done

if ! have curl && ! have wget; then
  die "PlantUML not found and Docker unavailable. Install curl or wget to use the remote fallback."
fi

URL="${SERVER_URL%/}/plantuml/${FORMAT}"

if "$PIPE_MODE"; then
  if have curl; then
    exec curl -sS -H "Content-Type: text/plain" --data-binary @- "$URL"
  fi
  exec wget -qO- --header="Content-Type: text/plain" --post-file=- "$URL"
fi

if [[ -z "$INPUT_FILE" ]]; then
  die "Remote fallback requires -pipe or a single input file."
fi

if [[ ! -f "$INPUT_FILE" ]]; then
  die "Input file not found: $INPUT_FILE"
fi

if have curl; then
  exec curl -sS -H "Content-Type: text/plain" --data-binary @"$INPUT_FILE" "$URL"
fi
exec wget -qO- --header="Content-Type: text/plain" --post-file="$INPUT_FILE" "$URL"
