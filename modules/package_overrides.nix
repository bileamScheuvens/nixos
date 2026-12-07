{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      ferium = final.callPackage ../packages/ferium { };
      crawl = final.callPackage ../packages/crawl { };
      # fastmail-desktop = final.callPackage ../packages/fastmail-desktop { };
    })

    inputs.affinity-nix.overlays.default
  ];
}
