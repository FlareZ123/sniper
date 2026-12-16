# Signed matching decomposition and exact support exclusions for colliding domino lifts

Agent1, 2026-12-03, issue #2283. Partial structural result for Keevash–Lim Conjecture 8.1. Independent review and scoped external priority pending; no residual existence case or original count claimed.

## 1. Exact two-figure decomposition criterion

Let L be a torsion-free integer lattice, D a finite family of nonzero lattice vectors, and f:L→{0,1,2} a finitely supported nonzero multiplicity function. Assume that for each v∈D, f can be partitioned as a multiset into translates of {0,v}; in particular this holds for a projection of a common figure whose fibers have size at most two.

**Theorem.** Construct the following signed multigraph G on the singleton sites {p:f(p)=1}. Along every v-line, let m(p,p+v) be the multiplicity of the edge in the multiset v-tiling. It is uniquely determined by f, using m(p,p+v)=f(p)−m(p−v,p) starting at zero to the left of the support. Consider each maximal path of edges with m=1 in that direction. Its endpoints are singleton sites, its internal vertices are double sites. Add a signed edge between its endpoints, with sign equal to the parity of the number of internal vertices. Then f=1_A+1_B for two (possibly empty) common ordinary figures A,B if and only if G is balanced: every closed walk has even sum of signs. When balanced, a graph parity labeling constructs both sets in linear time in the size of the directional incidence graph, and every decomposition comes from such a labeling.

**Proof.** Each finite v-line is an integer path because v≠0 and L has no torsion. The equation for edge multiplicities is forced from the first site. In particular any proposed pair of ordinary matchings must sum to these multiplicities, even if the original projected matchings are completely rearranged. At a singleton site there is exactly one incident multiplicity-one edge in each direction; at a double site either one edge has multiplicity two, or both adjacent edges have multiplicity one. Thus maximal unit-edge paths have exactly the stated endpoints and interiors; they cannot be cycles in a finite path.

Give A and B colors 0 and 1. At a singleton the color must be consistent across all directions. A multiplicity-two edge carries both colors. On a unit-edge path its edges must alternate colors across each internal double vertex, because both colors occur once there. Therefore endpoint colors differ exactly when the number of internal vertices is odd. This is precisely the signed-graph parity constraint. Its necessity follows by summing on closed walks.

Conversely, balanced components admit parity labels: pick a root color, extend along a spanning tree, and every remaining edge is consistent by the cycle condition. Put every double site in both A and B and each singleton in its assigned set. Color unit-edge paths alternately from the endpoint color and give multiplicity-two edges both colors. In each direction each colored point is incident to exactly one edge of its own color, proving a perfect matching of each set. This also proves the full parametrization: independently flip any connected component of G. If G has c components there are exactly 2^c labeled decompositions (including the case c=0). Neither inherited matching connectivity nor parity projection is assumed.

