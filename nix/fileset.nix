{
  perSystem =
    { pkgs, ... }:
    {
      _module.args.fileset = import ./fileset { inherit (pkgs) lib; };
    };
}
