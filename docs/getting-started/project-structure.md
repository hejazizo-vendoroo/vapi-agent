# Project Structure

## Directory Layout

```text
my-project/
├── apps/                         # Independent services
│   └── example/                  # Starter service
│       ├── pyproject.toml        # Service dependencies
│       ├── example/              # Source code
│       │   └── main.py
│       └── tests/                # Service tests
├── libs/
│   └── shared/                   # Shared code across services
│       ├── pyproject.toml
│       └── shared/
├── docs/                         # MkDocs documentation
├── .github/                      # GitHub workflows and templates
│   ├── workflows/
│   │   └── pr-checks.yml
│   └── pull_request_template.md
├── pyproject.toml                # Root workspace config + tool settings
├── uv.lock                       # Lockfile (committed to VCS)
├── Makefile                      # Development commands
├── .pre-commit-config.yaml       # Pre-commit hook config
└── mkdocs.yml                    # Documentation config
```

## Workspace Configuration

The project uses **uv workspaces** to manage multiple packages in a single repo:

```toml
# Root pyproject.toml
[tool.uv.workspace]
members = ["apps/*", "libs/*"]
```

This allows:

- **Shared code** in `libs/shared` to be imported by any service in `apps/`
- **Independent versioning** and dependencies per package
- **Single lockfile** (`uv.lock`) for reproducible installs
