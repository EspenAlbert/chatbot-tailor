# path-sync copy -n python-template

# === OK_EDIT: path-sync header ===
# Custom variables and setup
REPO_URL := ""


# === DO_NOT_EDIT: path-sync standard ===
# E2E=1 adds the e2e-marked tests, which addopts deselects by default.
pytest_e2e := if env("E2E", "") == "1" { "-m 'not manual'" } else { "" }

pre-push: lint fmt-check test vulture
  @echo "All checks passed"

pre-commit: fmt fix lint
  @echo "Pre-commit checks passed"

lint:
  uv run ruff check .

fmt:
  uv run ruff format .

fmt-check:
  uv run ruff format --check .

fix:
  uv run ruff check --fix .

test:
  uv run pytest {{pytest_e2e}}

build:
  uv build
# === OK_EDIT: path-sync standard ===

# === DO_NOT_EDIT: path-sync typos ===
typos:
  typos --force-exclude .

typos-fix:
  typos --write-changes --force-exclude .
# === OK_EDIT: path-sync typos ===

# === DO_NOT_EDIT: path-sync secrets-check ===
secrets-check:
  betterleaks git . --pre-commit --no-banner

secrets-history:
  betterleaks git . --no-banner --redact -v
# === OK_EDIT: path-sync secrets-check ===

# === DO_NOT_EDIT: path-sync vulture ===
vulture:
  uv run vulture .
# === OK_EDIT: path-sync vulture ===

# === DO_NOT_EDIT: path-sync path-sync ===
path-sync-validate:
  uv run path-sync validate-no-changes
# === OK_EDIT: path-sync path-sync ===

# === DO_NOT_EDIT: path-sync coverage ===
cov:
  uv run pytest {{pytest_e2e}} --cov --cov-report=html

cov-full:
  uv run pytest {{pytest_e2e}} --cov --cov-report=html --cov-report=xml

open-cov: cov
  open htmlcov/index.html
# === OK_EDIT: path-sync coverage ===

# === DO_NOT_EDIT: path-sync typing ===
type-check:
  uv run ty check
# === OK_EDIT: path-sync typing ===

# === DO_NOT_EDIT: path-sync docs ===
docs-build:
  uv run scripts/fix_source_links.py {{REPO_URL}}
  uv run --group docs mkdocs build --strict

docs-serve:
  uv run scripts/fix_source_links.py {{REPO_URL}}
  uv run --group docs mkdocs serve
# === OK_EDIT: path-sync docs ===

# Custom recipes below
