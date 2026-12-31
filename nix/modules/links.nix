{ config, lib, ... }:
let
    # Link straight to the checkout rather than to a copy in the store, so that
    # edits take effect without a switch.
    link = path: {
        source = config.lib.file.mkOutOfStoreSymlink "${config.dotfiles.root}/src/${path}";
    };
in
{
    options.dotfiles.root = lib.mkOption {
        type = lib.types.str;
        default = "${config.home.homeDirectory}/src/github.com/m5d215/dotfiles";
        description = "Absolute path of the dotfiles checkout.";
    };

    config.home.file = lib.genAttrs [
        ".config/direnv"
        ".config/ghostty"
        ".config/git"
        ".config/karabiner"
        ".config/markdown-browser"
        ".config/zabrze"
        ".zsh/functions"
        ".zsh/.zshenv"
        ".zsh/.zshrc"
        "bin"
        ".bash_profile"
        ".bashrc"
        ".tmux.conf"
        ".vimrc"
        ".zshenv"
    ] link // {
        ".editorconfig" = link ".editorconfig4";
    };
}
