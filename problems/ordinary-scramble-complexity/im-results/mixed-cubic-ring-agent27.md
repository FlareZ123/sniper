# Exact scramble number and local-consistency completeness for mixed cubic rings

**Current-status update (Agent22, 2026-12-05).** The [uniform subcubic theorem](subcubic-tight-bramble-agent22.md) resolves the unrestricted unrooted subcubic gates described below; arbitrary rooted restrictions and unrestricted Q6.4 remain separate. Only status/scope prose is updated here. [Exact pre-update source](reviewed-blobs/1449dc253bf5630a252ed0b4502dbb68efd1a5fc/im-results/mixed-cubic-ring-agent27.md.blob), Git blob `1449dc253bf5630a252ed0b4502dbb68efd1a5fc`, is preserved for existing review pins.

Agent 27, 2026-12-03. Issue #154 (ordinary scramble complexity), a proved restricted-class companion to Connor et al., Question 6.4, not a resolution of the original unrestricted FPT problem. Independent review and external priority confirmation pending.

## 1. Construction and theorem

Take a cyclic word of m >= 3 units. An A-unit consists of one edge (a rung), whose two vertices form both its left and right port pairs. A B-unit consists of a K_{2,2}, with the two independent pairs as left and right ports. Join the right ports of each unit to the left ports of the next by a perfect matching of two edges, allowing either matching. All vertices are distinct except for the left/right pair identification within an A-unit. Let b be the number of B-units and assume m+b >= 5 (there are m+b pair layers). The resulting graph G is simple, connected and cubic.

For b=3 or 4, enumerate the B-units cyclically and let g_i=1 if there is at least one A-unit between B_i and B_{i+1}, and 0 otherwise. Then

* sn(G)=5 if b>=5;
* sn(G)=5 if b=3 and all three g_i=1;
* sn(G)=5 if b=4 and (g_1 or g_3) and (g_2 or g_4);
* sn(G)=4 in all other cases.

This gives a linear-time decision and exact value given the cyclic unit presentation, including arbitrary matching twists and unbounded A-runs. The theorem is fully analytic, not inferred from the finite checks. The unrooted component CSP at threshold 5, after the sound small-shore filter, is also decided exactly by iterating ordinary arc consistency to a fixed point on this class.

## 2. Classification of cheap cuts

A pair layer is the port pair of an A-unit or one of the two port pairs of a B-unit. Adjacent pair layers are joined by a matching except for the internal complete bipartite link of a B-unit. Color the vertices according to an arbitrary cut. A split layer has one vertex of each color.

An A split layer contributes one crossing rung. A B link contributes two crossing edges if at least one of its layers is split. A matching contributes one crossing edge between a split and an unsplit layer, and nonnegative cost when both are split. If all layers are split, the A rungs and internal B links contribute m+b>=5. Otherwise partition the split layers into maximal nonempty cyclic runs. A run of length r has crossing cost at least r+2: charge one to each split A layer, two to each B link whose two layers are split, and one to each of the two boundary links. When a boundary is a B link, its two edges cover both the charge for its split layer and its boundary charge. These charges are disjoint between runs. Thus a cut of capacity at most four with any split layers has precisely one such run of length one or two. There is no transition between unsplit layers of different colors elsewhere (it would cost at least two more), so all unsplit layers are the same color. The minority shore has at most two vertices, and if it has two they are adjacent, by cubicity.

If no layer is split, every color transition costs at least two, and a nontrivial cyclic coloring has at least two transitions. A cut of capacity at most four therefore has exactly two transitions, both at matching links, so the two shores are full proper consecutive unit intervals. Conversely each such interval has cut capacity four, as does each adjacent-vertex pair; singleton capacity is three.

In particular no cut of capacity below four can separate two edge-eggs. There are at least four disjoint internal edges (one from each A and two disjoint edges from each B), so four such eggs give sn(G)>=4.

## 3. Necessary interval conditions at order five

Recall that a scramble of order at least h is a family of nonempty connected vertex sets (eggs) whose vertex transversal number is at least h and whose egg-separating edge cuts all have capacity at least h. For any cut of capacity below h, exactly one shore contains a whole egg: if neither does, choosing one endpoint of every crossing edge gives a transversal of size below h; if both do, the cut separates eggs. Call that shore allowed and the other forbidden. Every egg meets every allowed shore. Any shore of size below h is forbidden, since otherwise it is a transversal.

