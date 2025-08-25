{
  description = "Liftbridge-lite Go project with NATS, gRPC, Protobuf support";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = [
            pkgs.go
            pkgs.protobuf
            pkgs.buf
            pkgs.golangci-lint
            pkgs.nats-server
            pkgs.git
            pkgs.cmake
          ];

          shellHook = ''
            export GOPATH=$PWD/.go
            export PATH=$GOPATH/bin:$PATH
            echo "Dev shell ready: Go + Protobuf + NATS"
          '';
        };
      });
}

