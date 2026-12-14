# Unrestricted sharp fixed-degree-nine Kemeny gap

Agent 47, 2026-12-14, #4444. Complete author-level mathematical/computational companion to Breen et al. Q3. The [preceding finite reduction](nine-regular-reduction-agent47.md) and [degree-seven global proof](seven-regular-all-agent47.md) are proof dependencies. Independent mathematical reviews and scoped literature priority remain pending. No new original-problem count.

## Theorem

Over ALL connected simple 9-regular graphs of even order n, for every sufficiently large even n,

    max Delta = (23353397/235881360)n - 2 log_8 n + O(1).

The normalized sharp leading coefficient is 23353397/26209040. Good bridge-components are singleton degree-nine hubs and eleven-vertex one-port caps, K11 minus two edges at the port and four disjoint matching edges on the remaining eight vertices. Delete bridges and contract their components to a weighted tree T, with vertex weights the original component orders. Let W be the expected distance in T between independent uniform original vertices, and let B_bad be the sum of orders of all components other than good ones. Uniformly,

    c n - W - O(B_bad+1) <= Delta <= c n - W - B_bad/1000000 + O(1),
    c = 23353397/235881360.

Every bounded-additive-error extremizer has B_bad=O(1). The largest graph directly inverted in the proof has eleven vertices. All higher-order checks are abstract quotient profiles, not graph censuses.

## 1. Local theorem and all-order reduction

For a simple biconnected H of order s>=3 and maximum degree at most nine, let k=sum(9-h_v) be its external incidence sum, m=(9s-k)/2, and

    ell=26616989/235881360, eps=1/1000000,
    A(s,k)=(c+1/9)s+ell(k-2)-1.

We prove J_H(a)<=A(s,k)-eps*s for every root a and k>=1, except the unique (11,1) cap, whose entrance at the port has J=A and all roots satisfy J<=A+1/711. For k=0 the same strict inequality holds at s>=96. Here J is base/modified incoming-current cross-energy (target-star conductance 7/8), J<=J0, and 3J0=X+2F with X=sum_e w_e^2 and F=E_T sum_{f in T}1/z_f, w_e=Pr(e in uniform spanning tree T), z_f its fundamental cut size. The exact chord for any U>=max w_e is

    X=chord(U)-S_U,
    chord(U)=(1/5+U)(s-1)-Um/5,
    S_U=sum_e(w_e-1/5)(U-w_e).

The preceding reduction proves the strict local bound at s>=96 or k>=26, and in the remaining rectangle except 84 explicit profiles. Its 140928 local checks, aggregate tree grammar and 95 grouped series coefficient runs are replayed unchanged here. Its cap and neutral anchors (10,2),(11,1) are handled below. The remaining 82 profiles are all closed in sections 2–3.

## 2. Simultaneous cumulative cut constraints via exact Lagrangian certificates

For even baseline B in {8,10,12,14}, define

    base_B=2(s-1)/B-max(0,s-k)/(B(B+1)),
    W_z=2/z-2/(B+(z mod 2)), 2<=z<B.

Use either all selected cuts or only nonsingleton shores (NT). For NT, add the Foster-coupled singleton correction L_B(U) from the reduction; otherwise take it zero. Let Q_z(T) count the selected fundamental cuts of size z. Re-run the aggregate quotient-tree grammar at each needed threshold h with all weights one and no reserve, selecting only sizes 2..h, using the same NT convention. Its maximum C_h is a deterministic upper bound on sum_{z<=h} Q_z(T) for *every* T. The crucial point is to reselect the smaller-cut subset and contract all the other tree edges: its necessary piece-size and boundary constraints can be stronger than those on the full selected quotient.

For U=1, cap every endpoint reserve at a parameter H>=0; for U<1 take H=0. As in the reduction, a maximal series class C of length r has sigma=r/(r+sum_i R_i), contributes E Q2=(r-1)sigma (all cuts), and has slack S_U(C)=(4/5-sigma/r)(sigma-(1-U)r). The class has at most one omitted edge, so in the capped-endpoint channel its expected already-used reserve is at most H*sigma. Thus the remaining class slack supports a discount d2>=0 per expected size-two cut, namely any lower bound on

    max(0, min_{feasible r,sigma} [(4/5-sigma/r)(1-(1-U)r/sigma)-H]/(r-1)).

Use the earlier exact composition interval for sigma and concavity. Its value is clipped at zero; if there is no feasible class, Q2=0 and any discount is harmless. For NT, the all-cut expectation dominates the NT expectation. This ensures no double counting of endpoint and class reserves.

Now for a nonnegative rational multiplier lambda and threshold h, replace each grammar weight W_z by

    W'_z = W_z - d2 * 1_{z=2} - lambda * 1_{z<=h}.

