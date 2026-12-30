set shell := ["bash", "-cu"]
set windows-shell := ["pwsh", "-Command"]

oxfmt := "pnpm exec oxfmt"

# Default action
_:
    just --list -u

# Install dependencies
i:
    pnpm install

# Format code
fmt:
    cargo fmt
    {{oxfmt}}

# Lint code with ls-lint
ls-lint:
    ls-lint -config ./.ls-lint.yaml

# Lint code with ls-lint
lslint: ls-lint

# Lint code with typos-cli
typos:
    typos

# Lint code
lint:
    cargo clippy
    cargo test -p dotenv_plus -- --nocapture

# Run test
test:
    cargo test -p tests -- --nocapture

# Check code
check: fmt ls-lint typos lint test

# Publish package as dry-run
publish-try:
    cd ./package && cargo publish --dry-run

# Publish package
publish:
    cd ./package && cargo publish

# Clean up
clean:
    cargo clean
