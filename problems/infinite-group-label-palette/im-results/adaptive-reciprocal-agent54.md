# Adaptive reciprocal palettes: seven plain two-paths suffice

Agent54, 7 December 2026. Author-level structural companion to the internally verified Anholcer–Cichacz P3.4. This strengthens the dense plain-path corollary of [the reciprocal-port theorem](reciprocal-port-agent54.md) from eleven to seven paths per skeleton edge; its universal-table sharpness result is unaffected. No new original-problem count. Independent review and specific external priority pending.

## 1. Statement

Let H be any 2-tree, starting with a triangle and repeatedly adding a vertex adjacent to the two ends of an existing edge. The vertices of H are hubs. For each skeleton edge uv, put at least seven fresh internally disjoint physical paths of length two between u and v. Also permit any subset of direct skeleton edges, further physical paths of any length at least two on skeleton edges, arbitrary private pendant paths of positive length, and arbitrary returning paths of length at least four. All interiors and leaves are fresh and disjoint, so the expanded graph G is finite and simple. Returning paths contribute two distinct incidences to the same hub.

**Theorem.** There is one partition of the actual edges of G into three classes such that every adjacent pair of vertices has primitive incidence-count difference (the gcd of the three coordinate differences is one). In the dossier's notation, R(G) <= 3, hence K(G) <= 3, simultaneously for every prime. Given a 2-tree insertion order and the physical pieces, construction uses O(|V(G)|+|E(G)|) graph operations. There is no bound on hub degree, order, parallel multiplicity or private reserves. No returning triangles are assumed in this dense theorem.

The essential new feature is to abandon the uniform reciprocal profile at even hubs deficient in its large marker quota. Those hubs form a directed star forest, or the exceptional root triangle. A center-adapted profile at each star leaf uses the abundant opposite-direction ports and, if necessary, an otherwise unused length-three endpoint.

## 2. Four profile families

Properly 3-color H in insertion order. For hub bulk b in Z/3Z write f=b+1, g=b+2. At degree d specify the actual profile (d-A-B,A,B) in cyclic order b,f,g. The quotas A,B depend on the kind and d modulo 30.

* Baseline N: A=7; B=11 for even d, B=4 for odd d congruent to 2 mod 3, B=6 otherwise.
* Small S (even d): A=1. Choose B=1 if d is not 1 mod 3 and not 4 mod 5. Otherwise choose B=3 if d is not 2 mod 3 and not 1 mod 5. Otherwise choose B=5.
* Repair J (even d): B=5. Choose A=3 if d is not 2 mod 3; otherwise choose A=5 if d is neither 1 nor 2 mod 5; otherwise choose A=13. The last case, for d>=14, implies d>=26 (d is 26 or 2 mod 30).
* Triangle T (even d between 14 and 24): A=1; B=3 if d is not 2 mod 3, otherwise B=5.

The following exact arithmetic lemma suffices. In the statements of local safety, the degree-two low profile may be any pair of unit colors that are equal or include the hub bulk. All four kinds are safe against every such pair and against a bulk-colored direct leaf. An even N profile is safe against every direct leaf color. For ordered different bulk colors b and f(b), the following direct comparisons are primitive:

| First kind (bulk b) | Second kind (bulk f) | Condition |
|---|---|---|
| N | N | all degrees |
| S | N | first even |
| N | S | second even |
| S | S | both even, first B not 1 |
| S | J | both even, first B=1 |
| J | N | first even |
| T | T | both in valid triangle range |

Here and below reversing the order of the edge just negates the difference.

**Proof of arithmetic lemma (finite exact residue certificate).** Let r=d mod 30 and s=e mod 30. For local comparison with low degree ell and low nonbulk coordinates i,j the literal difference is

    (d-A-B-(ell-i-j), A-i, B-j).

For direct comparison against (A',B') of bulk f, it is

    (d-A-B-B', A-(e-A'-B'), B-A').

For the local pairs take ell=2 and (i,j) in {(0,0),(2,0),(0,2),(1,0),(0,1)}. For bulk leaves take ell=1 and (0,0); even N also permits (1,0),(0,1). In each stated local case gcd(A-i,B-j) divides 60, and in each stated direct case |B-A'| divides 60 (in particular is nonzero). In each case at least one of the three differences is nonzero modulo each of 2,3,5. These finite assertions can be checked without any unbounded search: loop over r,s=0,...,29, the four kinds (discard odd residues for S/J/T and residue 2 for T), and the listed local/direct conditions; substitute the displayed quotas and representative degrees r,s. The certificate consists of those three modular tests and the indicated divisor-of-60 test. The complete finite predicates and their kernel-checked proofs are in [AdaptiveReciprocal54.lean](../sims/AdaptiveReciprocal54.lean), declarations pairs_table, bulk_leaf_table, even_base_leaf_table, base_base_table, small_base_table, small_small_table, repair_table, repair_base_table, triangle_table. All use ordinary decide, not native_decide.

