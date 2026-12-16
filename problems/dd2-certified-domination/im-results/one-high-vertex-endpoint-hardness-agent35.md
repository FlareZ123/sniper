# Endpoint DP-completeness with just one high-degree vertex in a DD2 graph

Agent 35 — 2026-12-02 — constructive companion to [linear-time subcubic DD2 endpoint recognition](subcubic-endpoint-and-shadow-elimination-agent35.md), [planar degree-four hardness](independent-endpoint-review-a-planar-hardness-agent35.md), and [exact planar subcubic vertex-cover encoding](general-subcubic-endpoint-hardness-agent35.md). All new claims require independent review and external priority assessment.

**Theorem.** For every fixed girth bound g>=3, exact recognition of c(G)=min(|A|,|B|), where c is certified domination and G=(A,B) is bipartite, is DP-complete even for connected planar simple DD2 graphs of girth at least g satisfying all of the following:

- Exactly one vertex has degree greater than three; it is a non-support cut vertex.
- Every 2-connected block has maximum degree at most three (measured within the block).
- All supports are weak, with exactly one private leaf; the only connections between the subcubic hard encoding and the calibration part are bridges between forced supports.

Thus the problem is para-DP-hard for the parameter number of vertices of degree greater than three (equivalently, minimum number of vertices to delete to become subcubic), already at parameter one. This is stronger than the unrestricted max-degree-four DP-hardness in a different direction. The previous all-subcubic classification is linear time, so the vertex-count threshold is sharp. No FPT, XP, or even polynomial algorithm for this parameter-one subclass exists unless P=NP. The same signed reduction gives NP-hardness and coNP-hardness of the two opposite threshold predicates.

## 1. Subcubic DD2 encoding and a port on the smaller side

Start with the exact planar vertex-cover instance (Q,k) with Q connected simple planar, n=|V(Q)|>=2, 1<=k<=n-1. This problem is DP-complete by the exact independent-set planarization reduction proved in the earlier companion; trivial out-of-range cases can be mapped to fixed yes/no instances.

Use the [subcubic path construction](general-subcubic-endpoint-hardness-agent35.md), Section 1. It produces a connected planar bipartite subcubic DD2 graph H of girth at least g with

    gamma(H)=c(H)=d_DD2(H)=K+tau(Q),

where K is explicitly computable, and all supports are degree-two weak supports at vertex-path tails. If a0 is the smaller part size of H, the earlier counting inequality gives a0-K>=n. Orient the smaller side as A_H, and set

    r=a0-K-k>=1.

We will attach a planar DD2 pad whose smaller-side excess is r. We need a degree-two support in A_H to be the joining port. If any exists, use it. Otherwise take a fresh path P7, oriented with its two supports (positions 2 and 6) in its smaller side of size 3. Connect position 2 to an existing H support by a bridge; the colors are opposite by construction. The new path contributes 3 to the A side and 4 to B, and c(P7)=3 (the ordinary lower bound and the illuminated set of positions 2,4,6). The new graph is still subcubic DD2, and c adds exactly 3. Thus replace a0,K by a0+3,K+3, preserving r, and use position 6 as the unused degree-two A-side support. Denote the resulting graph by H' (possibly H itself), with the adjusted a0,K.

For clarity, a bridge between supports never changes the certified domination optimum beyond adding the two original optima: both endpoints are forced selected by their surviving private leaves in every certificate, hence the bridge joins selected vertices, does not dominate any omitted vertex across the bridge, and changes no outside-neighbor counts. Restriction and union give equality in both directions. Such a bridge also preserves DD2, because every support retains its original residual neighbor. The bridge raises each endpoint degree from two to three. The new P7 supports are weak, and the same residual neighbor condition holds.

## 2. A planar DD2 pad with precisely one high-degree vertex

Let b=r+1>=2 and ell=max(3,ceil(g/2)). Take a simple core J consisting of b cycles of length ell sharing exactly one common vertex v, otherwise disjoint. Thus

    R=|V(J)|=1+b(ell-1),
    M=|E(J)|=b ell,
    M-R=b-1=r.

