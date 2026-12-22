{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # chess
    gnome-chess
    stockfish

    # go
    kdePackages.kigo # frontend
    gnugo # engine

    # small gnome games
    gnome-mines
    gnome-klotski
    gnome-sudoku
    gnome-2048
    gnome-nibbles # multiplayer snake
    # todo: explore more!

    lutris
    winetricks

    # a Minecraft launcher (MultiMC fork)
    prismlauncher

    # (formerly minetest)
    # (try the game Glitch!)
    luanti

    # # really cool but too addictive
    # factorio-demo
    # mindustry

    # veloren
    supertuxkart
    supertux
    # the-powder-toy # (really cool 2d sandbox)

    # 0ad
    # hedgewars
    # warzone2100
    # freeciv
  ];
}
