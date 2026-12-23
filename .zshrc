alias vi='nvim'
alias vim='nvim'
alias cursor='agent'
alias dotfiles='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

function colorize() {
  local branch="$1"
  [[ -z $branch ]] && return
  if [[ -n "$(git status --porcelain 2>/dev/null)" ]]; then
    echo "%F{9}$branch%f" # Has untracked changes. 9 is bright red
  else
    echo "%F{10}$branch%f" # Clean. 10 is bright blue
  fi 
}

# Show git branch in prompt
function git_branch() {
  branch=$(git symbolic-ref HEAD 2> /dev/null | awk 'BEGIN{FS="/"} {print $NF}')
  if [[ $branch == "" ]];
  then
    :
  else
    echo "%F{blue}git:(%f%F{10}$(colorize "$branch")%f%F{blue})%f "
  fi
}
setopt prompt_subst
prompt='%~/ $(git_branch)%# '

autoload -Uz compinit && compinit

. "$HOME/.local/bin/env"

[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# opencode
export PATH=/Users/pkoeppen/.opencode/bin:$PATH

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<

export STM32CubeMX_PATH=/Applications/STMicroelectronics/STM32CubeMX.app/Contents/Resources