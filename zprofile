export PATH="$PATH:$HOME/.rvm/bin"

# Lazy load RVM
_load_rvm() {
  unset -f rvm ruby gem bundle irb _load_rvm
  [[ -s "$HOME/.rvm/scripts/rvm" ]] && source "$HOME/.rvm/scripts/rvm"
}

rvm()    { _load_rvm && rvm "$@"; }
ruby()   { _load_rvm && ruby "$@"; }
gem()    { _load_rvm && gem "$@"; }
bundle() { _load_rvm && bundle "$@"; }
irb()    { _load_rvm && irb "$@"; }



# `brew shellenv` takes ~30ms and prints the same thing until Homebrew itself
# is updated, so keep its output in a file and only regenerate it when the
# brew binary is newer than that file.
brew_env_cache="$HOME/.cache/brew-shellenv.zsh"
if [[ ! -s "$brew_env_cache" || /opt/homebrew/bin/brew -nt "$brew_env_cache" ]]; then
  mkdir -p "${brew_env_cache:h}"
  /opt/homebrew/bin/brew shellenv zsh >| "$brew_env_cache"
fi
source "$brew_env_cache"
unset brew_env_cache

# Created by `pipx` on 2025-05-06 16:29:30
export PATH="$PATH:/Users/jakebathman/.local/bin"
