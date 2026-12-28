echo "update flake___________"
nix flake update dotfiles --flake .

echo "rebuilding_____________"
sudo nixos-rebuild switch --flake .#homeserver
