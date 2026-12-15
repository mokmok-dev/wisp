{ pkgs }:
{
  packages = with pkgs; [
    clang
    swift
    swiftPackages.swiftpm
    swift-format
  ];
}
