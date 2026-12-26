{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  setuptools-scm,
  cached-property,
  nix-update-script,
}:

buildPythonPackage (finalAttrs: {
  pname = "retrie";
  version = "0.3.1";
  # pyproject = false;
  format = "setuptools";

  src = fetchFromGitHub {
    owner = "ddelange";
    repo = "retrie";
    tag = finalAttrs.version;
    hash = "sha256-ofXsNQhOrJrRGlI5E/gbjUQdVMKbHxDxWd94SHir3Js=";
  };

  postPatch = ''
    rm -rf Makefile
    sed -i '/setuptools_scm<7/d' setup.py
  '';

  build-system = [
    setuptools
    setuptools-scm
  ];
  nativeBuildInputs = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    cached-property
  ];

  pythonImportsCheck = [
    "retrie"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Efficient Trie-based regex unions for blacklist/whitelist filtering and one-pass mapping-based string replacing";
    homepage = "https://github.com/ddelange/retrie";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
  };
})
