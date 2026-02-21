# nix-llm-devshell

Minimal project-local Nix flake providing AI CLI tools from
[numtide/llm-agents.nix](https://github.com/numtide/llm-agents.nix).

Includes:

- claude-code
- codex
- gemini-cli

Designed to be cloned per project (not system-wide).

---

## Requirements

- Nix (with flakes enabled)
- direnv + nix-direnv (recommended)

---

## Usage

Clone into a new project:

```bash
git clone <this-repo> my-project
cd my-project
````

### With direnv (recommended)

Allow once:

```bash
direnv allow
```

The dev environment will load automatically on `cd`.

### Without direnv

Run manually:

```bash
nix develop
```

---

## Notes

* The environment is pinned via `flake.lock` for reproducibility.
* To update dependencies:

```bash
nix flake update
```

