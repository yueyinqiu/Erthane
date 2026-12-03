{ ... }:
{
  boot.zswap.enable = true;

  swapDevices = [
    {
      device = "/swapfile";
      options = [ "discard" ];
      size = 16 * 1024;
    }
  ];
}
