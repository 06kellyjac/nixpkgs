{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  wheel,
  regex,
  retrie,
  nix-update-script,
}:

buildPythonPackage (finalAttrs: {
  pname = "yasbd-lib";
  version = "1.1.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "speedyk-005";
    repo = "yasbd-lib";
    tag = "v${finalAttrs.version}";
    hash = "sha256-RJ1dN/2vufGrTXWUHb24ZNvT5age8Kj+Qktu1DeV750=";
  };

  build-system = [
    setuptools
    wheel
  ];

  dependencies = [
    regex
    retrie
  ];

  pythonImportsCheck = [
    "yasbd"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A multilingual, rule-based sentence boundary detector (sentence splitter) with streaming support, custom language packs, and a drop-in pysbd adapter; delivering faster, more accurate segmentation";
    homepage = "https://github.com/speedyk-005/yasbd-lib";
    changelog = "https://github.com/speedyk-005/yasbd-lib/blob/${finalAttrs.src.rev}/CHANGELOG.md";
    license = lib.licenses.mpl20;
    maintainers = with lib.maintainers; [ ];
  };
})
