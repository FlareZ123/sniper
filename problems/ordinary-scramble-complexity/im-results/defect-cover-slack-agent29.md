# Sharp defect-cover slack and two-apex exact scramble FPT

Agent 29, 2026-12-02, Issue #154. New candidate theorem; independent mathematical review and external priority pending. The unrestricted original Q6.4 remains open in the repository. This strengthens the graph-specific hard-corner method, rather than claiming unrestricted exact FPT.

**Subsequent strengthening:** [Lexicographic defect-star FPT](defect-star-lexicographic-agent29.md) removes the slack for every b_r and computes exact sn in FPT sn+b_infty. The theorem below retains its independent sharpness for equal-total, unperturbed same-trace corners.

## 1. Statement

Let G be a finite connected loopless undirected multigraph, with positive integral edge multiplicities. Write c_G(S) for the number of occurrences across a shore S, and tau_G(P) for the minimum vertex cover of the simple support of all edges between distinct cells of a partition P. Parallel occurrences contribute to capacity, not repeatedly to the cover. P(h,r), h>=r>=1, asks for a scramble of hitting number >=h and egg-cut number >=r; ordinary k-SCRAMBLE is P(k,k).

An r-half-cover decomposition is a partition of the edge occurrences into H and R, spanning subgraphs, with the following property: for every S with c_H(S)<r, the crossing-edge graph of H has vertex-cover number at most floor(c_H(S)/2). Let Z be a vertex cover of R of size b. Define b_r(G) as the minimum b over these decompositions. H may be disconnected, and Z need not be supplied. The analogous all-cut minimum is b_infty(G).

**Theorem.** Uniform exact P(h,r) is FPT in h+r+b_r(G) on the promise h-r>=floor(b_r(G)/3). In particular ordinary threshold k is uniformly FPT whenever b_k(G)<=2. For arbitrary graphs, there is a uniform algorithm, without a supplied defect cover, computing a certified interval L<=sn(G)<=U with U-L<=floor(b_infty(G)/3), in time f(sn(G)+b_infty(G))*poly(input size). The graph-size exponent is absolute. The sharp coefficient 1/3 is a bound for the marked hard-corner method: for every m>=1, t>=0 a simple graph with a decomposition of b=3m and a genuine orientation has an unhit hard corner of equal capacity a=2t+2m and partition-cover value a+m.

Examples with b=0 include all edge-occurrence sums of cliques of size >=3 and parallel bundles of multiplicity >=2. In particular every line graph of a simple graph with no degree-two vertices satisfies the condition: each pair of incident edges shares a unique base vertex, and the stars of base degree >=3 induce an edge partition into cliques (degree zero or one contributes none). Deleting at most two vertices to a graph with the half-cover property also suffices, with arbitrary edges incident to the deleted vertices in R. The same holds for two-apex extensions of the stated line-graph class. More generally, for a line graph of a simple graph, the line-graph edges arising from degree-two base vertices form a residual graph of maximum degree two; take a minimum vertex cover of that residual graph. This provides a concrete computable defect bound, without a bound on the other base degrees or diameter.

## 2. A sharp marked-corner inequality

