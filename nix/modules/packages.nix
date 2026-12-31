{ pkgs, ... }:
{
    # Tools that the files in src/ call. The ones that the zsh setup is built
    # around are in zsh.nix.
    home.packages = [
        pkgs.direnv
        pkgs.eza
        pkgs.gh
        pkgs.git-lfs
        pkgs.jq
        pkgs.nkf
        pkgs.tmux

        # Only under the g-prefixed names, so that they do not shadow the macOS ones.
        pkgs.coreutils-prefixed
        (pkgs.runCommandLocal "gsed" { } ''
            mkdir -p $out/bin
            ln -s ${pkgs.gnused}/bin/sed $out/bin/gsed
        '')
    ];
}
