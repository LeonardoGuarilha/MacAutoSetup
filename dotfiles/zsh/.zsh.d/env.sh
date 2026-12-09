export GIT_EDITOR=vim
export EDITOR=vim

# GNU coreutils (ls, cat, etc.)
export PATH="/opt/homebrew/opt/coreutils/libexec/gnubin:$PATH"
# GNU findutils (find, xargs, etc.)
export PATH="/opt/homebrew/opt/findutils/libexec/gnubin:$PATH"

export PATH="/opt/homebrew/opt/lua@5.4/bin:$PATH"
export LDFLAGS="-L/opt/homebrew/opt/lua@5.4/lib"
export CPPFLAGS="-I/opt/homebrew/opt/lua@5.4/include"
