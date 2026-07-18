#!/usr/bin/env sh
set -eu

cleanup() {
  trap - INT TERM EXIT
  kill "$server_pid" "$web_pid" 2>/dev/null || true
  wait "$server_pid" "$web_pid" 2>/dev/null || true
}

trap cleanup INT TERM EXIT

(cd apps/server && go run ./cmd/orchestrator) &
server_pid=$!

(cd apps/web && npm run dev -- --host 127.0.0.1) &
web_pid=$!

while kill -0 "$server_pid" 2>/dev/null && kill -0 "$web_pid" 2>/dev/null; do
  sleep 1
done

cleanup
