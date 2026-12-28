# dotfiles

Personal macOS dotfiles, linked by [mise](https://mise.jdx.dev/dotfiles.html),
with packages from [Homebrew](https://brew.sh). Shell is [fish](https://fishshell.com), prompt
is [starship](https://starship.rs), history is [atuin](https://atuin.sh), and
runtimes are managed with [mise](https://mise.jdx.dev).

## Bootstrap

On a fresh machine:

```sh
git clone https://github.com/blackjid/dotfiles ~/src/blackjid/dotfiles   # any folder works
cd ~/src/blackjid/dotfiles
./script/setup personal   # or: work
```

`script/setup` will:

1. Save the profile in `~/.config/mise/miserc.local.toml` and install Homebrew and mise (if missing).
2. Run `mise bootstrap`, which links `home/` plus `<profile>/` into `$HOME`, installs the
   mise tools, then `Brewfile` plus `Brewfile.<profile>`, then
   [fisher](https://github.com/jorgebucaran/fisher) and the plugins in `fish_plugins`.
3. Add fish to `/etc/shells` and set it as the default shell.

It is safe to run again; do so if you move the repo. If a real file is where a link
should go, mise stops and names it.

## Profiles

| | Shared | Work | Personal |
| --- | --- | --- | --- |
| Packages | `Brewfile` | `Brewfile.work` | `Brewfile.personal` |
| Dotfiles | `home/` | `work/` | `personal/` |
| mise config | `config.toml`, `conf.d/` | `config.work.toml` | `config.personal.toml` |

Fish follows the same split. fish runs every file in `conf.d/` first, then `config.fish`:

| File in `~/.config/fish/` | Comes from | For |
| --- | --- | --- |
| `config.fish`, `conf.d/abbr.fish`, `conf.d/alias.fish` | `home/.config/fish/` | every Mac |
| `conf.d/work.fish`, `functions/ks.fish` | `work/.config/fish/` | work Mac |
| `conf.d/personal.fish` | `personal/.config/fish/` | personal Mac |
| `conf.d/local.fish` | not tracked, create it by hand | one Mac only, secrets |

If an installer adds lines to `config.fish`, move them to the right file above.

`home/.config/mise/config.toml` has the default tools for every Mac. Extra ones for a single Mac go in
`~/.config/mise/conf.d/local.toml` (not tracked); `mise use -g` would change the shared file.

Shell history sync is off by default and turned on only in `personal/`.
Put per-machine git settings, such as a work email, in `~/.gitconfig.local`
(not tracked: this repo is public).

## Post-install

SSH keys are served by the **1Password SSH agent** — private keys never touch
disk. Enable it once in the 1Password app: **Settings > Developer > "Use the
SSH agent"**, and make sure each key is stored as an *SSH Key* item (not a
document). `home/.ssh/config` points `IdentityAgent` at the agent socket.

Pull remaining secrets from 1Password (requires the `op` CLI, installed via the
Brewfile):

```sh
./script/extract-onepassword-secrets
```

Apply the macOS system defaults (review before running — it changes a lot):

```sh
~/.macos
```

## What's managed

| Path | Symlinked to | Purpose |
| --- | --- | --- |
| `home/.config/fish/` | `~/.config/fish/` | fish shell config, aliases, abbreviations, functions |
| `home/.config/nvim/` | `~/.config/nvim/` | neovim: one `init.lua`, plugin versions in `nvim-pack-lock.json` |
| `home/.config/starship.toml` | `~/.config/starship.toml` | prompt |
| `home/.config/atuin/` | `~/.config/atuin/` | shell history + secret filtering |
| `home/.config/karabiner/` | `~/.config/karabiner/` | keyboard remapping |
| `home/.vimrc`, `home/.vimrc.bundles` | `~/.vimrc`, `~/.vimrc.bundles` | vim config (vim-plug); neovim does not use it |
| `home/.gitconfig`, `home/.gitignore`, `home/.gitmessage` | `~/.git*` | git config + global ignore + commit template |
| `home/.ssh/` | `~/.ssh/` | SSH client config + public keys |
| `Brewfile*` | — | Homebrew packages, casks, and Mac App Store apps |
| `home/.config/ghostty/` | `~/.config/ghostty/` | terminal |
| `home/.macos` | `~/.macos` | macOS system defaults script |
| `script/` | — | bootstrap and helper scripts |

## Updating

`home/`, `work/` and `personal/` mirror `$HOME`. After adding, moving or deleting files:

```sh
git add -A        # mise only links files git knows about
mise dot apply    # also removes links to deleted files; preview with: mise dot diff
```

Add new Homebrew packages to the `Brewfile` and run `brew bundle`. `mise bootstrap` does
all of it: links, tools, packages and fish plugins.
