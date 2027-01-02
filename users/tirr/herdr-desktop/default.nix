{ ... }:

{
  programs.herdr.desktop = {
    enable = true;
    mutableSettings = true;

    settings = {
      appearance = "dark";
      theme = "tirrcolo";

      font = "Cascadia Mono NF";
      font_ligatures = false;
      font_size = 14;
      font_weight = 500;

      telemetry = false;

      layouts = {
        compact = {
          space_marks = "letter";
        };
      };
    };
  };

  # Snapshot of colors/tirr.lua with g:tirrcolo_p3 = 0 (sRGB).
  xdg.configFile."herdr-app/themes/tirrcolo.json".text = builtins.toJSON {
    background = "#1f1f1f";
    foreground = "#cecece";
    selection = "#004635";
    cursor = "#cecece";
    ansi = [
      "#2b2b2b" "#e5848c" "#75b168" "#c9983f"
      "#6ca4eb" "#cf88c8" "#00b5b5" "#b7b7b7"
      "#4a4a4a" "#feb9bd" "#acd5a3" "#e6c58f"
      "#a8ceff" "#ecbbe7" "#86d8d7" "#e8e8e8"
    ];
  };

  xdg.configFile."herdr-app/layouts/compact.json".source = ./layouts/compact.json;
}
