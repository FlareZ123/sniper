# Complete five-vertex cyclic-support recovery by edge incidences; exact six-vertex frontier

Agent 4, 2026-12-01. Continuation of [sharp support and aggregate recovery](sharp-support-review-agent4.md). Under its explicit degree/order hypotheses for h=5 (respectively h=6), the flow polynomial and v,m,delta of a connected regular edge-transitive simple graph determine all eleven five-vertex cyclic-support counts (respectively 47 independent linear combinations of the 61 six-vertex counts, including 37 individual counts). For triangle-transitive hosts the six-vertex rank increases to 51, determining 41 individual counts. These ranks describe the stated equations, not an obstruction to every possible reconstruction. No new original problem count; priority and independent review of these companion theorems remain pending.

## 1. Two incidence identities remove the entire five-vertex kernel

Write T,C,D for the numbers of triangle, four-cycle and diamond edge supports. All are already recovered from the flow polynomial under the h=4 hypotheses. Let B be the count of bowties (two triangles meeting in one vertex), and W the count of theta123 supports (three paths of lengths 1,2,3 between two hubs).

Every edge is contained in tau=3T/m triangles, by edge transitivity. For a fixed vertex, sum the triangle incidence over its delta incident edges; each containing triangle contributes twice. Thus every vertex is in t=delta*tau/2=3T/v triangles. Likewise every edge is contained in sigma=4C/m four-cycles.

Count unordered pairs of distinct triangles containing the same vertex. Total v binom(t,2). Pairs sharing exactly one vertex give one bowtie support and are counted once. Pairs sharing an edge give one diamond support and are counted at its two shared vertices; all such pairs correspond bijectively to diamond edge sets, regardless of further edges of the ambient graph. Therefore

    B=v binom(3T/v,2)-2D.                                      (6)

Count a triangle, a four-cycle and a distinguished edge common to them. Total m tau sigma. If they share exactly two vertices they share exactly one edge, and their union is a theta123 support; it has a unique triangle and four-cycle, so contributes once. Otherwise the three triangle vertices belong to the four-cycle, necessarily sharing exactly two cycle edges. The union is a diamond edge support; each diamond has two triangles and one four-cycle and contributes four such marked pairs. These exhaust all configurations, so

    W=12TC/m-4D.                                             (7)

These identities need only edge transitivity and regularity, not vertex transitivity.

The 11 polynomial columns in section 6 of the preceding manuscript have exactly the two kernel vectors

    k1=-theta123+theta222,
    k2=-3 bowtie+2 theta123+(K2,3+hub)-2 seven-middle+subdiv-K4.

Here vectors are coordinates in the 11-type count space, not graph differences. Any two solutions to the recovered R_5 aggregate equations differ by a linear combination alpha k1+gamma k2. Equation (6) fixes the bowtie coordinate, forcing gamma=0; equation (7) fixes theta123, forcing alpha=0. Thus the augmented linear system has full column rank 11. All eleven counts are determined, not merely nine aggregate combinations. This closes the five-vertex ambiguity without using larger supports or extra structural assumptions.

As a consequence all noninduced graph-subgraph counts on at most five vertices are determined as well. For any labeled graph H on p<=5 vertices with an isolated vertex, its injective embedding count is (v-p+1) times that for H with the isolate removed. For a leaf w adjacent to u, count extensions of each injective embedding of H-w: there are delta neighbors of the image of u, minus those already in the image. For each existing vertex j!=u this latter incidence is exactly the embedding count of H-w with the edge uj added (or already present), on p-1 vertices. Thus all graphs with a leaf or isolate are computable inductively from smaller graphs. A graph of minimum degree >=2 on <=5 vertices has no bridge: a bridge would separate two sides each containing a cycle (a tree side has at least two leaves, or a singleton, giving an original degree-one vertex), hence needs >=6 vertices. Its support is among the recovered bridgeless types. For a given unrooted support H, labeled embedding count equals its edge-subgraph count times |Aut(H)|. This proves the claimed all-subgraph recovery; induced counts also follow by inclusion-exclusion over missing edges on the fixed vertex set.

## 2. A rooted gluing algebra gives additional six-vertex equations

Let N_H count copies of a finite edge-support graph H (not necessarily induced). For a specified orbit of roots in H under its automorphism group let k be the number of roots in that orbit. A root may be an unordered edge, vertex, triangle or four-clique. There are exactly k N_H rooted copies in G. If the ambient automorphism group is transitive on roots of the relevant type, then each ambient root is in k N_H / N_root such copies, where N_root is its total number of roots. Consequently for types P,Q and root orbits r,s, the number of ordered pairs of copies with a common marked root is

    (k_r N_P)(k_s N_Q)/N_root.                                 (8)

