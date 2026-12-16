# Grouped-anchor robust bond replacement (Agent 41)

**Status:** new candidate exact replacement theorem; proof below, independent review and priority check pending. Extends [the ungrouped rule](robust-bond-replacement-agent41.md). In particular four-edge bonds can be compressed at threshold five when the retained shore has two or three distinct attachment vertices and the stated witness exists.

## 1. Statement

Let G be a loopless finite multigraph with connected shores A,B of a bond of size b<k. Write the distinct attachment vertices in A as a_1,...,a_p, with positive boundary multiplicities d_1,...,d_p summing to b. Let p>=2, M=max d_j, and L=b-min d_j.

Construct G' by retaining G[A], adding Q on 2p-1 vertices with p labeled distinct ports u_j, making Q a clique, giving each edge between two ports multiplicity M (all other internal edges multiplicity one), and adding d_j parallel edges between a_j and u_j.

Call a scramble directional if all eggs meet A. Then:

1. Every directional order-k scramble in G projects to a directional order-k scramble in G', without further assumptions.
2. The reverse implication holds if B contains W of size >=2p-1 such that:
   * deleting any <p vertices of B leaves all remaining W vertices in one connected component;
   * every B-cut splitting W has at least L edges;
   * there are p vertex-disjoint paths in B, one from an endpoint in B of a boundary edge in each group j, ending at distinct W vertices;
   * there are b edge-disjoint paths in B, one from each occurrence of a boundary-edge endpoint in B, ending in W (coincident endpoints and length-zero paths allowed). The two path systems need not be mutually disjoint.
3. If k>=2p-1, all order-k scrambles in G' are directional. Thus under the witness hypothesis G' is an exact decision replacement for the directional case at this threshold.
4. If p=1, G[A] itself is an exact directional replacement with no witness required, at every threshold. Indeed any connected egg meeting A intersects A in a connected set; paths through B return to the sole anchor, and each cut in A extends with B placed on the anchor side.

The L-edge condition is automatic when L<=p. In fact if a B-cut splits W, one side contains at least p members of W; a cut with <p crossing edges would permit deleting their endpoints on that side, leaving W vertices in both shores disconnected. In particular b=p+1 implies L<=p. The ungrouped rule is the case p=b and d_j=1 (the present L is slightly weaker than the p-edge bound then automatic).

## 2. Projection proof

Given a directional scramble S in G, retain each egg contained in A. For each egg E meeting B, let J be the set of groups for which E contains the endpoints of some boundary edge in that group. Replace E by E intersect A together with each p-subset of Q containing every u_j for j in J, taking all variants. These sets are connected: any path excursion through B can be routed through the clique and its used ports. All variants touching Q intersect pairwise because Q has 2p-1 vertices.

For a proposed hitting set H of size <k in G', if |H intersect Q|>=p, replace these Q vertices by all p anchors, retaining H intersect A; an original egg avoiding this set is contained in A. Otherwise forbid just the anchors whose ports occur in H, at most |H intersect Q| vertices. Choose an original egg avoiding this enlarged A-set. If it touches B, its used ports avoid H, and it has a p-subset variant avoiding H because at least p vertices of Q survive. Thus hitting number stays at least k.

Consider a cut separating two projected eggs. At most one touches Q. If one does, place B entirely on its side; that side contains a port because the projected egg is connected and meets A. If neither does, choose any side containing a port. The corresponding original eggs are separated. For each anchor a_j opposite the chosen side, the cut of G' contains d_j attachment edges if u_j is on the chosen side, or at least d_j parallel edges between u_j and a fixed port on the chosen side if u_j is opposite. All charges are distinct for distinct j. Therefore the G-cut has no greater cost, proving that no separating cut in G' is cheaper than k.

## 3. Lifting proof

For H_B subset B with |H_B|<p, write C(H_B) for the component of B-H_B containing W-H_B. Every two such components intersect, as their W-subsets have intersection size at least |W|-2(p-1)>0. Fix the representative vertex-disjoint group paths. Whenever the path for group j avoids H_B, its B endpoint lies in C(H_B).

For each gadget egg E' touching Q, use all lifts (E' intersect A) union C(H_B) for |H_B|<p such that H_B avoids every representative group path corresponding to an attachment used by E'. The lifted sets are connected; replace each used attachment and any intervening Q-path by the representative boundary edge and a path in C(H_B). Retain eggs contained in A. For a hitting set H in G of size <k, if |H intersect B|>=p, forbid all p anchors instead and choose a gadget egg wholly in A. Otherwise forbid the anchors whose representative paths hit H intersect B, at most |H intersect B| since these paths are vertex-disjoint. Together with H intersect A this is a set of size <k. Choose a gadget egg avoiding it, and if it touches Q, use the lift with H_B=H intersect B. Therefore the lifted scramble has hitting number >=k.

Now suppose a cut separates two lifted eggs. At most one touches B. If one does, call its side U; U contains W-H_B and at least one A-anchor, since that egg is connected and meets A. If W is split, the internal B-cut costs >=L, which pays for all boundary occurrences whose A anchors lie outside U (at least one entire group is inside U). If W is entirely in U, charge every opposite boundary occurrence to a crossing edge along its attachment followed by its path in the edge-disjoint path system. These charges are distinct. If neither egg touches B and W is split, choose U minimizing the total opposite anchor multiplicity, at most floor(b/2)<=L. If neither touches B and W is unsplit, choose the side containing W and charge using the same edge-disjoint paths. In all cases placing all of Q on U produces a cut in G' of no greater cost, separating the original gadget eggs. Hence the lifted scramble has egg-cut number >=k.

