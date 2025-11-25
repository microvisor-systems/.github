{
  lib,
  pkgs,
  config,
  inputs,
  ...
}:

{
  imports = [
    ./env.nix
    ./scripts.nix
    ./packages.nix
    ./services.nix
    ./languages.nix
    ./processes.nix
  ];

  enterShell = ''
    hello         # Run scripts directly
    git --version # Use packages
  '';

  # tasks = {
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };

  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';
}