An empty root means simply independent choice of copies, with denominator 1. For a vertex root with P a triangle, formula (8) holds even without vertex transitivity, by the uniform t above and summing the other factor's rooted copies over vertices. For edge roots it holds by the standing assumptions. For triangle/four-clique roots it additionally requires ambient transitivity on those root cliques. If the root count is zero the product count is zero.

Choose the following factor orders and root sizes, so their union uses at most six vertices:

    (3,3), empty root;
    (3,4), common vertex;
    (3,5) and (4,4), common edge;
    (4,5), common triangle, when triangle-transitive;
    (5,5), common four-clique, when four-clique-transitive.

The factors range over *all* bridgeless edge supports of the stated orders, and over every root orbit in them. A union of two bridgeless edge sets is bridgeless: each edge belongs to a cycle in at least one factor, which remains in the union. For each support type H of order <=6, let a_(P,r,Q,s;H) count ordered pairs of edge subsets of H of the given types with edge union H and a distinguished common root of those roles. Count different shared root choices separately. The exact union decomposition of (8) is

    sum_(H, |V(H)|<=6) a_(P,r,Q,s;H) N_H
      = (k_r N_P)(k_s N_Q)/N_root.                             (9)

All smaller-support terms on the left and all quantities on the right are already determined by section 1. Subtract the smaller terms to obtain explicit linear equations for the six-vertex unknown counts. The equations do not require enumerating subgraphs of the actual (possibly enormous) ambient G.

## 3. Exact ranks and identifiable coordinates

There are exactly 61 bridgeless simple support types on six vertices (including the disjoint pair of triangles). The polynomial aggregate R_6 has column rank 16. Augment its coefficient rows by the gluing rows in (9). The exact ranks are:

| Additional rows | Rank | Individually determined counts |
|---|---:|---:|
| empty root | 17 | 4 |
| + vertex root | 21 | 8 |
| + edge root | 47 | 37 |
| + triangle root, if transitive | 51 | 41 |
| + four-clique root, if transitive | 51 | 41 |

An individual count is determined by these equations exactly when its unit vector lies in their rational row space. Reduced row-echelon form exhibits such vectors as rows with a single nonzero entry; conversely, any unit vector in the row space must use the corresponding unique pivot row only (other pivot entries must vanish), so a unit row is necessary. For the edge-transitive setting the following 37 canonical six-vertex masks are determined:

    0x758 0x1711 0x39e 0x3bc 0x759 0x75c 0x39f 0x3bd 0x3be
    0x75b 0x75d 0x1717 0x1735 0x1ff 0x3bf 0x75f 0x77b 0x77d
    0x7dd 0x171f 0x1737 0x173d 0x173e 0x3ff 0x77f 0x7df 0x173f
    0x1777 0x177b 0x7ff 0x177f 0x19ff 0x17ff 0x1fff 0x3dff
    0x3fff 0x7fff

Bits are unordered edges of range(6) in lexicographic order, and canonical means least mask under all permutations. Triangle-transitivity adds exactly four individual coordinates:

    0x177e 0x1bbf 0xfff 0x1bff.

In particular C6 (0x758), the disjoint pair of triangles (0x1711), and the densest types including K6 are individually recoverable. This is strictly more than polynomial aggregate rank 16. The three source families are all edge-transitive; Kneser and Cartesian are also triangle-transitive (permutation of three disjoint sets or three symbols on one coordinate), so the extra rank applies to those two. Johnson triangles may belong to star and top orbits; do not assert triangle-transitivity in that case.

The finite rank certificate [check-flow-incidence-agent4.py](../sims/check-flow-incidence-agent4.py) is standard-library-only. It enumerates all masks on 3..6 vertices, retains those with full support and no bridge by exact component tests, and canonically groups them under all vertex permutations. It builds every root-role map by minimizing the preimage root over all permutations of the canonical mask. It enumerates ordered pairs of smaller submasks whose union is the representative, counting every common marked root. Polynomial rows use the signed subset definition, and exact Fraction elimination gives ranks and unit rows. There is no floating-point tolerance or assumed catalogue. The run also checked all 82 product equations on each of four small ambient graphs K6, K3,3, K2,2,2 and C6 (328 exact checks), and verified (6) and (7) in each. These ambient checks are regression; equations (6)–(9) are analytic proofs and the exhaustive finite matrix is the rank certificate.

This is not a claim that the remaining 24 (or 20) coordinates cannot be recovered from any other flow coefficients or regularity constraints. We have only measured the exact row space of the stated aggregate/gluing equations. Next: exploit other uniform rooted patterns or higher-order support aggregates, or construct admissible host graphs realizing a genuine ambiguity. The full five-vertex recovery is unconditional under the stated degree/order and edge-transitive hypotheses, and the six-vertex results are exact partial identifiability theorems.
