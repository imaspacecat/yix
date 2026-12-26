{ pkgs, host, ... }:

let
  script = name: tool: pkgs.writeShellApplication {
    inherit name;
    runtimeInputs = [ pkgs.coreutils tool pkgs.xclip ];
    text = builtins.readFile (../../../scripts + "/${name}");
  };
in
{
  home.packages = [
    (script "cpd" pkgs.findutils)
    (script "screenshot" pkgs.maim)
  ];

  programs.bash = {
    enable = true;
    initExtra = ''
      fv() {
        local file
        file=$(fzf) && vim -- "$file"
      }
    '';
    shellAliases = {
      shell = "nix-shell";
      ll = "ls -la";
      gstat = "printf '\\033[1mStaged changes:\\033[0m\\n'; git diff --staged --stat; printf '\\n\\033[1mUnstaged changes:\\033[0m\\n'; git diff --stat";
      rem = "reminders";
      hourly = "hourly-reminder";
      update = "sudo nixos-rebuild switch --flake .#${host}";
      cb = "xclip -sel clipboard";
      ocaml = "utop";
    };
  };
}
