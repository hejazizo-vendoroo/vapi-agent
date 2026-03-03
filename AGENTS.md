# AGENTS.md

This file provides context for AI coding agents working on this repository.

## Project Overview

A Python monorepo for independent services with shared libraries, managed with [uv](https://docs.astral.sh/uv/) workspaces. Each service is an independent unit under `apps/`, sharing common code from `libs/shared/`.

## Tech Stack

- **Language**: Python >= 3.12
- **Package Manager**: uv (workspaces)
- **Linting/Formatting**: Ruff (strict, 60+ rule categories)
- **Type Checking**: mypy (strict mode)
- **Testing**: pytest
- **Documentation**: MkDocs Material

## Repository Structure

```text
apps/           — Independent services (one per deployable unit)
libs/shared/    — Shared code used across services
docs/           — MkDocs documentation
```

## Key Conventions

### Imports

Import shared code directly from the `shared` package:

```python
from shared.utils import some_helper
```

Never use relative paths across workspace boundaries.

### Adding Dependencies

Always specify the workspace member:

```bash
uv add <package> --package <service-name>
```

### Creating a New Service

1. Create the directory structure under `apps/<name>/`:

    ```text
    apps/<name>/
    ├── pyproject.toml
    ├── <name>/
    │   └── __init__.py
    └── tests/
        └── __init__.py
    ```

2. Register it in root `pyproject.toml`:

    ```toml
    [project]
    dependencies = ["<name>"]

    [tool.uv.sources]
    <name> = { workspace = true }
    ```

3. Add its test path to `[tool.pytest.ini_options]`.

4. Run `make install` to register the new workspace member.

### Shared Library

Add reusable utilities to `libs/shared/`. Do not add service-specific code there.

### Diagrams

Use Mermaid syntax for all diagrams in Markdown. Never use ASCII art or box-drawing characters.

## Development Commands

| Command          | Purpose                                  |
| ---------------- | ---------------------------------------- |
| `make install`   | Install all packages + pre-commit hooks  |
| `make lint`      | Ruff lint + format check + mypy          |
| `make format`    | Auto-format with Ruff                    |
| `make typecheck` | Run mypy                                 |
| `make test`      | Run pytest                               |
| `make docs-serve`| Serve docs locally with hot-reload       |
| `make docs-build`| Build static docs site                   |

## Code Quality

- **Type hints** are required on all function signatures.
- **Ruff** enforces style — run `make format` before committing.
- **mypy strict** mode is enabled — no `Any` without justification.
- **Pre-commit hooks** run Ruff lint/format and validate commit messages (conventional commits).
- **PR titles** must follow conventional commit format: `type(scope): description` or `type: description`.
