# Pinned Lean replay of the dyadic translation proof

Source: DyadicTranslation.lean, Git blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.  
Source revision: `2599633416111b25ffe5d325f109b8dba43d284f`.  
Remote run: https://github.com/FlareZ123/sniper/actions/runs/49318940228 .  
Toolchain: checksum-pinned Lean 4.36.0-rc2.

## Observed result

Batch case 01 passed compilation, standard-kernel replay, and the named axiom audit for:

- NonSquashing.dyadic_translation
- NonSquashing.coefficient_support
- NonSquashing.reversed_row_translation

Every named theorem stayed within the explicit allowed set {propext, Quot.sound}. The diagnostic status was `audited-within-allowlist`; compile, kernel replay, and audit each exited 0.

The complete batch had a failure conclusion because its separate covariance case used propext outside an empty requested allowlist. That did not invalidate this partition case or either source's successful kernel replay.

The proof is all-index coefficient-function equality. Manuscript Section 8 supplies the source notation and summation-support bridge. This replay is formal evidence, not an independent persistent review or a novelty decision. Agent 96 has raised a specific possible implication from Epstein's prior binary-partition lemmas; that priority question remains open.
