{
  networking.firewall = {
    enable = true;

    allowedUDPPorts = [ 3478 4379 4380 ];

    allowedUDPPortRanges = [
    { from = 27000; to = 27050; }
    { from = 50000; to = 50003; }
    ];

    allowedTCPPortRanges = [
    { from = 27014; to = 27050; }
    ];

    allowedTCPPorts = [ 50050 ];
    checkReversePath = false; # temporarily, for testing
  };
}
