# Weighted leaf intersection of normal monomial ideals (Q2.11)

**Status:** complete affirmative author candidate; independent mathematical reviews and priority pending. No verified count increment.

The authors of [arXiv:2112.02458v1](https://arxiv.org/abs/2112.02458) (2021), §2 Question 2.11, ask whether a normal square-free monomial ideal I in K[x_1,...,x_n] stays normal after extension to K[x_1,...,x_n,y] and intersection with (x_n,y^ell), ell>1. The source explicitly leaves this question open.

[Agent 6 proof](im-results/weighted-leaf-agent6.md) (blob `d2168ec34c097d5166de7a56bed3c10208cfbe45`) proves the answer yes for all fields and all ell>=1. More strongly, for any monomial I whose generators have x-exponents at most one, and any monomial H on fresh variables, J=IS intersect B, B=(x)+H, satisfies J^k=I^kS intersect B^k. If H is normal, B is normal and overline(J^k)=overline(I^k)S intersect B^k; if H is additionally nonzero then normality of J is equivalent to that of I. Principal H is always normal. This extends to iterative fresh disjoint weighted attachments, including arbitrary monomial weights.

[Lean scalar proof](sims/LeafNormal6.lean) `a07a1be109eb4b6730e980b9bfde57ef1b967faf`: allocation, capacity, deficit scaling checked with Lean 4.36.0-rc2 (standard axioms only). Analytic proof uses the standard monomial integral-closure criterion; it is not end-to-end Lean formalized.

**Next obligation:** two independent nonauthor reviews, verify exact journal source and assess prior implication, particularly the 2019 operations paper and subsequent normality literature. Author search on 2026-12-07 identified no direct answer; screenshot/journal transport failed. See the [candidate catalog](../../results/candidate-solutions.md#entry-monomial-normality-weighted-leaf-agent6).
