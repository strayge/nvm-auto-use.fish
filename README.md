# nvm-auto-use.fish

Companion Fisher plugin for `jorgebucaran/nvm.fish` that auto-activates the nearest `.nvmrc` or `.node-version` when you change directories.

## Requirements

- Fish shell
- [jorgebucaran/fisher](https://github.com/jorgebucaran/fisher)
- [jorgebucaran/nvm.fish](https://github.com/jorgebucaran/nvm.fish)

## Install

```fish
fisher install jorgebucaran/nvm.fish
fisher install strayge/nvm-auto-use.fish
```

## Behavior

- Watches `PWD` and finds the nearest `.nvmrc` or `.node-version`
- Runs `nvm use --silent` when the requested version is installed and not already active
- Restores a fallback version when leaving a project tree
- Warns if the requested Node version is not installed and keeps the current active version unchanged

## Configuration

Defaults:

```fish
set -g nvm_auto_use_enabled yes
set -g nvm_auto_use_announce yes
set -g nvm_auto_use_fallback system
set -g nvm_auto_use_files .nvmrc .node-version
```

### `nvm_auto_use_enabled`

Enable or disable automatic switching.

### `nvm_auto_use_announce`

Set to `yes` to print activation, switch, and deactivation messages.

### `nvm_auto_use_fallback`

Controls what happens after leaving a project managed by this plugin.

- `system` - switch back to `system`
- `default` - switch to `nvm_default_version` if it resolves to an installed version, otherwise fall back to `system`
- `none` - keep the current version

### `nvm_auto_use_files`

Space-separated list of version file names to search for from the current directory upward.

## Notes

- This plugin does not install missing Node versions automatically.
- This plugin delegates all version switching to `jorgebucaran/nvm.fish` and does not edit `PATH` directly.
- If you keep another Node manager such as `fnm` in your shell startup, outside managed projects that tool may still provide `node` and `npm`.
