{ pkgs, inputs, ... }:

let
  upstream = inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.codex;

  kicad-happy = pkgs.fetchFromGitHub {
    owner = "aklofas";
    repo = "kicad-happy";
    rev = "06840467ad0f5d76af45f64449b1f5ecb10f052f";
    hash = "sha256-nnlQ3wNipgi5X+fimRlgzKXyTMOypR7Sw3JzlTpt0hg=";
  };

  codex = pkgs.runCommand "codex-${upstream.version}-fixed" {
    nativeBuildInputs = [ pkgs.makeWrapper ];
    meta = upstream.meta;
    inherit upstream;
    inherit (pkgs) ripgrep bubblewrap;
  } (builtins.readFile ../../../scripts/build-codex);
in
{
  home.packages = [
    pkgs.ngspice
    pkgs.poppler-utils
  ];

  programs.codex = {
    enable = true;
    package = codex;
    skills = "${kicad-happy}/skills";
  };
}
