# https://search.nixos.org/options 

{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];


  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "homeserver";

  networking.networkmanager.enable = true;
  time.timeZone = "Asia/Dhaka";
  i18n.defaultLocale = "en_US.UTF-8";

  programs.zsh.enable = true;
  programs.tmux.enable = true;

  # users 
  users.groups.users = {
    gid = lib.mkForce 984;
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.saurav = {
    isNormalUser = true;
    uid = 1000;
    shell = pkgs.zsh;
    group = "users";
    extraGroups = [ "wheel" "docker" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };

  hardware.intel-gpu-tools.enable = true;

  # https://search.nixos.org/packages
  environment.systemPackages = with pkgs; [
    vim
    wget
    docker-compose
    ranger
    git
    git-credential-manager
    zsh
    tmux
    smartmontools

    # neovim and its dependencies
    neovim
    tree-sitter
    gnumake
    gcc
    fzf
    ripgrep
    fd
  ];

  programs.git = {
    enable = true;
    config = {
      credential.helper = "manager";
      credential.credentialStore = "cache";
    };
  };
  
  virtualisation.docker.enable = true;

  # Enable the OpenSSH daemon.
  services.openssh.enable = true;


  system.stateVersion = "26.11";

}




