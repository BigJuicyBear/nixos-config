{ pkgs, ... }:
{
  # Dispositivos observados: receptor 1K, R1 Pro por cable y receptor 4K.
  # TAG uaccess grants access to the active local desktop session.
  services.udev.packages = [ (pkgs.writeTextFile {
    name = "atk-hub-udev-rules";
    destination = "/lib/udev/rules.d/69-atk-hub.rules";
    text = ''
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3554", ATTRS{idProduct}=="f58a", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="3554", ATTR{idProduct}=="f58a", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="1272", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="373b", ATTR{idProduct}=="1272", TAG+="uaccess"
    SUBSYSTEM=="hidraw", ATTRS{idVendor}=="373b", ATTRS{idProduct}=="11a9", TAG+="uaccess"
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="373b", ATTR{idProduct}=="11a9", TAG+="uaccess"
    '';
  }) ];
}
