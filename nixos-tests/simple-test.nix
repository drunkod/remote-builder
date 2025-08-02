# nixos-tests/simple-test.nix
{ nixpkgs, package-to-test }:

let
  pkgs = import nixpkgs { system = "x86_64-linux"; };
in
import (nixpkgs + "/nixos/tests/make-test-python.nix") ({
  name = "simple-vm-test";
  nodes.machine = { ... }: {
    # Install our custom package into the VM's environment
    environment.systemPackages = [ package-to-test ];
  };

  # This is the Python script that runs on the host to control the VM
  testScript = ''
    start_all()
    machine.wait_for_unit("multi-user.target")

    # Run the command from our package inside the VM and check its output
    output = machine.succeed("my-hello")[0]
    assert "Hello from my-hello-package!" in output, "The command output was not as expected"
  '';
})
