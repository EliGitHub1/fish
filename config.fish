set fish_greeting

set lima_docker $HOME/.lima/docker/sock/docker.sock

test -e $lima_docker && set -gx DOCKER_HOST "unix://$lima_docker"

set ssh_sock_symlink ~/.ssh-auth.sock
if set -q SSH_AUTH_SOCK
    and test $SSH_AUTH_SOCK != $ssh_sock_symlink
    ln -fs $SSH_AUTH_SOCK $ssh_sock_symlink
    export SSH_AUTH_SOCK=$ssh_sock_symlink
end

if ! set -q SSH_AUTH_SOCK
    and test -e $XDG_RUNTIME_DIR/ssh-agent.socket
    export SSH_AUTH_SOCK=$XDG_RUNTIME_DIR/ssh-agent.socket
end

function retry -d "Retry a command until it succeeds"
    while true
        if eval $argv
            break
        end
        echo "Command failed, retrying..."
        sleep 1
    end
end

function bi -d "Install a brew package"
    brew search $query | fzf --preview='HOMEBREW_COLOR=1 brew info {}' | xargs brew install -q
end

function cdf -d "Interactive cd"
    set dir (fd --type d | fzf)
    if test -n "$dir"
        cd $dir
    end
end

function ez -d "Edit a file a zoxide saved directory"
    cd $(zoxide query -i)
    nvim $(fd |fzf)
end

function ef -d "Edit a file in the current directory"
    nvim $(fd |fzf)
end

function erg -d "Edit files matching a query"
    nvim $(rg -l $argv[1])
end

function es -d "Edit a file in the source directory"
    cd ~/src
    nvim $(fd |fzf)
end

function ag -d "Ask auggie for help"
    auggie --print $argv[1] >~/auggie.md
    nvim ~/auggie.md
end

alias ls="lsd -l"
alias yt-mp3="yt-dlp -x --audio-format mp3 --no-playlist"
alias st="starship toggle"
alias za="zellij attach -c"
alias ze="zellij edit"
alias zlg="zellij run -f -- lazygit"
alias zr="zellij run -f"
alias zri="zellij run -i"
alias ur="uv run"
alias sc="sudo systemctl"
alias sce="sudo systemctl enable --now"
alias scs="systemctl status"
alias oc="opencode"
alias ca="chezmoi apply"
alias cu="chezmoi update -a"
alias di="difit"
alias diw="difit working"
alias dis="difit staged"
alias zj=zellij

alias tz="tv zoxide"
alias tg="tv git-log"

function dib -d "Diff current branch from its base"
    set -l base (git merge-base HEAD @{u} 2>/dev/null; or git merge-base HEAD (git symbolic-ref refs/remotes/origin/HEAD 2>/dev/null | string replace 'refs/remotes/' ''))
    difit @ $base
end

test -e ~/.gen.fish && source ~/.gen.fish

export EDITOR=nvim

export CARGO_TARGET_DIR=$HOME/cargo

fish_add_path --path ~/.local/bin

bind ctrl-shift-w backward-kill-bigword
bind alt-shift-backspace backward-kill-bigword
bind alt-shift-right forward-bigword
bind alt-shift-left backward-bigword

fish_config theme choose "TokyoNight Night"
