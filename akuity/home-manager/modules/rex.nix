{ ... }:

{
  # Rex ships as a macOS app, not from nixpkgs, so home-manager owns only its
  # config file. Rex reads ~/.config/rex/init.lua.
  xdg.configFile."rex/init.lua".source = ./rex.lua;
}
