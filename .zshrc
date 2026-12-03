# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

zinit ice depth=1; zinit light romkatv/powerlevel10k

zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions
zinit light Aloxaf/fzf-tab
zinit light aeons/omz-git

zinit snippet OMZP::rails

autoload -U compinit && compinit

zinit cdreplay -q
 
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$HOME/homebrew/bin:$PATH
# export PATH="/Users/mariusbitca/.asdf/shims:$PATH"
export PATH=$HOME/homebrew/bin:$PATH

# autojump needs to be in the path for this to work
zinit snippet OMZP::autojump


export PATH="/Users/mariusbitca/homebrew/sbin:$PATH"
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/Applications/Visual Studio Code.app/Contents/Resources/app/bin:$PATH"
export PATH="/Users/mariusbitca/homebrew/Cellar/postgresql@10/10.22_6/bin:$HOME/homebrew/Cellar/libpq/14.5/include/:$PATH"
# export PATH="$HOME/go/bin:$PATH"
# export PATH="$$HOME/.cargo/bin:$PATH"
export PATH="/Users/mariusbitca/homebrew/opt/openssl@3/bin:$PATH"
export PATH="$HOME/Documents/nvim/bin:$PATH" # nvim 0.11.0
export PATH="$HOME/Documents/nvim10/bin:$PATH" # nvim 0.10.0

export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_CELLAR="$HOME/homebrew/Cellar"
export HOMEBREW_PREFIX="$HOME/homebrew"
export HOMEBREW_CASK_OPTS="--appdir=~/Applications"
export FREEDESKTOP_MIME_TYPES_PATH="$HOME/Documents/freedektop.org.xml"
export GOPATH="$HOME/go"
export RUBYOPT="-W0"
export OVERCOMMIT_NO_VERIFY=1
# export COVERAGE=true
# export FEATURE=true

export EDITOR='nvim'
export NEOVIM_BIN=$(mise which nvim)

HISTSIZE=5000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
HISTDUP=erase
setopt appendhistory
# setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# autoload -U up-line-or-beginning-search
# autoload -U down-line-or-beginning-search
# zle -N up-line-or-beginning-search
# zle -N down-line-or-beginning-search
# bindkey "^[[A" up-line-or-beginning-search
# bindkey "^[[B" down-line-or-beginning-search
bindkey "^[[A" history-search-backward
bindkey "^[[B" history-search-forward

# disable sort when completing `git checkout`
zstyle ':completion:*:git-checkout:*' sort false
# set descriptions format to enable group support
# NOTE: don't use escape sequences here, fzf-tab will ignore them
zstyle ':completion:*:descriptions' format '[%d]'
# set list-colors to enable filename colorizing
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
# force zsh not to show completion menu, which allows fzf-tab to capture the unambiguous prefix
zstyle ':completion:*' menu no
# preview directory's content with eza when completing cd
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
# switch group using `<` and `>`
zstyle ':fzf-tab:*' switch-group '<' '>'

alias rs='rails s'
alias rc='rails c'
alias rmt='rails db:migrate RAILS_ENV=test'
alias rmd='rails db:migrate RAILS_ENV=development'
alias rma='rmd && rmt'
alias rback='rails db:rollback RAILS_ENV=development && RAILS_ENV=test rails db:rollback'
alias gc='git checkout'
alias gm="git merge"
alias cat='bat'
alias sk='bundle exec sidekiq'
alias be='bundle exec'
alias gs='git stash -u'
alias gsp='git stash pop'
alias gsl='git stash list'
alias ll='eza -l --icons'
alias ls='eza --icons'
alias la='eza -la --icons'
alias sjs='nvim $(bundle info saltjs --path)'
alias scmn='cd $(bundle info salt-common --path) && nvim .'
alias bi='brew install'
alias zrc='nvim ~/.zshrc'
alias gmm='gcmsg'
alias sz='source ~/.zshrc'
alias kitt='nvim ~/.config/kitty/kitty.conf'
alias buck='kitty --session /Users/mariusbitca/Documents/bucket.session'
alias ra='rubocop -a '
alias b='btop'
alias t='RUBYOPT="-W0" FEATURE=true bundle exec rspec '
alias dbr='git branch -D '
alias push='sup && ggpush'
alias gpush='push && spush && sw'
alias lint="time node_modules/.bin/coffeelint app/assets/javascripts && time node_modules/@coffeelint/cli/bin/coffeelint app/frontend"
alias st="HEADLESS=false at"
alias at="DRIVER=apparition t"
alias cop="zsh ~/Documents/sh-scripts/rubocop.sh"
alias kbuck="lsof -t -i tcp:5000 | xargs kill -9"
alias kth="lsof -t -i tcp:6000 | xargs kill -9"
alias ks="lsof -t -i tcp:4321 | xargs kill -9"
alias pmrs="se deploy --create-mr bucket production"
alias mrs="se deploy --create-mr"
alias dst="se deploy bucket s"
alias dpr="se deploy bucket p"
alias n="nvim"
alias g="lazygit"
alias dots="nvim ~/dotfiles"
alias rmf="gc master -- "
alias rsf="gc STAGING -- "
alias lsh="lazyssh"
alias cb="cd ~/Documents/bucket && claude --add-dir=~/Documents/thief"


function gsa() {
  git stash apply stash@{"$1"}
}

function sw() {
  branch=`git branch --show`
  if [ ${branch: -1} = "S" ]; then
    branch=${branch:0:-2}
  else
    branch="${branch}-S"
  fi
  gc ${branch}
}

function srb() {
  version_string=`asdf current ruby`
  if [[ $version_string == *"2.7.6"* ]]; then
    asdf local ruby 3.1.3
  else
    asdf local ruby 2.7.6
  fi
}

# SE integration
[ -f ~/.se/zsh.sh ] && source ~/.se/zsh.sh

function spush() {
  branch=`git branch --show`
  gc "${branch}-S"
  sup
  gm ${branch}
  ggpush
}

tc() {
  local files=($(
    { git diff --name-only --diff-filter=ACMR --cached -- '*_spec.rb'
      git diff --name-only --diff-filter=ACMR -- '*_spec.rb'
      git ls-files --others --exclude-standard -- '*_spec.rb'
    } | sort -u
  ))
  (( ${#files[@]} == 0 )) && { echo "no changed specs"; return 1; }
  FEATURE=true bundle exec parallel_rspec -n 4 "${files[@]}"
}

ulimit -n 4096

eval "$(fzf --zsh)"
# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# if ! command -v pokemon-colorscripts &> /dev/null
# then
#   :
# else
#   pokemon-colorscripts -r --no-title
# fi
# eval "$(/Users/mariusbitca/.local/bin/mise activate --shims)"

eval "$(/Users/mariusbitca/.local/bin/mise activate zsh)"

# Added by codebase-memory-mcp install
export PATH="/Users/mariusbitca/.local/bin:$PATH"
export OMO_DISABLE_POSTHOG=1
# >>> lig post >>>
eval "$("/opt/homebrew/opt/lig/bin/lig" init zsh post)"
# <<< lig post <<<
