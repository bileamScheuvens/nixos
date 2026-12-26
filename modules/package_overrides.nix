{ ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      ferium = final.callPackage ../packages/ferium { };
      # fastmail-desktop = final.callPackage ../packages/fastmail-desktop { };
      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
        (pyfinal: pyprev: {
          pykeepass = pyprev.pykeepass.overridePythonAttrs (old: {
            doCheck = false;
          });
        })
      ];
    })
  ];
}
