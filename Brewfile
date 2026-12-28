# frozen_string_literal: true

# Shared by both Macs. Brewfile.work or Brewfile.personal is loaded at the end.

# Needed to compile Ruby and friends (mise)
brew 'autoconf'
brew 'gmp'
brew 'libyaml'
brew 'openssl@3'
brew 'readline'

# Build tools
brew 'automake'
brew 'cmake'
brew 'coreutils'
brew 'libtool'
brew 'ninja'

# Shell and terminal
brew 'bat'
brew 'btop'
brew 'curl'
brew 'diffutils'
brew 'duf'
brew 'dust'
brew 'eza'
brew 'fd'
brew 'fish'
brew 'fzf'
brew 'ripgrep'
brew 'gnu-tar'
brew 'gum'
brew 'htop'
brew 'jq'
brew 'just'
brew 'mas'
brew 'mise'
brew 'ncdu'
brew 'neovim'
brew 'parallel'
brew 'procs'
brew 'pv'
brew 'rsync'
brew 'sevenzip'
brew 'starship'
brew 'superfile'
brew 'terminal-notifier'
brew 'tlrc' # tldr client
brew 'tree'
brew 'uv'
brew 'watch'
brew 'wget'
brew 'yq'
brew 'zoxide'

# Connect/disconnect headphones on wake/sleep
brew 'blueutil'
brew 'sleepwatcher', restart_service: true

# Git and development
brew 'ack'
brew 'ast-grep'
brew 'cloc'
brew 'colima'
brew 'fx'
brew 'gh'
brew 'git'
brew 'git-delta'
brew 'gitui'
brew 'graphviz'
brew 'imagemagick'
brew 'jj'
brew 'lazydocker'
brew 'lazygit'
brew 'opencode'
brew 'pre-commit'
brew 'yamllint'
brew 'zizmor'

# Network
brew 'cloudflared'
brew 'doggo'
brew 'hey'
brew 'iperf3'
brew 'nmap'
brew 'socat'
brew 'telnet'
brew 'testssl'

# Kubernetes (work clusters and homelab)
brew 'derailed/k9s/k9s', trusted: true
brew 'helm'
brew 'helmfile'
brew 'krew'
brew 'kubeconform'
brew 'kubectx'
brew 'kubernetes-cli'
brew 'kustomize'
brew 'stern'

# Security
brew 'age'
brew 'cosign'

# Apps
cask '1password'
cask '1password-cli'
cask 'chatgpt'
cask 'claude'
cask 'codex'
cask 'ghostty'
cask 'google-chrome'
cask 'google-drive'
cask 'iina'
cask 'karabiner-elements'
cask 'linear'
cask 'obsidian'
cask 'openusage'
cask 'stablyai/orca/orca', trusted: true
cask 'raycast'
cask 'spotify'
cask 'visual-studio-code'

# Quicklook plugins
cask 'betterzip'

# Fonts
cask 'font-fira-code'
cask 'font-fira-code-nerd-font'
cask 'font-jetbrains-mono-nerd-font' # used by Ghostty

# Profile: written by script/setup
profile_file = File.expand_path('~/.config/mise/miserc.local.toml')
profile = File.exist?(profile_file) ? File.read(profile_file)[/^env = \["(\w+)"\]/, 1] : nil
raise "Run script/setup work|personal first (#{profile_file})" unless %w[work personal].include?(profile)

profile_brewfile = File.join(File.dirname(File.realpath(__FILE__)), "Brewfile.#{profile}")
instance_eval(File.read(profile_brewfile), profile_brewfile)
