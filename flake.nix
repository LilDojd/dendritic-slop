{
  description = "Home Manager modules, skills, and packages for Claude Code, Pi, and Herdr";

  nixConfig = {
    extra-substituters = [ "https://cache.numtide.com" ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
    ];
  };

  inputs = {
    astral-agent-skills = {
      url = "github:astral-sh/claude-code-plugins";
      flake = false;
    };

    claude-plugins-official = {
      url = "github:anthropics/claude-plugins-official";
      flake = false;
    };

    actionbook-rust-skills = {
      url = "github:actionbook/rust-skills";
      flake = false;
    };

    egm = {
      url = "github:google/elephant-goldfish-model/v0.2.0";
      flake = false;
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };

    herdr-plugin-jj-workspace = {
      url = "github:NathanFlurry/herdr-plugin-jj-workspace";
      flake = false;
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    joelhooks-skills = {
      url = "github:joelhooks/skills";
      flake = false;
    };

    import-tree.url = "github:denful/import-tree";

    leonardomso-rust-skills = {
      url = "github:leonardomso/rust-skills";
      flake = false;
    };

    llm-agents.url = "github:numtide/llm-agents.nix";

    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    narumitw-pi-extensions = {
      url = "github:narumiruna/pi-extensions";
      flake = false;
    };

    ponytail = {
      url = "github:DietrichGebert/ponytail";
      flake = false;
    };

    pi = {
      url = "github:lukasl-dev/pi.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    pi-ask-user = {
      url = "github:edlsh/pi-ask-user";
      flake = false;
    };

    pi-claude-bridge = {
      url = "github:elidickinson/pi-claude-bridge/64679c793a27c32bb6c88d8f5544a2e8bd757e03";
      flake = false;
    };

    pi-jev = {
      url = "github:y0usaf/pi-jev/cae0d673ee9f7af70c1f7e43710ac0041910eec6";
      flake = false;
    };

    pi-jev-compact = {
      url = "github:LilDojd/pi-jev-compact/dfe7d031e03a75dc2c03c6cf34ce1cf040733038";
      flake = false;
    };

    pi-web-access = {
      url = "github:nicobailon/pi-web-access";
      flake = false;
    };

    pydantic-skills = {
      url = "github:pydantic/skills";
      flake = false;
    };

    systems.url = "github:nix-systems/default";

    tsk = {
      url = "github:smarzban/tsk";
      flake = false;
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ (inputs.import-tree ./modules) ];
    };
}
