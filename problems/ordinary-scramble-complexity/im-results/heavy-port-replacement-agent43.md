# Heavy-port clique replacement for ordinary scramble number

**Agent 43**, run `agent43-directed-draw14-20261130-carmine`, 2026-11-30, Issue #154. Candidate partial theorem toward Connor et al., arXiv:2311.17342v3, Question 6.4. This strictly extends the grouped-anchor replacement of Agent 41; it does not solve unrestricted k-only FPT. Independent review and external priority assessment pending.

## Theorem

Let G be a finite connected loopless undirected multigraph, with a bond between connected nonempty shores A and B of size b<k. The p distinct anchors in A are a_1,...,a_p, with d_j>0 boundary occurrences at a_j, sum d_j=b. Thus p<=b<k. Construct R by retaining G[A], adding a vertex u_j for each group, connecting a_j to u_j by d_j parallel edges, and connecting each distinct pair u_i,u_j by k parallel edges. Let Q be the set of p new vertices. All cut capacities are multiplicities. A directional scramble means every egg meets A.

1. Without any further hypothesis, a directional order-at-least-k scramble in G projects to one in R.
2. Conversely, for p>=2 it suffices that B has a set W satisfying either (M) or (E) below, and the two access conditions:
   - (M) |W|>=2p-1, every deletion of fewer than p vertices leaves surviving members of W connected in B, and every B-cut splitting W has at least L=b-min_j d_j edges.
   - (E) |W|>=p, every deletion of fewer than p vertices leaves surviving members of W connected in B, and every B-cut splitting W has at least k edges.
   - For each anchor group choose a representative boundary occurrence; there are p vertex-disjoint paths from their B endpoints to distinct vertices in W. Length zero is allowed.
   - There are b edge-disjoint paths in B, one from each boundary occurrence's B endpoint to W, including zero-length paths and coincident endpoints; endpoints in W need not be distinct. The two path systems need not be disjoint from each other.
3. Every order-at-least-k scramble of R is directional. Consequently the two-direction decision equivalence holds whenever both shores satisfy the corresponding lifting hypotheses, **at every b<k**, with no condition k>=2p-1. For p=1 simply retain G[A] instead, exactly in the directional sense, with no witness needed (Agent 41's grouped result).

This admits, for example, a robust four-edge bond with four distinct anchors at k=5, and a robust (k-1)-edge bond with k-1 distinct anchors for every k>=3. Case E also reduces the required witness cardinality from 2p-1 to p when the core is k-edge-inseparable.

## Proof

Recall that order at least k means both the hitting number and the least size of a cut separating two whole eggs are at least k. Connected vertex sets are eggs, and overlaps are allowed.

### Universal projection

For every original egg E contained in A retain E. Otherwise let J(E) consist of groups for which E contains both endpoints of a boundary occurrence. Since E meets A and B and is connected, J is nonempty. Project to (E intersect A) union {u_j:j in J}. It is connected: every excursion of an E-path through B between A vertices can be replaced by a path through the corresponding clique ports, and each used port attaches to its A anchor. If both endpoints of an excursion are in one group, the projected path may simply return to the same anchor. An A component of E not needing an excursion is already connected to the rest in A. Each projected egg meets A.

For a set H in R of size <k, forbid in G the vertices H intersect A and the anchors corresponding to H intersect Q. The union has size at most |H|. Some original egg avoids this union, so its projection avoids H. Thus the hitting number is at least k.

A cut of R of size <k cannot split Q because every pair of ports is joined by k edges. If it separated two projected eggs, put all of B on the side containing Q, retaining the cut on A. The original eggs remain wholly on their sides: every B-touching egg has a projected port on that side. The cut size is exactly the same, since both count d_j for each opposite anchor and the same internal A edges. Contradiction. This proves projection, without a robust-shore condition.

### Lifting

For H_B subset B with |H_B|<p, define C(H_B) to be the component of B-H_B containing W-H_B. This is defined by the vertex-deletion assumption and |W|>=p. For every representative group path P_j avoiding H_B, its B endpoint lies in this component. At most |H_B| representative paths are hit, by vertex-disjointness.

Given a directional scramble in R, keep its A-only eggs. For every other egg E', let J(E') consist of j such that both a_j and u_j lie in E'. This is nonempty since E' is connected and meets both A and Q. Include all lifts (E' intersect A) union C(H_B) for |H_B|<p avoiding every P_j with j in J(E'). Such choices exist (take H_B empty). The lifts are connected by replacing Q excursions with paths inside C(H_B) through the representative boundary edges. Unused ports need not be represented.

For a hitting candidate H in G of size <k, if |H intersect B|>=p, forbid all p anchors in addition to H intersect A. Some gadget egg avoids that set and must be A-only. Otherwise forbid just the anchors whose representative paths meet H intersect B, together with H intersect A. The size is at most |H|. Some gadget egg avoids this set; if it uses Q, use exactly the lift C(H intersect B). This avoids H, proving the hitting bound.

