{ lib, rustPlatform, src }:
let
    inherit (lib.importTOML "${src}/Cargo.toml") package;
in
rustPlatform.buildRustPackage {
    pname = package.name;
    inherit (package) version;
    inherit src;
    cargoLock.lockFile = "${src}/Cargo.lock";
    meta = {
        inherit (package) description;
        homepage = "https://github.com/m5d215/${package.name}";
        mainProgram = package.name;
    };
}
