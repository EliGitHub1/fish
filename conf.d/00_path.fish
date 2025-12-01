function add_to_path
    test -d $argv[1] && fish_add_path --path $argv[1]
end

set linuxbrew_dir /home/linuxbrew/
add_to_path /home/linuxbrew/.linuxbrew/bin
add_to_path ~/.local/share/nvim/mason/bin
