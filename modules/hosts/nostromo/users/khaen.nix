{
  inputs,
  ...
}:
{
  flake.modules.nixos.nostromo =
    { pkgs, ... }:
    {
      imports =
        with inputs.self.modules.nixos;
        with inputs.self.factory;
        [
          khaen
          android-studio
          games
          osu-lazer
          ( actual-budget "nostromo.tail004be.ts.net" )
        ]
        ++ [ inputs.home-manager.nixosModules.home-manager ];

      home-manager.users.khaen = {
        imports = with inputs.self.modules.homeManager; [
          zed
          zen
          development
          communication
          spicetify
          productivity
          network-toolkit
          syncthing
        ];

        home.packages = with pkgs; [
          qbittorrent
          chromium
          #sonobus
          reaper
          yabridge
          yabridgectl
          wineWow64Packages.waylandFull
          xpipe
          bottles
          steam-run
          calibre
          ltspice
          obs-studio
          kdePackages.kdenlive
          xournalpp
        ];

        services.easyeffects.enable = true;

        home.stateVersion = "26.05";
      };
    };
}
