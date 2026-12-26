{ pkgs, ... }:

{
  home.packages = with pkgs; [
    nixfmt
  ];

  programs.vscode = {
    enable = true;
    mutableExtensionsDir = false;

    profiles.default = {
      keybindings = [
        {
          key = "alt+left";
          command = "workbench.action.navigateBack";
        }
        {
          key = "alt+right";
          command = "workbench.action.navigateForward";
        }
      ];

      extensions =
        (with pkgs.vscode-extensions; [
          jnoortheen.nix-ide
          ms-python.vscode-pylance
          ms-python.python
          ms-python.debugpy
          ms-toolsai.jupyter
          ms-vscode.cpptools
          ms-vscode.cmake-tools
          ms-vscode.cpptools-extension-pack
          ms-vscode-remote.remote-ssh
          ms-vscode-remote.remote-ssh-edit
          ritwickdey.liveserver
          mshr-h.veriloghdl
          tamasfe.even-better-toml
          mechatroner.rainbow-csv
          daohong-emilio.yash
        ])
        ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
          {
            name = "tabout";
            publisher = "albert";
            version = "0.2.2";
            sha256 = "sha256-s306AHMkUFPaG7ISIr0RscK/k6OVtniIG1CQprBx+cY=";
          }
          {
            name = "pioasm";
            publisher = "chris-hock";
            version = "1.0.0";
            sha256 = "sha256-OPDqDBefXQeRPqk24LoJ+wXsCvGO6bgJThRaeOZi5yY=";
          }
          {
            name = "cool-language-support";
            publisher = "Linhan";
            version = "0.2.0";
            sha256 = "sha256-5AS5BkFf6Lqv3h1KE3OYrPt6sZajqs6P//W6OFywTn4=";
          }
          {
            publisher = "nbdiff-local";
            name = "nbdiff-text";
            version = "0.1.1";
            vsix = ./extensions/nbdiff-text-0.1.1.vsix;
          }
        ];

      userSettings = {
        "chat.disableAIFeatures" = true;
        "editor.fontFamily" = "'JetBrainsMono Nerd Font', monospace";
        "editor.fontLigatures" = true;
        "editor.mouseWheelScrollSensitivity" = 2;
        "window.zoomLevel" = 1;
        "notebook.diff.ignoreMetadata" = true;
        "notebook.diff.ignoreOutputs" = true;
        "nix.formatterPath" = "${pkgs.nixfmt}/bin/nixfmt";
        "editor.formatOnSave" = true;
        "remote.SSH.path" = "${pkgs.openssh}/bin/ssh";
        "remote.SSH.defaultExtensions" = [
          "jnoortheen.nix-ide"
          "ms-python.vscode-pylance"
          "ms-python.python"
          "ms-python.debugpy"
          "ms-toolsai.jupyter"
          "ms-vscode.cpptools"
          "ms-vscode.cmake-tools"
          "mshr-h.veriloghdl"
          "tamasfe.even-better-toml"
          "chris-hock.pioasm"
          "daohong-emilio.yash"
          "Linhan.cool-language-support"
        ];
        "[nix]" = {
          "editor.defaultFormatter" = "jnoortheen.nix-ide";
        };
      };
    };
  };
}
