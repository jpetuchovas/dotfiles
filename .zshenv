# Read by every zsh, including the non-interactive ones that tools use to run
# commands (Rex pane commands, coding agents). PATH is set here so that those
# find the same programs as an interactive shell; everything else is in .zshrc.

# Keep one of each PATH entry: this file is read again by every nested zsh.
typeset -U path PATH

# Nix's own PATH entries first, so that Homebrew, added below, stays ahead of
# them as before. /etc/zshrc runs the same script, which then does nothing.
if [ -e '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh' ]; then
  . '/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh'
fi

PATH="${HOME}/Dropbox/repos/scripts:${HOME}/bin:${PATH}"

export HOMEBREW_NO_ANALYTICS=1
# Homebrew setup on M1 MacBook.
if [[ $(uname -m) == 'arm64' ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

export PATH="$PATH:$HOME/.local/bin:$HOME/go/bin:/Users/justinasp/Library/Application Support/Coursier/bin"
