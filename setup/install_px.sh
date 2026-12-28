# Setup script for dotfiles and required packages when no sudo access.

mv ~/.bashrc ~/.bashrc.bak
mv ~/.gitconfig ~/.gitconfig.bak
mv ~/.config/gh/config.yml ~/.config/gh/config.yml.bak
mv ~/.config/gh/hosts.yml ~/.config/gh/hosts.yml.bak

# rbw + pinentry: Bitwarden CLI for the Claude Slack-notify hook (conda-forge).
micromamba install -y stow zsh zoxide fzf xclip ripgrep fd-find btop rbw pinentry
curl -fsSL https://claude.ai/install.sh | bash
curl -sS https://starship.rs/install.sh | sh -s -- -y -b ~/.local/bin

# fnm + Node for the *-axi SessionStart hooks in .claude/settings.json.
# --skip-shell: .zshrc already loads fnm from ~/.local/share/fnm.
curl -fsSL https://fnm.vercel.app/install | bash -s -- --skip-shell
~/.local/share/fnm/fnm install 22
~/.local/share/fnm/fnm default 22
~/.local/share/fnm/fnm exec --using=22 npm install -g gh-axi chrome-devtools-axi lavish-axi

# Firstmate dependencies (nodejs from conda-forge, npm globals into ~/.local).
micromamba install -y nodejs
npm install -g --prefix ~/.local gh-axi chrome-devtools-axi tasks-axi quota-axi lavish-axi
curl -fsSL https://kunchenguid.github.io/treehouse/install.sh | sh
curl -fsSL https://raw.githubusercontent.com/kunchenguid/no-mistakes/main/docs/install.sh | sh
gh-axi setup hooks
chrome-devtools-axi setup hooks
lavish-axi setup hooks

cd ~/dotfiles
stow .

zsh

cd
mkdir work
cd work
git clone https://github.com/kunchenguid/firstmate.git
cd firstmate

# Bitwarden (rbw). Secret-free config is stowed to ~/.config/rbw/config.json.
# Per-machine, interactive (cannot be committed): device API key + master
# password + 2FA.
# rbw register   # paste personal API key client_secret:
#                #   Bitwarden web vault -> Account Settings -> Security -> Keys -> View API Key
# rbw login
# rbw unlock
