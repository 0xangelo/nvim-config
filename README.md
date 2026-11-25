# AstroNvim Template

**NOTE:** This is for AstroNvim v6+

A template for getting started with [AstroNvim](https://github.com/AstroNvim/AstroNvim)

## Migrating from AstroNvim v5

This configuration targets AstroNvim v6 (`version = "^6"`), registers the custom Move parser with the current Tree-sitter API, and puts Mason's binaries after Nix-provided tools on Neovim's `PATH`. Moving a machine over takes two steps: update the Nix configuration, then move the plugins to the versions in `lazy-lock.json`.

### 1. Update the Nix configuration

Use Neovim from the main `nixpkgs` input, and remove the separate Neovim 0.11 input and the package override. If Neovide also came from that input to match Neovim 0.11, switch it back to the default package: Neovide 0.17 needs Neovim 0.12 or newer.

nvim-treesitter now builds parsers with the Tree-sitter CLI and a C compiler. Give both to Neovim without adding them to the shell:

```nix
programs.neovim = {
  extraPackages = [pkgs.tree-sitter];
  extraWrapperArgs = ["--set-default" "CC" "${pkgs.clang}/bin/cc"];
};
```

- Set the compiler with `CC` instead of adding `clang` to `extraPackages`. Home Manager puts `extraPackages` at the end of Neovim's `PATH`, so a compiler that's already on the `PATH` wins, such as `/usr/bin/cc`. Both the parser build and LuaSnip's optional jsregexp build read `CC`.
- `--set-default` leaves values that are already set alone, so a project's own compiler wins when Neovim starts inside the project's devenv shell.

#### On macOS

Also set the deployment target. Home Manager joins this list with the one above, so it can go in a macOS-only module:

```nix
programs.neovim.extraWrapperArgs = [
  "--set-default"
  "MACOSX_DEPLOYMENT_TARGET"
  pkgs.stdenv.hostPlatform.darwinMinVersion
];
```

- Without it, `tree-sitter build` asks the Command Line Tools for their SDK version and marks every parser as needing that version of macOS.
- With `CC` from nixpkgs, the build doesn't use the Command Line Tools' compiler at all, which matters when they're broken. Command Line Tools 26.6, for example, build against their macOS 27.0 SDK by default, and their own linker can't read it, so every build fails with `ld: tapi error: malformed file ... unknown architecture arm64e.x1`.

Rebuild and activate the configuration before starting Neovim.

### 2. Move the plugins to the locked versions

Use `:Lazy restore`, not `:Lazy sync`. Lazy follows the plugin versions asked for by whichever AstroNvim was loaded when Neovim started, and the first time that's still v5. `:Lazy sync` then updates every plugin to what v5 allows and rewrites `lazy-lock.json`. For example, it keeps mason-lspconfig on v1, which AstroNvim v6 can't use. `:Lazy restore` puts each installed plugin on its commit in `lazy-lock.json`, whatever the loaded AstroNvim asks for, and leaves the file unchanged.

1. Start Neovim and run `:Lazy restore`. This also moves AstroNvim itself to v6. You can ignore build errors at this point.
2. Quit and start Neovim again, so AstroNvim v6 loads. Lazy installs the plugins that are new in v6 at their locked commits, and AstroNvim builds its Tree-sitter parsers.
3. Run `:Lazy clean` to remove the plugins that only v5 used.

If parsers are missing or failed to build, run `:Lazy build nvim-treesitter` once the compiler setup above is active.

If opening a file shows `Failed to run config for mason-lspconfig.nvim` with `module 'mason-lspconfig.mappings' not found`, the plugins are still on the versions v5 asked for. Restart Neovim and run `:Lazy restore`. If you already ran `:Lazy sync`, first undo its changes with `git checkout lazy-lock.json`: that changes only the file, and `:Lazy restore` is what moves the installed plugins.

## 🛠️ Installation

#### Make a backup of your current nvim and shared folder

```shell
mv ~/.config/nvim ~/.config/nvim.bak
mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak
```

#### Create a new user repository from this template

Press the "Use this template" button above to create a new repository to store your user configuration.

You can also just clone this repository directly if you do not want to track your user configuration in GitHub.

#### Clone the repository

```shell
git clone https://github.com/<your_user>/<your_repository> ~/.config/nvim
```

#### Start Neovim

```shell
nvim
```
