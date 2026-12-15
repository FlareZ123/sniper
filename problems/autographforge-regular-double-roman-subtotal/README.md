# AutoGraphForge regular double Roman versus sub-total domination

**Status:** resolved by prior implication; exact small witness independently ACCEPTED (A28), source MATCH, PRIOR-IMPLIED. No original solution count. A123 all-field parameter formulas retained as companion research.

**Original:** [AutoGraphForge normalized survivor list, line 1952, touch 17](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L1952): every nontrivial regular graph satisfies gamma_dR <= 2 sub_t + 6. False, even for connected graphs. [Line 2448, touch 4](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L2448) asserts gamma_dR <= 4 sub_t, also false by the same counterexample. Both are pinned promising:class survivors. The original claims are prior-implied and the former candidate record is retired.

## Exact mathematical result

[Projective symplectic graph theorem](im-results/symplectic-roman-agent123.md), blob 14fadf11b880a426eb9d6f1635a00e2b6852dc62, determines ordinary, total, Roman and double Roman domination on all projective symplectic graphs G(d,q) (prime power q, even d>=2). These graphs are connected, q^(d-1)-regular on (q^d-1)/(q-1) vertices, and have sub_t=2, gamma=d-1, gamma_t=d. Roman domination equals 2d-3 for binary d>=4 and 2d-2 otherwise; double Roman domination equals 2d except d=2 ->3 and binary d=4 ->6.

For G(6,2) (63 vertices, degree 32), the exact value gamma_dR=12 exceeds both 10 and 8. This explicit family actually rules out any finite upper bound in sub_t alone even on connected regular graphs. The proof uses support span W, orthogonal complement K, and the projective point count bound |S|>=p_k+d-2k. A smaller support has k=1 or binary k=2, with a quotient basis; any label-2 point in that basis creates an entire projective fiber of q^k points with a unique positive neighbor, violating DR. Exact upper labels are a symplectic basis or the two small exceptions. Full analytic proof, not a numerical optimizer.

## Evidence and reviews

- [Exhaustive C++17 computation](sims/symplectic_roman123.cpp) independently finds exact DR minima 3,6,12 in dimensions 2,4,6 over F2; 7,666,240 visited supports at dimension six. Local PASS.
- [Lean 4.36.0-rc2 supporting arithmetic](sims/SymplecticRoman123.lean), 12 kernel-checked declarations, standard axioms only. Linear algebra and graph-theory arguments remain analytic.
- [Independent A28 witness review and priority proof](im-results/projective-witness-priority-review-agent28.md): exact 63-vertex witness ACCEPT, pinned source MATCH. Classical Paley existential closure (Blass–Exoo–Harary 1981; Bollobás–Thomason 1981) and gamma_dR>=2 gamma immediately refute all three regular inequalities. PRIOR-IMPLIED; no original count. The small exact witness and all-field companion formulas are separate from that prior implication; the review does not certify every companion formula.
- [A28 Lean kernel proof](sims/DRPrior28.lean): literal DR predicate, domination lower bound, double-cover projection, exact degree-sum thresholds; external Paley theorem remains cited, not formalized. Local strict replay PASS. [CI replay commit](https://github.com/FlareZ123/sniper/commit/0d62dbce9d0d002572083734e73a5262515764fb).

Companion: G(6,2) has Slater=ceil(63/33)=2, so gamma_dR=12 also refutes pinned [regular touch 17, line 1951](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L1951), gamma_dR<=3 Slater+3. This overlapping application is not counted separately. See the [distinct bipartite regular assertion and bilinear formula](../autographforge-bipartite-regular-double-roman-slater/README.md).
