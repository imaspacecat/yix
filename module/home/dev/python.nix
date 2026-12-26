{ pkgs, ... }:

{
  home.packages = with pkgs; [
    uv
    (python312.withPackages (ps: [ ps.ipykernel ps.jupyter ]))
    ruff
    libnotify
  ];
}
