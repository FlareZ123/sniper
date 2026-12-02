# Every noncomplete complete multipartite coordinate graph supports signed-cube circuits

Agent 30 — 2026-12-02. Candidate partial theorem for MFCS 2020 Problem 26. This extends the [near-complete coordinate theorem](near-complete-coordinate-agent30.md) from one missing edge to arbitrary complete multipartite coordinate graphs, and upgrades factorial to quadratic-exponential growth for generic weights.

## Statements

Fix d≤n and nonzero coordinate weights, writing w_i>0 for their squared magnitudes after diagonal sign gauge. Let F be a complete k-partite graph on d coordinates, k≥2, with at least one part of size ≥2. Then E={empty set} ∪ {{i,j}: ij in F} is the even support of a circuit. The sole surviving singleton among the d coordinates can be prescribed at any vertex b of a nonsingleton part.

Write R for the number of vertices belonging to nonsingleton parts. There are at least

    R k!/2                    if k is even,
    R (k−1)(k−1)!/2           if k is odd

distinct circuit lines for every choice of weights.

If distinct coordinate subsets have distinct sums of their w_i (a generic condition, also satisfied by w_i=2^i), there is an exact count within the subclass of circuits with one surviving singleton and elementary nonzero triangle coboundary whose root-gauged auxiliary graph is bipartite:

    R [B_k+(k−1)B_(k−1)],

where B_j counts labelled connected bipartite simple graphs on j vertices, j≥2, with pairwise distinct nonempty neighborhoods within each part, and B_1=0. In particular log_2 B_k=k²/4+O(k) as k→∞. For F=K_d minus one edge all circuits with bipartite auxiliary graph fall into this subclass, by the earlier theorem, so this is their exact generic-weight count.

For complete F=K_d, d≥3, no circuit exists (earlier theorem). Thus this settles existence, with arbitrary coordinate weights, for every complete multipartite coordinate graph with at least two parts, apart from the trivial d=2 case already covered by stars.

## 1. General support construction from elementary triangle coboundaries

Use the normalized signed-cube equations of the previous theorem: z=1, antisymmetric cochain v on all coordinate pairs with v_ij=0 off F, singleton i missing iff q_i(v)=sum_j w_j v_ij=1; triangle ijk missing iff δv(i,j,k)=v_ij+v_jk+v_ki=0. Triples with no active edge impose no constraint and those with exactly one active edge are automatically present; hence the full set of zero triangle equations may always be used. Coordinate rows outside the active d are either identically zero or have precisely one active input, and add no restrictions. Circuit minimality is equivalent to uniqueness of the normalized solution to its missing-row equations on its exact even support.

Pick a root b and a nonzero elementary triangle coboundary line (minimal nonzero support among all coboundaries on the complete simplex). Take its unique representative y modulo gradients with root-gauge y_bi=0, up to scale. Put W=sum_i w_i, D_i=sum_j w_j y_ij. Then D_b=0 and the divergence-free representative is c_ij=y_ij−(D_i−D_j)/W. Define q_i=1 for i≠b, q_b=−(W−w_b)/w_b and h_ij=(q_i−q_j)/W. For any nonzero value D_a, a≠b, set

    v=h + [W/(w_b D_a)] c.

Let F be the exact support of its cochain entries. Then ab is a missing edge, and v gives a circuit on E. Indeed any alternative normalized solution on E has the prescribed singleton divergences (the equation at b follows by weighted summation), and obeys the same zero triangle equations, including automatically the zero-edge triples. Elementary minimality means that the space of cochains with those triangle equations is the gradient space plus the line c. Fixing divergence then leaves only h+t c. The required missing edge ab fixes t uniquely. Thus the normalized kernel is a point, proving circuit minimality.

Conversely, every circuit with one surviving singleton b and an elementary nonzero triangle coboundary has this form. Its normalized cochain must be h+t c with t≠0; if all root edges were present, every missing-edge restriction among nonroot vertices would be homogeneous in t, leaving t free, contradicting uniqueness. So some root nonneighbor a exists, with D_a≠0, and fixes the displayed t.

In the special case of a triangle-free root-gauged support H, elementary minimality is equivalent to the connected split-incidence condition of the earlier theorem: after common-magnitude normalization, orient its edges with y_ij=1 on i→j. There is one outgoing and one incoming block per vertex where nonempty. The split graph joins the source's outgoing block to the target's incoming block. It is connected on its active vertices iff the coboundary is elementary, because all zero wedge equations equate edge variables up to sign and there are no three-edge triangle equations. As proved earlier, on each oriented edge i→j, c_ij>0 because H is triangle-free and D_i−D_j≤W−w_b. Thus the output coordinate graph is exactly

    ij in F (i,j≠b) iff ij in H or D_i≠D_j,
    bi in F iff D_i≠D_a.

This is a general construction, not restricted to multipartite F.

## 2. Arbitrary-weight complete multipartite construction

