{ inputs, pkgs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      ferium = final.callPackage ../packages/ferium { };
      crawl = final.callPackage ../packages/crawl { };
      fastmail-desktop = final.callPackage ../packages/fastmail-desktop { };
      # vim-hypr-nav = final.callPackage ../packages/vim-hypr-nav { };
      waybar = prev.waybar.overrideAttrs (old: {
        version = "0.16.0";
        src = pkgs.fetchFromGitHub {
          owner = "alexays";
          repo = "waybar";
          rev = "ecbd887aa8ce9f88525805e1df4c062003e87f91";
          hash = "sha256-SfJ9AGoOLJyyJWEQPBC4VkYXcMkbXiWBvS+Ac0xR518=";
        };
        nativeBuildInputs = old.nativeBuildInputs ++ [ prev.cmake ];
        buildInputs = old.buildInputs ++ [
          prev.modemmanager
          # final.libcava
        ];
        mesonFlags = old.mesonFlags ++ [ "-Dcava=disabled" ];

      });
    })

    inputs.affinity-nix.overlays.default
  ];
}
