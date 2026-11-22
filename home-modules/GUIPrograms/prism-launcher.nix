{ pkgs, ... }:

{
    programs.prismlauncher = {
      enable = true;
      extraPackages = with pkgs; [
        temurin-bin-8
      ];
    };
}
