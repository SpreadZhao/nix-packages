{ pkgs }:

{
  bili23-downloader = pkgs.callPackage ./bili23-downloader { };
  clash-verge-rev = pkgs.callPackage ./clash-verge-rev { };
  feilian = pkgs.callPackage ./feilian { };
  micyou-cli = pkgs.callPackage ./micyou-cli { };
  nyxt = pkgs.callPackage ./nyxt { };
  opentypeless = pkgs.callPackage ./opentypeless { };
  psst-auth = pkgs.callPackage ./psst-auth { };
  shmooz = pkgs.callPackage ./shmooz { };
}
