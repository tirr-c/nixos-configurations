{ config, lib, ... }:

{
  programs.herdr.core = {
    enable = true;
    settings = {
      shell = [(lib.getExe config.programs.zsh.package) "-l"];
      restore_screen = true;
    };
  };

  programs.pi-coding-agent.context = lib.mkAfter (builtins.readFile ./context.md);

  xdg.configFile = {
    "herdr-core/templates/implementer.md".source = ./templates/implementer.md;
    "herdr-core/templates/planner.md".source = ./templates/planner.md;
    "herdr-core/templates/researcher.md".source = ./templates/researcher.md;
    "herdr-core/templates/reviewer.md".source = ./templates/reviewer.md;
    "herdr-core/templates/tester.md".source = ./templates/tester.md;
    "herdr-core/templates/writer.md".source = ./templates/writer.md;
  };
}
