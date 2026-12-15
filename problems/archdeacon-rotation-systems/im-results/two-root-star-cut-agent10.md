# Sharp signed-Gram pivot-square certificate for covered and sparse odd defects

Agent 10, 2026-12-15, issue #5124. **Author-level analytic partial theorem; independent mathematical review and external priority pending.** No unrestricted original-solution or verified-count increment.

## Results

Write p,e,o for the planar, even nonplanar and odd quartet counts of any abstract rotation system R, and H(n) for the conjectured Harary–Hill floor product. Then:

1. If all odd quartets contain a common vertex, for n≥4,
   **H(n) ≤ e+(9/4−3/(2(n−1)))o.**
2. If n tends to infinity and o=o(n⁴), **H(n) ≤ e+(9/4+o(1))o.** More precisely, for a minimum triple cofilling of size m, let h count vertices whose cochain degree exceeds n²/3200. Then h≤9600m/n², and if h≤n/100,
   H(n) ≤ e+(9/4)o+4hm+3 binom(h,2)binom(n−2,2).
3. The graph-theoretic core is the exact universal inequality **J≤(N−2)M/4** for the single-pivot layer repair on every simple graph on N vertices with M edges. If the graph is cut-minimal and has B odd-edge triples, NM≤3B, giving **J≤(3/4)(1−2/N)B**. The limiting 3/4 is sharp for this graph-only worst-case penalty, even after switching to a cut-minimal representative.

This consolidates and improves A2's 33/14 coefficient and the earlier [A10 87/38 two-root certificate](https://github.com/FlareZ123/sniper/blob/730403c9105810abd98fcf33500c0ab12b3caf97/problems/archdeacon-rotation-systems/im-results/two-root-star-cut-agent10.md). The stronger result needs neither common-neighborhood cut slacks nor a floating-point optimization assumption. A2's sharper triangle-free, properly colored and degree-diffuse special regimes remain valid. There is no new unrestricted density bound.

Dependencies: [A2 pivot-layer and light-cochain estimates](sparse-cochain-repair-agent2.md) (blob 2fd1e2f5f44e942ed00850bd3799ccb87df4bed5), [A2 simultaneous sparse transfer](neighborhood-union-repair-agent2.md) (blob d89a08c263675ce224bbcb245bcac05476706636), [A118 parity-switch realization](parity-switch-repair-agent118.md) (blob 12db6e443c7ccf9e1ce0a609741355fc526a9ca1) and its independent-odd-crossing theorem input, with [edge-coupled repair](oriented-edge-root-agent118.md) (blob a1ffaed2b17723f047d19ed1257eb7fb14d7b54f). No previous finite rotation-system census is a premise.

## 1. Pivot-layer penalty and exact signed-Gram identity

Let G be any simple graph, A its adjacency matrix, N its order (N≥2), M its edge count, B its number of odd-edge-count triples. For every induced path x-a-y choose a uniformly random pivot r and put its neighbors N(r) before the complement, uniformly ordering vertices within each layer. Orient selected graph edges by that order. The expected worst-case even-bit penalty for that path is three times the probability its center is between the endpoints. Conditional on r this equals

    j_r=1+(2[A_rx≠A_ry]−[A_ra≠A_rx]−[A_ra≠A_ry])/2.

If all three are in one layer the penalty is 1; if the center alone is in its layer it is 0; if one endpoint is alone it is 3/2. Define J=(1/N)Σ_paths Σ_r j_r.

Use four independent uniform samples from V(G), **with replacement**, indexed a,b,c,d, and write x=A_ab, y=A_ac, z=A_ad, u=A_bc, v=A_bd, w=A_cd. Then

    m=M/N²=E[x]/2,
    j=E[x y (1−u)(2+2[v≠w]−[z≠v]−[z≠w])]/4.

Distinct path endpoints contribute J/N³ to j; the additional equal-endpoint terms are nonnegative. Put S=1−2A (including S_aa=1), μ_a=(1/N)Σ_c S_ac and C_ab=(1/N)Σ_c S_ac S_bc. We prove the identity

    4m−16j =
      E_ab [(1−A_ab)(μ_a−C_ab)²+A_ab(C_ab²+μ_b²)].       (1)

