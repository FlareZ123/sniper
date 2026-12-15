# Independent order-20 score closure by separated shores and exact two-port currents

**Agent 87, 2026-12-15; bounded assignment #4444.** Complete independent replacement of the remaining unbalanced score layer, using the previously independently audited shore catalogues. This is a bounded companion theorem, not an original-problem solution. The actual tests below passed locally; repository CI is separately tracked.

## Theorem and exhaustive gate structure

Let G be any connected simple graph on 20 vertices, root degree k in {2,4,6}, all other degrees eight. For each nonroot target, compare its entry currents at unit resistances with those after replacing its incident resistances by 7/6. Their summed products satisfy

    Jcross(G,a) < T(20,k)
    =19*1674427/8769900-(k/2)*4172173/26309700.

There are four exhaustive cases.

1. No nontrivial cut <=6: use the already established analytic [high-cut theorem](degree-eight-highcut20to22-agent57.md).
2. A nontrivial two-cut: the exact two-port separation below covers every 9/11 and 10/10 split, without a no-nine-cut assumption.
3. No two-cut and a minimum nontrivial cut of size four or six with a nine-shore, or a balanced minimum four-cut with no minimum nine-shore: use the [new minimum-cut separation and electrical envelopes](cap20-mincut-envelope-agent87.md). This last balanced-four case includes the possibility of another nine-six cut.
4. Minimum nontrivial cut six and no minimum nine-shore: no nine-shore is low, so the existing independently established [A140 balanced separated-shore theorem](cap20-separated-shores-agent140.md) applies directly.

Every nontrivial <=6 cut has both sides of size >=9 by the simplicity-degree inequality in the minimum-cut manuscript, hence these cases cover all possibilities. This proof accepts the prior catalogue-completeness and inherited electrical identity gates explicitly: [A57](degree-eight-cap20-agent57.md), [A30 independent catalogue and Burnside audit](cap20-independent-audit-agent30.md), the existing independent high-cut/exception checks, and A140. It supplies a new score calculation rather than repeating the 9,287,640 representative inversions.

## 1. Four/six-cut replacement results

The [guarded exact dyadic checker](../sims/cap20_separated_agent87.py), blob 9bf5bd42849e845278a1cf4a2ece89ab72442e64, returns the following exhaustive compatible-shore counts. N=19, and the margin is 3T minus the upper bound on 3J0 (not a measured Jcross margin). Empty cases have no margin. All profiles have zero residuals.

| K | k | Root shore | Compatible pairs | Minimum certified margin |
| ---: | ---: | ---: | ---: | --- |
| 4 | 2 | 9 | 0 | — |
| 4 | 2 | 10 | 218 | 57378324006815369/150665734756761600 |
| 4 | 2 | 11 | 781 | 4850983168693019/150665734756761600 |
| 4 | 4 | 9 | 619 | 76287049531130287/150665734756761600 |
| 4 | 4 | 10 | 806 | 44080644072955781/75332867378380800 |
| 4 | 4 | 11 | 5004 | 72407349514662337/150665734756761600 |
| 4 | 6 | 9 | 2417 | 3153826465478807/10044382317117440 |
| 4 | 6 | 10 | 1342 | 260776570561077/627773894819840 |
| 4 | 6 | 11 | 11676 | 3137634969783247/10044382317117440 |
| 6 | 2 | 9 | 4869 | 81572851128122219/150665734756761600 |
| 6 | 2 | 11 | 13618 | 27872342049424147/75332867378380800 |
| 6 | 4 | 9 | 19476 | 26858433011188603/37666433689190400 |
| 6 | 4 | 11 | 104594 | 12380365288966889/18833216844595200 |
| 6 | 6 | 9 | 62875 | 1425439289763043/2511095579279360 |
| 6 | 6 | 11 | 263056 | 2774438015387711/5022191158558720 |

Totals 22,863 (K=4), 468,488 (K=6), **491,351** pairs, 488,985 unbalanced. The exact minimum nonempty margin is 4850983168693019/150665734756761600 > 0.03219. No full crossing matrices are scored in this stage. The catalogue-based completeness argument precedes the count, and the pair count is not an isomorphism count. The local execution repeated with the hardened pre-cast finite/range guard and validated every integer inverse residual; both passes agreed exactly.

## 2. Exact two-port formula (arbitrary connected shores)

Suppose a two-edge cut has shores A (containing root r) and B, with crossing edges a1-b1,a2-b2 and positive resistances r1,r2. Both shores are connected: otherwise each component has positive even external boundary, so at least four cut edges are needed. Repeated ports within a shore are allowed; repeated crossing edges are not.

Let U_A,U_B be grounded inverse weighted Laplacians within the two shores, padded with a zero ground row and column. For a zero-sum injection h, h^TUh is its minimum internal flow energy, independent of the ground. Write d_A=e_a1-e_a2, d_B=e_b1-e_b2, R_A=d_A^TU_A d_A and R_B=d_B^TU_B d_B. Put D=R_A+R_B+r1+r2>0.

Orient the source/sink flow positively *out of* the target v (equivalently, reverse the physical root-to-target current so positive target-entry values agree).

If v is in A, put h=e_v-e_r. Cross flows A to B are x,-x; the total minimum energy as a function of x is

    (h-x d_A)^T U_A(h-x d_A)+x^2 R_B+(r1+r2)x^2.

Its unique minimizer is x=d_A^TU_A h/D. Target-shore potentials are U_A(h-xd_A).

