[[ $- != *i* ]] && return

shopt -s histappend
HISTCONTROL=ignoreboth:erasedups
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s checkwinsize
shopt -s autocd
shopt -s cdspell

alias ls='ls --color=auto'
alias ll='ls -lah --color=auto'
alias grep='grep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'

_prompt_command() {
    local EXIT_STATUS=$?

    local LOC_COLOR='\[\e[38;2;185;148;246m\]'
    local MUTED_COLOR='\[\e[38;2;138;134;158m\]'
    local OK_COLOR='\[\e[38;2;134;225;156m\]'
    local WARN_ERR_COLOR='\[\e[38;2;240;113;120m\]'
    local RESET='\[\e[0m\]'

    local SYMBOL="❯"
    local SYMBOL_COLOR=$OK_COLOR

    if [ $EUID -eq 0 ]; then
        SYMBOL="#"
        SYMBOL_COLOR=$WARN_ERR_COLOR
    elif [ $EXIT_STATUS -ne 0 ]; then
        SYMBOL_COLOR=$WARN_ERR_COLOR
    fi

    local GIT_INFO=""
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        local BRANCH=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
        local DIRTY=""
        [ -n "$(git status --porcelain 2>/dev/null)" ] && DIRTY="${WARN_ERR_COLOR}*"
        GIT_INFO=" ${MUTED_COLOR}(${BRANCH}${DIRTY}${MUTED_COLOR})"
    fi

    PS1="${LOC_COLOR}\W${GIT_INFO} ${SYMBOL_COLOR}${SYMBOL}${RESET} "
}

PROMPT_COMMAND=_prompt_command
