{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./graphics.nix
    ../common.nix
  ];

  home-manager.users.gyk = import ../../home;

  networking.hostName = "gy7";

  # ensures I'm offline past 21:00
  systemd.timers."daily-shutdown" = {
   wantedBy = [ "timers.target" ];
   timerConfig = {
     OnCalendar = "*-*-* 21,22,23:00,30";
     Persistent = true;
   };
  };
  systemd.services."daily-shutdown" = {
    description = "Daily shutdown";
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.systemd}/bin/systemctl poweroff";
    };
  };

  system.stateVersion = "26.05";
}
