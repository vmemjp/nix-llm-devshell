{
  description = "Project-only devshell with claude-code, codex, gemini-cli";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    llm-agents.url = "github:numtide/llm-agents.nix";
    llm-agents.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, llm-agents, ... }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true; # claude-code 用
      };
      agents = llm-agents.packages.${system};
    in
    {
      devShells.${system}.default = pkgs.mkShell {
        packages = [
          agents.claude-code
          agents.codex
          agents.gemini-cli
        ];
      };
    };
}
