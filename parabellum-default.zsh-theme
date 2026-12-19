# Parabellum Default — igual ao prompt padrão do macOS (sem cores),
# com a branch do git exibida após o diretório.
#   usuario@host diretorio (branch) %

setopt prompt_subst

autoload -Uz add-zsh-hook vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats       '(%b) '
zstyle ':vcs_info:git:*' actionformats '(%b|%a) '

function parabellum_default_precmd {
    vcs_info
}
add-zsh-hook precmd parabellum_default_precmd

PROMPT='%n@%m %1~ ${vcs_info_msg_0_}%# '
PROMPT2='%_> '
