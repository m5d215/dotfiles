{
    imports = [
        ./links.nix
        ./zsh.nix
        ./tmux.nix
        ./vim.nix
    ];

    # Provides the home-manager command (generations, uninstall).
    programs.home-manager.enable = true;
}