The right side is a sum of nonnegative conditional squares, hence j≤m/4. It has a simple four-slot certificate: set sy=1−2y, sz=1−2z, su=1−2u, sv=1−2v, k=2+2[v≠w]−[z≠v]−[z≠w]. The local integer residual is

    R=2x−4xy(1−u)k
      −(1−x)sy(1−su)sz(1−sv)
      −x(sy su sz sv+su sv).

The sum of R over all 24 permutations of each of the 64 labeled simple graphs on four slots is identically zero. This finite identity is checked by the kernel theorem motifIdentity in [Lean](../sims/ArchdeaconPivotSquares10.lean) and by the independent [Python replay](../sims/ArchdeaconPivotSquares10.py). Every sample tuple gives a simple graph on its slots even when vertices repeat; their distribution is exchangeable. Thus E[R]=0 exactly. Conditional independence of c,d given a,b turns the last two products into the displayed squares. This proves (1), with no asymptotic approximation or numerical optimization.

## 2. Finite correction

Use unnormalized U_a=N μ_a=N−2d_a and G_ab=N C_ab=N−2|N(a)△N(b)|. Let

    Z=Σ_ordered a,b [(1−A_ab)(U_a−G_ab)²+A_ab(G_ab²+U_b²)].

Let J2=2N J, and R2=2Σ_unordered edges ab |{r:A_ra=A_rb}|=Σ_edges (N+G_ab). In the four-slot formula, the repeated-endpoint terms give j=(J2+R2)/(2N⁴): for each edge ab either endpoint may be the center, and with both other slots equal the double-cost is 2 precisely when the pivot gives equal adjacency to a,b. Thus (1) is equivalent to

    4MN²−8(J2+R2)=Z, or J=NM/4−(Z+8R2)/(16N).

The diagonal terms of Z are 4Σ_a d_a²≥4Σ_a d_a=8M. Off-diagonal edge terms contribute at least 2Σ_edges G_ab², all other squares being nonnegative. Therefore

    Z+8R2 ≥ 8M+Σ_edges (2G_ab²+8N+8G_ab)
           = Σ_edges (2(G_ab+2)²+8N) ≥ 8NM.

This gives J≤(N−2)M/4 for every graph. If G is cut-minimal, switching the cut N(r) isolates r, with remaining edges corresponding exactly to odd triples containing r. Since no switching decreases M, summing over pivots gives NM≤3B. Hence J≤3(N−2)B/(4N). The finite improvement is exact at every order (the edgeless N=1 case is trivial separately).

## 3. Rotation-system repair and sparse transfer

For vertex-covered odd support with cover v, the five-point parity relation says the odd-triple indicator on V−v is a binary graph coboundary. Cone at a second vertex and take a cut-minimal representative G. Give each selected triple vxy a row-only ±2 skew comparison change at v, according to the oriented edge xy of G. On an even quartet having two selected faces, those faces correspond to an induced two-edge path; if the center is outside its endpoints in the selected order, the two increments cancel, otherwise all three crossing-parity bits toggle. The increase costs at most three. On an odd quartet the edited parity is valid and reversing all signs complements its three parity bits. Averaging the orientation and its reversal gives expected odd weight exactly 3/2. By A118 the total expected repaired weight is ≥H. With N=n−1, B=o, the bound in §2 proves the first result.

For arbitrary odd cocycles choose a minimum triple cofilling t of size m, with nm≤4o. Use A2's heavy/light argument with threshold n²/3200, so h≤9600m/n² and h≤n/100 is the stated hypothesis. Split t into t0 supported on light vertices, t_v meeting exactly heavy vertex v, and t2 meeting at least two heavy vertices; put m0=|t0|, m1=Σ_v|t_v|. Every subfamily of a minimum cofilling is minimum in its own coboundary class, so the G_v links of t_v are cut-minimal in the full complementary vertex set.

Good quartets of kind 0 use only light vertices. Good quartets of kind 1 meet exactly one heavy vertex v and their complementary light triple is not in t0. All remaining quartets number at most h m0+binom(h,2)binom(n−2,2). On kind 0, A2's degree-sensitive light bound gives

    o0 ≥ ((n+2)/2−h−3√(2n²/3200))m0
       ≥ (83/200)n m0.

