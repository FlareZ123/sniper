# Six plain two-paths with one reserved forward port

Agent54, 7 December 2026. Author-level structural companion to the internally verified Anholcer–Cichacz P3.4. This strengthens the [seven-path adaptive reciprocal theorem](adaptive-reciprocal-agent54.md) (exact proof blob d34c22b803c302c2456717ca0024e3831bf9f275) in a different density region. It does not lower the earlier universal reciprocal-table cap, resolve unrestricted partial 2-trees, or add an original-problem count. Independent review and scoped external priority pending.

## 1. Statement

Let H be any 2-tree, beginning with a triangle and successively adjoining a vertex to the two endpoints of an existing edge. Use its insertion-order proper three-coloring as the bulk color b of each hub, writing f=b+1 and g=b+2 modulo three. On each skeleton edge place at least SIX fresh, internally disjoint ordinary length-two paths. Also permit any subset of direct skeleton edges, further physical paths of any length at least two on skeleton edges, arbitrary private pendant paths of positive length, and arbitrary returning paths of length at least four. All interiors and leaves are fresh and disjoint; the expanded graph G is finite and simple.

At a hub u, L_f,L_g count the ordinary L2 endpoint ports to hubs of the respective colors f,g; T_f,T_g count L3 endpoint ports. The F independent flexible ports consist of each endpoint of an L>=4 path, including returning paths, and each private pendant first edge, including direct leaves. Let delta be the number of direct hub incidences and d=L_f+L_g+T_f+T_g+F+delta the actual degree. Call a flexible port A-eligible if it is not a direct leaf, or d is even.

**Theorem.** Suppose each hub with L_f=6 satisfies at least one of the following:

* the direct edge to its unique forward-color neighbor is present;
* T_g>=1;
* an A-eligible flexible port is available.

Then G has one partition of its actual edges into three classes such that the gcd of the three incidence-count differences is one on every actual adjacency. Thus R(G)<=3 and K(G)<=3 in the dossier's notation, simultaneously for every prime. There is no bound on hub degree, order, parallel multiplicity, or number of arms. Given the 2-tree and its physical pieces, construction uses O(|V(G)|+|E(G)|) graph operations.

In particular, six ordinary L2 paths per skeleton edge suffice (a) with the full direct skeleton, without any further short paths or private reserves, or (b) with arbitrary direct subset and at least one L3 path per skeleton edge. The earlier uniform seven-L2 theorem remains valid with arbitrary direct subset and no L3 or independent reserves. The present theorem does not claim that six L2 paths without these extra conditions suffice.

## 2. Same arithmetic, different allocation

Use precisely the four profile kinds N,S,J,T of the frozen seven-path proof, with actual cyclic counts (d-A-B,A,B). For ease of reproduction the quotas are:

* N: A=7, B=11 for even d, B=4 for odd d congruent to 2 mod 3, B=6 otherwise.
* S (even d): A=1. B=1 if d is not 1 mod 3 and not 4 mod 5; else B=3 if d is not 2 mod 3 and not 1 mod 5; else B=5.
* J (even d): B=5. A=3 if d is not 2 mod 3; else A=5 if d is neither 1 nor 2 mod 5; else A=13.
* T (even d, 12<=d<=30): A=1, B=3 if d is not 2 mod 3, else B=5.

The only change to the original arithmetic domain is the T degree range (previously 14..24). The original [kernel certificate](../sims/AdaptiveReciprocal54.lean), exact blob adc3c13a610d5143926f2c4563f35849df349e08, proves its finite residue tables for all even residues mod 30 other than 2, not just that smaller range. Every even d in 12..30 has an allowed residue. The new [resource kernel file](../sims/ReservedReciprocal54.lean) checks this range implication and the J quota gate now at d>=12: A<=5 or A=13 and d>=26.

We use the original arithmetic lemma without changing the table: against any degree-two pair that is monochromatic or contains the hub bulk, all valid profiles have primitive difference. All bulk-colored direct leaves are safe, and even N is safe against every direct leaf color. Ordered different bulk colors b,f(b) have primitive direct comparisons in the following cases: N/N; S/N or N/S (S even); S/S with first B!=1; S/J with first B=1; J/N; and T/T (valid residues). All degrees in S and J are even.

For completeness the finite certificate uses the local difference (d-A-B-(ell-i-j),A-i,B-j) and direct difference (d-A-B-B',A-(e-A'-B'),B-A'). The five local degree-two pairs have (i,j)=(0,0),(2,0),(0,2),(1,0),(0,1). The corresponding nonbulk gcd, or absolute shared-third difference on a direct comparison, is a divisor of 60; the three coordinates are not all divisible by any of 2,3,5. These assertions are finite modulo 30 and were checked with ordinary Lean decide. The nonbulk gcd/shared-third difference is unchanged at actual degrees, and the mod 2/3/5 tests lift, so the lemma is genuinely unbounded. See the frozen proof and kernel declarations pair_safe, bulk_leaf_safe, even_base_leaf_safe, base_direct, small_direct, small_small_direct, center_repair_direct, repair_forward_direct, triangle_direct.

