{lib, config, pkgs, ...}:
{
  options.myHost.kavita.enable = lib.mkEnableOption "Enables Kavita";

  config = lib.mkIf config.myHost.kavita.enable {
    services.kavita = {
      enable = true;
      settings = {
        Port = 5000;
        IpAddresses = "0.0.0.0,::";
        TokenKey = "@token_key@";
        KnownProxies = ["127.0.0.1"];
      };
      credentials = {
        token_key = config.age.secrets.kavita.path;
      };
    };

    myHost.cloudflared = {
      enable = true;
      ingress = {"books.computer-day.com" = "http://127.0.0.1:5000";};
    };


    networking.firewall.allowedTCPPorts = [5000];
  };
}
