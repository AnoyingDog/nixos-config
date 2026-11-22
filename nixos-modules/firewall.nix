{
  networking.firewall = {
    enable = true;
    allowedUDPPorts = [ 3478 4379 4380 ];

    allowedUDPPortRanges = [
    { from = 27015; to = 27050; }
    ];

    allowedTCPPortRanges = [
    { from = 27015; to = 27050; }
    ];

    checkReversePath = "loose";
  };
}
