#!/usr/bin/env sh
set -eu

(cd apps/server && go build ./cmd/orchestrator)
(cd apps/web && npm run build)
