{
  lib,
  python3Packages,

  fetchFromGitHub,

  nix-update-script,
}:

python3Packages.buildPythonApplication (finalAttrs: {
  pname = "wyoming-openai";
  version = "0.11.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "roryeckel";
    repo = "wyoming_openai";
    tag = "v${finalAttrs.version}";
    hash = "sha256-hPPCJk4bdBkY7xlKprX3BwtmSvdnK3kdZY/AETyLS9Y=";
  };

  patches = [
    ./pyproject_entrypoint.patch
  ];

  build-system = [
    python3Packages.setuptools
  ];

  pythonRelaxDeps = [
    "openai"
    "wyoming"
    "websockets"
  ];

  dependencies = with python3Packages; [
    openai
    pysbd
    wyoming
    websockets
    yasbd-lib
  ];

  optional-dependencies = with python3Packages; {
    dev = [
      pytest
      pytest-asyncio
      pytest-cov
      pytest-mock
      pytest-timeout
      rapidfuzz
      httpx
    ];
  };

  pythonImportsCheck = [
    "wyoming_openai"
  ];

  nativeCheckInputs = [
    python3Packages.pytestCheckHook
  ]
  ++ finalAttrs.passthru.optional-dependencies.dev;

  disabledTests = [
    "test_debug_log_leaves_out_a_token_at_the_end_of_a_long_websocket_frame[encode]"
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "OpenAI-Compatible Proxy Middleware for the Wyoming Protocol";
    homepage = "https://github.com/roryeckel/wyoming_openai";
    changelog = "https://github.com/roryeckel/wyoming_openai/releases/tag/${finalAttrs.src.tag}";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      jk
    ];
    mainProgram = "wyoming-openai";
  };
})
