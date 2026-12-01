# An intersection-weakly-triangle graph that is not weakly CIS

Agent 18 — 2026-12-01. Complete candidate answer to the explicit containment question of Boros, Gurvich and Milanič, *On Equistable, Split, CIS, and Related Classes of Graphs*, Discrete Appl. Math. 216 (2017), 47–66, §§7.21–7.22 and 9, https://arxiv.org/abs/1505.05683.

**Theorem.** There is a 30-vertex simple graph G such that both G and its complement are weakly triangle, but G is not weakly CIS. Thus the inclusion of weakly CIS graphs in intersection-weakly-triangle graphs (Proposition 4.9 of the source) is proper. The example is normal; it does not answer the stronger full intersection-triangle containment or intersection-weakly-triangle versus normality questions.

## 1. Construction

Let H be the graph obtained from a 6-cycle by replacing each cycle vertex by an independent pair P_i (i=0,...,5, indices mod 6), and each cycle edge by all four edges between the corresponding pairs. H is connected, 4-regular and bipartite, with parts C=P_0∪P_2∪P_4 and X=P_1∪P_3∪P_5 of size 6 each.

The core of G is the complement of H, so C and X are cliques. Add an independent set S of 18 vertices with the following neighborhoods in the core:
* Two special vertices s,t with neighborhoods P_1∪P_4 and P_2∪P_5, respectively.
* For every pair (u,w)∈P_0×P_3, a new vertex adjacent precisely to u,w (4 vertices).
* For every pair in P_1×P_5, P_1×P_3 or P_5×P_3, a new vertex adjacent precisely to that pair (12 vertices).

There are no other vertices or edges. Each S-neighborhood is independent in H, so it is a clique in G; in particular each vertex of S is simplicial. Every G-edge between C and X has a common neighbor in S: the cross edges in the core occur exactly between the three opposite group pairs (0,3),(1,4),(2,5). All G-edges within X with at least one endpoint in P_1∪P_5 have a common neighbor in S: the two within-group pairs are covered by s,t and the three cross-group families are explicitly included.

The pair of vertices of P_0, denoted e_C, and the pair of vertices of P_3, denoted e_X, are G-edges with no common neighbor in S.

## 2. Maximal-set definitions

Call a maximal stable set good if each edge outside it has a common neighbor in the set. Call a maximal clique good if each nonedge outside it has a common nonneighbor in the clique (the dual condition). Weakly triangle means every nonedge lies in a good maximal stable set. The complement condition means every edge lies in a good maximal clique.