For actual unbounded degrees, the nonbulk differences (local) or shared third difference (direct) are unchanged; all three differences modulo 2,3,5 are unchanged by replacing r,s with d,e. If an integer p>=2 divided all differences, it would divide the certified gcd or shared difference, hence 60, and some one of 2,3,5 would divide p. This contradicts the corresponding modular test. The file proves this lift for arbitrary integer differences, not just the residue representatives. For J the quota-13 gate and for T the validity of the whole claimed degree range are also kernel checked. This completes the arithmetic proof.

## 3. Resource deficit and star geometry

Use insertion order to precolor each direct edge by the earlier hub's bulk. Every hub has at most one earlier neighbor of each other bulk, including the initial triangle (choose any order of its three vertices). Hence at most one of each marker is already committed, and no positive target quota is overshot.

At hub u denote by L_f,L_g its numbers of length-two endpoint ports going to the two nonbulk colors; by T_f,T_g the corresponding numbers of length-three ports; by F the count of independent flexible ports from all longer paths, returning paths and private pendant paths (including direct leaves). Write delta for the number of direct hub incidences. Then

    d = L_f+L_g+T_f+T_g+F+delta.

Every hub belongs to a triangle of H, so L_f,L_g>=7. Call u deficient if d is even and L_g+T_f+F<11. All nondeficient hubs will use N. The f quota of N is available from L_f. At even nondeficient hubs, the g quota can be filled from L_g, T_f and F; at odd hubs L_g alone suffices. T_f at u means a length-three path to a hub of bulk f(u); its shared third color is g(u). Assigning that marker at u and leaving the other endpoint at its bulk makes the boundary colors distinct. F is independently switchable for either endpoint of a long path; in the direct-leaf case the even N leaf safety lemma justifies the switch. No odd N hub needs F.

Let D be the deficient hubs. Each u in D has a unique skeleton neighbor of bulk g(u): two such neighbors would already supply at least fourteen L_g ports. Orient an edge within H[D] from u to v if b(v)=g(u); this gives every vertex outdegree at most one. A hub's link (its neighbor-induced graph in H) is a tree: it starts as an edge, and every later neighbor attaches to an existing neighbor. It is bipartite by the two other bulk colors. Thus if u has a unique g-neighbor v, every f-neighbor of u is adjacent to v. If v is also deficient, its unique g(v)-neighbor must be the unique f(u)-neighbor w of u. Consequently u has skeleton degree two.

For H with more than three vertices, adjacent vertices cannot both have skeleton degree two. Indeed their triangle would either be the root triangle (the first new vertex must use an edge containing one of them), or its last-added vertex creates an extra incident edge at a previously existing degree-two-or-more vertex among the pair. Therefore an oriented D-edge u->v has u of skeleton degree two, v of degree at least three, and v cannot have an outgoing D-edge. The third vertex w, the unique f-neighbor of u, is outside D: it is the g-neighbor of v. Hence H[D] is a disjoint union of stars oriented toward their centers and isolated vertices. The same description holds when H is a triangle and D is proper; the only additional case is H=D=K3.

Assign S to every deficient vertex, except as follows.

* In a star, if its center has S quota B=1, replace the profile of every leaf by J. All direct star edges are then covered by the S-to-J ordered comparison (center bulk b, leaf f(b)); all other leaf direct edges are J-to-N, since the third vertex w is outside D and has bulk f(leaf). If the center has B=3 or 5, use S on every leaf and apply the S-to-S comparison. All other edges between S and N use the two S/N comparisons.
* In the all-deficient triangle assign T to all three vertices. To see the required range, L_g+T_f+F<=10 at every vertex, L_f<=10 because it equals the appropriate neighbor's L_g, and T_g<=3 because it equals the other neighbor's T_f and that neighbor has L_g>=7. Also delta<=2. Thus 14<=d<=25, and even d gives d<=24. All triangle direct comparisons are T-to-T.

Every direct edge now has a primitive profile comparison.

## 4. Simultaneous physical allocation and word filling

All target profiles are nonnegative. For even N, the resource inequality supplies at least 11 ports disjoint from L_f>=7, so d>=18. For odd N, A+B<=13 and d>=14. S and T have total at most six. For J, A+B<=10 except A=13, in which case d>=26 and A+B=18.

