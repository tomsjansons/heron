# Agent notes

## Releases and commit messages

Every merge to `main` is released by `.github/workflows/release.yml`: it bumps the version, tags
`vX.Y.Z`, publishes a GitHub release (tarball, Arch package, PKGBUILD) and commits the new version
(Cargo.toml, Cargo.lock, `pkg/arch/PKGBUILD`, `pkg/arch/.SRCINFO`) back to `main`.

The bump is read from the commit messages since the last tag (merge commits included, so a PR
title counts too):

- `#major`: an incompatible change (CLI commands and output, config, the socket protocol).
- `#minor`: a new feature or user-visible behaviour.
- neither: a patch release (fixes, refactors, docs, tests).

So when you write a commit message or a PR title for a feature, put `#minor` at the end of its
subject line (`discord: thread unreads #minor`); for a breaking change, `#major`. Leave both out for
fixes and internal work. Don't edit the version in `Cargo.toml` or `pkg/arch/` by hand.
