{ config, inputs, pkgs, ... }:

let
  frostracker = pkgs.callPackage ../../packages/frostracker {
    appSrc = inputs.frostracker;
    npmDepsHash = "sha256-xLUPn4JPM2MC9N6tY8RvsB9AFTBo12nuK/QsWlU1Xfo=";
  };
  port = config.services.frostracker.port;

  hostname = "frosthaven.veritas.tirr.network";
in

{
  services.frostracker = {
    enable = true;
    package = frostracker;
  };

  services.caddy.virtualHosts.${hostname} = {
    useACMEHost = hostname;
    extraConfig = ''
      reverse_proxy localhost:${toString port}
    '';
  };

  security.acme.certs.${hostname} = {};
}
