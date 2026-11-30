{ assets, ... }:

{
  programs.starship = {
      enable = true;
      enableFishIntegration = true;
  };

  xdg.configFile."starship.toml".source = "${assets.configFiles}/starship.toml";
}