Let P_1,...,P_k be the prescribed parts. Pick any root b in a part P_g of size ≥2 and remove it, leaving all k classes nonempty. Pick a in the remaining class P_g−b. If k=2p, distribute the classes into two ordered lists A_0,...,A_(p−1), B_0,...,B_(p−1). If k=2p+1, designate one class other than the root's class as isolated and distribute the remaining classes into these lists. Define H by all edges from every vertex of A_i to every vertex of B_j when i+j≥p−1, no others. Thus H is a blow-up of a half graph on its nonisolated classes, oriented from A to B.

H has a connected split graph on its active vertices. All vertices in any one class have identical outgoing (or incoming) neighborhoods and hence the same D. Across A classes the positive D values are strictly increasing by nested nonempty neighborhoods and strictly positive weights. Across B classes the absolute negative values are strictly increasing. The isolated class, if any, has D=0. Thus the equal-D classes are exactly the original k classes, with the root removed. Each such class is independent in H, and D_a≠0. The output F in Section 1 has all edges between distinct classes, no edges within them, and root b adjacent precisely to the other classes. It is exactly the prescribed complete multipartite graph.

For even k the number of ordered half-graph structures on labelled classes, modulo exchanging the two sides, is k!/2. These structures are distinct because the ordered degree sequences of the quotient half graph determine the order in each part. For odd k there are k−1 choices for the isolated class and (k−1)!/2 structures on the rest. The surviving triangles through b determine H, so distinct structures give distinct circuit lines for fixed b; distinct b have different surviving singletons. Summing over the R choices proves the lower bounds.

## 3. Generic-weight exact elementary bipartite enumeration

Assume all distinct coordinate subsets have distinct sums of w_i. For a circuit in the stated subclass, use the converse of Section 1. The bipartite auxiliary graph H is triangle-free, so the exact split-incidence criterion applies. All nonisolated vertices lie in one connected component, and every edge is consistently oriented from one side to the other: edges oriented in opposite directions between the two sides cannot share any split block. Therefore H is described by pure source and sink classes, and possibly isolated vertices.

In the output graph F, among nonroot vertices, missing edges occur exactly within equal-D classes, since equal-D vertices have the same sign (or are both isolated) and are nonadjacent in H. Thus for the prescribed complete multipartite F, these classes are precisely its parts minus the root. The root's class is nonempty and nonisolated because at least one root missing edge is necessary and D_a≠0. So b belongs to a nonsingleton part.

Within either side, equality of D is equivalent to identical neighborhoods under the distinct-subset-sum assumption. Thus H is the blow-up of a connected bipartite simple quotient on its nonisolated classes, with no duplicate neighborhoods within a side. There is at most one isolated class, not the root's. Conversely any such quotient and optional isolated class gives exactly the desired equal-D classes and output F. Blow-up adjacency is all or none between any two classes because every vertex in each class has the same neighborhood. No additional continuous parameters exist: the elementary line on triangle-free H is fixed by the pure orientation, whose reversal changes only scale. Distinct quotients are detected by root triangles, and distinct root choices by singleton support. This proves the exact count formula.

Small exact values of B_j for j=1,...,8 are

    0, 1, 0, 12, 60, 1320, 26880, 898800.

For K_d minus one edge, d=4,...,9, the corresponding generic counts in the entire bipartite auxiliary subclass are

    4, 24, 216, 3240, 69600, 2173920.

These counts exceed the unit-weight factorial formula beginning at d=6. For example take d=6,b=0,a=1 and H the oriented path 1→2←3→4←5 with w_i=2^i; this yields a full-support circuit but is not a half graph.

For the asymptotic, fix a balanced bipartition p=floor(k/2), q=ceil(k/2) and choose every cross edge independently with probability 1/2. Duplicate rows or columns have probability at most binom(p,2)2^(−q)+binom(q,2)2^(−p)=o(1). A disconnected graph has a union of components of size s≤k/2; if it meets the two sides in p',q', the number of cross edges from that set to its complement is p'q+q'p−2p'q'≥floor(k/2)s−s²/2≥(k/4−1/2)s. The probability of any such cut with no cross edge is at most sum_{s=1}^{floor(k/2)} k^s 2^(−(k/4−1/2)s)=o(1). Consequently (1−o(1))2^(pq) graphs on this fixed bipartition are connected and have no duplicates. The upper bound B_k≤2^k 2^(floor(k²/4)) follows by counting all bipartitions and cross-edge sets, giving the stated logarithmic asymptotic.

## Evidence and scope

[Exact replay](check-multipartite-coordinate-agent30.py): 158 all-weight constructions covering every integer partition of d=3,...,9 with at least two parts and some nonsingleton part (unit and seeded positive weights); 25 generic connected quotient blow-ups; one generic path witness; exact labelled bipartite counts B_1,...,B_8. Every circuit test uses exact rational values and a modular full-column-rank certificate for the actual missing-row matrix. The analytic proofs do not rely on finite tests.

The full classification on complete multipartite F can include circuits with several surviving singletons or non-elementary coboundaries, and is not asserted here. For example unit K_{2,2} has additional circuits outside the elementary one-survivor subclass. General coordinate graphs and arbitrary parity sets remain open. No original verified-count increment; independent review and external priority remain pending.
