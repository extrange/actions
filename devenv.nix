{ pkgs, ... }:

{
  # prek 0.6.1 registers hooks in Git config on Git >= 2.54 instead of writing
  # hook scripts, so devenv's git-hooks install check ("did not create every
  # expected hook") fails on every fresh checkout and `devenv test` is red.
  # Pin the Python pre-commit runner, which writes hook files as before, until
  # devenv supports config-based hook registration. Same failure and diagnosis:
  # https://github.com/OmerFarukOruc/nixos-config/issues/449
  # Drop this pin once cachix/devenv handles prek >= 0.6.1.
  git-hooks.package = pkgs.pre-commit;

  git-hooks.hooks = {
    trim-trailing-whitespace.enable = true;
    end-of-file-fixer.enable = true;
    check-yaml.enable = true; # Does not validate schema
    check-added-large-files.enable = true;
    check-case-conflicts.enable = true;
    actionlint.enable = true;
    trufflehog.enable = true;
  };
}
