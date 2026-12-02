{
  pkgs,
  host,
  lib,
  inputs,
  ...
}: {
  imports = [
    ../optional
    ./agenix.nix
    ./neovim.nix
  ];

  nixpkgs.overlays = [inputs.nur.overlays.default];

  # ========== MISC CONFIG ========== #

  nix.settings.experimental-features = ["nix-command" "flakes"]; # enables flakes :)
  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = host.system;
  nixpkgs.config.permittedInsecurePackages = ["electron-39.8.10"]; # end of life reached for this
  programs.nix-ld.enable = true;

  # ========== BOOT ========== #

  boot.loader.systemd-boot.enable = lib.mkDefault true;
  boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;

  # ========== HARDWARE ========== #

  # sound
  services.pulseaudio.enable = false;

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    audio.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    wireplumber.enable = true;
  };

  # adds support for yubikey
  services.udev.packages = [pkgs.libfido2];

  # ========== LOCALE & TIME ========== #

  time.timeZone = "America/Los_Angeles";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # ========== NETWORK ========== #
  
  services.resolved.enable = true;
  networking = {
    hostName = host.name;
    extraHosts = "10.0.0.213 optiplex";
    nameservers = [ "75.75.75.75" "75.75.76.76" "1.1.1.1" ];
    resolvconf.useLocalResolver = false;
    networkmanager.enable = true;
    wireless.enable = true;
    enableIPv6 = false;
  };
  services.gvfs = {
    enable = true;
    package = pkgs.gnome.gvfs;
  };

  services.openssh = {
    enable = true;
  };

  # ========== OPTIMIZATION ========== #

  # Auto garbage collect 
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
    persistent = true;
    randomizedDelaySec = "45min";
  };

  # Optimzes the store by hard linking equivalent files automatically
  nix.settings.auto-optimise-store = true;

  # Frees Memory durring builds when low on space
  nix.settings.min-free = 5 * 1024 * 1024 * 1024;
  nix.settings.max-free = 20 * 1024 * 1024 * 1024;
}
