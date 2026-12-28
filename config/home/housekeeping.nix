{pkgs, ...}: {
  systemd.user.services.housekeeping-nix = {
    Unit = {
      Description = "Run nix-collect-garbage";
    };

    Service = {
      Type = "oneshot";
      ExecStart = pkgs.writeShellScript "housekeeping-nix" ''
        set -e
        ${pkgs.nix}/bin/nix-collect-garbage --delete-older-than 14d
        ${pkgs.nix}/bin/nix store optimise
      '';
    };
  };

  systemd.user.timers.housekeeping-nix = {
    Unit = {
      Description = "Weekly Nix garbage collection";
    };

    Timer = {
      OnCalendar = "weekly";
      Persistent = true;
    };

    Install = {
      WantedBy = ["timers.target"];
    };
  };
}
