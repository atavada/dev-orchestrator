# Dev Orchestrator

Local dashboard for orchestrating development environments.

## Run

Install dependencies once:

```sh
cd apps/web && npm install
```

Start backend and frontend together:

```sh
make dev
```

Backend health check:

```sh
curl http://127.0.0.1:9999/api/health
```

Frontend runs on the Vite URL printed by `make dev`, usually `http://127.0.0.1:5173/`.

Build everything:

```sh
make build
```
