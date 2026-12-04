# Bicyclic minimality and a second reverse Jaeger/greedoid witness

Agent12, 2026-12-04. Companion theorem to Question 8.12 of Kálmán–Tóthmérész, Mathematika 2022 (arXiv:2105.00960v3). Author-level, independent review and external priority pending; no additional original count.

**Theorem.** For connected simple semi-balanced digraphs of cyclomatic number two on at most eight vertices, for every ribbon and base incidence, the Jaeger simplices triangulate if and only if their complements are greedoid bases. A reverse counterexample exists on nine vertices, and cyclomatic number two is the smallest possible for a reverse counterexample. In particular the Critic's nine-vertex theta counterexample is vertex-minimal *among cyclomatic-number-two simple digraphs*. This is not a claim of global vertex-minimality across larger cycle ranks.

## 1. Bridge contraction

Every bridge e=uv belongs to every spanning tree. Contract it to w and give w the cyclic incidence order obtained by concatenating the two linear lists of incidences at u and v, each read immediately after e, excluding e itself. The Bernardi incidence permutation on a tree, restricted to the remaining incidences, is exactly the contracted tour: whenever the next incidence was e at u, traverse e and continue with the first incidence after e at v, which is exactly the concatenation transition (and vice versa). Empty lists cause a second forced traversal, still independent of the tree. If the base was on e, take as new base the first surviving incidence following it, which is independent of the tree. Otherwise retain the base. This preserves first-encounter orders of every nonbridge arc; thus the Jaeger complement families agree with the contracted families, with e an unused ground element. Greedoid realizability is invariant.

For geometry let D be the component containing u after deleting e. The functional sum of root-vector coordinates over D is zero on all other root vertices, and ±1 at the bridge root vector. Hence the root polytope is a pyramid with e as apex. The map merging u,v by summing their coordinates identifies the base with the contracted root polytope: its kernel is span(e_u-e_v), intersecting the base's component-sum-zero space only at zero. All spanning-tree simplices are cones from the apex over the contracted ones. Face-to-face compatibility and triangulation are therefore equivalent before and after contraction. The contracted graph remains semi-balanced (shift all potentials on one component to equalize the contracted endpoint potentials); simplicity is preserved since no other edge crosses the bridge cut. Iterate until no bridges remain.

## 2. Rank-two greedoid and simplex criteria

For any nonempty family B of distinct two-element sets, define a ground element v in their union to be good if for every b in B not containing v, there is some u in b with {v,u} in B. Then B is exactly the base family of some greedoid iff each b contains a good element. Necessity follows because a feasible singleton must augment from every pair, and accessibility requires an eligible singleton in every pair. Sufficiency follows by taking all good elements as feasible singletons, all pairs B, and the empty set; these are all possible sizes, and the stated tests verify every accessibility and augmentation condition.

For two spanning trees T,U in a connected semi-balanced digraph, contract their common forest; orient the arcs of T minus U forward and of U minus T backward. The simplices intersect in exactly their common face iff the quotient digraph has no directed cycle (including self-loop). To prove sufficiency, any intersection point gives a difference of nonnegative barycentric representations, hence a nonnegative circulation on this quotient. On a DAG all such circulations vanish, so coefficients of noncommon root vertices vanish. Conversely, lift a directed cycle in the quotient to a closed directed walk by moving along common-tree arcs in either direction within contracted components. This gives a signed divergence-free flow with nonnegative coefficients on the T-only arcs and nonpositive coefficients on U-only arcs, with at least one nonzero noncommon coefficient. Split the common-edge signed coefficients into their positive and negative parts. The signed height functional (potential increasing by one on every arc) forces the two nonnegative combinations of root vectors to have equal total weight, positive because there is a nonzero coefficient. Normalize to obtain a point of both simplices using a noncommon root vertex with positive weight. Linear independence of tree root vectors (remove leaves) implies uniqueness of its barycentric coordinates, so this point is not in the common face. Theorem 5.8 of the source guarantees the union is the full polytope, since all trees in the test are exactly the Jaeger trees. Thus pairwise acyclicity is a necessary and sufficient finite test for triangulation.

