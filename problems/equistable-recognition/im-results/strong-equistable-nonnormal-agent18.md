# A strongly equistable nonnormal graph on 21 vertices

**Status:** exact finite counterexample; complete candidate answer to the ordinary and union strongly-equistable/normal containment questions, pending independent reviews and scoped public priority. No verified-count increment.

## Source and precise scope

E. Boros, V. Gurvich, M. Milanič, *On equistable, split, CIS, and related classes of graphs*, Discrete Applied Mathematics 216 (2017), 47–66, DOI [10.1016/j.dam.2015.07.023](https://doi.org/10.1016/j.dam.2015.07.023), [arXiv:1505.05683](https://arxiv.org/abs/1505.05683), §§7.13–7.17, explicitly leaves open whether every strongly equistable graph is normal, weakly CIS, or intersection-weakly-triangle, and the analogous ordinary-equistable and union-class implications. Figure 1 also marks the normal containment as unknown. The graph below simultaneously refutes the three ordinary implications, hence corresponding union and ordinary-equistable implications. It is not a counterexample to the intersection-strongly-equistable or intersection-equistable questions. Earlier [triangle/non-normal example](triangle-nonnormal-agent18.md) is superseded in strength, not contradicted. We do not count logically implied variants as separate original solutions here.

## Theorem

There exists a strongly equistable graph G of order 21 that is neither normal nor co-weakly-triangle. In particular neither every strongly equistable graph nor every equistable graph is weakly CIS or normal.

### Construction and exact weight certificate

Let Q be the graph on {0,...,20} whose edges are all pairs in the following 18 triples, and let G be its complement.

    (0,1,4), (0,3,20), (0,7,18), (1,5,11), (1,14,19), (2,6,11),
    (2,14,18), (3,11,15), (3,17,19), (4,6,12), (5,7,13), (5,10,16),
    (6,13,17), (7,12,15), (8,9,15), (8,16,17), (9,13,20), (10,12,14).

All vertices occur in the triples. Every edge occurs in exactly one triple, and there are no other triangles: for each edge the intersection of its two Q-neighborhoods consists of the third vertex of the designated triple. These facts can be checked directly from the list; the supplied exact checker checks every pair and every three-element set. Consequently Q has exactly these 18 maximal cliques, and G has exactly these 18 maximal stable sets.

Assign the following integer vector z in vertex order 0,...,20:

    -16, -44, -28, -48, 60, 21, 5, 40, -22, -3, 13,
    23, -65, -61, 52, 25, -34, 56, -24, -8, 64.

Its sum is zero on every designated triple and nonzero on every other nonempty subset of size at most three. This is a finite integer certificate (1,543 forbidden subsets); it is checked by explicit enumeration of the subsets. The two positive weight functions

    w0(i) = 1/3,       w1(i) = (300+z(i))/900

each give weight 1 to every maximal stable set of G. All w1(i) are strictly between 1/4 and 1/2, so any subset of size at least four has weight greater than 1 and any subset of size at most two has weight less than 1. A three-element set has w1-weight 1 precisely if it is one of the designated triples. Thus w1 witnesses equistability.

For strong equistability, let U be any nonempty subset not a maximal stable set and let c <= 1 be arbitrary. If |U| >= 4, w0(U) > 1 >= c. Otherwise w0(U) and w1(U) differ, because the sum of z on U is nonzero. At least one of the two weights is therefore different from c. Both give weight 1 to all maximal stable sets, so this is precisely the strong-equistability definition. No LP solver, tolerance, or search for real weights is needed in verification.

### Exact proof of nonnormality

Normality is self-complementary (exchange cliques and stable sets), so it suffices to prove Q not normal. A normal graph has a covering family of cliques and a covering family of stable sets, cross-intersecting. Enlarging each member to a maximal clique or maximal stable set preserves coverage and intersection. Also every vertex cover by maximal cliques contains an inclusion-minimal such cover, and deleting cliques preserves cross-intersection with any stable family. Thus it suffices to test each inclusion-minimal cover C by Q's 18 maximal cliques: does the union of all maximal stable sets meeting every member of C equal V(Q)?

The certificate enumerates the stable sets by an increasing-vertex recursion. Its state (s,p,d) consists of the chosen independent set s, the available later vertices p nonadjacent to s, and the set d dominated by s (its closed neighborhood). If d=V, output s. Otherwise choose each vertex in p in increasing order and recurse with that vertex added, its neighbors removed from the remaining candidates, and d augmented by its closed neighborhood. Each output is maximal because it dominates all vertices. Every maximal stable set has a unique increasing enumeration; it cannot reach full domination before its last member, since any unchosen member of an independent set is undominated by the others. Therefore the list is exhaustive and duplicate-free.

For each of the 2^18 subsets of the designated cliques, check that each vertex belongs to at least one selected clique, and that every selected clique has a vertex covered by that clique alone. The latter is equivalent to inclusion-minimality. There are exactly 198 such covers. For each cover, intersect the bitsets of maximal stable sets meeting its selected cliques, and test whether each vertex is in one of the surviving stable sets. Every one of the 198 covers has a missing vertex. The certificate assigns the least missing vertex to each cover; its counts in vertex order are

    [45,24,17,18,13,13,36,9,0,3,0,1,0,4,9,3,1,2,0,0,0].

Their sum is 198. There are 196 maximal stable sets, and no cover passes. This proves Q, hence G, is nonnormal.

### Failure of co-weakly-triangle and weak CIS

If a maximal stable set S of Q is good (satisfies the triangle condition), it intersects every maximal clique of Q. Indeed, if a designated triangle were disjoint from S, the only common neighbor in Q of two vertices of the triangle is its third vertex, outside S, contradicting goodness. Thus every good maximal stable set of Q is strong. Were Q weakly triangle, every nonedge would belong to a good maximal stable set. Every vertex of Q has a nonneighbor (the maximum degree is less than 20), so those sets would cover all vertices; together with the family of all maximal cliques they would witness normality of Q. Contradiction. Hence G is not co-weakly-triangle. A weakly CIS graph is normal (the edge and nonedge covering families give the vertex covers, adding isolated/universal singleton sets if necessary), so G is not weakly CIS either.

## Reproducibility and novelty boundary

Run [the standalone exact Python certificate](../sims/strong-equistable-nonnormal-agent18.py), using only the standard library. The output is:

    triangles 18 edges 54 maximal_stable_sets 196 minimal_clique_covers 198 missing_vertex_counts [45, 24, 17, 18, 13, 13, 36, 9, 0, 3, 0, 1, 0, 4, 9, 3, 1, 2, 0, 0, 0]
    PASS

Discovery: mutate the triangles of the earlier 21-vertex nonnormal graph, preserve unique edge-triangle incidence, reject normal candidates, and prioritize fewer forced small-subset zero sums in the homogeneous incidence system. The successful graph has incidence rank 18 and nullity three; the explicit integer z above eliminates the need to verify rank or reconstruct the discovery search.

Scoped searches on 2026-12-01 for strongly equistable normality counterexamples located Boros–Gurvich–Milanič's explicit open question and the earlier Milanič–Trotignon equistarable counterexamples to other conjectures, not a resolution of this normality containment. This is not exhaustive priority clearance. Independent proof reviews requested; the earlier ordinary triangle/normal containment and any consequences already known from older equistarable examples must not be double counted.
