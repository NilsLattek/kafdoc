#!/bin/bash
# Web sessions only: start the Docker daemon Kafdoc.InfrastructureTest needs (Testcontainers)
# and restore packages.
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

if command -v dockerd >/dev/null && ! docker info >/dev/null 2>&1; then
  # A stale socket from a previous container would make dockerd refuse to start.
  rm -f /var/run/docker.sock
  nohup dockerd >/tmp/dockerd.log 2>&1 &
  for _ in $(seq 1 30); do docker info >/dev/null 2>&1 && break; sleep 1; done
fi

dotnet restore "$CLAUDE_PROJECT_DIR/Kafdoc.slnx"
