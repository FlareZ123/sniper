# Wildberger — projective rotations and anchor laws

Sources: N. J. Wildberger, [Euclidean paper](https://arxiv.org/abs/2612.14416) (v1, submitted 2026-12-09; p.31 Problems 80–83) and [Minkowski paper](https://arxiv.org/abs/2612.14430) (v1, submitted 2026-12-09; p.34 Problems 90–94). Primary indexed page text and source identities checked 2026-12-12; raw PDF retrieval failed. The works' standard quaternion/dihedron results and sufficiency of the associative parameter relation are credited.

**Status: three complete author-level candidates awaiting independent mathematical and source/priority verification. No internally verified count increment.**

1. Problems 80 and 90 (same classification for two signatures, conservatively one candidate): [proof](results/associative-agent25.md), blob eb7e10ea1481dbe374d4ffa632fe72a0dbc76867. The rational law (v+u+gamma cross(v,u))/(1+delta B(v,u)) is associative wherever both bracketings are defined iff delta=-gamma² (both source forms). No exceptional parameter cases on this rational-law domain in any odd characteristic. An orthogonal repeated-operand triple forces necessity. General nondegenerate ternary form extension delta=-gamma²/det B. [Record](../../results/records/wildberger-projective-rotation-laws-associativity.md).
2. Problem 81: [proof](results/finite-fields-agent25.md), blob d31bfc7cdde8b54e6f12d75255f13bb4cf81b4f9. Exact joint distribution over every odd finite field of rotation half spreads, spinor signs, conjugacy class sizes and axis square classes, including parabolics on null axes and spinor-kernel splitting. Classical PGL2 class theory credited; complete requested parameter table. [Record](../../results/records/wildberger-projective-rotation-laws-finite-fields.md).
3. Problem 92: [proof](results/wigner-agent25.md), blob e413e870d78807f6856ee05e7a6e9e5e7393d49c. Unique projective Thomas-Wigner rotation for two pure boosts relative to a common observer, with half spread and spinor class in terms of the two anchors and no radicals. Every finite rational rotation anchor occurs from two rational physical boosts; attainable spinor classes are exactly positive sums-of-two-squares classes, even with noncollinearity. General observer-relative polar decomposition and odd-field algebraic criterion included. [Record](../../results/records/wildberger-projective-rotation-laws-wigner.md).

Companion: the proof of 80/90 gives the classical projective quaternion construction for general ternary forms (Problems 83/93), not counted as new. Problems 82, 91 and 94 are open-ended arithmetic investigations; no complete answer or count is claimed for them.

## Evidence

- [Anchor.lean](sims/Anchor.lean), blob a370ab998167079e6e866e2ca89da445352921a3: seven universally quantified polynomial identities, including metric triple product and quaternion associativity, checked with Lean 4.36.0-rc2 (Std, no mathlib). All seven reports list only propext, Classical.choice, Quot.sound. Field choice, group-theoretic and ordered-field arguments remain mathematical.
- [finite_fields.py](sims/finite_fields.py), blob 43119793c862b9211fe71fc48255eacc4933a8f6: exact enumeration of every non-null quaternion ray and every axis in 14 fields (prime and extension, q up to 49). All joint counts and per-axis distributions passed. The proofs are universal, not inferred from computation.

Next: two distinct nonauthor reviews per candidate, independent literature clearance (especially classical special cases), and arithmetic refinements. Do not count the general Clifford model as a new solved problem.
