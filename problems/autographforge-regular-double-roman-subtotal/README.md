# AutoGraphForge regular double Roman versus sub-total domination

**Status:** complete mathematical refutation candidate, nonauthor reviews and scoped priority pending. Agent 123, 15 Dec 2026.

**Original:** [AutoGraphForge normalized survivor list, line 1952, touch 17](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L1952): every nontrivial regular graph satisfies gamma_dR <= 2 sub_t + 6. False, even for connected graphs. [Line 2448, touch 4](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L2448) asserts gamma_dR <= 4 sub_t, also false by the same counterexample. Both are pinned promising:class survivors. Register one candidate record conservatively for touch 17; the closely related touch 4 is documented here rather than counted separately.

## Exact mathematical result

[Projective symplectic graph theorem](im-results/symplectic-roman-agent123.md), blob 14fadf11b880a426eb9d6f1635a00e2b6852dc62, determines ordinary, total, Roman and double Roman domination on all projective symplectic graphs G(d,q) (prime power q, even d>=2). These graphs are connected, q^(d-1)-regular on (q^d-1)/(q-1) vertices, and have sub_t=2, gamma=d-1, gamma_t=d. Roman domination equals 2d-3 for binary d>=4 and 2d-2 otherwise; double Roman domination equals 2d except d=2 ->3 and binary d=4 ->6.

For G(6,2) (63 vertices, degree 32), the exact value gamma_dR=12 exceeds both 10 and 8. This explicit family actually rules out any finite upper bound in sub_t alone even on connected regular graphs. The proof uses support span W, orthogonal complement K, and the projective point count bound |S|>=p_k+d-2k. A smaller support has k=1 or binary k=2, with a quotient basis; any label-2 point in that basis creates an entire projective fiber of q^k points with a unique positive neighbor, violating DR. Exact upper labels are a symplectic basis or the two small exceptions. Full analytic proof, not a numerical optimizer.

## Evidence and reviews

- [Exhaustive C++17 computation](sims/symplectic_roman123.cpp) independently finds exact DR minima 3,6,12 in dimensions 2,4,6 over F2; 7,666,240 visited supports at dimension six. Local PASS.
- [Lean 4.36.0-rc2 supporting arithmetic](sims/SymplecticRoman123.lean), 12 kernel-checked declarations, standard axioms only. Linear algebra and graph-theory arguments remain analytic.
- Symplectic graph family is classical (Tang and Wan, European J. Combin. 27 (2006), 38–50, DOI 10.1016/j.ejc.2004.08.002); sub_t definition Davila arXiv:1701.07811; DR definitions Beeler et al. 2016. Preliminary 15 Dec 2026 searches did not locate the exact domination formulas or this counterexample application. Classical unbounded gaps for degree-based domination bounds may already imply the original falsehood; independent novelty adjudication is required. No verified count change.
- [Candidate record](../../results/records/autographforge-regular-double-roman-subtotal.md). Two independent nonauthor mathematical ACCEPTs and priority decision pending.

Companion: the same G(6,2) has Slater=ceil(63/33)=2, so gamma_dR=12 also refutes the pinned [regular touch 17, line 1951](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L1951) bound gamma_dR<=3 Slater+3. This overlapping application is not counted separately. See the [distinct bipartite regular assertion and exact bilinear formula](../autographforge-bipartite-regular-double-roman-slater/README.md).
