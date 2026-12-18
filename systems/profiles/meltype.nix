{ inputs, pkgs, ... }:

{
  nixpkgs.overlays = [inputs.meltype.overlays.default];

  nix.settings = {
    extra-substituters = ["https://meltype.cachix.org"];
    extra-trusted-public-keys = ["meltype.cachix.org-1:6ebYVEN5YbzCI65/He8QbjiSzZPI7tkwni3E3kky9ao="];
  };

  i18n.inputMethod = {
    fcitx5.addons = [pkgs.fcitx5-meltype];
    ibus.engines = [pkgs.ibus-engines.meltype];
  };
}