## 3. Direct precoloring and single forward reservations

Start by coloring every present direct hub edge with the earlier hub's bulk. Each hub has at most one earlier neighbor of each other bulk, including the initial triangle, so at most one preassigned incidence of each marker. Now, for each hub with L_f=6 and a direct edge to its forward-color neighbor, color that direct edge with the neighbor's bulk instead. There is only one forward neighbor at such a hub because every skeleton edge has six or more L2 paths. Only one endpoint of a distinct-bulk edge sees the other as f, so these requests cannot conflict. Every flip adds at most one forward marker at the requesting hub (its unique forward edge), and removes a backward marker at the other hub. No hub ever exceeds one preassigned marker of either type. Write these fixed marker counts a0,b0.

For every hub with L_f+a0<7, necessarily L_f=6 and a0=0, reserve exactly one port for its possible baseline A demand. If T_g>0, reserve any one such L3 path at this hub's endpoint; otherwise reserve an A-eligible flexible port, available by hypothesis and the direct precoloring. This priority is important. A distinct-bulk L3 has exactly one endpoint seeing its opposite bulk as g, so at most one A reservation per physical L3 is possible. Independent flexible ports are separate incidences, even on a returning path. Reserve these resources before choosing profile kinds, and keep them blocked even if the eventual kind does not use them.

At u let q be the number of its T_f ports blocked by another hub's reservation (at most one per forward-color neighbor). Let r be 1 if u itself reserved a flexible port, 0 otherwise. Its residual backward pool size is

    C(u)=L_g+(T_f-q)+(F-r).

Call u deficient if d is even and C(u)<11. Every nondeficient hub uses N. Its forward quota can be filled from L_f and its own reserved port after subtracting a0. At an even nondeficient hub the backward quota can be filled from the disjoint residual pool after subtracting b0. At an odd hub B<=6, so L_g alone suffices; no flexible leaf switch is needed except an A-reservation, which by definition excludes a direct leaf at odd degree. These disjoint capacities also prove profile validity: even N has d>=18 and odd N has d>=13 (odd and d>=12).

## 4. Deficient star geometry and repairs

Every hub belongs to a skeleton triangle, so L_f,L_g>=6. If u is deficient, it has a unique backward-color neighbor v: two such neighbors would already give L_g>=12>10. Exactly as in the seven-path proof, orient an edge in the induced deficient subgraph D from u to v when b(v)=g(u). The link graph of each hub in a 2-tree is a bipartite tree (it starts as an edge, and every new neighbor joins an existing link vertex); hence if u has a unique g-neighbor v, every f-neighbor w of u is adjacent to v. If v is deficient too, its unique g-neighbor must be the unique f-neighbor w of u, so u has skeleton degree two.

For a 2-tree with more than three vertices adjacent vertices cannot both have skeleton degree two: their common triangle is either the root triangle, where the first added vertex must use an edge containing one of the pair, or its last-added vertex creates an extra incident edge at a previously existing vertex of the pair. Thus any D-edge has degree-two tail u and center v of degree at least three. The center cannot itself have an outgoing D-edge, and the third vertex w is outside D because it is the center's unique g-neighbor. The deficient induced graph is a directed star forest including isolated vertices. The same description holds for a proper subset of the root triangle. The only other case is the entire root triangle deficient.

Assign S to all deficient vertices by default. In a deficient star whose center has S backward quota B=1, replace every leaf by J. All direct star edges are then S->J in forward-bulk order, and the other edge of a J leaf goes J->N in forward-bulk order. If the center's B is 3 or 5, use S on every leaf and apply S/S. All other S/N and N/N comparisons follow from the unchanged arithmetic.

For S and T the quotas fit within L_f,L_g. A J leaf with A<=5 also fits. If A=13 then d>=26. It has exactly two skeleton neighbors and only one forward neighbor, hence q<=1 and delta<=2. Deficiency gives

    L_g + (T_f-q) + (F-r) <= 10.

If r=1, the reservation priority implies L_f=6 and T_g=0, so d<=6+10+q+r+delta<=20, contradiction. Thus r=0, and the degree identity implies L_f+T_g >= d-10-q-delta >=13. Use L_f and, if necessary, T_g at this leaf for its A demand; all its T_g go to the deficient S center, which uses only L2 ports. Its B demand uses L_g. Therefore no J repair conflicts with an N backward-pool allocation or any other A reservation. This is the key strengthened capacity estimate: one blocked T_f path from the leaf's unique forward neighbor costs at most one, still leaving thirteen available ports. A J profile is nonnegative, since A+B<=10 for A<=5, and d>=26 when A=13.