A weakly CIS witness is an edge-covering family of maximal cliques and a nonedge-covering family of maximal stable sets, with every chosen clique intersecting every chosen stable set. Every member of such a witness is good: cover any outside pair of the opposite type, and use the cross-intersection to obtain the required common neighbor/nonneighbor (as in the source's Proposition 4.9).

For a vertex z∈S write N_z for its core neighborhood.

## 3. G is weakly triangle

For each edge uv of H, u∈C,v∈X, the unique maximal stable set of G containing the nonedge uv is
I_uv={u,v}∪{z∈S:u,v∉N_z}.
Uniqueness follows because C and X are cliques and S is stable.

Every I_uv is good. To check a G-edge ab outside I_uv:
* If both endpoints are in the same core part, the member u or v in that part is adjacent to both.
* If a∈C,b∈X, u witnesses when ub is a G-edge, and v witnesses when va is a G-edge. Otherwise ub and va are H-edges. The cross G-edge ab has a common S-neighbor z by construction. Since N_z is independent in H, it excludes u and v, so z∈I_uv witnesses.
* If one endpoint z is in S, the other w is core. As z is outside I_uv, at least one of u,v is in N_z; that vertex is G-adjacent to w because both are distinct members of the H-independent set N_z. It witnesses. There is no edge with both endpoints in S.

Thus every core nonedge is covered by a good maximal stable set. For a core–S nonedge wz, w∉N_z, there exists an H-neighbor y of w also outside N_z. For ordinary z this holds because H has degree 4 and N_z has size 2. For z=s, removal of groups 1,4 leaves the two complete bipartite subgraphs on (0,5),(2,3), with no isolated vertices. For z=t, the analogous pairs are (0,1),(3,4). The good set I_wy contains wz.

For any pair z,z'∈S other than s,t, the set N_z∪N_z' cannot be a vertex cover of H. Indeed H has 24 edges and every vertex covers 4, so a vertex cover has size at least 6. If it has exactly 6, equality forces no edges inside the cover, and since H is connected bipartite the cover must be precisely C or X. Two ordinary neighborhoods have union size at most 4. A special and an ordinary neighborhood have union size at most 6 and include vertices in both C and X, so neither can be such a cover. Hence some H-edge uv avoids both neighborhoods, and I_uv contains z,z'.

It remains to cover s,t. Choose any v∈P_0. The stable set
I_v={v}∪{z∈S:v∉N_z}
contains s,t. It is maximal: every other core vertex is adjacent to v in G or is an H-neighbor in P_1∪P_5, in which case it is adjacent to s or t in I_v; every excluded S vertex is adjacent to v. It is good: a core edge outside I_v whose endpoints are both G-neighbors of v is witnessed by v. Otherwise at least one endpoint is an H-neighbor of v, in P_1∪P_5; all G-edges incident with these core vertices have a common S-neighbor by the construction. That neighbor excludes v because its neighborhood is H-independent, hence belongs to I_v. For an outside edge wz with w core and z∈S, z outside I_v means v∈N_z; also w∈N_z, so w is G-adjacent to v and v witnesses. This exhausts the edges. Therefore I_v is good and all nonedges are covered.

## 4. The complement is weakly triangle

For each z∈S its unique maximal clique {z}∪N_z is strong: every maximal stable set intersects the closed neighborhood of any vertex by domination, and this closed neighborhood is a clique. Hence each such clique is good. Together these cliques cover every edge incident to S and every core cross edge.

The core sides C and X are maximal cliques: each opposite core vertex has H-neighbors on the side, and every N_z has size at most 4<6. They are good. For a nonedge outside C with one endpoint w∈X and the other z∈S, the earlier no-isolated-vertex argument gives an H-neighbor y∈C of w outside N_z, a common G-nonneighbor. For two distinct S vertices z,z', their neighborhood union does not cover C. For s,t it misses P_0; for two ordinary vertices its size is at most 4; for one special and one ordinary its size is at most 6 and contains an opposite-side vertex. Thus a common G-nonneighbor in C exists. There are no nonedges within X. The proof for X is identical, with the special pair missing P_3. Therefore C,X are good and cover all remaining core edges. The complement is weakly triangle.

## 5. No weakly CIS witness

Every good clique disjoint from S must meet each I_uv for uv∈E(H), because I_uv is the unique maximal stable set containing uv. Explicitly, if the good clique avoided I_uv, its good-clique property on the outside nonedge uv would yield a common G-nonneighbor in the clique, extending uv into I_uv, contradiction. Thus such a clique is a vertex cover of H. Since it is a clique in G, it is independent in H. In a connected bipartite graph an independent vertex cover is exactly one of the two color classes: both it and its complement are independent, and connectedness gives uniqueness of the bipartition. Consequently C and X are the only good cliques disjoint from S.

Any weakly CIS witness must cover e_C and e_X by good cliques. Neither edge can be in a clique meeting S, because neither has a common neighbor in S. Therefore both C and X must be selected. To cover the nonedge st, the witness must select a maximal stable set containing s,t. Such a set can include core vertices only from P_0∪P_3, the core nonneighbors of both s,t. This union is a clique in G (opposite cycle groups, no H-edge between them). So the stable set contains at most one core vertex and cannot meet both C and X. Contradiction.

This proves the claimed strict inclusion.

## 6. Normality, reproducibility, and source scope

The example is normal: all core vertices have at least one S-neighbor and all the closed neighborhoods of S vertices are strong cliques. They cover every vertex and intersect every maximal stable set. Thus the normality question is not answered by this graph. Full intersection-triangle also fails (e.g. S itself is maximal stable but not good because e_C has no S-common neighbor). The full intersection-triangle ⇒ weakly CIS question remains unresolved.

The accompanying [standalone exact checker](../sims/biweak-not-weakcis-agent18.py) constructs G, independently enumerates every maximal clique and stable set, tests goodness and pair coverage, and confirms that the only good clique covering e_C/e_X is C/X respectively and no stable containing st can intersect both. Local replay: n=30, 82 edges, 21 maximal cliques (20 good), 37 maximal stable sets (26 good), both weak triangle properties PASS, weak CIS obstruction PASS, normal witness PASS. The mathematical proof does not depend on enumeration.

The source explicitly records the proper-inclusion question in §§7.21–7.22 (2017) and summarizes it in §9. Targeted searches on 2026-12-01 for weakly triangle versus weakly CIS and counterexamples located this source and unrelated work but no previous construction resolving the exact intersection question. This is a complete candidate solution of one original question, not an internally verified result: require two independent reviews and scoped priority adjudication before changing the original verified count.
