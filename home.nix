{ config, pkgs, dotfiles, ... }:

{
  home.username = "saurav";
  home.homeDirectory = "/home/saurav";
  home.stateVersion = "26.11";

  # zsh
  home.file.".zshrc".source = "${dotfiles}/.zshrc";

  # zsh plugin
  home.file."antigen.zsh".source = "${dotfiles}/antigen.zsh";

  # tmux
  home.file.".tmux.conf".source = "${dotfiles}/.tmux.conf";
  home.file.".tmux/plugins/tpm" = {
    source = "${dotfiles}/.config/tmux/plugins/tpm";
    recursive = true;
  };


  # ranger
  xdg.configFile."ranger/rc.conf".source = "${dotfiles}/.config/ranger/rc.conf";
  #xdg.configFile."ranger/rc.conf" = {
  #  source = "${dotfiles}/.config/ranger";
  #  recursive = true;
  #};


  # nvim
  xdg.configFile."nvim" = {
    source = "${dotfiles}/.config/nvim";
    recursive = true;
  };


  programs.home-manager.enable = true;
}




