# Installation

## Prerequisites

- **Python** >= 3.12
- **[uv](https://docs.astral.sh/uv/)** — fast Python package manager

```bash
# Install uv
curl -LsSf https://astral.sh/uv/install.sh | sh
```

## Setup

Clone the repository and install all workspace packages:

```bash
git clone <repo-url>
cd my-project

# Install all dependencies
make install
```

This installs all workspace members (`apps/*`, `libs/*`) and their dependencies into a single virtual environment.

## Adding Dependencies

```bash
# Add a dependency to a specific service
uv add <package> --package <service-name>

# Example: add httpx to the example service
uv add httpx --package example

# Example: add pydantic to the shared library
uv add pydantic --package shared
```

## Verify Installation

```bash
# Run linting to verify everything is set up
make lint

# Run tests
make test
```
