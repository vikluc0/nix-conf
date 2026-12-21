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
      bus=i2c-4
      for i in $(seq 1 30); do
        ls /sys/class/backlight/ddcci* >/dev/null 2>&1 && exit 0
        if [ -e /sys/bus/i2c/devices/$bus ]; then
          echo 0x37 > /sys/bus/i2c/devices/$bus/delete_device 2>/dev/null || true
          echo ddcci 0x37 > /sys/bus/i2c/devices/$bus/new_device 2>/dev/null || true
          sleep 2
          ls /sys/class/backlight/ddcci* >/dev/null 2>&1 && exit 0
        fi
        sleep 2
      done
      exit 1
    '';
  };
}
