{ pkgs, ... }:
{
    # Picked up by the system vim through its native package support.
    home.file = {
        ".vim/pack/nix/start/vim-airline".source = pkgs.vimPlugins.vim-airline;
        ".vim/pack/nix/start/vim-hybrid-material".source = pkgs.vimPlugins.vim-hybrid-material;
    };
}
