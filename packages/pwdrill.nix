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
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "tednaaa";
    repo = "pwdrill";
    rev = "v${version}";
    hash = "sha256-loQvzg2G09uIbS3aHVPSYBpnQFMpVLv4YF2RClTB14c=";
  };

  cargoHash = "sha256-t+fhhJVYRUiRJw/GvZx8eQIAsP1Mk8R0LFBjp9WskfE=";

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