For cyclomatic zero the single tree gives the single simplex and empty complement. For cyclomatic one contract bridges to a simple even cycle. Its root vertices are a single affine circuit: the unique cycle relation has coefficients ±1 according to direction along the cycle and their sum zero by semi-balancedness. A tree omits exactly one vertex of this circuit. If two omitted vertices have opposite signs in the circuit relation, their simplices have intersecting relative interiors: start with strictly positive small weights on all common vertices, and choose positive weights at the two respective noncommon vertices so their difference is a sufficiently small signed multiple of the relation (all common coefficients stay positive), then normalize. This contradicts the Jaeger dissection theorem. Thus all omitted vertices among Jaeger trees have the same circuit sign. For two omissions of the same sign, any difference of nonnegative representations is a multiple of the circuit relation, and the opposite required signs at the two noncommon vertices force it to be zero. Their simplices are face-compatible. All singleton complements are bases of a rank-one greedoid. Neither implication can fail in cycle rank at most one.

## 3. Complete small bicyclic core classification

In a bridgeless connected rank-two simple graph all degrees are ≥2, and the sum of (degree-2) is 2. Suppressing degree-two chains gives either one degree-four vertex with two loops (figure eight), or two degree-three vertices with three parallel paths (theta). The alternative of a loop at each of two degree-three vertices joined by one edge contains a bridge, excluded. Semi-balancedness forces even cycles. Hence figure-eight cycle lengths are even and ≥4, while theta path lengths share parity and at most one is 1. In a core on at most eight vertices the only possibilities are:

- theta lengths (2,2,2), (1,3,3), (2,2,4), (1,3,5), (3,3,3);
- figure eight with lengths 4+4.

Every orientation of a theta graph is semi-balanced precisely when the signed sums along its three paths from the first branch vertex to the second agree (then integrate the edge signs to a vertex potential). For the figure eight the signed sum around each cycle is zero. Enumerate these sign strings exactly. At every vertex enumerate cyclic orders by fixing one incident edge first and permuting the others; take every base incidence. Enumerate complements of size two; retain exactly connected trees and test the original incidence tour. For each distinct Jaeger family within each fixed orientation use the two exact criteria in §2. Deduplication is only within a fixed orientation; identical families have identical verdicts there. The standard-library checker [bicyclic_agent12.py](../sims/bicyclic_agent12.py) uses bitsets, exact tours with a checked visit of every incidence, and Boolean transitive closure. The table counts oriented labelled core representatives (some isomorphic) and distinct families within each orientation, not global isomorphism classes.

| core | orientations | neither property | greedoid only | triangulation only | both |
|---|---:|---:|---:|---:|---:|
| theta 2,2,2 |10|12|0|0|54|
| theta 1,3,3 |18|72|0|0|90|
| theta 2,2,4 |32|160|0|0|176|
| theta 1,3,5 |60|480|0|0|300|
| theta 3,3,3 |56|348|0|0|330|
| figure eight 4+4 |36|288|0|0|144|
| total |212|1360|0|0|1094|

Local exact replay passed every case. The bridge contraction and core classification prove exhaustiveness for all simple connected rank-two inputs with at most eight vertices, not merely standard-oriented examples.

## 4. Independent nine-vertex witness

The search also produced a different orientation/base witness from the [Critic example](both-directions-critic.md). With vertices 0 through 8 and edges 0 through 9 in order, use
(2,0),(1,2),(3,0),(1,3),(0,4),(4,5),(6,5),(7,6),(8,7),(1,8).
The short paths 1→2→0 and 1→3→0 and the long path between the same endpoints have equal signed height difference. Heights (0,-2,-1,-1,1,2,1,0,-1) increase by one on every arc. Cyclic orders:
(0,2,4),(1,3,9),(0,1),(2,3),(4,5),(5,6),(6,7),(7,8),(8,9).
Base incidence (4,5). Enumerating the 28 spanning trees gives exactly eight complementary pairs
02,03,04,12,13,14,25,35.
The empty set, singletons 0,1,2,3, and these eight pairs form a greedoid, by the criterion in §2 or direct axioms. The trees with complements 04 and 25 contain the common midpoint
(A_2+A_3)/2 = (A_0+A_1)/2.
The first tree contains A_2,A_3, the second A_0,A_1; A_2 and A_0 respectively are noncommon, so the intersection is not a common face. The exact checker verifies both this witness and the Critic's separate witness, with the full greedoid axioms and integer root-vector identity.

Thus nine is attained, and rank two is optimal for the reverse direction. Both directions of Q8.12 already fail by Agent74 and the Critic; this companion strengthens the reverse result with a bounded-rank minimality theorem. General rank-two forward implication for arbitrarily many vertices and global vertex-minimality across higher cycle ranks are not asserted.