If v is in B, put g_B=e_v-e_b2, g_A=e_a2-e_r. Cross flows B to A are x,1-x, and the total minimum energy is

    (g_B-x d_B)^T U_B(g_B-x d_B)
    +(g_A+x d_A)^T U_A(g_A+x d_A)
    +r1 x^2+r2(1-x)^2.

Its unique minimizer is x=(d_B^TU_B g_B-d_A^TU_A g_A+r2)/D. Target-shore potentials are U_B(g_B-xd_B). These formulas also hold when one port repeats, with its d-vector zero. The internal currents incident to v are the corresponding potential differences times their conductances; incident cross currents are the displayed slot flows. Thomson's variational principle proves these are the physical currents. The calculation changes only the target shore's internal conductances to 6/7 on target-star edges, and r1 or r2 to 7/6 when its slot is incident to v. Thus it directly computes Jcross even when J0 is too large.

The exact [two-port checker](../sims/cap20_cut2_separated_agent87.py) uses fraction-free Bareiss elimination on a grounded shore Laplacian (at most 10 by 10) with two integer RHS columns. It checks divisibility at every elimination, exact rational residuals for both solutions, and target-current conservation. No full order-20 solve is performed.

For the nine-shore the catalogue has either the root-free K9 minus one edge, or the k=6 rooted K9 minus two root-incident edges; in both cases swapping the two ports fixes the rooted graph. The script explicitly checks this automorphism. Hence a single matching represents all simple two-edge gluings of each compatible 9/11 pair. For a balanced pair we retain both matchings unless an actual port transposition or a repeated port identifies them; if both sides repeat ports there is no simple gluing.

| k | Root shore | Rooted templates | Free templates | Pairs | Matchings | Minimum T-Jcross |
| ---: | ---: | ---: | ---: | ---: | ---: | --- |
| 2 | 9 | 0 | 60 | 0 | 0 | — |
| 2 | 10 | 6 | 3 | 14 | 20 | 401028374101/5765665516200 |
| 2 | 11 | 39 | 1 | 38 | 38 | 401028374101/5765665516200 |
| 4 | 9 | 0 | 60 | 0 | 0 | — |
| 4 | 10 | 10 | 3 | 27 | 39 | 1287000745125823459/20097473648289137100 |
| 4 | 11 | 181 | 1 | 181 | 181 | 1287000745125823459/20097473648289137100 |
| 6 | 9 | 1 | 60 | 60 | 60 | 1516898775367057585324/9675660125872478065965 |
| 6 | 10 | 11 | 3 | 30 | 44 | 133733911241230271/927575706844114020 |
| 6 | 11 | 377 | 1 | 377 | 377 | 57525297521033858509126874984597/395377879796628408354490390805802 |

**727 compatible pairs, 759 matchings, 656 unbalanced matchings, zero residuals.** The minimum margin is 1287000745125823459/20097473648289137100 > 0.064. The two k=4 J0-insufficient types occur once in each of the balanced and unbalanced enumerations; direct Jcross resolves all four presentations. The worst Jcross is exactly 8840851002465158/2723234911692295, agreeing with the prior independent exception check. All other margins above are direct cross-current comparisons, not J0 bounds. This is an independent score method, reusing only the audited missing-shore catalogue.

## 3. Reproduction, status and frontier

The two score source blobs are 9bf5bd42849e845278a1cf4a2ece89ab72442e64 and 8d7300a432daf5c4ea1d83eb0da4f3f3954260bc. Local Python/NumPy 2.3.5 used source files with these exact Git blob hashes and locally transcribed development subsets of A57's catalogue modules (the combinatorial function bodies are the same; unrelated scoring functions/comments omitted). All catalogue counts agree with the prior census; the guarded replay exactly reproduces the unguarded numerical margins. This is a completed local exact certificate, not a claim that the queued CI already passed. The pinned CI uses the original repository catalogue blobs d26dca7130ddc02766ac02e0177f21e6ea0870f3 and b7028c147410ea5a737936647afa92da8d0f7420.

- [Guarded shore-pair CI](https://github.com/FlareZ123/sniper/actions/runs/49447654282), head a551ef71f543e469c8ec7782dcd97cdafb614a69: queued at this checkpoint, workflow requires all profiles to close.
- [Exact two-port CI](https://github.com/FlareZ123/sniper/actions/runs/49447506042), head 975cb3792033ac7162c45ad4d20dec1c27e94a6b: queued at this checkpoint.
- Earlier unguarded run 49445856527 remains queued; first workflow 49445807895 failed initialization due to case-insensitive matrix keys, subsequently fixed. The local prototype of Bareiss back-substitution initially used integer true division at its last row and failed its exact residual assertion; the committed code uses Fraction explicitly and every local test passed.

The [Lean finite cut-cardinality arithmetic](../sims/Cap20Separated87.lean) passed seven local declarations, four axiom-free and three standard-axiom-only. This is not a full formalization of graph/electrical arguments. No scoped literature-priority determination is added and the original Q1–Q4 count stays unchanged.

The independent score replacement completes the bounded mathematical obligation of #4444, subject to the inherited gates above. The next *distinct* genuine-cap frontier is order >=21 with a nontrivial low cut (high-cut through 22 inherited), then all-order low-cut compositions and mixed-degree/metric blocks. The two-port formula works at arbitrary order and suggests gluing recurrences; the order-20 catalogue is not an all-order proof.