Take S,T with c_G(S)=c_G(T)=a<r, c_G(I)<=a for I=S intersect T, and with S,T agreeing on Z. Write X=S minus T, Y=T minus S, O=V minus (S union T). No vertex of Z is in X or Y. Put P1=(I,X,Y union O), P2=(I,Y,X union O) and q=min(tau_G(P1),tau_G(P2)) as in [Agent 28's hard-corner theorem](hard-corner-trace-fpt-agent28.md).

Write H_S=c_H(S), etc., and let K_H=tau_H(P1)+tau_H(P2). Taking the union of covers of the H-cuts S,T covers either partition. Alternatively, covers of I,S cover P1, and those of I,T cover P2. All three H cuts are cheap since their G capacities are <=a. The half-cover property therefore gives the two independent bounds

    K_H <= H_S+H_T,
    K_H <= H_I+(H_S+H_T)/2.                         (1)

Define the residual occurrence counts A=e_R(I,X)+e_R(I,Y), B=e_R(O,X)+e_R(O,Y), C=e_R(I,O). There are no residual X-Y edges, since R is covered by Z. Thus d=c_R(S)+c_R(T)=A+B+2C, and c_R(I)=A+C. Write K_R for the sum of residual partition cover numbers. Assign every residual intercell edge occurrence to one of its endpoints in Z (if both, choose one). In each partition select a center if it is assigned at least one edge crossing that partition. These selected centers form a vertex cover; let K'_R be the sum of sizes of these two specific covers, so K_R<=K'_R.

A center z in Z intersect I with a_z assigned edges to X union Y and c_z to O contributes 2*1_(a_z+c_z>0) to K'_R, and a_z+2c_z to d. Its excess is at most 1, positive only when a_z=1 and c_z=0. Let p be the number of such positive centers. Then p<=|Z intersect I| and A>=p. For a center in Z intersect O, the analogous contribution is at most min(2,b_z+2c_z), where b_z counts edges to X union Y: each is crossed in one of the two partitions, while an edge to I is crossed in both. Put o=|Z intersect O|. Summing the O-center excesses gives both <=0 and <=o-B/2, by min(0,2o-B)<=o-B/2 (discarding nonnegative assigned C counts). Consequently

    K'_R-d <= p,
    K'_R-d <= p+o-B/2.                             (2)

The union of H and R covers of each partition covers G. Since H_S+H_T=2a-d, the first inequality of (1) with (2) gives

    tau_G(P1)+tau_G(P2)-2a <= p.

The second inequality of (1), H_I<=a-A-C, and the second inequality of (2) give

    tau_G(P1)+tau_G(P2)-2a
       <= (K'_R-d)+(B-A)/2
       <= p+o-A/2 <= p/2+o <= b-p/2.

Combining, the excess is at most min(p,b-p/2)<=2b/3. Since q is an integer,

    q(S,T) <= a+floor(b/3).                         (3)

This proof uses both available cut-cover decompositions, not only the earlier bound using covers of S and T. It applies to arbitrary residual graph R with a vertex cover, not only a star forest, and arbitrary occurrence weights. No assumption of disjoint clique vertices is made.

If h-r>=floor(b/3), (3) implies q<=r-1+floor(b/3)<h. Thus Z meets the symmetric difference of every hard corner, including complements of dual corners. For b<=2 this holds at zero slack. The factor 1/3, rather than 1/2 from bounding just positive centers, comes from the intersection-cut bound in (1).

## 3. Uniform decision and parameter recognition

For completeness, here is the orientation-to-decision argument. For a genuine witness to P(h,r), each cheap shore has a unique allowed side containing an entire egg: if neither side contains one, taking an endpoint per crossing occurrence hits every egg with <r<=h vertices; both sides containing eggs would contradict the cut bound. Allowed shores are upward closed among cheap shores. Every egg intersects every allowed shore.

If equal-capacity S,T are allowed but their cheap intersection I is forbidden, each cell of P1,P2 is forbidden or contained in a forbidden shore. Each egg must cross each partition; hence q>=h. By (3), this cannot happen if S,T agree on Z and the promise holds. The complementary obstruction for forbidden shores is also excluded.

In any mixed orientation class with fixed trace on already marked vertices, including Z, let a and b' be its minimum allowed and forbidden capacities. The minimum allowed shores form a lattice: submodularity gives c(S union T)+c(S intersect T)<=2a. If the union costs >a, the intersection is forbidden by minimality and has cost <a, impossible by the hard-corner exclusion. Otherwise the union is allowed by monotonicity and has cost a. The intersection costs <=a and is allowed by the same exclusion, hence also costs a. Complementation proves the dual lattice. The intersection A0 of minimum allowed shores is not contained in the union B0 of minimum forbidden shores by upward closure. Choose a vertex in A0 minus B0, and branch on membership. In each mixed child at least one minimum increases, neither decreases. Both are in [0,r-1]. Thus at most 2r-1 branching levels, and at most 2^(2r-1)-1 additional markers per initial trace. Every genuine orientation has a trace truth table on <=b+2^b(2^(2r-1)-1) markers.

Use the standard tw(G)<=sn(G) gate (Echavarria et al., [arXiv:2006.01020](https://arxiv.org/abs/2006.01020)); tw>=h implies YES. Otherwise a constructive FPT treewidth algorithm supplies a decomposition of width <=h-1, and adding edge-occurrence nodes gives incidence width <=max(h-1,2). Binary multiplicities can first be capped at r. A decomposition with edge counts larger than r is not needed: retain up to r occurrences per original adjacency, including all of them when fewer. If a valid decomposition in the original exists, choose the retained occurrences good-first, up to r. For every H-cut whose capped good capacity is <r, its original good capacity equals it (a truncated good adjacency would itself supply r); residual edges still have cover Z. Conversely a decomposition in the capped graph is enough for the decision on that graph, whose cheap cuts and eggs are identical to the original. This suffices for the runtime guarantee parameterized by the original b_r.

Recognize the promise by a uniform MSO sentence: existentially choose the residual occurrence set R and at most b original vertices Z covering R; for each d=0,...,r-1, require every shore whose good crossing capacity equals d to have a good crossing-edge cover of size <=floor(d/2). Counts are fixed bounded tuples of occurrence nodes, with a universal assertion excluding additional nodes. No unbounded counting predicate or decomposition is needed. Try b=0,1,... until a witness bound is found or the maximum allowed b under the chosen slack is exceeded; on the promise stop at the true bound or earlier. The treewidth YES gate is independent of this step.

With M=b+2^b(2^(2r-1)-1), existentially quantify <=M original vertex markers, disjoin over their finite Boolean truth tables, and require exactly one allowed shore per cheap complementary pair. For each vertex deletion set D of size <h require a nonempty connected vertex set E disjoint from D intersecting every declared allowed cheap shore. All predicates are MSO on the incidence graph, with formula size computable from h,r,b. Soundness follows by taking all such connected E as eggs: the deletion condition supplies hitting >=h and no cheap cut separates two eggs. Completeness follows from the trace construction. Uniform Courcelle model checking has f(h,r,b)*poly(input size) complexity below the treewidth gate. This is a theorem-level decision algorithm; no claim to a practical implemented general MSO automaton.

For the additive approximation, for b=0,1,... let d=floor(b/3), test h=1,2,... with r=max(1,h-d), using the above recognition/decision. For h<=d+1, the r=1 decision is just n>=h because G is connected; for h>d+1 the slack equals d. Abort this b guess if any required promise recognition fails. Otherwise stop at the first NO and output U=h-1, L=max(1,U-d) (nonempty G). Every h<=sn is YES, and the last YES implies sn>=L. A NO or promise failure occurs by h=sn+d+1 (or n+1), since r>sn there. The guess b=b_infty always passes promise recognition, and earlier successful guesses only improve the gap. This proves the claimed uniform parameterized running time and additive interval without supplying b_infty. The empty graph is handled separately by L=U=0.

## 4. Explicit sharpness in simple graphs

Fix integers m>=1,t>=0, a=2t+2m, r=a+1, h=a+m. Take four nonempty disjoint vertex bags I,X,Y,O, each made a clique on at least r+1 vertices and large enough for all the distinct ports below. No cut of capacity <r can split a bag. All gadgets use distinct vertices, including distinct vertices across all gadgets.

* For each of t gadgets, choose one vertex in each of I,X,Y and add the three interbag triangle edges. Take its three two-vertex edge sets as eggs. Its hitting number is two.
* For each of m gadgets, choose two I vertices i1,i2, one O vertex o, two X vertices x1,x2 and two Y vertices y1,y2. Add edges i1-x1, i2-y1, o-x2, o-y2. Take eggs {i1,x1}, {i2,y1}, {x2,o,y2}. These three eggs are disjoint, giving hitting number three. Their four edges form the residual graph R with the three centers i1,i2,o as a vertex cover.

H consists of the bag cliques and interbag triangles, so it has the all-cut half-cover property: in a clique split into parts of sizes s,t>0 the crossing cover is min(s,t)<=st/2 because max(s,t)>=2; union the covers of edge-disjoint clique blocks. The residual cover Z has size exactly 3m. The full graph is connected, simple, and deleting Z also leaves clique bags and the interbag triangles (choose the bags large enough to retain >=3 vertices).

All egg projections onto bags belong to {I,X}, {I,Y}, {X,Y}, {X,O,Y}; these sets pairwise intersect. Thus no cheap cut separates whole eggs. Hitting number is exactly 2t+3m=h by independent gadgets. Let S=I union X and T=I union Y. Their capacities and that of I are all a: each triangle contributes two to each cut and each residual gadget two. S,T agree on Z, both are allowed, and I is forbidden. For either partition P1,P2, each triangle's crossing graph is a triangle of cover two, and each residual gadget contributes three disjoint crossing edges, of cover three. Bag-internal edges are not intercell. Hence q=h=a+m, attaining (3) exactly. This is a sharp genuine hard corner for the supplied defect cover and slack h-r=m-1. It is not a hardness result or an obstruction to some other orientation certificate.

## 5. Evidence and scope

[Exact regression](../sims/defect_cover_agent29.js), seed 2912026, executed in JS: {"graphs":500,"halfCuts":23200,"corners":6880,"positive":0,"exactEquality":0,"sharp":156,"bagCuts":2496,"eggPairs":124956,"pass":true}. It generates good multigraphs as sums of arbitrary overlapping clique vertex sets and doubled edges, residual edges with a planted vertex cover, exhausts all cuts and all equal-capacity same-trace corner pairs satisfying the intersection condition, computes partition covers by exhaustive vertex subsets, and separately checks the sharp gadget families for 1<=m<=12, 0<=t<=12. The sharp proof is analytic; the diagnostics are not a solver implementation or a substitute for proof.

Source: Connor, DiSilvio, Kononova, Morrison, Singal, [arXiv:2311.17342](https://arxiv.org/abs/2311.17342), directly accessible earlier text §6.1 Q6.4 asks whether ordinary scramble number is FPT. A current index reports v4 dated 2026-11-27 (indexed 2026-12-01), but https://arxiv.org/html/2311.17342v4 was not retrievable here; do not infer unchanged wording or absence of a later answer. The current abstract describes disjoint FPT, approximation and line-graph treewidth bounds, not this defect-cover theorem. Targeted searches for scramble FPT, line graphs, triangle decomposition and matching-cut cover found no matching theorem. Priority is provisional. No Lean certificate or independent review is claimed; original-question count unchanged. Next seek removal of the floor(b/3) slack for b>=3, e.g. classify marked equality corners in the three-center case, and investigate whether all ordinary line graphs are FPT.
