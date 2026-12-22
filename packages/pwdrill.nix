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
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "tednaaa";
    repo = "pwdrill";
    rev = "v${version}";
    hash = "sha256-0Ia1B4kvw9Mre721VTqLS5kmbqLoCRFEGwU52L7ItX8=";
  };

  cargoHash = "sha256-v6hSM1XG572SiTKcFvNtNCYtg7xVpoSieYapy42HyPU=";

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
