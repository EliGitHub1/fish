function e --description "Edit file in neovim, reusing parent instance if available"
    if set -q NVIM
        set -l abs_path (realpath $argv[1])
        nvim --server $NVIM --remote $abs_path
    else
        nvim $argv
    end
end