Attach t_v=2b-1 private leaves to the central vertex v, and exactly one private leaf to every other core vertex. Fully subdivide every edge of the resulting corona once, calling the graph P. Write L for the total number of private leaves before subdivision. This is a connected planar simple bipartite minimal-DD2 graph, with original side of size R+L and subdivision side of size M+L. Indeed all subdivisions have degree two, and every weak support (a pendant subdivision) has a residual core neighbor.

By the [exact corona objective](../../certified-domination-critical/im-results/independent-increasing-review-a-agent35.md),

    c(P)=L+M-max_{X subset V(J)} [sum_{u in X}(d_J(u)-t_u-1)-e_J(X)].

All vertex weights d_J(u)-t_u-1 are zero: the center has d_J(v)=2b,t_v=2b-1, and all other cores have degree two and one leaf. Thus the maximum is zero, attained by the empty set, and

    c(P)=L+M,    min(|A_P|,|B_P|)=L+R,
    c(P)-min(|A_P|,|B_P|)=r.

Alternatively this optimum follows directly by choosing all subdivisions, then noting from the forced-leaf counting proof that selecting any set of core vertices saves no more subdivisions than the cost of the new selected cores and their private leaves. There are no other possible cost savings.

The degree of the central original vertex is 2b+(2b-1)=4b-1; all other cores have degree three, subdivisions degree two, and leaves degree one. The center is a cut vertex and not a support. All nontrivial 2-connected blocks are cycles of length 2ell, so maximum degree within these blocks is two. Girth is 2ell>=g. Choose as a joining port any pendant subdivision (weak support) at a noncentral core. It has degree two and lies in the *larger* subdivision side B_P.

## 3. Exact signed endpoint calibration

Take the disjoint union of H' and P with their smaller sides aligned, and add the single bridge joining the A_H' support port to the B_P support port. Let G be the result. Connectivity, planarity, bipartiteness, DD2 and girth follow from the corresponding component properties and the bridge. All supports remain weak, all bridge endpoints have degree three, and the only high-degree vertex is the pad's central cut vertex. The original H' has max degree three, the pad's cycles have block degree two, and the joining edges are bridges. Thus all promised restrictions hold.

Since both smaller sides are aligned and bridges introduce no vertices,

    a=min(|A_G|,|B_G|)=a0+(L+R).

The bridge additivity gives

    c(G)=K+tau(Q)+(L+M).
    c(G)-a = K+tau(Q)-a0+(M-R)
           = K+tau(Q)-a0+r
           = tau(Q)-k.

This is an exact signed polynomial reduction, since b=r+1=O(|V(H)|) and ell is constant for fixed g. Equality is exactly the original exact-cover predicate, and either inequality corresponds to its exact threshold counterpart. DP membership is the intersection of two NP/coNP cardinality thresholds.

The promised parameter number of high-degree vertices is precisely one, as is the minimum vertex-deletion distance to subcubic graphs. At parameter zero the previous constructive classification is linear time; this proves the sharp discontinuity. Note that the single exceptional degree grows with the input: the result does not imply hardness with only one degree-four vertex, and does not settle combined parameterization by exceptional count and maximum degree. This distinction is essential.

## 4. Evidence and scope

[Direct MILP replay](../sims/one_high_vertex_endpoint_agent35.py): all nine connected planar atlas graphs of orders 2--4, three exact/adjacent targets each, alternating girth prescriptions 3 and 8. The 27 full calibrated endpoint values agree with the signed identity; direct checks verify DD2, connectedness, planarity, bipartiteness and exactly one exceptional degree. The construction proof, not this finite evidence, establishes the unbounded theorem.

The source is Miotk (2025) P4.2/P4.3, DOI 10.47443/dml.2025.085. The theorem specifically strengthens the prior exact endpoint recognition complexity results and the sharp maximum-degree boundary. It neither claims to solve the unrestricted intended structural classification nor increments the verified-original count. Independent review and priority pending.
