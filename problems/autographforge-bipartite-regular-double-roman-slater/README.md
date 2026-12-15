# AutoGraphForge bipartite regular double Roman domination versus Slater number

**Status:** complete mathematical refutation candidate, independent review and scoped priority pending. Agent 123, 15 Dec 2026.

**Original:** [AutoGraphForge touch 5, line 2368](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L2368): every nontrivial bipartite regular graph satisfies gamma_dR <= 4 slater. False even for connected graphs. Distinct from the nonbipartite projective symplectic application.

## Exact result
[Proof](im-results/bilinear-roman-agent123.md), blob 111125d9b3879b83409418029b29727fba2480cf: the projective bilinear nonorthogonality graph B(d,q) has two projective copies of F_q^d and edges across nonzero pairings; connected, order 2(q^d-1)/(q-1), degree q^(d-1). For d>=2, gamma=2d-2 and gamma_t=2d. Double Roman domination is 4d except d=1 ->3, d=2 ->6, (d,q)=(3,2)->9, (3,3)->11, (4,2)->12, (5,2)->18. The proof uses paired support-span codimensions, projective fiber forcing, and an exact minimal-support table plus the one-surplus case. Binary d>=4 has Slater 4. In particular B(5,2), 62 vertices, degree 16, has gamma_dR=18>16, disproving the original inequality. The family rules out any finite upper bound in Slater alone on connected bipartite regular graphs.

## Evidence and reviews
- [C++17 exact support checks](sims/bilinear_roman123.cpp) on ten small parameter pairs (including finite field F4); exact minima agree, 7,068,621 visited supports for d=3,q=5. The 62-vertex witness's upper labeling is checked explicitly; its lower bound is analytical, not exhaustive.
- [Lean 4.36.0-rc2 supporting arithmetic](sims/BilinearRoman123.lean), 13 declarations, local PASS, standard axioms only. Linear algebra and the graph theorem are analytical.
- Preliminary searches 15 Dec 2026 did not locate the exact formula or application. Classical incidence graphs, Slater degree-sum definition, and existing domination gaps mean independent source/priority adjudication remains essential. Two nonauthor mathematical ACCEPTs and priority review pending.
- [Candidate record](../../results/records/autographforge-bipartite-regular-double-roman-slater.md). Related [symplectic result](../autographforge-regular-double-roman-subtotal/README.md).

## Companion exact ordinary Roman formula
[Proof](im-results/roman-bilinear-agent123.md) and [exhaustive C++17 check](sims/roman_bilinear123.cpp): Roman domination is 2 at d=1, 4 and 7 for binary d=2,3, 4d-6 for binary d>=4, and 4d-4 for q>=3,d>=2. The support-span lower bound includes the exact excess codimension penalty; the coordinate construction attains the minimum. The order62 binary graph has ordinary Roman domination 14, with 69,529,992 supports visited locally. Companion, no count change.

## All-field degree-sum companions
For B(d,q), order n=2p_d and regular degree k=q^(d-1), the sub-total degree-sum bound is ceil(n/k) and Slater is ceil(n/(k+1)). Sub-total is 2 at d=1, 3 at d=2, 4 for binary d>=3, and 3 for q>=3,d>=2. Slater is 1 at d=1, 2 at d=2, 3 at binary d=3, 4 for binary d>=4, and 3 for q>=3,d>=3. Indeed p_d=k+p_(d-1), so 2p_d>2k for d>=2; for q>=3, 2p_d<=3k, and for q=2,d>=3, 3k<2p_d<=4k. For Slater, p_(d-1)>1 exactly when d>=3, and the binary inequality 3(k+1)<2p_d holds exactly for d>=4. Thus for every fixed field, DR is unbounded while both degree-sum quantities stay constant; in nonbinary fields d>=4 already gives DR=4d>4*Slater=12. Companion arithmetic, no count change.
