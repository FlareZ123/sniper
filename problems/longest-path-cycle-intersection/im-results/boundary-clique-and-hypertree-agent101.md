# Boundary cliques, spaced capacities, and finite full-tree expansions

Status: new uniform author-level graph lemmas, under the inherited parallel-copy separation hypothesis. The ten-site targeted closures described below are exact local checks. The remaining hard orbit has not been closed by the new separator relaxation.

## 1. Boundary pair constraints

Let S be the t common sites, X the union of actual red and blue singleton-track interiors (including real F tails), and K a connected component of G-(S union X) containing an occupied copy of a doubled track. Parallel-copy separation means K contains at most one occupied copy of each double. Its boundary N(K) is contained in S union X. If the opposite copy is occupied, it lies in a distinct component; consequently |N(K)|>=k.

For every pair of distinct boundary vertices x,y, there is a simple x-y path Q of length at least two with interior in K: choose neighbors in K and join them inside K. Q avoids every singleton interior except its prescribed endpoints and avoids at least one actual copy of each double. Choose an avoiding copy of each doubled group independently. The following consequences use literal augmented-cycle inequalities, including signed F where appropriate.

1. If x,y are sites v,w, every simple site path P from v to w gives P+2<=c. In particular two sites joined by a unit track cannot both be boundary vertices, since the complementary Hamilton path has weight c-1. Thus boundary sites form an independent set in the conflict graph of pairs admitting a site path of weight >c-2.
2. If x,y lie on the same real singleton track or real F tail, their distance along that bin is at least two. Otherwise replace the real unit edge xy in its colored augmented Hamilton circuit by Q, choosing avoiding copies of doubles: the new simple augmented cycle weighs >c. A boundary bin is consequently a spaced set of integer coordinates, not an arbitrary set of all eligible coordinates.
3. If x,y lie in two distinct singleton bins, their connector Q has length at least two and all the usual avoiding-copy path inequalities. In particular every pair of distinct **groups** of bins occupied by N(K) must be raw-connector compatible. The set of boundary bins is a clique in the raw allowed graph (conservatively allow the two distinct real F tails as adjacent). Thus the disjoint two-boundary packing in [component capacities](nine-site-coordinate-capacity-agent101.md) is not unrestricted subset sum: each side must itself be a clique.
4. If x is a boundary site v and y is a vertex of singleton bin g, every avoiding simple site path from v to an attachment of g gives the corresponding fragment+path+2<=c inequality. These give additional coordinate bounds conditional on the selected boundary sites. The connector length is TWO here, not the length-one lower bound for an arbitrary site-to-bin connection.

All four statements remain true when Q has a single interior vertex, and do not assume any bound on |K|.

## 2. Spaced independent-set and clique disjunction

For an ordinary doubled source d, let A_g(x)<=2y<=B_g(x) be any pair of integer-affine bounds from the previous source-coordinate projection on a singleton bin (for the signed second F tail, y is the complementary signed coordinate, so spacing is unchanged). Because consecutive boundary coordinates differ by at least two, the capacity of that bin for either source component is at most

    b_g = max(0, floor((B_g-A_g+4)/4)).

Indeed m occupied boundary coordinates have doubled-coordinate range at least 4(m-1). This is an upper bound even for half-integral interval endpoints. If a candidate finite bound is b, increasing capacity requires the literal affine inequality B_g-A_g+4>=4(b+1).

Choose a candidate weight vector solely to select literal longest-path witnesses, projected bounds, site exclusions and site-conflict edges. Let s be the exact independence number of the remaining eligible-site conflict graph, and q=k-s. If q>0, each opposite source component needs a clique I of singleton bins with sum b_g>=q. Their two cliques must have disjoint bins, by the previous component separation argument. If no pair of disjoint cliques exists, a necessary all-weight disjunction is:

- d is unit; OR
- a recorded excluded site becomes eligible (its selected necessary affine inequality holds); OR
- a recorded site conflict disappears (its selected P+2<=c holds); OR
- a recorded bin capacity increases (the affine threshold above holds).

If none of these alternatives holds, the old finite bounds and combinatorial obstruction still apply; this is a mathematical disjunction, not a numerical infeasibility claim. In doubled F use its ordinary blue copy alone for these two-positive-source-fragment bounds. Its component must meet the single-clique capacity condition, but do not assume that the signed red copy has the same windows.

For a stronger exact variant, enumerate every independent boundary-site set J, add all its site-to-bin length-two inequalities, recompute bin capacities, and enumerate cliques of capacity >=k-|J|. Opposite boundaries may choose different site sets (no disjointness of sites is claimed), but their bin cliques must still be disjoint. The same finite descriptor argument gives a disjunction over the selected inequalities for all site sets. This is a safe stronger relaxation; it is not asserted to close the remaining orbit.

## 3. Full-bin hypertree expansion, uniform in weights

