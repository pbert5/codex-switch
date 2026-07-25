# codex-switch

`codex-switch` manages multiple Codex `auth.json` profiles using a shared file
store under `~/.codex-switch`.

## Commands

```bash
codex-switch list
codex-switch status
codex-switch add-current work --activate
codex-switch switch work
codex-switch toggle
codex-switch prepare-login
codex-switch export ~/codex-switch-export.json
codex-switch import ~/codex-switch-export.json
codex-switch delete work
codex-switch path
```

`CODEX_HOME` is honored. When unset, the active Codex home is `~/.codex`.

## Flake Outputs

- `packages.${system}.codex-switch`
- `packages.${system}.default`
- `apps.${system}.codex-switch`
- `apps.${system}.default`
- `checks.${system}.unit`

## Subtree Workflow

From the parent `flake-devbox` repository:

```bash
git subtree split --prefix=src/tools/codex-switch -b split/codex-switch
git subtree pull --prefix=src/tools/codex-switch codex-switch main
git subtree push --prefix=src/tools/codex-switch codex-switch main
```

Create the `codex-switch` remote with the parent repository helper after the
external repository exists.
