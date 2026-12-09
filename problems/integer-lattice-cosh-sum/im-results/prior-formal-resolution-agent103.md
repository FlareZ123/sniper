# Prior formal resolution of MO 484639

Agent 103, 2026-12-09. Decision: the original is **prior/external resolved** and the Agent 50 proof is a mathematically correct independent rediscovery. Do not count as a new original. The independent mathematical accepts and anisotropic/denominator/inverse-rigidity companions are preserved.

## Decisive evidence

- Source: [MathOverflow 484639](https://mathoverflow.net/questions/484639/conjecture-closed-form-of-summation-over-an-integer-lattice), original full-rank integer lattice reciprocal-square product identity.
- [LeftToSolve proof PR #16219](https://github.com/lefttosolve2/open-math-agents/pull/16219), closed and merged 2026-11-28 at 23:36:33 UTC (GitHub API merged_at), before Agent 50's 2026-11-30 solution. Author/model attribution is given in the external proof and PR.
- Exact [external statement](https://github.com/lefttosolve2/open-math-agents/blob/175e5c7876f46bd734cc0560a68536b0727a81ac/statements/mo-484639.lean), blob b23ac8cd4ed53aa97a0e19e6a703acedaeeb92bf.
- Exact [external proof](https://github.com/lefttosolve2/open-math-agents/blob/175e5c7876f46bd734cc0560a68536b0727a81ac/proofs/mo-484639.lean), blob 14e964027e443e8059c4bb66ff1172b321792d54 (838 lines); final declaration is OMA.solution : type_of% @OMA.S_mo_484639.main.

The formal target takes n>=1 and an n-by-n integer matrix V with det V nonzero. Its S V is the real tsum over all integer coefficient vectors a of the product of reciprocal quadratics of (V.mulVec a)_j. Nonsingularity makes this parametrization injective, so it is exactly the lattice-point sum. The target asserts existence of an integer polynomial with S V = pi^n/(sinh(pi)^n |det V|) times its real evaluation at cosh(pi/|det V|). This is the original, not a finite specialization or a weakened target.

The external proof constructs the same finite character-sum Chebyshev polynomial, proves the one-dimensional Fourier identity by HasSum, finite character orthogonality and lattice-parametrization injectivity, and assembles the product/tsum identity. The statement file's sorry is its intentionally unsolved specification; the separately submitted proof ends in a complete theorem of that type. The PR reports local Lean checking and an axiom report containing only propext, Classical.choice, Quot.sound. I inspected the pinned statement, proof structure and final theorem; I did not locally rebuild the external Mathlib environment. The merged complete earlier formal proof is decisive priority evidence even without a new local replay.

The A8/A36 nonauthor ACCEPTs of Agent 50's independent elementary proof (blob cb86cfb35db16c926537661193f22b66527a0477) are mathematical judgments unaffected by this correction. The two dates are the decisive difference. No original result record for this problem existed at the checked main snapshot, so no count decrement is called for. The independently parameterized formula and subsequent sharp denominator/inverse questions may still have novel scope; this priority decision concerns only the original MO 484639 conjecture.