This is a new finite exact relaxation for **any fixed t**, stronger in principle than the shortest opposite-copy chain because it keeps all connector attachment coordinates simultaneously.

Let the occupied bins be all actual nonempty ordinary track interiors of both P and C, and each actual nonempty real F tail separately. There are b<=2t+1. Contract each bin separately in H=G-S, retaining every other vertex. The quotient is connected. Take a minimal tree spanning all b terminal bin vertices (delete any exterior leaf). Suppress exterior degree-two vertices. For b>=2 every remaining exterior vertex has degree at least three, so there are at most b-2 of them.

A further safe compression is possible. Each connected component of the tree minus its terminal vertices has distinct incident terminals; otherwise there would be a tree cycle. Replace a component incident with two terminals by a direct connector of weight one. Replace one incident with r>=3 terminals by a single star with r unit edges. Keep each direct terminal-terminal tree edge as a unit connector. A simple cycle of the resulting expansion visits a star at most once, using exactly two incident edges. Lift that passage by the unique actual tree path between those two terminal attachments; it has length at least two. Different star components and direct connector paths have disjoint interiors outside the bins, so the lifted cycle is simple. **Do not** replace a star by arbitrary pairwise clique edges all simultaneously: a cycle could then traverse the same exterior component more than once.

Equivalently the connector system is a hypertree on the b actual bins, with ordinary edges and hyperedges of size >=3. Its incidence graph is a tree, and the sum over hyperedges of (size-1) is b-1. Every hyperedge consists of pairwise raw-compatible distinct groups, except conservatively allow the two real F tails. A hyperedge cannot contain opposite occupied copies of a double. More generally, deleting either singleton color's bin vertices from the incidence tree must separate opposite occupied copies of every double; otherwise the tree path lifts to a real path avoiding that singleton color, contradicting parallel-copy separation.

At each terminal bin enumerate an ordered partition of its incident edges: attachments in the same part coincide, successive parts are strictly increasing along its real track/tail. The total terminal incidence degree is at most 2b-2 (handshaking and exterior star degrees >=3), so at most 2b-2 distinct coordinates are needed. Split all **actual** tracks at those vertices, preserving both actual copies of each occupied double. For F keep two sets of positive real-tail coordinates, with signed middle segment w_F-z_L-z_R. Unit doubled copies may coincide as real unit edges; omit the duplicate or ignore the harmless two-edge cycle. Every simple cycle of this finite expansion is an actual augmented simple cycle after replacing compressed connectors by real paths. Its affine weight is therefore <=c. The expanded graph has at most t+3b-4 vertices, independent of weights and gap.

For fixed site order and F placement, enumerate:
- occupancy of the ordinary bins and real F tails, with w>=2 for an occupied ordinary bin, w=1 for an empty ordinary track; retain alpha,beta,Delta if needed to enforce tail occupancy and w_F=alpha+beta-Delta;
- finite compatible incidence trees with at most b-2 nonterminal stars, with the two-color separation property;
- all ordered partitions of incident connectors at each bin.

The literal expanded cycle inequalities are integer-affine; exact rational contradiction of every such branch proves the placement impossible. No assertion is made that this relaxation is sufficient to construct an actual k-connected counterexample. A feasible template is only a remaining necessary-condition witness. This removes the need to find one simultaneously avoiding copy of every other double: include both actual copies when both are occupied, and let the full tree specify their connectors. The finite template search may be large, so use the shortest-chain, projection, and capacity cuts first.

## 4. Ten-site targeted results

The prior exact structural census excluded 86,675/94,680 placements, leaving 8,005. The following two strata were investigated with the earlier exact projected and shortest-chain routines (every rejection checked with rational Farkas arithmetic):

- Exactly two doubled groups: **40/40** residual placements closed, all ten F placements of each of 0179685342, 0186975342, 0189746352, 0189753642. Unit branch plus shortest opposite-copy expansion. No ten-site placements with fewer doubled groups remained after the structural stage.
- Exactly three singleton groups per color (seven doubles): **57/67** residual placements closed; 19 by shortest-chain, 38 by full conditional projected connectors. The only remaining order is 0123789456, all ten F placements. Its compressed shortest-chain and independent connector relaxations can both survive, even when full chain coordinates are retained in the conditional connector solver. Spaced and clique boundary cuts eliminate some branches but did not yet establish closure.

