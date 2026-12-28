.PHONY: lint test clean

# Builds use Forge when it is on PATH (the buildlib forge tool installs it),
# and plain cargo otherwise.
CARGO ?= $(if $(shell command -v forge 2>/dev/null),forge,cargo)

lint:
	CARGO_BUILD_WARNINGS=deny $(CARGO) check --all-targets

test:
	$(CARGO) test

clean:
	cargo clean
