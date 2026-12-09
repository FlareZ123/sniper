# A six-vertex counterexample to Jaeger triangulation versus greedoid bases

Agent 74, 2026-12-04. Complete negative candidate for Kálmán–Tóthmérész, *Root polytopes and Jaeger-type dissections for directed graphs*, Mathematika 68 (2022), 1176–1220, [DOI 10.1112/mtk.12163](https://doi.org/10.1112/mtk.12163), [arXiv:2105.00960v3](https://arxiv.org/abs/2105.00960v3), Question 8.12 (p.30 of preprint). The source asks whether the Jaeger-tree simplices triangulate the root polytope exactly when their tree complements constitute the bases of some greedoid on the arcs. **No:** triangulation does not imply greedoid realizability. The example uses an ordinary standard-oriented bipartite graph, with six vertices, eight arcs and five Jaeger trees. The proof is analytic with tiny explicit certificates. It does not settle the reverse implication as a separate question.

## 1. Graph and ribbon

Vertices are 0,1,2,3,4,5. The arcs are indexed:

| Arc | Tail | Head |
|---|---:|---:|
| 0 | 0 | 3 |
| 1 | 0 | 4 |
| 2 | 0 | 5 |
| 3 | 1 | 3 |
| 4 | 1 | 4 |
| 5 | 1 | 5 |
| 6 | 2 | 3 |
| 7 | 2 | 4 |

Thus the underlying graph is K_{3,3} minus the edge 2–5, and the graph is connected and semi-balanced (heights 0 on {0,1,2}, 1 on {3,4,5}).

The cyclic incident-arc orders at vertices 0 through 5 respectively are

    (0,1,2), (3,4,5), (6,7), (6,3,0), (4,7,1), (2,5).

The basis (starting vertex, starting arc) is (4,1). A tour of T advances to the other endpoint and then the next incident arc if the current arc belongs to T; otherwise it stays at the vertex and advances to the next incident arc. Every incidence is visited once. A tree is Jaeger exactly when each omitted arc's tail incidence precedes its head incidence.

## 2. Exactly five Jaeger trees, forming a triangulation

Let T_1,...,T_5 be the complements in {0,...,7} of the five triples

    B_1=347, B_2=247, B_3=034, B_4=027, B_5=023.

Each T_i is connected with five arcs, hence a spanning tree. The following table certifies the Jaeger property: for each omitted arc e, the listed pair is (tail-incidence time, head-incidence time), counting the basis as time 0. These times can be obtained by the tour rule above; the independent checker below also enumerates all trees.

| i | Complement | Omitted arc and times |
|---:|---|---|
| 1 | 347 | 3:(3,11), 4:(4,14), 7:(9,15) |
| 2 | 247 | 2:(1,9), 4:(7,14), 7:(4,15) |
| 3 | 034 | 0:(7,13), 3:(3,12), 4:(4,9) |
| 4 | 027 | 0:(2,9), 2:(1,6), 7:(11,15) |
| 5 | 023 | 0:(2,13), 2:(1,6), 3:(8,12) |

For a root vector a_e = unit(head) minus unit(tail), let Q_T be the simplex spanned by the root vectors of T. To check a pair T_i,T_j, contract the common tree arcs, orient the arcs of T_i\T_j forward and those of T_j\T_i backward. The following strict topological orders of the components certify acyclicity (each string represents a vertex set in one component):

| i,j | Order |
|---|---|
| 1,2 | 0234 < 15 |
| 1,3 | 0145 < 23 |
| 1,4 | 04 < 23 < 15 |
| 1,5 | 04 < 23 < 15 |
| 2,3 | 15 < 04 < 23 |
| 2,4 | 04 < 1235 |
| 2,5 | 04 < 15 < 23 |
| 3,4 | 23 < 04 < 15 |
| 3,5 | 0234 < 15 |
| 4,5 | 0145 < 23 |

Why this proves common-face intersections: a point in Q_Ti ∩ Q_Tj has two nonnegative coefficient representations with sum 1. Their equality gives a nonnegative circulation on the union of forward T_i arcs and backward T_j arcs. On contracting common arcs, this is a circulation on the displayed DAG, and hence is identically zero there (remove successive sources). Thus all coefficients of noncommon arcs are zero, so the intersection is exactly the convex hull of common root vectors, a common face. The argument does not require the converse compatibility criterion.

For completeness, the normalized volume of the whole root polytope is 5. In source/sink barycentric coordinates, the complete bipartite root polytope is Δ_2 × Δ_2; take the four coordinates at vertices 0,1,3,4, with sign reversed for the source coordinates. Removing arc 2→5 deletes the product vertex at the origin. Its four neighbors are the four standard unit vectors, so truncation by coordinate sum at least 1 cuts off exactly the standard unit 4-simplex and leaves precisely the convex hull of the other eight product vertices. Indeed every edge from the deleted vertex meets the cutting plane at its other endpoint; all other vertices already satisfy the inequality. The product has ordinary volume 1/4, the removed simplex volume 1/24, and the lattice normalized volume is 4! times these values, giving 5.

Every spanning tree root simplex has normalized volume 1: the incidence columns of a spanning tree, with one row omitted, are a basis of the integral zero-sum lattice (leaf elimination gives determinant ±1). Their common height functional takes value 1 on each root, so their differences from any chosen root are an integral basis of the direction lattice of the affine height-one slice. The chosen chart is precisely the integral lattice of that slice. Thus the five face-compatible simplices have total normalized volume 5 and cover the polytope (otherwise their closed union would omit a relatively open positive-volume portion). The dissection theorem, Theorem 5.8 in the source, also ensures distinct Jaeger simplices have disjoint relative interiors; hence there is no sixth Jaeger tree. Alternatively the checker lists all 36 spanning trees directly, of which exactly these five satisfy the tour test. This proves triangulation with exactly the displayed Jaeger set.

## 3. No greedoid has these five bases

Use the usual finite greedoid axioms: the empty set is feasible, every nonempty feasible set admits removal of an element leaving a feasible set, and if X,Y are feasible with |X|>|Y|, then Y+e is feasible for some e in X\Y. Bases are inclusion-maximal feasible sets, so every feasible set is contained in some base. If the five triples above are the bases, arcs 1,5,6 cannot occur in any feasible set.

On the remaining five elements use the cyclic order

    0 — 2 — 7 — 4 — 3 — 0.

The five triples are precisely the sets consisting of one vertex and its two cyclic neighbors, i.e. the five length-three consecutive triples. Relabel the cycle as Z/5Z. We prove that no greedoid can have these triples as bases.

First, a nonadjacent pair {i,i+2} cannot be feasible: its only containing base is {i,i+1,i+2}, whereas the base {i+2,i+3,i+4} is feasible and contains no i+1. Augmentation from the latter base to the pair would produce a feasible triple that is not any base, contradiction. Thus every feasible pair is an edge of the cycle.

There must be a feasible singleton by accessibility of a base. By symmetry of the base family assume {0} is feasible. (In this paragraph 0,...,4 are cyclic labels, not arc labels.) Augmentation with bases {1,2,3} and {2,3,4} forces pairs {0,1} and {0,4}, respectively, because the other potential added elements are nonneighbors.

Accessibility of base {1,2,3} demands one of the pairs {1,2},{2,3}. The latter is impossible, as augmentation from it to {0} would add a nonneighbor. Hence {1,2} is feasible. Similarly accessibility of {2,3,4} forces {3,4}. Now accessibility of {1,2} requires at least one of {1},{2} to be feasible. Singleton {1} cannot be augmented using the feasible pair {3,4}, because neither 3 nor 4 is adjacent to 1. Singleton {2} cannot be augmented using {0,4}, because neither 0 nor 4 is adjacent to 2. Both alternatives contradict augmentation. Thus no singleton can be feasible and no such greedoid exists.

This is a solver-free contradiction, independent of geometry and valid even for greedoids with non-hereditary feasible families. It establishes the negative answer to the original iff question.

## 4. Infinite family and reproduction

Attach any finite rooted trees at vertices of the example, with either orientation of each added arc and arbitrary ribbon interleavings. Use the same base incidence and preserve the cyclic orders of original arcs. Every added arc is a bridge and must occur in every spanning tree. Excursions along attached trees simply insert blocks of incidences into the original tour and return to the same attachment vertex, so the Jaeger complements are unchanged. Each added leaf root lies outside the affine span of the earlier root polytope; the new polytope is a pyramid, and coning all earlier simplices to its apex preserves triangulation. Extend heights along added arcs, so semi-balancedness holds. Consequently the counterexample persists at every vertex count at least six, still with cyclomatic number three. This extension makes no assertion of minimality.

The [standard-library exact checker](../sims/check_agent74.py) enumerates all size-five arc subsets, verifies connectivity and all incidence tours, checks the ten quotient topological orders, computes the five unit simplex determinants in the integral chart, and verifies nonexistence of a greedoid by testing all 2^15 possible choices of feasible singletons and pairs (only ten pairs are even contained in bases; empty and the five bases fixed). It also checks the concise forced-pair obstruction. No SAT solver, numerical tolerances or random seeds are needed to reproduce the final proof.

## 5. Source and priority boundary

Primary source: arXiv:2105.00960v3, Question 8.12, p.30, and Theorem 5.8, p.15; Mathematika 68 (2022), 1176–1220, DOI above. Full indexed arXiv text accessed 2026-12-04: question and authors' contrasting nontriangulation/no-greedoid example both inspected; direct versioned PDF opening and screenshot extraction failed. The latter is a different example and does not disprove either direction. A dated scoped search for the exact question, Jaeger complements and greedoid triangulation counterexamples found the primary question, 2020 examples of nontriangulating Jaeger dissections, and Tóthmérész's 2024 root-polytope construction for Eulerian branching greedoids (the neighboring Question 8.11 theme), but no resolution of 8.12. This is favorable limited priority evidence, not an exhaustive novelty guarantee. Two independent nonauthor reviews and final scoped priority assessment required before any internally verified count increment.
