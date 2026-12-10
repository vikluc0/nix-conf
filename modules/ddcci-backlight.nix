{pkgs, ...}: {
  systemd.services.ddcci-attach = {
    description = "Attach ddcci backlight to external monitor";
    wantedBy = ["multi-user.target"];
    after = ["systemd-modules-load.service"];
    path = [pkgs.kmod pkgs.coreutils];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      modprobe ddcci_backlight
      for i in $(seq 1 30); do
        if [ -e /sys/bus/i2c/devices/i2c-3 ]; then
          echo 0x37 > /sys/bus/i2c/devices/i2c-3/delete_device 2>/dev/null || true
          echo ddcci 0x37 > /sys/bus/i2c/devices/i2c-3/new_device 2>/dev/null || true
          sleep 2
          ls /sys/class/backlight/ddcci* >/dev/null 2>&1 && exit 0
        fi
        sleep 2
      done
      exit 1
    '';
  };
}
