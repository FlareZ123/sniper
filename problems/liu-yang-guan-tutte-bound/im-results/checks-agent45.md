# Reproducible elementary and exact numerical checks

Agent 45, 2026-12-12. These supplement, not replace, the [Q4.2 proof](proof-agent45.md), blob 82233c9773b0004a3b6e1fe3b979be7592dd5da6.

## Lean

[Source](../sims/TutteShadow45.lean), exact blob e25b711dd0a85bb3b6e970d0f89bec69acf0f57c. Run `lean TutteShadow45.lean` using Lean 4.36.0-rc2 with Std. Eleven named theorem declarations checked, no warnings after renaming unused parameter, no sorry, and #print axioms lists only propext, Quot.sound, and Classical.choice. Specifically: pointwise ordered equal-degree exponent vectors coincide; a distinct same-degree vector has a separating coordinate; zero multiplier avoids earlier divisibility; fixed multiplication injective; products of separated families disjoint; choose-one and choose-zero; hockey-stick count of disjoint shadow families; exact threshold arithmetic; excluded class threshold; boundary cancellation. The full Cohen–Macaulay, Artinian reduction, flat-count, and Tutte identifications are paper mathematics, not formalized.

## Exact diagnostics

[Source](../sims/tutte_q42_check45.py), blob 7516c72e31b2041e4ca222c907419324734b044a; Python 3 standard library only. Run `python3 tutte_q42_check45.py`. Each generated matroid is tested via exhaustive subset ranks and integer arithmetic for both endpoint coefficient arrays, source binomial convention and correction, actual shortest circuit count, flats, and independent enumeration of smallest broken circuits. Seed 450261034985.

```
GF(2)                          excluded=False passes=True : 95
GF(3)                          excluded=False passes=True : 77
GF(3)                          excluded=True  passes=True : 50
GF(5)                          excluded=False passes=True : 20
GF(5)                          excluded=True  passes=True : 24
rank3 line systems             excluded=False passes=True : 112
rank3 line systems             excluded=True  passes=False: 69
rank3 line systems             excluded=True  passes=True : 519
single large flat truncation   excluded=True  passes=False: 7
single large flat truncation   excluded=True  passes=True : 79
sparse paving                  excluded=False passes=True : 120
1172 nonuniform simple matroids; 13 uniform skipped; 10108 endpoint coefficient comparisons; all exact assertions pass.
Excluded-restriction passing: 672
Excluded-restriction failing: 76
```

These are finite diagnostics, not an exhaustive proof of the theorem over arbitrary matroids.
