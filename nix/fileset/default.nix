{ lib }:
let
  select = import ./select.nix { inherit lib; };

  predicates = lib.concatMapAttrs (
    file: _:
    lib.optionalAttrs (lib.hasSuffix ".nix" file && file != "default.nix" && file != "select.nix") {
      ${lib.removeSuffix ".nix" file} = import (./. + "/${file}") { inherit select; };
    }
  ) (builtins.readDir ./.);

  named = {
    # `swift build` still resolves the test targets declared in `Package.swift`,
    # and SwiftPM refuses to load the package when a declared test directory is
    # missing, so `Tests/` belongs here with `Sources/`.
    swiftSources =
      path:
      lib.fileset.unions [
        (predicates.packageSwift path)
        (predicates.swift (path + "/Sources"))
        (predicates.swift (path + "/Tests"))
      ];
  };
in
predicates // named
