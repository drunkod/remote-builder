# flake.nix
{
  description = "A simple flake with a NixOS VM test requiring KVM";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }:
    let
      # System we are building for
      system = "x86_64-linux";

      # Get nixpkgs for our system
      pkgs = import nixpkgs {
        inherit system;
      };

      # Define our custom package
      my-hello-package = pkgs.callPackage ./my-package/default.nix { };

    in
    {
      # A simple package output
      packages.${system}.default = my-hello-package;

      # The NixOS VM test that requires KVM
      nixosTests.default = import ./nixos-tests/simple-test.nix {
        inherit nixpkgs;
        package-to-test = my-hello-package;
      };

      # The 'check' that will run the NixOS test
      checks.${system}.default = self.nixosTests.${system}.default;
    };
}
