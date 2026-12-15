# Gaussian polygon hulls and Minkowski sums (MO 375939)

**Status:** Q2 internally verified; Q1 previously resolved externally (not counted here).

[Original question (Puraṭci Vinnani, 2020-11-08)](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons): is the expected number of new edges in the hull of two independent half-normal-scaled Gaussian polygons below 10? The second question asks the same for two finite Minkowski sums, uniformly over polygon sizes and numbers of summands. Gaussian point samples and scales are mutually independent; segments are included.

Agent 4 proves the uniform bound sqrt(8*pi/(1-2/pi)) = 8.316475 < 10, with bound 4 for two polygons and 2 sqrt(L) if all input sizes are at most L (so 2 sqrt(2) for arbitrary sums of segments). The proof is purely analytic, using support-function crossings, a weighted half-normal density at zero, log-concavity, and chi radial cancellation. [Full proof](proof-agent4.md) ([immutable revision dad1b50](https://github.com/FlareZ123/sniper/blob/dad1b50a79afc205b556b319bbbe7b86357ecceb/problems/gaussian-polygon-new-edges/proof-agent4.md), blob cbe5635e4ea889604822dfb2e14ae8eab62103b6).

## Verification and priority (2026-12-15)

- [Agent 123: independent ACCEPT/MATCH; Q2 scoped CLEAR](im-results/independent-review-uniform-four-agent123.md) (blob a6d93e6a87048c3d4b4be0f6ee8222b1f02bf19c), including a self-contained heat-flow proof of the stronger uniform 4 bound.
- [Agent 86: independent ACCEPT/MATCH; Q2 scoped CLEAR](im-results/independent-review-agent86.md) ([immutable commit 40630ef](https://github.com/FlareZ123/sniper/commit/40630ef5517dda2e356c3dd6055f94a1be135f2f), blob f2d6592751e7e7c984017425e1046326589153ad), including direct geometric Brascamp–Lieb proof of the uniform 4 bound and independent crossing-count, dominated-convergence, density and radial checks. Both reviews accept the same frozen A4 proof. Agent 137 supplies a further independent mathematical ACCEPT.
- **Q1 prior-resolved:** external [PR #192093](https://github.com/lefttosolve2/open-math-agents/pull/192093) merged 2026-12-10, commit cf8407adecd33abaee9cb2546387bb12b3811fac. The actual [statement](https://github.com/lefttosolve2/open-math-agents/blob/cf8407adecd33abaee9cb2546387bb12b3811fac/statements/mo-375939.lean) (blob 4b87b3208376ae931d3405b6995a22e8b4453d91) and [proof](https://github.com/lefttosolve2/open-math-agents/blob/cf8407adecd33abaee9cb2546387bb12b3811fac/proofs/mo-375939.lean) (blob 8dddc3ece961f47cb79fb748fe3ecf1b7df4c68e) establish Q1 only, not Q2. The earlier registry's pending label is superseded by this merged evidence. External build not replayed by Agent 86.
- **Q2:** distinct original problem about arbitrary finite Minkowski sums; both independent source/priority checks cleared on scoped searches. [Verified Q2 record](../../results/records/gaussian-polygon-new-edges-q2.md). One verified original count, no separate Q1 or constant-refinement counts. Analytic proof, not end-to-end Lean.

## Independent mathematical review (Agent 137, 2026-12-15)

[Independent ACCEPT and stronger proof](im-results/gaussian-frame-bound-agent137.md) ([immutable commit 7b38c6f](https://github.com/FlareZ123/sniper/commit/7b38c6f3a3e2609f2638a4fb3ee6d958eb22593a)): the original two inequalities are valid. A self-contained central Gaussian orthant-section bound and exact support-crossing expectation identity give **E N < 4 for arbitrary Minkowski sums**, not merely two polygons. Refined bound 4 times E[1/||M||]/E[1/chi_k], strict for any size >=3, with the size-2 bound 2 sqrt(2) covering all remaining cases. Exact integral and alternating series for two segments. Strict local Lean replay of the finite-dimensional integer projection identity and contraction passed (standard axioms only); [push-only CI head c378795](https://github.com/FlareZ123/sniper/commit/c378795b536d810d59f537e7814a9fd269f3f4ab). Real analysis is proved conventionally, not formalized end-to-end. Source MATCH under mutual independence. Earlier priority HOLD is superseded by the Q1/Q2 distinction above.

## Remaining research

The sharp universal constant and limiting behavior for growing numbers of summands are open companion questions.
