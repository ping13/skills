#!/usr/bin/env bash
# plantuml wrapper: use local PlantUML if present, otherwise run PlantUML via Docker.
#
# Dependencies:
# - Optional: local `plantuml` on PATH
# - Fallback: `docker` on PATH and a working Docker daemon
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

# Docker fallback
have docker || die "PlantUML not found. Install PlantUML (e.g. package manager) or install Docker for fallback."

# Ensure Docker daemon is available
if ! docker info >/dev/null 2>&1; then
  # Improve diagnostics
  if ! docker version >/dev/null 2>&1; then
    die "Docker is installed but not usable (permission issue or daemon not running). Try starting Docker or adding your user to the docker group."
  fi
  die "Docker daemon not running or not accessible. Start Docker Desktop / dockerd and retry."
fi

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
