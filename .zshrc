# ~/.zshrc
[[ -o interactive ]] || return
source "$DOTS/sh/_.sh"

# ── zinit ────────────────────────────────────────────
export ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit"
skip_global_compinit=1
source "${ZINIT_HOME}/zinit.git/zinit.zsh"

# ── 补全系统（fpath 必须在 compinit 之前） ────────────
fpath=($HOMEBREW_PREFIX/share/zsh/site-functions $fpath)

# zsh-completions 触发唯一一次 compinit
zinit ice atinit"zicompinit;zicdreplay" atpull'zinit creinstall -q .'
zinit light zsh-users/zsh-completions

# fzf-tab：compinit 之后、autosuggestions 之前同步加载
(( $+commands[fzf] )) && zinit light Aloxaf/fzf-tab
zinit light zsh-users/zsh-autosuggestions

# ── 延迟加载 ─────────────────────────────────────────
# enhancd 把 cd 换成 __enhancd::cd，加载时把标准 _cd 补全绑回去
zinit wait lucid atload'compdef _cd __enhancd::cd' for b4b4r07/enhancd

zinit wait lucid for \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust \
    zdharma-continuum/fast-syntax-highlighting

# ── git-fuzzy ────────────────────────────────────────
zinit ice as"program" pick"bin/git-fuzzy"
zinit light bigH/git-fuzzy
export GF_HORIZONTAL_PREVIEW_PERCENT_CALCULATION='max(50, min(80, 100 - (7000 / __WIDTH__)))'

# ── 补全行为 ─────────────────────────────────────────
# 手动补全脚本示例（自带补全的软链到 site-functions 即可）：
#   x=hermes && ${x} completion zsh > $HOMEBREW_PREFIX/share/zsh/site-functions/_${x}
#   opencode --completions zsh > $HOMEBREW_PREFIX/share/zsh/site-functions/_opencode
zstyle ':completion:*:git-checkout:*' sort false
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu no
# 默认忽略大小写；输入大写则大小写敏感（同 vim 习惯）
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --color=always $realpath'
zstyle ':fzf-tab:*' switch-group '<' '>'
# FZF_DEFAULT_OPTS 对 fzf-tab 无效，需单独绑
zstyle ':fzf-tab:*' fzf-bindings 'ctrl-f:page-down' 'ctrl-b:page-up' 'ctrl-j:ignore' 'ctrl-k:ignore'

if [[ -r ~/.ssh/config ]]; then
  zstyle ':completion:*:*:(ssh|scp):*' hosts $(awk '/^Host / {print $2}' ~/.ssh/config)
  zstyle ':completion:*:*:(ssh|scp):*' tag-order 'hosts'
fi

# ── 主题 ─────────────────────────────────────────────
: ${THEME:=p10k}
case $THEME in
  pure)
    PROMPT=$'\n%F{cyan}❯ %f'
    RPROMPT=""
    zstyle ':prompt:pure:prompt:success' color cyan
    zinit ice lucid wait="!0" pick="async.zsh" src="pure.zsh" atload="prompt_pure_precmd"
    zinit light Aloxaf/pure
    ;;
  p10k)
    zinit ice depth=1
    zinit light romkatv/powerlevel10k
    # instant prompt：官方建议放最顶部；此处保留原位置以兼容 _.sh 的输出
    if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
      source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
    fi
    [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
    ;;
  starship)
    (( $+commands[starship] )) && eval "$(starship init zsh)"
    ;;
esac

# ── 工具初始化 ───────────────────────────────────────
(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"
