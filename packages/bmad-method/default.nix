{ pkgs, sources }:

pkgs.buildNpmPackage {
  inherit (sources.bmad-method) pname src;
  # nvfetcher reports the full tag (vX.Y.Z) as the version.
  version = pkgs.lib.removePrefix "v" sources.bmad-method.version;

  # Updated by scripts/update-deps.sh alongside the version in _sources/generated.nix.
  npmDepsHash = "sha256-Yj6K2AAZz5ArBKR03jIDwQHdD79aL/ULNwosFUdKfGE=";

  dontNpmBuild = true;

  meta = with pkgs.lib; {
    description = "Breakthrough Method for Agile AI-driven Development";
    homepage = "https://github.com/bmad-code-org/bmad-installer";
    license = licenses.mit;
    mainProgram = "bmad-method";
  };
}
