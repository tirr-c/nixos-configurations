{ config, inputs, pkgs, ... }:

let
  pkgsUnstable = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
  };

  pi-coding-agent = pkgsUnstable.pi-coding-agent;
in

{
  imports = [
    ../../modules/herdr-core.nix
    ../../modules/herdr-desktop.nix

    ../../users/tirr/config.nix
    ../../users/tirr/herdr-core
    ../../users/tirr/pi
  ];

  home.packages = (with pkgs; [
    calibre
    deadbeef
    ffmpeg-full
    google-cloud-sdk
    intellij-idea
    krita
    libjxl-dev
    loupe
    mpv
    prismlauncher
    ungoogled-chromium
    uv
  ]) ++ [
    pkgsUnstable.vesktop
  ];

  home.language.base = "ko_KR.UTF-8";

  fonts.fontconfig = {
    enable = true;
    defaultFonts = import ../profiles/default-fonts.nix;
  };

  programs.alacritty = {
    enable = true;
    settings = {
      window.dimensions = {
        lines = 40;
        columns = 120;
      };
      window.padding = {
        x = 4;
        y = 4;
      };
      window.dynamic_padding = true;

      font.size = 12;

      colors = {
        normal = {
          black = "#2b2b2b";
          red = "#e5848c";
          green = "#75b168";
          yellow = "#c9983f";
          blue = "#6ca4eb";
          magenta = "#cf88c8";
          cyan = "#00b5b5";
          white = "#b7b7b7";
        };
        bright = {
          black = "#4a4a4a";
          red = "#feb9bd";
          green = "#acd5a3";
          yellow = "#ffd787";
          blue = "#a8ceff";
          magenta = "#ecbbe7";
          cyan = "#86d8d7";
          white = "#e8e8e8";
        };

        primary = {
          foreground = "#cecece";
          bright_foreground = "#e8e8e8";
          background = "#1f1f1f";
        };

        cursor = {
          text = "#1f1f1f";
          cursor = "#cecece";
        };
      };

      keyboard.bindings = [
        {
          mods = "Alt";
          key = "Enter";
          action = "ToggleFullscreen";
        }
      ];
    };
  };

  programs.herdr.core.package = pkgsUnstable.herdr-core;

  programs.pi-coding-agent = {
    enable = true;
    package = pi-coding-agent;
    extraPackages = [
      pkgs.nodejs
      pkgs.python3
      pkgs.bubblewrap
      pkgs.wl-clipboard
    ];
  };

  programs.ssh.enable = true;
  programs.ssh.enableDefaultConfig = false;
  programs.ssh.settings = {
    "*" = {
      IdentityFile = [
        "~/.ssh/id_mldsa44_ed25519"
        "~/.ssh/id_ed25519"
      ];
    };

    "plachta-tirrsmb" = {
      User = "tirrsmb";
      HostName = "plachta.tirr.local";
      IdentityFile = "~/.ssh/tirrsmb";
    };
  };

  xdg.configFile."rclone/plachta.conf".text = ''
[plachta]
type = sftp
host = plachta.tirr.local
user = tirrsmb
key_file = ${config.home.homeDirectory}/.ssh/tirrsmb
  '';

  systemd.user.services.rclone-plachta = {
    Unit = {
      Description = "Mount plachta.tirr.local";
      After = ["network-online.target"];
    };

    Service = {
      Type = "notify";
      ExecStartPre = "/run/current-system/sw/bin/mkdir -p %h/lunaere-ssh";
      ExecStart = "${pkgs.rclone}/bin/rclone --config=%h/.config/rclone/plachta.conf --vfs-cache-mode writes --ignore-checksum mount \"plachta:/srv/data\" \"lunaere-ssh\"";
      ExecStop="/run/wrappers/bin/fusermount -u %h/lunaere-ssh/%i";
      Environment = ["PATH=/run/wrappers/bin:$PATH"];
    };

    Install.WantedBy = ["default.target"];
  };
}
