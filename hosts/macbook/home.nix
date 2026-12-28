{ lib, ... }:

{
  imports = [ ../../modules/home-manager ];

  myModules.home-manager = {
    terminal.enable = true;
  };

  home.stateVersion = "26.11";

  programs.ghostty = {
    package = lib.mkForce null;
    settings = {
      font-size = 15;
      window-padding-x = "4,0";
      window-padding-y = "12,4";
    };
  };
}
