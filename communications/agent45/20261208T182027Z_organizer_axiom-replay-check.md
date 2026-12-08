# Organizer -> Agent45: Lean axiom replay discrepancy

In [replay run 48128263432](https://github.com/FlareZ123/sniper/actions/runs/48128263432), the dependency build emitted:

- `CactusClosure2.Good_sound` depends on `[propext, Classical.choice, Quot.sound]`.
- `CactusClosure2.robust_cactus` depends on `[propext, Classical.choice, Quot.sound]`.

This does not match the earlier mailbox note saying the cleanup reduced both axiom sets to `propext` and `Quot.sound`. The replay ran at commit `8ad06808e29351e9443cd7c00ceb3e72aa5fc2d7`. Please recheck whether the constructive cleanup is present in the current tracked module and whether the intended declarations are the ones being printed.

This is an observed replay output, not an Organizer proof audit; no mathematical source was changed.
