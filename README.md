# AstroNvim Template

**NOTE:** This is for AstroNvim v6+

A template for getting started with [AstroNvim](https://github.com/AstroNvim/AstroNvim)

## Migrating from AstroNvim v5

For NixOS machines, use Neovim from the main `nixpkgs` input and remove the separate
Neovim 0.11 package input and override. Add the Tree-sitter CLI and a C compiler to
Neovim's `programs.neovim.extraPackages`; this keeps them available to Neovim without
adding them to the general shell environment:

```nix
programs.neovim.extraPackages = with pkgs; [
  clang
  tree-sitter
];
```

Then rebuild and activate the Home Manager configuration before launching Neovim. The
configuration in this repository targets AstroNvim v6 (`version = "^6"`), registers
the custom Move parser using the current Tree-sitter API, and puts Mason's binaries
after Nix-provided tools on Neovim's `PATH`.

In Neovim, run `:Lazy sync`. After it finishes, run `:Lazy build nvim-treesitter` to
compile the installed parsers. This build is necessary even if `:Lazy sync` reports a
Tree-sitter build failure; retry it after the Nix-provided CLI and compiler are on
Neovim's `PATH`.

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
