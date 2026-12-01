{ lib, ... }:

{
  virtualisation = {
    waydroid.enable = true;
    docker = {
      enable = true;
      enableOnBoot = false;
    };

    libvirtd.enable = true;
  };

  systemd.services = {
    waydroid-container.wantedBy = lib.mkForce [ ];
  };
  systemd.sockets.docker.wantedBy = lib.mkForce [ ];
}
