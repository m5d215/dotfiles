{ bash, src, tmuxPlugins }:
tmuxPlugins.mkTmuxPlugin {
    pluginName = "tmux-man";
    version = src.shortRev;
    inherit src;
    rtpFilePath = "tmux-man.tmux";
    # The scripts use associative arrays, which the bash 3.2 of macOS lacks.
    buildInputs = [ bash ];
}
