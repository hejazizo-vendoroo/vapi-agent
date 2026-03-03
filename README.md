# My Project

A Python monorepo with shared libraries, managed with [uv](https://docs.astral.sh/uv/) workspaces.

## Structure

```text
my-project/
├── apps/                         # Independent services
│   └── example/                  # Starter service
│       ├── pyproject.toml
│       ├── example/
│       │   └── main.py
│       └── tests/
├── libs/
│   └── shared/                   # Shared code across services
│       ├── pyproject.toml
│       └── shared/
├── pyproject.toml                # Root workspace config
├── uv.lock
└── Makefile
```

## Prerequisites

- [uv](https://docs.astral.sh/uv/) (`curl -LsSf https://astral.sh/uv/install.sh | sh`)
- Python is managed automatically — `uv` reads `.python-version` and installs the right version for you.

## Setup

```bash
# Install all workspace packages + pre-commit hooks
make install
```

## Development

```bash
# Lint (ruff + mypy)
make lint

# Format
make format

# Run tests
make test

# Add a dependency to a specific service
uv add <package> --package <service-name>

# Clean build artifacts
make clean
```

## Documentation

```bash
# Serve docs locally with hot-reload
make docs-serve

# Build static docs site
make docs-build
```
