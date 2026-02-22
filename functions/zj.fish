function zj
    if command -q op
        op run --no-masking -- zellij $argv
    else
        zellij $argv
    end
end