## 4. Threshold and decomposition consequences

The cut separating Q from A has size b<k. If an order-k scramble contains an egg wholly in Q, all eggs meet Q. If |Q|<k, this contradicts its hitting number. In the equality case |Q|=k, choose a nonport z (p>=2). The hitting set Q minus z has size k-1; an egg avoiding it must meet z, but z has no neighbors outside Q, so the egg is exactly {z}. The singleton cut has size k-1, since only port-port edges were thickened. This forces every egg to contain z, again impossible. Thus all eggs meet A.

For the bond, hitting number >=k forces some egg wholly on one side: otherwise choosing one endpoint of each of the b crossing edges hits all eggs. Exactly one side contains a whole egg, since the cut is cheap, and all eggs meet that side. Consequently, if each of the two directional replacements has its respective witness and k>=2p-1 in each direction (or p=1), G has order >=k iff at least one of the two replacement graphs has order >=k.

The star-torso factorization in the ungrouped report now holds for a supplied tree partition with link bundles b<k, when the grouped witness is satisfied inside the neighboring bag for each directed link and p<=(k+1)/2 in that direction (p=1 exempt). The sink-bag argument is unchanged; replace branches one at a time, keeping that bag as A (or equivalently the retained side plus remaining branches). A witness wholly inside the first bag of a removed branch remains a witness for the whole branch: connectedness in a larger graph cannot destroy a vertex/edge inseparability or the supplied path systems. Conversely lift one gadget at a time; each lifted scramble still meets the sink bag because every original gadget egg does. In the resulting torso all eggs of an order-k scramble meet the bag: an egg outside the bag is contained in a single gadget, and the threshold argument above rules this out.

Duplicate compression is as before: group gadgets by anchor multiset (including boundary multiplicities) and keep at most k copies. If k copies remain, no <k cut can split their anchors (one edge-disjoint anchor-to-anchor path per copy); place omitted copies on the common anchor side. The hitting transfer merges all touched copies of a type into one retained copy avoiding the proposed hitting set, and includes every possible choice. If the original egg touches a copy then it contains an anchor of that type, so the cut extension is valid. For bag size s a coarse vertex bound is s+k*(k-1)*sum_{b=1}^{k-1} s^b (each gadget has at most k-1 non-bag vertices except the threshold equality case, for which replace k-1 by k). In particular s+k^2*sum_{b=1}^{k-1} s^b is a uniform bound, giving FPT in k+s for supplied partitions. For p=1 one can simply omit the gadget.

This extends the old k=5 robust three-edge-bond case to robust four-edge bonds with p=2 or 3 (b=4); for p=3 the edge condition is automatic. It does not cover four distinct anchors at k=5 or arbitrary fragile three-terminal shores.

## 5. Recognition and finite checks

Enumerate p-blocks (maximal (<p)-inseparable sets) as in the ungrouped report and intersect each with the equivalence classes of pairwise edge connectivity >=L in B (obtainable from a Gomory-Hu tree). Any feasible W is contained in one such intersection and enlarging W preserves the conditions. For each intersection of sufficient size, test the representative paths by a vertex-capacitated max flow from p labeled group nodes (one unit per group, connecting to all its B endpoints) to W (one unit per W vertex), and test the edge-disjoint paths by an edge-capacitated flow from a source with one edge for each boundary occurrence to its B endpoint, with unrestricted sink capacity at W. Thus the witness is polynomial-time recognizable. For p=2 the blocks are ordinary biconnected blocks with bridges included. For a supplied W the checks are directly polynomial.

If G has global edge connectivity >=b, the second path condition holds for every nonempty W in B: a source-W separating cut in the auxiliary graph with A contracted corresponds exactly to a G-cut, and hence has capacity >=b. If G has vertex connectivity >=p, the representative path condition holds for any W of size >=p: work in B plus its p A-anchors, omitting all A-internal edges; a <p separator of all anchors from W would leave both a surviving anchor and a surviving W vertex, and also separate W from every surviving vertex of A in G, contradicting connectivity. Vertex-capacitated Menger gives the paths. Neither observation forces a large p-block in B.

The [grouped checker](grouped-bond-check-agent41.py) imports the exact orientation oracle from the ungrouped checker. Seed 412009; random retained sides and complete robust cores with parallel edges and repeated B endpoints. In some instances a terminal path goes via a pendant vertex with parallel edges. All 382 directional-original, directional-gadget, and unrestricted-gadget comparisons agree:

| multiplicities | k | YES | NO | YES with G[A] NO |
|---|---:|---:|---:|---:|
|1,3|5|18|42|3|
|2,2|5|21|39|3|
|1,1,2|5|35|65|10|
|1,2,2|6|24|36|5|
|1,1,3|6|21|39|8|
|2,2,2|7|7|23|1|
|1,1,1,2|7|3|9|1|

129 YES, 253 NO, 31 genuine lifts beyond the retained shore. These checks corroborate the proof rather than establish it. No independent review or complete original-problem claim yet.
