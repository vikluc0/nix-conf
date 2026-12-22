{
  pkgs,
  lib,
  ...
}: let
  user = "vikluc0";

  alert = pkgs.writeShellScript "virus-alert" ''
    uid=$(${pkgs.coreutils}/bin/id -u ${user})
    /run/wrappers/bin/sudo -u ${user} \
      DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$uid/bus \
      ${pkgs.libnotify}/bin/notify-send -u critical \
      "Virus detected" "$CLAM_VIRUSEVENT_VIRUSNAME in $CLAM_VIRUSEVENT_FILENAME"
  '';
in {
  services.clamav = {
    updater.enable = true;
    daemon.enable = true;
    daemon.settings = {
      LocalSocket = "/run/clamav/clamd.ctl";
      OnAccessIncludePath = "/home";
      OnAccessExcludeUname = "clamav";
      OnAccessPrevention = false;
      VirusEvent = "${alert}";
    };
  };

  security.sudo.extraRules = [
    {
      users = ["clamav"];
      runAs = user;
      commands = [
        {
          command = "${pkgs.libnotify}/bin/notify-send";
          options = ["NOPASSWD" "SETENV"];
        }
      ];
    }
  ];

  systemd.services.clamav-clamonacc = {
    description = "ClamAV on-access scanner";
    after = ["clamav-daemon.service"];
    requires = ["clamav-daemon.service"];
    wantedBy = ["multi-user.target"];
    startLimitIntervalSec = 300;
    startLimitBurst = 20;
    serviceConfig = {
      TimeoutStartSec = 150;
      ExecStartPre = "${pkgs.bash}/bin/bash -c 'for i in $(seq 1 60); do [ -S /run/clamav/clamd.ctl ] && exit 0; sleep 2; done; exit 1'";
      ExecStart = "${pkgs.clamav}/bin/clamonacc --foreground --fdpass --config-file=/etc/clamav/clamd.conf";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };

  systemd.services.clamav-daemon = {
    after = lib.mkForce [];
    wants = lib.mkForce [];
  };
}
