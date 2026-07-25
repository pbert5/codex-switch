{
  lib,
  python3Packages,
}:

python3Packages.buildPythonApplication {
  pname = "codex-switch";
  version = "0.1.0";
  pyproject = true;

  src = ./.;

  build-system = [
    python3Packages.setuptools
  ];

  pythonImportsCheck = [ "codex_switch.cli" ];

  meta = {
    description = "Switch Codex auth profiles using the Codex Switch shared file store";
    mainProgram = "codex-switch";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix ++ lib.platforms.darwin;
  };
}
