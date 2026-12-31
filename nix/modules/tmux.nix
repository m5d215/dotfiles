{ pkgs, dotfilesInputs, ... }:
let
    plugins = [
        pkgs.tmuxPlugins.tmux-thumbs
        (pkgs.callPackage ../pkgs/tmux-man.nix { src = dotfilesInputs.tmux-man; })
        pkgs.tmuxPlugins.pain-control
        # On macOS nixpkgs hardcodes reattach-to-user-namespace, which makes the
        # plugin override default-command.
        (pkgs.tmuxPlugins.sensible.overrideAttrs { postInstall = ""; })
    ];
in
{
    # Sourced by .tmux.conf in place of TPM.
    home.file.".config/dotfiles/plugins.tmux.conf".text =
        pkgs.lib.concatMapStrings (plugin: "run-shell ${plugin.rtp}\n") plugins;
}
