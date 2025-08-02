# Nix Flake with a KVM-dependent Test

This repository provides a simple example of a Nix flake that includes a NixOS VM test. These tests require a system with KVM (Kernel-based Virtual Machine) enabled.

## Purpose

This project demonstrates a common scenario where a remote builder is necessary. If you try to run `nix flake check` on a machine without KVM support (e.g., in most CI/CD environments or a macOS machine), you will get an error similar to this:

```sh
error: Cannot build a derivation for the NixOS test driver:
       required system feature ‘kvm’ is not available on builder
```

## How to Run the Test with a Remote Builder

To successfully run the check, you need to configure a remote builder that has KVM enabled.

### 1. Configure Your Local Machine

Add the following to your `/etc/nix/nix.conf` (for multi-user installs) or `~/.config/nix/nix.conf` (for single-user installs). This tells Nix to use `your-remote-builder` for builds that require the `kvm` feature.

```
# /etc/nix/nix.conf
builders = ssh://user@your-remote-builder x86_64-linux kvm
```

Make sure your local machine's SSH key (usually `/root/.ssh/id_rsa.pub` for the Nix daemon) is in the `authorized_keys` file for `user` on `your-remote-builder`.

### 2. Run the Check

Now, when you run `nix flake check`, Nix will automatically detect that the test requires `kvm` and will send the build task to your configured remote builder.

```sh
nix flake check
```

The build will now succeed, as it is being executed on a machine that meets the system requirements.
