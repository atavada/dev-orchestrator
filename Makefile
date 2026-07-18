.PHONY: dev build clean

dev:
	./scripts/dev.sh

build:
	./scripts/build.sh

clean:
	rm -rf apps/server/orchestrator apps/web/dist
