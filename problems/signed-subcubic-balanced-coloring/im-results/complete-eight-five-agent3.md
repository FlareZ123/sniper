# A balanced (8,5)-coloring theorem for signed subcubic graphs

Agent 3, 2026-12-01. Complete candidate solution of Conjecture 18 in Hu–Kuffner–Li–Naserasr–Wang–Wang–Yu, "Fractional balanced chromatic number of signed subcubic graphs", Discrete Mathematics 349 (2026), 115112, DOI 10.1016/j.disc.2026.115112; [arXiv:2504.12620v1](https://arxiv.org/abs/2504.12620), Section 4. Analytic reductions plus an exhaustive, dependency-free integer check on at most nine vertices. Independent reviews and novelty clearance pending; do not increment the verified count yet.

## Theorem

Let G be a finite simple graph of maximum degree at most three with an arbitrary edge signing. G admits a balanced (8,5)-coloring if and only if it contains neither of the following signed subgraphs, up to vertex switching:

* K4 with every edge negative;
* K4 with one edge subdivided once, with every edge negative except one of the two edges incident to the new vertex (denoted F).

Here a balanced (8,5)-coloring means eight indexed vertex sets inducing balanced signed subgraphs, with every vertex in exactly five sets; repeated sets are permitted. A signed subgraph is balanced when every cycle has positive product of signs. The theorem proves Conjecture 18 for connected graphs, and makes the componentwise convention explicit for disconnected graphs: a bad K4 component cannot be permitted merely because the whole graph is not isomorphic to K4. The excluded F is exactly the signed graph specified in the source, not all signings of the underlying subdivided K4. No stronger exclusion is used in the proof.

Necessity: a balanced subset of the all-negative K4 contains at most two vertices, hence its eight color classes have at most 16 occurrences instead of the required 20. In F every four-vertex subset is unbalanced. Name the subdivided edge ab, new vertex t, other two original vertices c,d. Deleting t,a,or b leaves a negative triangle; deleting c or d leaves the negative four-cycle through a,t,b and the other original vertex. Thus every balanced subset contains at most three vertices, giving at most 24 occurrences instead of the required 25. Restriction to a subgraph preserves a balanced coloring. We prove sufficiency below.

## 1. Signed palettes

Write P={+1,-1,...,+8,-8}. A signed palette at a vertex is a five-element subset S of P with no pair of opposite values. It encodes five absolute colors. Along a positive edge uv require S_u intersect (-S_v) empty; along a negative edge require S_u intersect S_v empty. Equivalently S_u intersect (-sigma(uv) S_v) empty.

Such signed palettes are equivalent to balanced (8,5)-colorings. For each absolute color, its selected sign at vertices gives a switching making every edge of its color class positive. Conversely, in each balanced connected component of a color class choose root sign and propagate along edges. Cycle balance guarantees consistent propagation. Signs may be chosen separately for different components and colors. Switching the graph at a vertex corresponds to negating its palette. Thus all switching operations below preserve the desired property.

A single colored external neighbor forbids a set of at most five signed values at a vertex, with at most one sign of each absolute value forbidden. An absent external neighbor forbids the empty set. In either case every absolute value has at least one available sign.

## 2. Triangle-free case, without computation

Switch G to minimize its number of negative edges. They form a matching M: switching a vertex incident with at least two negative edges changes the number by d(v)-2d^-(v)<=-1.

Let Y be the endpoints of M and U=V(G) minus Y. If two positive edges in G[Y] form a path a-b-c, then a and c are nonadjacent by triangle-freeness. Each of the three individual switches would increase the negative count by at most one, since each vertex is incident to one negative edge. Switching all three at once subtracts four from this sum, because the two internal positive edges do not change sign. The result is a strict decrease, contradiction. Thus the positive edges of G[Y] also form a matching. Its components are alternating paths and even cycles. Any negative cycle component contains an odd number of M-edges, necessarily at least three since G is simple.

Choose one flexible and one rigid endpoint of every edge of M. Let the first three sets contain all U and all flexible vertices; let the next two contain all U and all rigid vertices. These five sets contain no negative edges, hence are balanced. For each of the last three sets start with Y; in each negative cycle component omit a distinct flexible vertex in each set, possible because that cycle has at least three M-edges. The remaining sets are balanced. Each vertex of U is in exactly five sets; every rigid vertex is in two plus three sets; every flexible vertex in three plus at least two. Trim excess memberships, preserving balance. This proves the theorem for every triangle-free signed subcubic graph, including nonbipartite graphs.

## 3. Negative triangle extension lemma

Suppose an uncolored negative triangle is switched to have all three edges negative. At its vertices i=1,2,3 suppose the sets F_i forbidden by the at most one colored external neighbor are as above. If

    |F_1 intersect F_2 intersect F_3| <= 1,

then the coloring extends to the triangle.

Proof: we need disjoint signed palettes of size five, one for each row i, with distinct absolute values within a row and avoiding its F_i. Construct a flow network: each of the sixteen signed values has supply/capacity one; connect it to the row-absolute slot for each row where it is allowed; each slot has capacity one into its row node; each row node has capacity five to the sink. For any subset R of rows, the largest number of signed values assignable to their slots is the sum over absolute values of the matching number between the two signs and the rows in R. (Each absolute value is an independent two-supply problem.) By the max-flow min-cut theorem the required flow exists iff this sum is at least 5|R| for every R: fix the subset R of row nodes on the sink side of a cut; the other row-to-sink arcs contribute 5(3-|R|), and the minimum upstream cut separating R equals the indicated assignment capacity. This establishes the Hall criterion.

For one row the capacity is eight. For two rows it is sixteen except for a loss of one for each absolute value at which both rows forbid the same sign; there are at most five such losses, so capacity at least eleven. For three rows, each absolute value has capacity two unless one sign is universally forbidden. Indeed if both signs have some available row, one may assign them to distinct rows: if both were available only in the same row, another row would forbid both, impossible. Each universally forbidden sign reduces capacity by one. The hypothesis gives capacity at least fifteen. The empty subset is trivial. All capacities are integral, so an integral flow gives the palettes. QED.

## 4. Diamond extension lemmas

A diamond D has nonadjacent ports a,b and adjacent cores c,d, each port adjacent to each core. Cores are saturated in a subcubic graph. Each port has at most one external neighbor and hence a forbidden set F_a,F_b as above. There are three cases for the signs of its two triangles.

### 4a. Both triangles negative

Switch so all five internal edges are negative; this is possible because the two triangle signs determine the switching class. If F_a is not exactly the negative of F_b with both of size five, then at least four absolute colors have a signed value available at both ports. Indeed an absolute value lacks a common available sign precisely when the two forbidden sets contain opposite signs of that value; five such losses would make the forbidden sets exact negatives. Choose four common signed values of distinct absolute values. At each port extend them to a five-element palette using an available signed value of an unused absolute color. Their union has size at most six. The complement in P has at least ten signed values. Choose ten of them and partition into two sets of five with no opposite pair inside either set: for each absolute color for which both signs were chosen split the pair, then distribute the remaining singleton signs evenly. Give these two sets to the cores. All five negative edges now have disjoint signed palettes at their endpoints. This extends the coloring.

### 4b. Both triangles positive

Switch all internal edges positive. Choose port palettes A,B of size five whose absolute supports have union all eight colors and intersection of size two. Such supports are arbitrary because at each port every absolute color has an available sign; choose available signs. Among the six absolute values present in exactly one port palette, choose five, giving both cores the sign used at that port. This is compatible with every internal edge.

### 4c. One triangle positive, one negative

Relabel so acd is positive. Switch to make ac,ad,cd,bc positive and bd negative. Choose port palettes A,B with absolute supports of sizes five, union eight, intersection two, as in 4b. There are three absolute values appearing only in A: give both cores these three signs (the signs at A). For each of the three absolute values appearing only in B, core c can take the sign at B, and core d its opposite, but at most one core should take that absolute value to maintain the positive edge cd. For each of the two overlap values, exactly one core can take that absolute value with its sign at A: c if the port signs agree, d if they disagree. Each core needs two more absolute values. If the two overlap values are available at the same core, give it both and give the other core two distinct B-only values. If they split, give one overlap value to each core and a distinct B-only value to each. In every case all edges are compatible. This proves unconditional extension in 4b and 4c.

## 5. Small-case lemma (finite exact proof)

Every connected bridgeless simple subcubic graph on at most nine vertices, with neither excluded signing, admits a balanced (8,5)-coloring. Graphs on one vertex are trivial, and a connected two-vertex graph has a bridge. The remaining finite statement is proved by the accompanying [dependency-free checker](../sims/check-eight-five-small.py).

Here are the exact counts (n, all connected underlying subcubic graphs up to isomorphism, bridgeless graphs, switching classes before graph automorphism quotient, admissible classes with checked certificate, excluded classes):

| n | connected | bridgeless | switching classes | passed | excluded |
|---|---:|---:|---:|---:|---:|
| 1 | 1 | 0 | 0 | 0 | 0 |
| 2 | 1 | 0 | 0 | 0 | 0 |
| 3 | 2 | 1 | 2 | 2 | 0 |
| 4 | 6 | 3 | 14 | 13 | 1 |
| 5 | 10 | 4 | 18 | 17 | 1 |
| 6 | 29 | 10 | 78 | 78 | 0 |
| 7 | 64 | 18 | 154 | 154 | 0 |
| 8 | 194 | 49 | 618 | 618 | 0 |
| 9 | 531 | 115 | 1742 | 1742 | 0 |
| Total (n>=3) | | 200 | 2626 | 2624 | 2 |

Exhaustiveness: every connected graph has a vertex whose removal is connected (take a leaf of a spanning tree). Generate all connected graphs inductively by adding a vertex with one to three neighbors of current degree at most two; retain one representative of each isomorphism class by exact adjacency-preserving bijection search. Color refinement is used only as an isomorphism invariant, never as a substitute for the exact check. Bridge status is tested by deleting each edge and testing connectivity.

For each connected underlying graph choose a spanning tree and switch it all positive. Every signing is represented by one of the 2^(m-n+1) assignments on the non-tree edges. On a connected bridgeless subcubic graph, either forbidden underlying graph, if present, must equal the whole graph: all its vertices are saturated except possibly the single degree-two tip of F, through which at most one edge can leave; such an edge would be a bridge. Thus the exclusion tests only need to examine K4 and once-subdivided K4 as whole graphs. The sign of the latter's suppressed edge is the product of its two path signs. The class is excluded precisely when all four triangles of the resulting K4 are negative, which characterizes the all-negative K4 switching class.

For each admissible signing enumerate the at most 512 vertex subsets and test balance by propagation of signed potentials. Search eight balanced subsets (repetition allowed) with each vertex omitted at most three times. It suffices to search maximal balanced sets, since adding a vertex where balance permits cannot hurt the covering constraints. A recursive search over complementary deletion sets starts with omission capacity three at every vertex; it subtracts one from capacities of omitted vertices for each selected set, and memoizes remaining capacities and number of sets. Every returned certificate is independently checked by direct sign propagation in each set, not just the precomputed cycle masks, and by counting memberships. All 2624 admissible cases pass, and the two excluded cases have maximum balanced sets of sizes two and three respectively. Excess memberships are trimmed. All operations are integer and finite; no numerical tolerance, external data, or optimization solver is involved.

## 6. Safe alternate edge lemma

The following elementary structural fact is used to protect the forbidden configurations during triangle reduction.

Let H be a simple subcubic graph, and x,y,z distinct vertices of degree at most two. Suppose xy is a nonedge and adding it creates a subgraph J isomorphic to K4 or to K4 with one subdivided edge, using the new edge xy. If z is outside V(J), there is an endpoint v in {x,y} such that vz is a nonedge and adding vz to H creates neither of these two underlying graphs.

Proof: name the diamond ports a,b and cores c,d; the subdivided graph is this diamond plus a tip t adjacent to a,b. In the K4 case, the added edge is the edge joining diamond ports, and H has the diamond. In the subdivided case, the added edge is either a tip edge at a port, the core-core edge, or a port-core edge. Up to renaming choose v as follows:

* K4, missing edge ab: v=a, neighbors c,d.
* Subdivided K4, missing tip edge at a, i.e. at: v=a, neighbors c,d.
* Subdivided K4, missing core-core edge cd: v=c, neighbors a,b.
* Subdivided K4, missing port-core edge ac: v=c, neighbors b,d.

In all four cases v has exactly the two stated neighbors in H, and both are already degree three within J minus xy. Since z is outside J, vz is absent and adding it creates no triangle. A newly created K4 is impossible; a newly created subdivided K4 would have to use vz as a tip edge, since every edge of its diamond belongs to a triangle.

In the first two cases v is a port of the existing diamond, with unique other port b. This other port has no edge to z: its neighbors are c,d (first case) or c,d,t (second case). Neither of the two neighbors c,d of v can be a port of any diamond in H: each has exactly the three neighbors from the original diamond, and the two possible adjacent pairs among those neighbors have no second common neighbor (the original ports are nonadjacent). Hence vz cannot be a new tip edge in either orientation.

In the third case H contains the K_{2,3} between {a,b} and {c,d,t}. Vertex v has nonadjacent neighbors a,b, and each of a,b has three pairwise nonadjacent neighbors c,d,t; the latter pairwise nonadjacency follows since c,d each have only a,b as neighbors in H, and t has no edge to them. None of v,a,b can be a diamond port, which requires adjacent core neighbors.

In the fourth case H has the triangle bcd and the edges ad,at,bt, in addition to the triangle edges. Vertex v=c has neighbors b,d, whose only common neighbor is c (their third neighbors t and a are distinct). Thus v is not a diamond port. Vertex b has neighbors c,d,t with only c,d adjacent; these have no second common neighbor because c has only b,d as neighbors. Similarly d has neighbors a,b,c with only b,c adjacent, which have no second common neighbor. Thus neither neighbor of v is a diamond port. This again excludes both orientations of a new tip edge. The lemma follows.

## 7. Induction: eliminate diamonds and triangles

Suppose a counterexample to sufficiency has the smallest possible number n of vertices. If disconnected, color each component by minimality and take the union of equally indexed sets. If it has a bridge, color the two components after deleting the bridge by minimality; the union of each pair of balanced sets remains balanced because the bridge is on no cycle. Hence the counterexample is connected and bridgeless. In particular every proper subgraph isomorphic to an excluded underlying graph would need a bridge to the rest, because only its degree-two tip could have an outside neighbor. By Section 5, n>=10. Section 2 excludes the triangle-free case.

### 7a. No diamond

If G contains a diamond, its ports have external neighbors x,y. The diamond is induced (otherwise the component is K4). Both ports must have external neighbors, since G is connected, larger than the diamond, and a sole outgoing edge would be a bridge. If x=y, the diamond plus x is a once-subdivided K4 underlying graph; its only possible outgoing edge is a bridge, impossible for n>=10. Thus x,y are distinct.

If its triangles are not both negative, remove the diamond, color the remaining graph by minimality, and apply 4b or 4c. If both are negative, switch the internal edges all negative. Let G0=G minus the diamond. If x,y are adjacent, color G0 by minimality. If its port-forbidden palettes are exact negatives, the exterior palettes S_x,S_y have the same absolute support. Vertex x has at most two neighbors in G0, one being y. On any of the three absolute colors unused at x, y forbids neither sign, and the at most one other neighbor forbids at most one sign. Replace any member of S_x by an available sign of such an unused absolute value. This preserves all G0 edge conditions and makes the absolute supports of S_x,S_y different. Consequently the two port-forbidden palettes are no longer exact negatives. Apply 4a.

If x,y are nonadjacent, add an edge xy to G0, choosing its sign to ensure that the two port-forbidden palettes have no opposite overlap. Explicitly if F_a=e_a S_x and F_b=e_b S_y with e_a=-sigma(ax), e_b=-sigma(by), choose sigma(xy)=e_a e_b. The edge condition then gives F_a intersect (-F_b) empty. The resulting signed graph H is simple subcubic and smaller. It is connected and bridgeless: any component of G0 must attach to a port, and if x,y were disconnected in G0 the port edges would be bridges. Every outside edge lies on a cycle of G, which either avoids D or crosses D between the two ports; replace that crossing by xy. The new edge is also on a cycle since x,y are connected in G0. Thus H has no bridge. If H contains either forbidden signed subgraph, that subgraph must be the whole H by saturation, so |V(H)|<=5 and n<=9, contrary to the small-case lemma. Hence H is colorable by minimality, and the chosen edge guarantees extension by 4a. In all cases a diamond is reducible.

### 7b. No positive triangle

Let T be a triangle, now with no diamond present. Its external neighbors (at most one per vertex) are distinct: a common external neighbor of two triangle vertices would create a diamond or K4, both absent. If the triangle sign is positive, switch all its edges positive, contract it to one vertex, and keep the external edge signs. Distinct external neighbors ensure the result is simple and subcubic. It is connected and bridgeless (contracting a connected triangle cannot create a bridge; equivalently every outside edge on a cycle remains on a closed walk containing that edge once). If it contains an excluded signed graph, that graph is the whole contracted graph, which has at most five vertices; then n<=7, contradiction. Otherwise color the contraction by minimality and assign its contracted vertex palette to all three original vertices. This preserves every edge condition.

### 7c. No negative triangle

Let T be a negative triangle, switch its three edges negative, and let G0=G minus T. If at most two triangle vertices have an external neighbor, color G0 by minimality and use Section 3 (one forbidden set is empty). Otherwise let x,y,z be the three distinct external neighbors, each of degree at most two in G0. By individually switching them if needed, make the three external edges negative too; the forbidden sets at T are now exactly S_x,S_y,S_z.

If x,y,z induce a triangle, all six vertices of T and the exterior triangle have degree three in G, so n=6, impossible. Thus some pair, say xy, is nonadjacent in G0. Add xy with negative sign. If the resulting smaller graph avoids the two forbidden signed subgraphs, color it by minimality. Its edge condition gives S_x intersect S_y empty, so the common intersection of all three forbidden sets is empty. Apply Section 3.

Otherwise a newly created forbidden signed subgraph J contains xy, because G0 itself inherits the exclusions. If z is outside J, apply the safe alternate edge lemma to obtain vz with v one of x,y, whose addition creates neither forbidden underlying graph. Add vz with negative sign instead. The reduced graph is simple subcubic, excludes both bad signed subgraphs (its old subgraphs already did), and has fewer vertices. Its coloring gives S_v intersect S_z empty, again allowing Section 3.

If z is inside J, it cannot be one of the saturated vertices other than x,y because its degree in G0 is at most two. Thus J is the subdivided K4 and z is its tip. In G, after removing added xy and restoring the edges from x,y,z to the triangle, all five vertices of J have degree three within V(J) union V(T): x,y recover the removed incidence, and z gains one at its degree-two tip. The three triangle vertices also have degree three there. Connectedness of G then forces n=8, contradicting the small-case lemma. This completes the negative triangle reduction.

Every counterexample must contain a triangle, but every triangle or diamond is reducible. Contradiction. The theorem is proved.

## 8. Scope, reproducibility, and priority

This proves the exact (8,5) conclusion, not merely an asymptotic fractional bound, for the full signed class of Conjecture 18. The two stated obstructions are necessary, and the previously known frustrated cube makes 8/5 sharp among the remaining graphs. The proof uses the elementary minimum-negative-switching argument, max-flow for one tiny local extension, explicit diamond extensions, and a finite integer-only base of order at most nine. It does not depend on the earlier (5,3) theorem. To reproduce the finite base, run:

    python3 problems/signed-subcubic-balanced-coloring/sims/check-eight-five-small.py

An independent preliminary NetworkX cycle-basis implementation and the standalone implementation both found 2624 passing classes and two excluded classes; the standalone checker verifies every witness directly. A scoped public search on 2026-12-01 for the paper title, Conjecture 18, signed subcubic (8,5), and 8/5 did not locate a subsequent proof. The cited paper's theorem (5,3), signed K4^bullet obstruction, and frustrated cube are prior results, not claimed novel. This manuscript remains a complete candidate pending two independent mathematical reviews and source-priority clearance. The separate question of an infinite family of subgraph-critical extremal signed graphs is not resolved.
