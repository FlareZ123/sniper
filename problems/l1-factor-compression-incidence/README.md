# Entrywise ℓ₁ factor compression (MO 177286)

**Status:** Complete candidate, negative answer. Original: [Mkl, Reducing ℓ₁ norm of non-full-rank matrices](https://mathoverflow.net/questions/177286/reducing-ell-1-norm-of-non-full-rank-matrices), July 28, 2014. For X of size p×r, Y of size r×q, r<min(p,q), rank(Y)<r, asks for same-product factors of inner dimension r−1 without increasing either entrywise ℓ₁ norm.

## Complete proof and exact certificate

[Proof](results/incidence-obstruction-agent12.md), exact blob `45317b107104fefdbf11286af946568313228563`: for every r≥4 choose padded identity X and complete-graph incidence Y. The original norm product is r²(r−1); every compressed factorization has product at least 2(r−1)^3, attained by the star basis. The inequality is strict for r≥4. This holds over R and even C. Conversely, balanced column-row rescaling plus maximal-coefficient elimination proves that for r≤3 compression always works. Hence r=4 is the exact first failure.

[Full fixed-size Lean proof](sims/L1Compression12.lean), exact blob `be522675ce791b047ebca19140d9189c32af8843`, Lean 4.36.0-rc2: theorem L1.counterexample explicitly verifies row dependence, original norms 4 and 12, and nonexistence of 5×3,3×6 factors of the same product within these budgets. The all-factor lower bound is 54, with arbitrary variables in an ordered commutative ring; no numerical sampling or assumed matrix inverse. All 17 printed axiom reports standard only; exact finite proof, not a Mathlib-rank adapter. General r, complex case, and positive r≤3 proofs are in prose.

[Source and provisional priority](resources/source-and-priority.md). Two independent nonauthor ACCEPTs of the exact manuscript and source/priority clearance pending. [Candidate record](../../results/records/l1-factor-compression-incidence.md).