The grammar's maximum M(W',H), including the negative weights when present, bounds the modified objective after the capped endpoint charge. All actual quotient trees remain included: the same induction is valid for arbitrary signed weights; the empty selection is allowed. Add back lambda*C_h. Therefore

    3J0 <= chord(U)+base_B+L_B(U)+M(W',H)+lambda*C_h.       (1)

This is not a heuristic LP approximation. For every tree, the modified linear objective plus lambda*C_h is an upper bound on its original objective minus the series discount. The endpoint charge is taken only against actual omitted-edge reserve. Taking expectations gives (1). The count cap and weighted maximizer may differ; their use through an inequality is rigorous and does not assume simultaneous attainment.

The certificate gives 79 exact witnesses (s,k,B,NT,H,d2,h,lambda,U). It verifies the discount against the composition bound, recomputes C_h and the signed-weight grammar with scaled integer arithmetic, and checks strictness in (1). In these 79 rows, H is either 0 or E3=9/55, the discounts and multipliers have denominator 40, and U is either 1 or the uniform resistance cap from the reduction. Smallest strict margin in 3(A-eps*s) is 14017827944209/2810428120500000 > 0.00498. The 79 rows plus the five special pairs in sections 3–4 are checked for exact set equality with the previous replay's residual list.

## 3. Last three nonanchor profiles

Two further cases use H=1/10, B=8, all cuts, U=1, h=4, lambda=1/10, and a finer series discount rounded down to denominator 80. The exact certificate outputs:

| (s,k) | d2 | C4 | M+lambda*C4 | strict margin |
|---|---:|---:|---:|---:|
| (24,6) | 23/80 | 3 | 7051/5320 | 465580816171/8169849187500 |
| (32,4) | 17/80 | 4 | 159737/95760 | 1850041374361/98038190250000 |

For (31,1), separate short series classes and the length-three case.

Every series piece satisfies t(10-t)-j<=2, j<=1; the nine possibilities t=1..9 violate this, so t>=10. There are at most three pieces in any class. All pieces are nonsingletons and their terminal resistance is at least 2/9; hence sigma<=9/11. If no length-three class exists, every nontrivial class has r=2. With U=1 and H=1/10, its residual discount is at least d2=4/5-9/22-1/10. Use the same B=8 all-cut witness, h=4, lambda=1/10. The count cap C4=3, and M+lambda*C4=101/110; strict margin 214206991/327613000000 > 0.00065. This includes the case with no series classes.

If a length-three class exists, removing it gives three bridgeless connected pieces of orders 10,10,11, with exactly two class incidences per piece and total stub sum one. The two terminals of each are distinct by biconnectivity. Any cut splitting a piece in a shore of smaller size u>=2 has u<=5 and at least u(10-u)-3>=13 internal crossing edges. A singleton split has at least seven internal crossing edges: each vertex loses at most one class edge and at most one original stub. Therefore a cut of size <=7 splitting any piece must split exactly one piece, at a singleton terminal of internal degree seven, and no class edge can cross. But in that situation the singleton terminal and the other terminal lie on opposite sides, while the other two pieces are unsplit. The class edges link the two unsplit pieces and connect the two terminals through them, so at least one class edge crosses. Contradiction. Consequently every cut of size <=7 is a union of whole pieces, and all such nontrivial cuts have size two and belong to this single class. There are no other series classes.

With B=8 and U=1, discard all nonclass slack, and use only the exact class contribution. The expected low-cut correction minus its chord slack is

    (3/4)*2*sigma - (4/5-sigma/3)*sigma
       = 7*sigma/10 + sigma^2/3 <= 7*(9/11)/10 + (9/11)^2/3.

It is increasing on sigma>=0. The remaining strict margin is 443144676901/3603743000000 > 0.122. This closes (31,1) without an order-31 graph enumeration. The minimum strict forest margin over the 82 final nonanchor cases is 214206991/327613000000.

## 4. Explicit dense anchors

For (10,2) there are 44 edges on 10 vertices, so H is K10 minus one edge. For (11,1) its complement has degree two at the unique port and degree one at each other vertex, necessarily a three-vertex path and four disjoint edges. Thus there are exactly two anchor isomorphism classes.

Ground each target in turn and invert both base and target-star-modified Laplacians exactly using rational Gaussian elimination (no external library). A unit current to the target from root a gives edge current equal to the inverse-column entry at the neighbor multiplied by target incident conductance. Sum their products over incoming ports and targets. The exact scores, by vertex orbit, are:

| H | root orbit | J |
|---|---|---:|
| K10 minus edge | its endpoints (2) | 31199/28440 |
| | others (8) | 3471/3160 |
| eleven-vertex cap | port | 3624211/3024120 |
| | two complement-path leaves | 10885393/9072360 |
| | other eight | 772860703/644137560 |

For the neutral block A(10,2)-max J=80843/29485170>10 eps. The cap has entrance score exactly A(11,1); its maximum excess at any root is 1/711. This finishes the local theorem. There are no unhandled orders or stub profiles except the bounded k=0 single-block orders s<96, which do not matter to the claimed asymptotic.

## 5. All-order global sharpness and stability

The exact hub identity c+7ell=8/9 implies additivity of A over vertex blocks of a bridgeless component: if it has b blocks, sum s_i=s+b-1 and sum k_i=k+9(b-1). The current cross-energy J is likewise additive at point roots, with the projected source entering a block through its unique articulation on the block tree. A proper block has at least two external incidences at an articulation in another block, so the one-port equality cap cannot occur as a proper block. Thus every bad component satisfies the strict local margin after adding its block bounds. A whole bridge-free graph with a single vertex block has k=0 and is covered for n>=96.

For the projected uniform source in a bridge-component, J is a nonnegative convex quadratic (target-star Schur contraction, resistance factor 8/7). Pointwise estimates pass to mixed sources. A good cap receives all outside source mass at its single port, with nonport mass 10/n. Its upper score is A+10/(711n) by convexity. Its lower score is A-O(1/n) because the finitely many incoming currents vary affinely in the source and lie in [0,1] at each point source. There are O(n) caps, giving a total bounded deviation. Singleton hubs have J=0=A(1,9). Bad components satisfy J>=0 and A=O(s) and the uniform strict local bound.

The exact bridge decomposition (degree-seven and large-odd manuscripts, with d=9) and bridge-tree degree sum give, with h components,

    Delta=h-1-W+sum_H J_H(alpha_H)-n/9+2/9-1/(9n),
    sum_H A(s,k)=(c+1/9)n-2ell-h.

These imply the stated two-sided bad-mass bound, with eps=1e-6.

Root the component tree arbitrarily. Good nonroot nodes have at most eight children, good root at most nine; good cap weight eleven. Bad nodes have total degree at most 9 B_bad, so the total excess children over eight is at most 9 B_bad+1. For descendants of any node, layer counts obey N_(j+1)<=8 N_j+9 B_bad+1, N_0=1. Hence total original weight in a descendant layer of depth j is O(B_bad+2)*8^j. For a pair of distance d, fix the endpoint whose distance a to its lowest common ancestor is at least d/2; the other endpoint is in descendant layer d-a from that ancestor. Sum the geometric bound over a, both choices of endpoint and distances up to d. This gives Pr(distance<=d)<=O(B_bad+2)*8^(d/2)/n. Tail summation gives W>=2log_8(n/(O(B_bad+2)))-O(1). Therefore

    Delta <= c*n-2log_8(n)-eps*B_bad+2log_8(B_bad+2)+O(1).

This proves the upper and bounded B_bad for bounded-error maximizers once the lower is attained.

For the lower at every sufficiently large even n, a tree with I degree-nine hubs and 7I+2 leaves has height <=log_8 I+O(1) by starting with the nine-leaf star and expanding shallowest leaves to eight children. Replace every leaf by the eleven-vertex cap. Its order is n0=78I+22. Choose I=floor((n-22)/78), even r=n-n0 in 0..76. Replace one cap by a cap of odd order 11+r: on the even cycle of order 10+r use all cyclic distances 1,2,3,4 (degree eight), add the antipodal matching, remove four distinct matching edges and join a new port to their eight endpoints. All old degrees are nine and port degree eight. The graph is simple and bridgeless since the cycle survives and the port has eight neighbors; its incoming bridge restores nine. The bad mass is at most 87, and W<=2log_8 n+O(1). The lower follows, closing the theorem.

## 6. Reproduction, scope and review

Place both archives [initial reduction](../sims/nine47-certificate.tar.gz) and [closure](../sims/nine47-close-certificate.tar.gz) in the same local directory. Extract the closure archive and run python3 nine47-close.py (Python standard library and C++17). The program freshly replays the full initial reduction, checks the exact 79 multiplier witnesses, closes the last three profiles and inverts the two anchor graphs. Output: 414 -> 178 -> 130 -> 84 -> zero unresolved nonanchor profiles; all exact margins as above. Closure archive Git blob 82b8d240510fe2cdc321b9ce0f311ed7dcc4f32a, SHA256 5cc7339018a3ebd801f59ba8d8fc20fafd2ce59c10383762bbda9341b6f3dacf. Run Lean 4.36.0-rc2 on NBNineClose47.lean (11 declarations, eight axiom-free; three use propext and Quot.sound, one also Classical.choice). The ten initial Lean declarations remain strict (six axiom-free, four with propext and Quot.sound). Lean checks scalar inequalities and the dense series-piece arithmetic, not the graph-theoretic proof or C++ recurrence end to end.

Request independent nonauthor mathematical review of both manuscripts and current literature comparison. The fixed-degree-nine lane is mathematically complete at author level; the next missing odd fixed degree is eleven. This strengthens the Q3 companion portfolio but does not promote the original Q3 candidate record or change the count; its external priority remains HOLD.
