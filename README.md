# dotfiles

Personal macOS dotfiles, managed with [rcm](https://github.com/thoughtbot/rcm)
and [Homebrew](https://brew.sh). Shell is [fish](https://fishshell.com), prompt
is [starship](https://starship.rs), history is [atuin](https://atuin.sh), and
runtimes are managed with [mise](https://mise.jdx.dev).

## Bootstrap

On a fresh machine:

```sh
git clone https://github.com/blackjid/dotfiles ~/.dotfiles
cd ~/.dotfiles
./script/setup personal   # or: work
```

`script/setup` will:

1. Save the profile in `~/.config/dotfiles/profile` and install Homebrew (if missing).
2. Install `rcm` and symlink the shared dotfiles plus `tag-<profile>/` into `$HOME` (see `rcrc`).
3. Install `Brewfile` plus `Brewfile.<profile>` (`brew bundle`).
4. Add fish to `/etc/shells` and set it as the default shell.
5. Install [fisher](https://github.com/jorgebucaran/fisher) and the fish
   plugins listed in `config/fish/fish_plugins`.

## Profiles

| | Shared | Work | Personal |
| --- | --- | --- | --- |
| Packages | `Brewfile` | `Brewfile.work` | `Brewfile.personal` |
| Dotfiles | repo root | `tag-work/` | `tag-personal/` |

Fish follows the same split. fish runs every file in `conf.d/` first, then `config.fish`:

| File in `~/.config/fish/` | Comes from | For |
| --- | --- | --- |
| `config.fish`, `conf.d/abbr.fish`, `conf.d/alias.fish` | `config/fish/` | every Mac |
| `conf.d/work.fish`, `functions/ks.fish` | `tag-work/config/fish/` | work Mac |
| `conf.d/personal.fish` | `tag-personal/config/fish/` | personal Mac |
| `conf.d/local.fish` | not tracked, create it by hand | one Mac only, secrets |

If an installer adds lines to `config.fish`, move them to the right file above.

`config/mise/config.toml` has the default tools for every Mac. Extra ones for a single Mac go in
`~/.config/mise/conf.d/local.toml` (not tracked); `mise use -g` would change the shared file.

Shell history sync is off by default and turned on only in `tag-personal/`.
Put per-machine git settings, such as a work email, in `~/.gitconfig.local`
(not tracked: this repo is public).

## Post-install

SSH keys are served by the **1Password SSH agent** — private keys never touch
disk. Enable it once in the 1Password app: **Settings > Developer > "Use the
SSH agent"**, and make sure each key is stored as an *SSH Key* item (not a
document). `ssh/config` points `IdentityAgent` at the agent socket.

Pull remaining secrets from 1Password (requires the `op` CLI, installed via the
Brewfile):

```sh
./script/extract-onepassword-secrets
```

Apply the macOS system defaults (review before running — it changes a lot):

```sh
./macos
```

## What's managed

| Path | Symlinked to | Purpose |
| --- | --- | --- |
| `config/fish/` | `~/.config/fish/` | fish shell config, aliases, abbreviations, functions |
| `config/nvim/` | `~/.config/nvim/` | neovim: one `init.lua`, plugin versions in `nvim-pack-lock.json` |
| `config/starship.toml` | `~/.config/starship.toml` | prompt |
| `config/atuin/` | `~/.config/atuin/` | shell history + secret filtering |
| `config/karabiner/` | `~/.config/karabiner/` | keyboard remapping |
| `vimrc`, `vimrc.bundles` | `~/.vimrc`, `~/.vimrc.bundles` | vim config (vim-plug); neovim does not use it |
| `gitconfig`, `gitignore`, `gitmessage` | `~/.git*` | git config + global ignore + commit template |
| `ssh/` | `~/.ssh/` | SSH client config + public keys |
| `Brewfile*` | — | Homebrew packages, casks, and Mac App Store apps |
| `config/ghostty/` | `~/.config/ghostty/` | terminal |
| `macos` | `~/.macos` | macOS system defaults script |
| `script/` | — | bootstrap and helper scripts |

## Updating

After adding, moving or deleting files, re-link with `rcup` (run from anywhere). It does
not remove links to files that are gone; delete those by hand. Add new Homebrew
packages to the `Brewfile` and run `brew bundle`.
