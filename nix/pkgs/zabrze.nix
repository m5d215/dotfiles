{ lib, rustPlatform, src, zsh }:
rustPlatform.buildRustPackage {
    pname = "zabrze";
    version = (lib.importTOML "${src}/Cargo.toml").package.version;
    inherit src;
    cargoLock.lockFile = "${src}/Cargo.lock";
    nativeCheckInputs = [ zsh ];
    meta = {
        description = "ZSH abbreviation expansion plugin";
        homepage = "https://github.com/Ryooooooga/zabrze";
        license = lib.licenses.mit;
        mainProgram = "zabrze";
    };
}