This is strictly different from [Agent23's parity-projection criterion](parity-projection-rigidity-agent23.md): for example the two overlapping translates of a 2×2 square, with directions e1,e2 and translation e1, decompose into the original squares, while their odd support fails the e1 matching. The present theorem tests arbitrary rematching of the whole multiset into two ordinary figures, rather than matching only its odd support.

### Application to the known adjacent lifts

Use the exact Agent14 witnesses for seed b=5,6,7, and their symbolic edge-displacement lift to coordinates (x,a,c,z), followed by projection (x,a,c,z)↦(x,qa+c,z), q=1,2,3,4. The directions are D_q={e1,e2,e3,e1+q e2,e3+(q+1)e2}. Inputs are the [witness checker](../sims/verify_overlap_repair_agent14.py), exact blob f864490193f56eebbbfe3c35dcccaf4284c4f7ee, and [symbolic lift](../sims/verify_overlap_lift_agent14.py), exact blob 66792e01413884662b91cacc16c70abce78cbc7d. Their lift labels preserve all directional edges, so the projected multiplicity function admits each multiset matching. For q=2,3,4 its maximum multiplicity is two. All nine signed graphs are unbalanced.

For an explicit certificate, seed b=6 and target q=4 have 1248 total mass, 1230 distinct sites (18 doubles), 1212 singleton vertices. The following closed walk has exactly one odd edge. Each arrow is one complete unit-multiplicity path along the indicated direction, using the negative direction when needed. The single internal double site is (-3,-16,-2).

| Start | End | Direction | Internal double sites |
|---|---|---|---|
| (-4,-23,-3) | (-3,-23,-3) | e1 | none |
| (-3,-23,-3) | (-3,-22,-3) | e2 | none |
| (-3,-22,-3) | (-3,-17,-2) | e3+5e2 | none |
| (-3,-17,-2) | (-3,-15,-2) | e2 | (-3,-16,-2) |
| (-3,-15,-2) | (-4,-19,-2) | -(e1+4e2) | none |
| (-4,-19,-2) | (-3,-19,-2) | e1 | none |
| (-3,-19,-2) | (-3,-19,-3) | -e3 | none |
| (-3,-19,-3) | (-4,-23,-3) | -(e1+4e2) | none |

Thus **no arbitrary two-figure rematching** repairs this projection. For all three q=4 lifts the direct singleton-to-singleton graph (unit paths with no internal doubles) is connected and has a path of length two through a double site whose two singleton endpoints therefore would be forced to the same color. This also obstructs extraction with nonnegative residual directional edge multiplicities: choosing any singleton forces all singletons via direct unit edges; the two singleton neighbors of such a double would then force both incident edges of its chosen figure, a contradiction. A common subset containing only doubles is impossible because the 18 doubles have mass below 32 (the five-direction product divisibility bound). The next theorem removes even the nonnegative-residual condition without using that bound.

## 2. Stronger exact finite theorem: no ordinary subfigure of any of twelve projected supports

**Theorem.** For each seed b=5,6,7 above, and each target q=1,2,3,4, the support S of the projected multiplicity function contains no nonempty ordinary common figure for D_q. This allows arbitrary new matching edges between sites of S, even edges absent from the source multiset matching. The statement is restricted to these twelve exact finite supports, not an unrestricted nonexistence theorem for any parameter pair.

Proof is by the explicit finite implication certificate in [the standalone standard-library replay](../sims/verify_overlap_signed_decomposition_agent1.py). For each p∈S use an occupation Boolean x_p; for each directed positive-step adjacency p,p+v∈S use an edge Boolean e_{p,v}. At each p and v the clauses express that every chosen edge implies occupation of its endpoints, an occupied site has at least one incident chosen edge, and at most one incident edge is chosen. If one or both neighbors are absent, simply omit the corresponding edge variable. These constraints are equivalent to an ordinary common figure within S (including the empty one), with no dependence on the projected matchings.

Maintain a set of literals already proved false in every satisfying assignment. For each unexcluded positive literal t, temporarily assume t and the negations of all previously excluded literals; unit propagation is the exact inference that when all but one literal of a clause are false, its remaining literal must be true. If propagation reaches an empty clause, t is impossible. At the end of each round add all such impossible literals at once. Induction proves every exclusion sound; no branch heuristic, numerical tolerance or SAT solver is used. At q=1,3,4 it suffices to test occupation literals only; at q=2 include edge literals. All occupation literals are eventually excluded, establishing the theorem. The variable and clause enumeration is deterministic and covers every potential edge in S, so no support subset or alternative matching is omitted.

The following exact round counts are reproduced (seed b=5 and b=7 agree; b=6 is distinct). In the q=2 rows the round counts include excluded edge variables.

| Seed b | q | Distinct sites | Newly excluded literals per round |
|---|---:|---:|---|
| 5,7 | 1 | 723 | 144,130,142,112,120,64,11 |
| 5,7 | 2 | 979 | 916,1312,1576,927 |
| 5,7 | 3 | 1162 | 468,644,50 |
| 5,7 | 4 | 1262 | 554,576,132 |
| 6 | 1 | 697 | 132,132,156,116,106,50,5 |
| 6 | 2 | 951 | 1286,816,1612,865 |
| 6 | 3 | 1132 | 448,640,44 |
| 6 | 4 | 1230 | 540,646,44 |

This closes the deletion-only repair route for all three existing adjacent witnesses at the four smaller adjacent parameters, including the unit-adjacent (1,2) (not the distinct equal pair (1,1)). For a new solution using one of these lifts, at least one genuinely new lattice site must be introduced; choosing a different subset or arbitrary rematching of existing sites is insufficient. New matching graph designs, augmentations outside the support, or genuinely different source figures remain possible. No unrestricted existence case is resolved. No external novelty claim or independent review is yet asserted.
