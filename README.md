# Intro

## Why NixOS?
- I'm tired of managing multiple machines that all share some flaws:
  - Configuration drift. I've tried documentating all steps, scripting and ansible. But since my discipline is lacking this always becomes stale over time.
  - Dependency hell. Sooner or later all my apt/dnf/pip installs bites me in the ass. 
  - Broken upgrades. If it's not the dependency parts, somehow a upgrade every now and then will brick the server, or fail halfway through and leave the system in an unusable state. Nix has atomic upgrades with rollbacks if it goes sideways.
 
## Getting started

### Structure
```bash
nixos-conf/
├── assets 
│   └── kanagawa
├── hosts 
│   ├── gamestation
│   ├── gui-test
│   ├── ideapad
│   ├── server-test
│   ├── thinkpad
│   └── workstation
├── modules
│   ├── home-manager
│   ├── shared
│   │   ├── services
│   │   ├── system
│   │   └── ui
│   └── standalone
└── profiles
```
- `/hosts/hostname/configurations.nix`: Imports a profile from `profiles/`. Also makes it possible for each machine to have unique settings.
- `/profiles/[default|default-lite|default-server]`: Imports different configs from `modules/` to make a core configuration.
- `/hosts/hostname/home.nix`: Imports a shared user configuration, which can be split in the future for different user profiles. Also makes it possible for each machine to have unique settings.

- The idea behind this is that I want to manage multiple machines where each machine can share settings, but also have overrides contained in their `hosts/` directory. Whether if it's system configuration, or user configuration with home-manager. 

#### Hosts

| Host | NixOS profile | Home Manager profile | nixpkgs input | Comment |
|------|---------------|----------------------|-----------------|---------|
| workstation | default.nix | shared-home.nix | unstable | Main machine, dual-boot |
| gamestation | none | none | unstable | Main machine, dual-boot. Jovian-nixOS for console experience |
| thinkpad | default.nix | shared-home.nix | unstable | Mobile use |
| server-test | default-server.nix | none | stable | Testing grounds for future servers |
| monitor | default-server.nix | none | stable | Monitoring other hosts |
| gui-test | default-lite.nix | none | stable | Testing grounds for hosts managed for friends/family |
| ideapad | default-lite.nix | none | stable | Managed for family |


### New host
1. Install a new machine
2. Install git on the new machine in `nix-shell -p git`
3. In the repo, create a directory for the new host under `hosts/` with a basic `configurations.nix` (copy an existing one) and remember to copy the existing bootloader options from the new machine here.
4. Copy the existing `hardware-configuration.nix` from the new machine to the repo under `hosts/newhostname/`
5. In the repo, add the host in the `flake.nix` (just copy the part from other host and change hostname)
6. Generate SSH keys and add the public key to `ssh.nix` if needed for public key authentication
7. Commit and push changes
8. On the new machine, clone the repo with `git clone https://github.com/dvardoo/nixos-conf` and from that directory run:
```bash
sudo nixos-rebuild switch --flake .#$newhostname
```


## To do

- [x] Refactor config from configuration.nix
- [x] Add another host
- [x] Add jovian-NixOS
- [ ] Add a server host with some services
- [ ] Migrate services from old hosts
- [x] Add a managed, easy host for friends/family
- [x] Fix autoupgrade 
- [x] Fix auto collect garbage
- [ ] Explore home-manager
- [ ] Configure Cosmic DE
- [ ] Secrets management