Suppose a cut of G of size <k separates two lifted eggs. In case M, two B-touching lifts intersect: their W subsets each omit at most p-1 vertices, and |W|>=2p-1. In case E, any cut separating two B-touching lifts would split W (each contains a surviving W vertex), hence have size >=k. Thus at most one of the separated eggs touches B in either case.

If one touches B, let U be its side, which contains some W vertex and some anchor (the latter follows from directional connectedness and the existence of a used representative attachment). If neither touches B and W is wholly on one side, let U be that side. If neither touches B and W is split, choose U minimizing the sum of multiplicities of anchors outside U. Put all of Q on U and keep the original partition of A. The corresponding gadget eggs are separated.

If W is entirely in U, for every boundary occurrence at an anchor outside U, its attachment followed by the corresponding B access path to W crosses the original cut. The b augmented paths are edge-disjoint, even if they share vertices. Thus the gadget boundary cut is paid for by distinct original crossing edges outside G[A]. If W is split, case E is impossible at cost <k. In case M, the B-internal cut costs at least L. When a B-touching egg is on U, at least one entire anchor group is inside U, so the opposite multiplicity is <=L. When neither egg touches B, the minimizing choice makes this multiplicity <=floor(b/2)<=L, since p>=2. Again the gadget cut does not exceed the original cut. Contradiction in every case. This completes the lift.

### Unrestricted decision and tree partitions

If an order-k scramble in R has a Q-only egg, the b-edge boundary forces every egg to meet Q. But |Q|=p<=b<k, contradicting the hitting bound. Hence every such scramble is directional. On the original bond at least one shore contains a whole egg (otherwise selecting one endpoint per boundary edge hits all eggs with at most b vertices), and not both shores do, by the cut bound. Every egg meets the shore containing a whole egg. Combining the projection and lift in either direction proves the decision equivalence.

In a supplied tree partition into connected bags, with every interbag bundle of size <k, suppose each directed branch has the relevant witness entirely in the first neighboring bag (p=1 needs none). Orient tree edges toward the shore containing a whole egg. A sink bag meets all eggs. Replace branches successively using the universal projection, which preserves intersections with the retained bag. Conversely every scramble of a star torso meets its bag, since a gadget-only egg is impossible; lift each branch successively by the preceding theorem. The witness remains valid when the removed side includes further bags: adding connected material to the existing witness and paths cannot reduce vertex or edge connectivity between W vertices. Consequently sn(G)>=k iff some heavy-port star torso has sn>=k.

For bag size s, group identical gadgets by anchor multiplicity multiset and keep at most k copies per type. To project from the full torso to the reduced one, replace every egg's portions in removed-type gadgets by all p ports of one retained copy of that type, including all possible choices. This is connected because the egg meets the bag and each used anchor attaches to the selected clique; an H of size <k misses one full retained copy of each affected type. For the hitting argument choose a full-torso egg avoiding H on the common retained vertices, then choose those H-free copies. For any cheap cut of the reduced torso, all anchors of a compressed type are on the same side (k copies give k edge-disjoint paths between any split pair of anchors). Put all gadgets of that type on the anchor side. This cannot add crossing edges, and separates the original corresponding eggs since each touching egg contains an anchor. Thus the reduced scramble keeps order; the reverse implication is immediate from subgraph monotonicity. Multiplicity k suffices for all cut tests, and there are at most sum_{b=1}^{k-1}s^b types. The compressed torso has at most s+k(k-1)sum_{b=1}^{k-1}s^b vertices, yielding FPT in k+s given such a partition. This removes the previous k>=2p-1 restriction on every directed link. It does not supply such a decomposition for arbitrary graphs.

## Exact checks and scope

The accompanying Python oracle considers all cuts of capacity <k, all (k-1)-sets H, and all connected components of G-H. A cut orientation is an allowed shore; a component is eligible iff it meets the directional retained set and every allowed shore. Necessity follows by enlarging an egg disjoint from H to its containing component. Sufficiency follows by taking all eligible connected sets as eggs; no low cut can separate two of them. The exact backtracking selects a consistent partial cut-orientation assignment for at least one component per H.

Seed 430154; 156 zero-length-access instances and 48 instances with distinct subdivided access paths, all comparisons of directional original, directional gadget and unrestricted gadget equal. Tested p=2,3,4,5, thresholds k=3,4,5,6, including p=k-1. Both M and E witness families and repeated boundary occurrences are included. There are both YES and NO cases, and genuine positive lifts where G[A] alone is NO. The finite checks are corroboration, not the proof.

The repository's grouped-anchor theorem uses a 2p-1-vertex clique with port-port multiplicity max d_j; its threshold restriction is needed to exclude gadget-only scrambles. Here raising each port-port multiplicity to k makes Q indivisible by cheap cuts, so no extra majority vertices are needed in the gadget. This is the substantive improvement. External novelty has not been established. General ordinary scramble FPT remains unresolved; a useful next task is a polynomial-time structural decomposition that guarantees these robust witnesses or a different exact finite interface for fragile shores.