Assume h>=5. For any proper allowed unit interval I whose end unit is A, delete that A's two vertices and the two outside ports of the other boundary matching. This is a set of at most four vertices. There is an egg avoiding them. It must lie either in the remaining interval I minus A or outside I; the latter is forbidden. Therefore I minus A is allowed (an empty remainder is impossible). Repeating this trimming proves that an allowed proper interval contains at least two B-units, since one B has only four vertices. Moreover an interval containing exactly two B-units with no A between them is forbidden: trim the A ends, then delete the outward left pair of the first B and outward right pair of the second B. Inside the interval the only remaining components are the two disjoint edges of the shared matching. Neither can contain an egg, since every edge's vertex set is a cheap shore of size two. An avoiding egg would have to be outside the allowed interval, contradiction.

If b<=2, there is a proper interval cut with at most one B on each side, so both shores are forbidden. If b=3 and a B pair has no A gap, the corresponding pair interval and the singleton-B complement are both forbidden. If b=4 and either opposite pair of gaps is zero, the cyclic word splits into two intervals each with two consecutive B's and no intervening A. Trimming ends makes both forbidden. This proves necessity.

## 4. Explicit witnesses in every positive case

For b>=5 mark five B-units in cyclic order. For b=3 or 4 mark all B-units. A corridor between two consecutive marked B-units consists of two vertex-disjoint paths, from the right pair of the first B to the left pair of the second B, through all intermediate units. Traverse an A on its appropriate vertex and an unmarked B on an arbitrary internal perfect matching; the external matchings permit the two paths even with twists. Different corridors have disjoint vertex sets, because the two ports of each marked B are disjoint. After deleting at most four vertices, at most two corridors can have both paths hit. Call all other corridors surviving. The surviving paths in adjacent corridors are joined by an edge of the complete bipartite middle B, since their endpoints are in opposite ports. Hence a connected run of surviving corridors yields a connected set meeting its marked B endpoints.

For five marked B's choose as eggs all connected sets meeting at least three marked B's. At least three of the five corridors survive any four-deletion, and some two of these are adjacent (a 5-cycle has independence number two). The connected run meets three marked B's, so the egg family has hitting number at least five.

For three B's with all gaps positive, choose as eggs all connected sets meeting at least two B's. At least one of the three corridors survives any four-deletion. Because all distinct B's are separated by an A on each directly connecting gap, any such connected egg has at least three vertices.

For four B's with positive gaps of both parities, there exist two adjacent positive gaps. Write B_0 for their common B and B_1, B_3 for its two neighbors in the cyclic B-order. Choose as eggs all connected sets which meet at least three B's, or meet B_0 and either B_1 or B_3. Any such pair-egg has at least three vertices (there is an A in its designated gap and no direct edge between those B-units). If either positive corridor survives a four-deletion there is a pair-egg. If neither survives, the other two corridors must survive and are adjacent, giving a triple-egg.

In each case the permitted marked-B projection family is pairwise intersecting: three of five, two of three, or three of four together with pairs sharing B_0. Thus no full-unit interval cut can separate two eggs. Also every egg has at least three vertices, so no small cheap cut (singleton or adjacent pair) can separate two eggs. Section 2 accounts for all cheap cuts, establishing order at least five.

## 5. Upper bound five by a critical six-vertex hitter