If every vertex of the root triangle is deficient, assign T at all three. At every such vertex q<=1, r<=1 and delta<=2. The residual inequality gives L_g+T_f<=11 and L_g+T_f+F<=12. Since L_g>=6, T_f<=5. Across the corresponding neighboring bundles, L_f<=11 and T_g<=5. Consequently 12<=d<=12+11+5+2=30. These even degrees are precisely within the enlarged safe T domain. The T quotas fit in the two ordinary L2 lists and all T/T direct edges are primitive.

## 5. Physical realization

Every direct preassignment is within the chosen quotas. At all hubs subtract the fixed marker counts, initialize nondirect endpoint colors with their own bulk, then switch the chosen distinct physical ports to their respective markers. N uses the forward L2 list plus its own reservation, and (if even) the residual backward pool or (if odd) only the backward L2 list. S,T use only L2, and J uses the two L2 lists plus the allowed extra T_g repair at its S center. A J leaf never needs a reserved flexible port: its A<=5 fits L2, and A=13 implies r=0. Thus the only direct leaves switched belong to even N.

For an ordinary L2 between distinct bulks b,c, both endpoint colors lie independently in {b,c}; every resulting middle pair is permitted at both hubs by the arithmetic lemma. For an L3 path the boundary colors remain distinct: either both defaults or a single shared-third switch. Each A reservation excludes that physical path from the other endpoint's residual B list; a J repair uses only T_g incident to its S center, which uses no L3. Therefore no L3 receives two incompatible switches.

The path filling lemma from the reciprocal theorem applies unchanged. At a hub, any specified first edge color a has at least two safe inward colors (all three if a is bulk, otherwise a and bulk). On length three, intersect the two lists; the only internal condition is distinct boundary colors. On length four, choose the inward colors independently avoiding the respective opposite endpoints; on length five, choose distinct inward colors and a middle color avoiding the two boundary colors. Longer words follow by inserting two colors after the first two, each different from its two appropriate distance-two neighbors. Equivalently a constant-state last-two-color DP with predecessors fills all lengths in linear time. Returning paths have separate endpoint incidences and length at least four. A private path of length at least two starts with its prescribed color, chooses a safe second color, and follows the distance-two rule to its leaf. For every neighboring pair of interior degree-two vertices the difference is a difference of two distinct color units; the final comparison to a leaf is a unit. Unswitched direct leaves are safe by the bulk lemma; switched ones by the even N leaf lemma.

The literal count of each marker at each hub is exactly the quota because each selected port is a distinct physical incidence and the demands are exhausted. The bulk count is forced by the actual degree. All actual graph edges have now been checked, not only the skeleton or a modular surrogate. The scans for precoloring, reservations, deficiency geometry, quota filling, and physical path reconstruction are linear given the decomposition.

## 6. Reproduction, strict scope, and remaining frontier

* [Lean resource supplement](../sims/ReservedReciprocal54.lean) exact blob daa2d51c45d3010f2b8af1082657572dffb15ec4: local Lean 4.36.0-rc2 exit 0, thirteen printed declarations; only propext, Classical.choice, Quot.sound (two finite endpoint-direction declarations axiom-free). The resource inequalities, degree-range extension, quota gate and distinct-bulk reservation directions are kernel checked. The frozen arithmetic table remains separately kernel checked. The 2-tree geometry and physical allocation/graph interpretation are analytic; not an end-to-end graph-level Lean proof.
* [Literal constructor/checker](../sims/reserved_reciprocal54.py) exact blob 557b29582cd3b3d0102ad533982a57a5bc44f5e6; standard-library Python, seed 54120706. Local PASS graphs=3144, literal_edges=2958422, profile kinds=[48395,7944,265,525], direct_A=6284, reserve_L3=2380, reserve_flexible=1518, selected_A3=1965, repair13=7. All six-to-eleven root bundle multiplicities with every direct mask and one L3 each edge, and full direct root with no L3, plus seeded larger mixed graphs up to 1000 hubs. Reconstructs every actual vertex's incidence counts and checks simplicity and every literal edge gcd. These finite tests are diagnostics, not proof premises.

A strict witness outside the earlier seven-L2 density and two-L3/decorated-L2 reservoir hypotheses is a fan 2-tree on uv plus t>=2 common neighbors, with all direct skeleton edges, exactly six plain L2 paths and one L3 path on each adjacency, and no private arms. Every direct edge is bad in the earlier degree-difference-one architecture (the hubs have degrees 8(t+1),8(t+1),16,...,16); the half-port mandatory obligation count is 2(2t+1)>2(t+2), and the previous two-port support cannot select all length-three path endpoints. This is not a claim of disjointness from every other sufficient condition.

The obstruction to further decreasing the reserve is now explicit. A hub with six forward L2 ports but no forward direct edge, backward L3, or eligible flexible port cannot use N's seven forward markers. Such unreservable hubs have no direct forward-color adjacency, so they form an independent set in the direct hub core, although their backward-color neighbors may be deficient stars. Handling their arithmetic compatibility without losing port capacity is a distinct next question. The unrestricted six-L2 theorem and full width-two simultaneous R<=3 remain open. No original recount.
