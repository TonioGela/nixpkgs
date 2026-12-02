{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "todo-txt-rs";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "TonioGela";
    repo = "todo-txt-rs";
    tag = "v${finalAttrs.version}";
    hash = "sha256-YWW7x2w4DF/eAs7Sia6XjSnxRzUgcr9kSbuqgZazmEI=";
  };

  cargoHash = "sha256-mut8duY5Dh7WeEcmcdATNEbhSuU60T8GUcKjelnJm+c=";

  meta = {
    description = "Inline ratatui front-end for todo.txt, synced with git";
    homepage = "https://github.com/TonioGela/todo-txt-rs";
    changelog = "https://github.com/TonioGela/todo-txt-rs/releases/tag/v${finalAttrs.version}";
    license = lib.licenses.mit;
    mainProgram = "todo";
    maintainers = with lib.maintainers; [ toniogela ];
  };
})
