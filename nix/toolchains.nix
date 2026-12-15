{
  perSystem =
    { pkgs, ... }:
    {
      _module.args.toolchains = import ./toolchains { inherit pkgs; };
    };
}