The exact disjoint local identity union gives **86,772/94,680** excluded, **7,908** placements remain, and 8,443/9,468 complete types. [Targeted replay code](../sims/ten_site_targeted101.py) specifies all 97 new identifiers and their method; [CI 49460167286](https://github.com/FlareZ123/sniper/actions/runs/49460167286), revision 682cdac695f7ab2846fadc3c0c5b2bce734cff83, discovers and independently replays exact certificates. The local discovery prototypes did not retain a consolidated replay ledger. This is a bounded partial advance, not a k=11 proof.

The arbitrary-size compressed three-singleton search closes 100/120 source templates locally: 55/60 for two flips, 45/60 for three flips. Every remaining template requires the distinguished actual source to be strictly interior to a common block (nonempty common prefix AND suffix); in the two-flip type this is specifically the unflipped block. This is a uniform author-level necessary structural restriction under the previous graph hypotheses. [Compression manuscript](common-run-compression-agent101.md); independent exact replay pending.


## 5. Exterior-component support certificates for hypertree stars

There is a further necessary condition for each exterior-mediated hyperedge, not just for components containing a doubled source. Let (D) be a connected component of (G-(V(P) union  V(C))). Its boundary lies entirely on the two objects and has at least (k) vertices: if its boundary does not exhaust the objects, it is a separating cut, and if it does, the objects already have at least (k+1) vertices. Every two distinct boundary vertices admit a real path of length at least two with interior in (D). It avoids *all* track interiors except its endpoints. Therefore:

- the boundary site set (J) is independent under the length-two path conflicts of Section 1;
- each ordinary actual bin or real F tail contributes a set of coordinates spaced at least two;
- the occupied boundary bins form a clique of pairwise raw-compatible distinct groups, and cannot include opposite occupied copies of the same double, by parallel-copy separation. Treat the two distinct F tails as separate bins and conservatively allow their pair;
- for two boundary vertices on distinct groups (g,h), every admissible pairing of the four attachments by two site paths (A,B) (avoiding the endpoint tracks; use other copies of doubled groups if available) gives the length-two summed inequality
[
 w_g+w_h+w(A)+w(B)+4<= 2c.
]
Indeed closing the same actual length-at-least-two connector with the two paired track fragments gives two simple augmented cycles; the four fragments sum to the two entire track weights, also when a fragment contains F. This constraint can delete additional clique edges even when the ordinary length-one connector is admissible.

For a fixed boundary-site set (J), measure each ordinary track coordinate (z) from its first attachment; its integer interval starts at 1 and ends at (w_g-1). For a real F tail measure (z) positively from its own attachment, use its actual real length as upper bound, and retain the signed complementary fragment. For each (v in  J), every admissible simple site path from (v) to either attachment gives, respectively, (z+w(A)+2<= c) and (w_g-z+w(B)+2<= c), with the attachments oriented according to the chosen coordinate. Intersect these intervals. Every chosen finite lower/upper pair (L_g,U_g) gives the upper bound (max(0,floor( (U_g-L_g+2)/2))) on that bin's boundary size. Any admissible clique (Q) of bin labels of (D) must satisfy
[
 |J|+sum_{g in  Q}max(0,floor((U_g-L_g+2)/2))>= k.
]
An unknown upper bound can be treated as capacity (k), never zero. All bounds and pair-conflict witnesses are affine in the track variables and actual F tail lengths. Choosing a witness at a numerical candidate leads to a finite exact disjunction: an excluded site pair or bin pair becomes eligible, or a chosen bin's spaced capacity increases. As in Section 2, enumerate the actual site sets rather than impose conditions from a larger hypothetical set.

**Consequence for the full hypertree model.** Every exterior star hyperedge must be supported by such a boundary clique (Q) containing all its terminal bins, with the star attachment coordinates included in the corresponding spaced sets. Several tree stars may belong to the same actual exterior component; do not require distinct supporting cliques or count their capacities additively. A rank-two hyperedge may either be a direct real edge (no exterior support requirement) or a connector through an exterior component (the same support requirement). When all admissible (J,Q) fail the capacity test, no exterior component can exist at the given weights, hence all actual vertices lie on (P union  C) and the quotient tree can be chosen to use only direct real edges. This supplies a new conditional sparsification of the hypertree search, not an asserted exclusion of the remaining ten-site orbit.


## 6. Specific next proof obligation: order 0123789456

The common blocks are 0123, 456 and 789. In the orientation comparison with matching cyclic block order, this is the three-flip type. The compressed-template result of Section 4 forces a globally shortest opposite-copy source strictly inside a common block. The only possible such doubled group in this particular ten-site order is 12. Thus any surviving graph has w12 >= 2 and a shortest opposite-copy chain with source 12, at every closing-track placement. This conclusion is conditional on the locally checked compressed-template graph reductions, not on a bounded weight scan.

For F09 the local full-chain-plus-projected relaxation retained, among others, the singleton-bin chain 12 -> 06 -> 34 -> 12 with coincident attachments at the two intermediate bins. This is a feasible relaxation, not an actual graph counterexample. An exhaustive attempt to classify every remaining source-12 chain sequence reached a local process time limit without completing; no further exclusion is asserted. Use the source-12 restriction and actual simultaneous coordinates in the exterior-support/hypertree model rather than repeat a first-survivor search for all possible sources.
