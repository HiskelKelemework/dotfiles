export HOMEBREW_PREFIX="$(brew --prefix)"

export NVM_DIR="$HOME/.nvm"
    [ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ] && \. "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" # This loads nvm
    [ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" # This loads nvm bash_completion

bindkey -v
export PATH="$HOME/Library/Python/3.9/bin:$PATH"
export PATH="/opt/homebrew/bin:$PATH"
export PATH="$HOME/.cargo/bin/:$PATH"
export PATH="$HOME/develop/flutter/bin/:$PATH"

# Added by Antigravity
export PATH="$HOME/.local/bin:$PATH"

# setup fzf file find and open in nvim
alias inv='nvim $(fzf -m --preview="bat --color=always {}")'

source <(fzf --zsh)

export XDG_CONFIG_HOME="$HOME/.config"

alias vim='nvim'
alias lgit='lazygit'
alias ldock='lazydocker'

aya_db_proxy() {
  cloud-sql-proxy --port 9999 continual-grin-429713-t1:us-central1:aya-marketplace-dev-db
}

# Copy current branch name (no trailing newline). No-op if detached / not a repo.
ccb() {
  local branch
  branch=$(command git branch --show-current 2>/dev/null) || return 1
  [[ -n $branch ]] || {
    echo 'ccb: no branch name (detached HEAD or not a git repo)' >&2
    return 1
  }
  printf '%s' "$branch" | pbcopy
}

# Push current branch, setting upstream. Safe when detached / not a repo.
pcb() {
  local branch

  branch=$(command git branch --show-current 2>/dev/null) || return 1
  [[ -n $branch ]] || {
    echo 'pcb: no branch name (detached HEAD or not a git repo)' >&2
    return 1
  }

  command git push --set-upstream origin "$branch"
}

gco() {
  local branch
  branch=$(command git branch --format='%(refname:short)' | command fzf) || return 1

  [[ -n $branch ]] || return 1

  command git checkout "$branch"
}

# [start] ------------ for customizing ps1 (shell prompt message) ------------
autoload -Uz vcs_info add-zsh-hook
setopt PROMPT_SUBST

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats '%F{red}(%b)%f'

_vcs_info_precmd() {
  vcs_info
}
add-zsh-hook precmd _vcs_info_precmd

prompt_git() {
  [[ -n $vcs_info_msg_0_ ]] && print -r -- "$vcs_info_msg_0_"
}

PROMPT='%F{green}%3~%f $(prompt_git) %# '
# [end] ------------

# opencode
export PATH=/Users/hiskelkelemework/.opencode/bin:$PATH