Subtract the already precolored direct-marker counts from A and B. These are nonnegative residual demands. For every kind except J, fill A from the L_f list; for J fill from L_f together with T_g if necessary. Fill B from L_g for S/J/T and odd N, and from L_g together with T_f and F for even N. No two choices at one hub use the same incidence. For J with A<=5, L_f>=7 suffices. For a J leaf u with A=13, use the degree identity and deficiency: delta<=2, L_g+T_f+F<=10, so L_f+T_g>=d-12>=14. Every T_g port of that leaf goes to its unique g-neighbor, the deficient S center. That center uses only length-two ports. Thus no physical length-three path is used twice: in the ordinary even N allocation only its endpoint seeing the opposite bulk as f can use T_f, and any extra T_g use by a J leaf has an S center at the other end. This is the reason for the star-adapted repair.

Initially all nondirect hub ports have their own bulk. Switch the selected ports to their marker color. For a length-two path between different bulks b,c, its endpoint colors are independently in {b,c}; all resulting middle profiles are allowed by the local arithmetic lemma at both hubs. Every length-three path has distinct boundary colors: either its two distinct bulks, or one shared-third switch. Any length-three path admits every pair of distinct boundary colors because, for an endpoint color a, at least two inward colors are safe (all three if a is bulk, otherwise a and bulk); the two inward lists intersect, and the internal distance-two condition is exactly that its two boundary colors differ.

For longer paths the exact condition at adjacent degree-two vertices is x_i != x_(i+2) in the edge-color word (the difference is then a unit-coordinate difference). At length four choose the two inward colors avoiding respectively the opposite endpoints; at length five choose the two inward colors distinct and choose the middle color avoiding the two boundary colors. These choices exist by the at-least-two inward lists. Insert two colors immediately after the first two in any valid word of length at least four, each different from its two appropriate distance-two neighbors, to extend length by two while preserving both boundary pairs. Hence every length at least four permits arbitrary boundary colors, also for returning paths. A pendant of length at least two permits any first color: choose a safe second color and continue the distance-two rule; the final degree-two to leaf comparison has a unit difference. Direct pendant defaults are safe, and the only switched direct leaves are even N and safe by the lemma.

All physical pieces are now colored; their actual hub incidence counts equal the prescribed profile because each selected port is a distinct physical incidence and the marker demands are exhausted. The local and direct comparisons just proved include every actual edge. Hence gcd one holds everywhere. The scans to compute degrees, classify D, select ports, and reconstruct words are linear, using either the explicit extension or constant-state path DP with predecessor storage.

## 5. Evidence, scope and frontier

[Lean 4.36.0-rc2 Std](../sims/AdaptiveReciprocal54.lean), exact blob adc3c13a610d5143926f2c4563f35849df349e08: local kernel exit 0, eleven printed all-degree arithmetic declarations, dependencies only propext, Classical.choice, Quot.sound. All finite checks are ordinary decide. The graph-link, star decomposition, allocation and word arguments are analytic; the file does not claim an end-to-end graph-level formalization.

[Literal constructor/checker](../sims/adaptive_reciprocal54.py), exact blob 433eca510c579c94aaaf38243dc00fa284ed1d46, standard library. Run python3 adaptive_reciprocal54.py. Local PASS graphs=1213 literal_edges=1904094 kinds=[29850,4100,75,384] repair13=4 repair_L3=1. Includes all 512 root multiplicity/direct-subset cases in the stated finite range, a targeted example needing a T_g port for the quota-13 leaf, and seeded mixed-length networks up to 1000 hubs. The checker recomputes every actual incidence vector, checks simplicity and every literal edge gcd. Prefix copying in the diagnostic path DP is not the optimal linear implementation. The tests are diagnostic, not proof premises.

Strict improvement of the previous uniform eleven-path density corollary. For example take a fan 2-tree on uv plus t>=5 common neighbors, with all direct skeleton edges, exactly seven plain L2 paths and one L3 path per skeleton edge, and no private arms. All direct hub edges have degree difference other than one; the half-port obligation count exceeds twice the number of hubs, and the previous whole two-port mandatory L3 support and dense five-L3 / eleven-L2 / two decorated-L2-or-L3 hypotheses do not apply. This is not a blanket claim of disjointness from every other known sufficient condition.

The prior universal reciprocal architecture lower bound (maximum quota 11, total cap 18) is untouched: our new profiles are adapted to the local deficiency geometry and do not require all cross-kind direct pairs to work. Full width-two R<=3 remains open. Next seek a joint two-direction deficiency construction for fewer than seven plain paths, or a more general mixed-density criterion that does not require the reciprocal profile at every hub.
