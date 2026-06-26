{ pkgs, ... }:

{
  env.GREET = "Ultimate Jujutsu Dev Environment";

  packages = [
    pkgs.pakku
  ];

  languages.java = {
    enable = true;
    jdk.package = pkgs.zulu17;
  };
}
