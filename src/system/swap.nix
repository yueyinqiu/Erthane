{ ... }:
{
  boot.zswap.enable = true;

  swapDevices = [
    {
      device = "/swapfile";
      options = [ "discard" ];
      size = 32 * 1024;
    }
  ];
}
