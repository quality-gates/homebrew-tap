# quality-gates Homebrew tap

This tap distributes stable, immutable releases of the `quality-gates` mess
detectors and mutation testing tools.

## Install

Install any CLI directly from the tap:

```bash
brew install quality-gates/tap/messcript
brew install quality-gates/tap/messfsharp
brew install quality-gates/tap/messgo
brew install quality-gates/tap/messharp
brew install quality-gates/tap/messpy
brew install quality-gates/tap/messrust
brew install quality-gates/tap/mutago
brew install quality-gates/tap/mutaswift
```

After `brew tap quality-gates/tap`, the shorter form also works:

```bash
brew install messcript messfsharp messgo messharp messpy messrust mutago mutaswift
```

[mutaswift](https://github.com/quality-gates/mutaswift) builds from source on macOS 14 or later using Xcode 16 or newer. The same source archive serves both Apple silicon and Intel.

Upgrade installed tools with `brew update` followed by `brew upgrade <tool>`.

Each formula is generated from a stable `vMAJOR.MINOR.PATCH` release. The
archive selected for the host architecture is pinned by its SHA-256 checksum.
Formula updates arrive through protected pull requests; the tap does not accept
formula content or download URLs from dispatch callers.

## Maintainers

The `Publish mess formula` workflow records the exact release identity and
deterministic automation branch. Rerun a source repository's `Release` workflow
with the same tag to redispatch a failed publication. Do not delete or change a
valid immutable GitHub release to recover a tap failure.

See the [latest exploratory testing report](docs/exploratory-testing/2026-11-09-homebrew-tap.md)
and the [previous report](docs/exploratory-testing/2026-11-01-homebrew-tap.md)
for release and installation evidence.