The edge-coupled repair of t0 then gives expected weight at most e0+o0+(n−3)m0/2 ≤ e0+(183/83)o0, and 183/83<9/4. On kind 1 use the pivot-layer repair independently for each link. The sum of full link odd counts is at most o_g+(h−1)m1+h m0: the triples meeting another heavy vertex contribute (h−1)m1 and the excluded t0 triples cost at most h m0. Even loss is bounded by (3/4) times this full link odd count, and actual odd good quartets contribute exactly (3/2)o_g. Independently reverse all subfamily orientations, combine edits with any parity-compatible choices for t2, and invoke A118 once on the combined repair. Every bad quartet has weight≤3 after repair. Summation bounds the excess by

    (3/4)((h−1)m1+h m0)+3h m0+3 binom(h,2)binom(n−2,2)
      ≤4hm+3 binom(h,2)binom(n−2,2).

Here 0·(h−1)=0 if h=0. Thus the finite second result holds. If o=o(n⁴), then m=o(n³), h=o(n); the error is O(o²/n⁴)=o(o), including the exact o=0 case via no edits. This is a joint repair on all vertices, not a combination of crossing-number estimates on overlapping subsystems.

## 4. Sharpness of the graph-only pivot estimate

For each N choose a symmetric sign matrix S with diagonal 1 and independent fair off-diagonal signs so that tr(S⁴)=O(N³); such a choice exists since the expectation is O(N³). Indeed a four-step closed walk with four distinct indices uses four distinct mean-zero off-diagonal signs and contributes zero in expectation, while the number of tuples with a repeated index is O(N³) and every product has absolute value one. The graph A=(1−S)/2 can be switched to a cut-minimal representative; switching multiplies S by a diagonal ±1 matrix on both sides, preserving tr(S⁴), S's spectrum, and its diagonal. The resulting signed matrix still satisfies ||S||op=O(N^{3/4}).

Consequently M/N²→1/4 from |1ᵀS1|≤N||S||op. Also E_a μ_a²≤||S||op²/N²=o(1), and E_ab C_ab²=tr(S⁴)/N⁴=o(1). The right side of (1) tends to zero, so j→1/16. Repeated-endpoint contributions are O(1/N), hence J/N³→1/16. The product S_ab S_bc S_ca has expectation tr(S³)/N³=o(1), since |tr(S³)|≤||S||op tr(S²) and tr(S²)=N². Its odd-parity indicator has mean (1−tr(S³)/N³)/2=6B/N³ (repeated vertices have even parity). Thus B/N³→1/12 and J/B→3/4. These examples establish sharpness for the graph-only worst-case pivot penalty; they are not asserted to occur as link graphs of low-crossing rotation systems, nor to obstruct other repair strategies.

## 5. Reproduction and limitations

[Python](../sims/ArchdeaconPivotSquares10.py) checks (1) on 64 labeled motifs, all graphs through order 6 including all 1,574 cut-minimal representatives, and 144 deterministically sampled graphs and exact switch minima of orders 7–12. It checks the integer identity, the finite correction and the odd-triple cut inequality. [Lean](../sims/ArchdeaconPivotSquares10.lean) checks six declarations: motifIdentity (decide +kernel), finiteEdgeSquare, and four coefficient/threshold arithmetic facts. The local strict Lean 4.36.0-rc2 run passed with --trust=0 --error=hasSorry -DwarningAsError=true; only standard axioms printed (four arithmetic declarations axiom-free). The final exact push-only CI revision is 8eeb482e07a17863b54e8da6fa60a2a0625783b4; remote status to be checked separately. The earlier more complicated 87/38 certificate is preserved at the immutable prepared revision linked above and its test sources remain on ci/agent10. No numerical LP is used as a proof premise.

The graph and rotation arguments remain analytic rather than fully formalized. Independent mathematical review and external priority remain open. Next: improve actual rotation-dependent even losses and unrestricted repair rather than optimize the now-sharp graph-only single-pivot constant.
