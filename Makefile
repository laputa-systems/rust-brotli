.PHONY: lint test clean

lint:
	CARGO_BUILD_WARNINGS=deny cargo check --all-targets

test:
	cargo test

clean:
	cargo clean
