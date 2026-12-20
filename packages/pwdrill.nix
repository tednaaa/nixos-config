{
  lib,
  stdenv,
  rustPlatform,
  fetchFromGitHub,
  installShellFiles,
  versionCheckHook,
}:

rustPlatform.buildRustPackage rec {
  pname = "pwdrill";
  version = "0.1.1";

  src = fetchFromGitHub {
    owner = "tednaaa";
    repo = "pwdrill";
    rev = "v${version}";
    hash = "sha256-gFIEXoAbXvNQTdwg3lgCa1hlQgYt20TAqRYPzdnWuBQ=";
  };

  cargoHash = "sha256-jC3FGPjg28K5Nt+c/cgQt6vv0P9h7yBWubep7w9N/SU=";

  nativeBuildInputs = [ installShellFiles ];

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd pwdrill \
      --bash <($out/bin/pwdrill --completions bash) \
      --fish <($out/bin/pwdrill --completions fish) \
      --zsh <($out/bin/pwdrill --completions zsh)
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = with lib; {
    description = "Practice passwords with spaced repetition";
    homepage = "https://github.com/tednaaa/pwdrill";
    changelog = "https://github.com/tednaaa/pwdrill/blob/v${version}/CHANGELOG.md";
    license = licenses.gpl3Only;
    maintainers = [ ];
    mainProgram = "pwdrill";
  };
}
