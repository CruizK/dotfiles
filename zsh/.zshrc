# ZSH Configurations
export ZSH_DISABLE_COMPFIX="true"

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"


#fzf
source <(fzf --zsh)
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

plugins=(git fzf fzf-tab zsh-autosuggestions zsh-syntax-highlighting)
source $ZSH/oh-my-zsh.sh


# Prompts:w
# eval "$(starship init zsh)"

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Exports
export EDITOR='nvim'
export PATH="$HOME/.local/bin:$PATH"
export PATH=$HOME/bin:$PATH
export PATH=$HOME/.cargo/bin:$PATH
export PATH=$HOME/.config/bin:$PATH
export PATH=$HOME/zig14:$PATH
export PATH=/opt/nvim-linux-x86_64/bin:$PATH

# zoxide
eval "$(zoxide init zsh)"

if [[ "$OSTYPE" == "darwin"* ]]; then
  source ~/.rh.zsh
else
  # fnm
  FNM_PATH="$HOME/.local/share/fnm"
  if [ -d "$FNM_PATH" ]; then
    export PATH="$HOME/.local/share/fnm:$PATH"
    eval "`fnm env`"
  fi
fi


# Aliases
alias zs="source ~/.zshrc"
alias python="python3"
alias ls="eza -l -g --icons"
alias lst="eza -1 --icons --tree --git-ignore"
alias vi="nvim"
alias vim="nvim"

# Keybinds
bindkey -s ^f "tmux-sessionizer\n"


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh



### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/cruiz.kusman/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

# Pi
export PATH="/Users/cruiz.kusman/.local/share/fnm/node-versions/v24.18.0/installation/bin:$PATH"

# pnpm
export PNPM_HOME="/Users/cruiz.kusman/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