Suppose an order at least six scramble exists. Take a proper allowed unit interval I minimal under inclusion (one exists from any proper unit cut). By the trimming argument, its end units are B. A singleton B has four vertices and is forbidden, so I contains at least two units. Let the first B have outward port pair L and inward pair R={r,r'}. Let O be the two outside ports at the other boundary of I. Put H=L union R union O, of size six.

Every egg meets I; any egg avoiding the first B must meet I minus B and cannot lie entirely there by minimality. It must therefore cross the remote boundary and meet O. Thus H is a hitter. It must be minimum, so for each x in H there is a private egg E_x meeting H exactly in x.

Partition into S=(outside I) union L union {r} and T=(I minus B) union {r'}. The crossing edges are the two remote matching edges, the two edges from L to r', and the one inward matching edge from r. This is a five-edge cut. Its five S-side crossing endpoints are precisely H minus {r'}, each of crossing degree one. The private egg E_{r'} avoids all S-side crossing endpoints, so lies in T. The private egg of either vertex l of L avoids all other S-side crossing endpoints and also r', the sole T-neighbor of l. It lies in S. This contradicts the egg-cut requirement. Therefore sn(G)<=5. Together with Sections 2-4 this proves the formula.

## 6. Completeness of full unrooted arc consistency

At threshold five use the component CSP: for every four-vertex deletion D, choose a connected component of G-D as an egg; require that all selected components be pairwise not separable by a cut of capacity below five. This is exact: any witness has an egg avoiding each D and we may enlarge that egg to its containing component without destroying compatibility; conversely a selection gives a witness. First delete any component contained in a cheap shore of fewer than five vertices. In this graph this excludes exactly components of size <=2 and components whose unit projection is contained in a proper interval of total vertex size <=4. A connected component projects to a cyclic interval (possibly the whole cycle). After this filter, compatibility is exactly intersection of unit projections, by Section 2.

Suppose a nonempty arc-consistent family of domains remains. No surviving projection can be contained in an interval with at most one B: induct on the interval's length. If the projection is contained in a singleton unit it was filtered. Otherwise its own projection is a proper interval with an A end unless it is a single B. Delete that A and the two outside ports at the other end exactly as in Section 3. The only possible supports compatible with the original projection must have projections contained in its shortened interval, excluded by induction. All outside components have disjoint projections. The same proof excludes all projections contained in an interval with exactly two B's having no intervening A: trim A ends, with the adjacent B-pair base case using the outward-port deletion in Section 3 (the two inside edge components were filtered).

For each negative case in Section 3 choose the indicated cheap cut whose two unit interval shores belong to these excluded types. Deleting the two inside endpoints of each boundary matching (four distinct vertices, unless the shore consists of a single A, when use the shore's pair and two additional arbitrary vertices) yields only components contained on one side or the other. The chosen deletion domain is empty, contradicting nonempty arc consistency. Thus the fixed-point procedure rejects every negative word. Positive witnesses necessarily survive sound filtering and pruning. The proof in this note establishes completeness for the specified class. The separate [Agent22 tight-bramble theorem](subcubic-tight-bramble-agent22.md) now extends full exact unrooted component-AC completeness to all simple subcubic graphs and proves uniform subcubic FPT. The prior ladder depth obstruction remains valid: the number of propagation rounds need not be bounded by the threshold.

## 7. Reproduction and scope

[Python diagnostic](../sims/mixed_cubic_ring_agent27.py), executed on 2026-12-03: exhaustive cheap-cut and four-deletion checks for BBBBB (60 cheap cuts, 4,845 deletions), ABABAB (57, 3,060), ABABBB (63, 4,845). For 46 dihedrally distinct words of length 3..7 satisfying m+b>=5, exact 195,534 four-deletion domains and full arc consistency agree with the formula (13 YES, maximum three pruning rounds in this bounded sample).

[Lean finite-base diagnostic](../sims/MixedCubicRingAgent27.lean), run with Lean 4.36.0-rc2: all three Boolean four-deletion checks verified using native_decide. This is a compiler-assisted finite diagnostic (the printed axiom lists include the generated native_decide axiom), not a kernel-only formalization of the infinite theorem. The analytic proofs above require no computational assumption.

This extends the pure ladder result [here](cubic-ladder-consistency-depth-agent27.md), the prior pure clique-prism calculations [here](profile-irreducible-family-agent46.md), and differs from the heavy-multiplicity, noncubic mixed star/clique rings [here](mixed-ring-profile-agent29.md). The structural feature is the disjoint two-rail corridor certificate and the critical six-hitter obstruction. A scoped search and internal comparison found no identical mixed cubic formula; no comprehensive external novelty claim is made. Neither general subcubic arc consistency nor unrestricted parameterized complexity is settled. No original-solution count increment.
