# my-package/default.nix
{ stdenv, writeText }:

stdenv.mkDerivation {
  name = "my-hello-package";
  version = "1.0";

  # We don't have external sources, so use a dummy source
  src = writeText "dummy-source" "";

  # The build process creates a simple executable shell script
  installPhase = ''
    mkdir -p $out/bin
    cat > $out/bin/my-hello << EOF
    #!${stdenv.shell}
    echo "Hello from my-hello-package!"
    EOF
    chmod +x $out/bin/my-hello
  '';
}
