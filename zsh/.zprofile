# zsh doesn't read ~/.profile on its own; source it in sh mode
[[ -f ~/.profile ]] && emulate sh -c '. ~/.profile'
