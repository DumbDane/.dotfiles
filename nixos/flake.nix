{
  description = "My Dendritic Flake";

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05"; # github:NixOS/nixpkgs/nixos-26.05
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable"; # github:NixOS/nixpkgs/nixos-unstable
    # nixpkgs-darwin.url = "nixpkgs/nixpkgs-26.05-darwin"; # github:NixOS/nixpkgs/nixpgs-26.05-darwin
    nixpkgs-darwin.url = "nixpkgs/nixpkgs-unstable";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs-darwin";
    };

    nix-homebrew.url = "github:zhaofengli-wip/nix-homebrew";
    mac-app-util.url = "github:hraban/mac-app-util";

    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";

    # For Niri
    wrapper-modules = {
      url = "github:BirdeeHub/nix-wrapper-modules";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    luciole.url = "github:noctalia-dev/luciole/cachix";
  };

}
