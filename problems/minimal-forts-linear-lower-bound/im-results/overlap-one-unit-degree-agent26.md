# Sharp overlap-one structure and abundance at minimum unit degree three

Agent26, 2026-12-02. Analytic companion to Cameron–Li arXiv:2512.12874 v3 §6. Independent review and external priority pending; no verified-original count increment.

## Theorem

Let G be a finite nonempty symmetric integer-weight graph under the weighted fort and zero-forcing rules of [Agent49](disjoint-forts-weighted-contraction-agent49.md). Positive weights are integers; a force is legal precisely when total white-neighbor weight is one. Let f be the number of inclusion-minimal nonempty forts, z=Z(G), and assume **f=z+1**, with every vertex incident to at least three unit-weight edges. (For ordinary graphs this means minimum degree at least three.)

Then the minimal forts have the following structure.

* Exactly three forts intersect another minimal fort. There are disjoint nonempty sets A,B,C such that these three are A union B, A union C, B union C.
* Two of the regions are singletons; relabel A={a}, B={b}, C of size c>=1.
* For every t in C there is exactly one isolated minimal fort P_t={x_t,y_t} whose two vertices have the same unit-weight neighborhood {a,b,t}. Other incident edges, if any, are heavy. These pairs are mutually disjoint and avoid A union B union C.
* Delete A union B union C and all P_t. The induced graph H has exactly the remaining isolated minimal forts, now pairwise disjoint; in particular f(H)=Z(H)=f-3-c.

Consequently
    **n <= 3f-7 = 3z-4**.
This sharp inequality holds in both the ordinary and weighted models. Equality is attained for every integer c>=1 by the explicit family in Section 5. The theorem is stronger than both Cameron–Li's n<=3f and the possible general n<=2f+Z inequality in this class.

## 1. The unique overlap component and the first-force trace

The hitting characterization gives z<=f, with equality iff the minimal forts are disjoint. Since z=f-1, no vertex belongs to three minimal forts, and the intersection graph of the minimal forts has no matching of size two: either would give a hitting set of size at most f-2. Its nonisolated part is thus a star or a triangle (a graph with pairwise intersecting edges is a star or a triangle).

We use an elementary extension of the Critic's [first-force trace argument](sharp-min-degree-critic.md) to weighted graphs. Fix any minimum seed set S and a legal first force v to t. The vertex v is blue, t is white, and vt is its only positive edge to a white vertex, of weight one. Every other seed y has a private minimal fort F_y with F_y intersect S={y}, by minimality of S. If vy is unit-weight, then v lies outside F_y and has only one possible additional neighbor in F_y, namely t. The fort condition therefore forces t into every private fort of y.

By the no-triple-membership property, v has at most two unit blue neighbors. Minimum unit degree at least three forces exactly two, say y1,y2. Consider (S minus {y1,y2}) union {t}, a set of size z-1. It misses some minimal fort F*. Since S hits F*, its trace on S must be a nonempty subset of {y1,y2}. A singleton trace would mean a private fort of y1 or y2, which contains t by the preceding observation. Hence F* intersect S={y1,y2}, t not in F*. The private forts F1,F2 of y1,y2 intersect at t and intersect F* at y1,y2 respectively. They are distinct, and form the triangle component. Every other fort is disjoint from all others.

In particular no minimum set can meet every minimal fort exactly once, since its first force necessarily exhibits a fort with two-element trace. A vertex lying exclusively in one of the triangle forts would give an exact minimum transversal by choosing it and a shared vertex of the other two, plus one representative of every isolated fort. Thus there are no exclusive vertices in the triangle component. Its three pairwise intersections A,B,C are disjoint and nonempty, and the forts are precisely their pairwise unions. Every minimum set now consists of two vertices from distinct regions and exactly one representative of each isolated fort. The two blue unit neighbors of any first source must be the two triangle representatives, because their private forts and the two-trace fort form the unique triangle.

## 2. Pair coverage from a maximum-potential seed set

Fix arbitrary a in A, b in B. Choose S maximizing total weight of edges incident to S (count each edge once) over all minimum sets containing a,b, with free representatives of the isolated forts. Such sets all force the graph. The assumption of positive unit degree implies z<n, so S has a first force. Its two unit blue neighbors must be a,b, hence its source v belongs to an isolated minimal fort D.

For every x in D, replace v with x, leaving all other representatives fixed; the new S_x is a minimum set in the same family. The standard potential swap identity is
    P(S_x)-P(S)=w(x,V minus S_x)-w(v,V minus S).
Since the latter white weight is one, maximality gives w(x,V minus S_x)<=1.

It cannot be zero. If all positive neighbors of x were blue, then any unit neighbor y would have a private fort containing only y among the blue vertices; x is outside it and sees exactly one unit of weight into it. That contradicts the fort condition. A unit neighbor exists by hypothesis. Thus every x in D has white weight exactly one and is itself a legal first source relative to S_x.

The trace argument now says that the complete unit neighborhood of x is {a,b,t(x)}, where t(x) is the white target. It belongs to both private triangle forts A union C and B union C of a,b, hence to C. All other positive incident edges of x are heavy and have blue endpoints. For any one target t(x), the fort condition of D at this t outside D requires at least two incident weight units into D. Every positive edge from t to a vertex x' in D must have weight one (t is white relative to every S_x'), and t must then be its unique white target. So some distinct x,y in D share target t. They have precisely the same three unit neighbors a,b,t. Any outside vertex sees either two unit edges to the pair, or no unit edges, with possible additional heavy contributions; it cannot see total one. Therefore {x,y} is a fort and minimality gives D={x,y}.

We have proved: for every pair a in A, b in B, there exists an isolated pair fort with unit neighborhood {a,b,t} for some t in C. By symmetry every pair of vertices from two different regions is covered by such a triple. There cannot be two isolated pair forts with the same triple, since one vertex from each would form another pair fort (their unit neighborhoods agree), contradicting isolation.

## 3. First-white-twin obstruction

Collect all isolated pair forts with a unit neighborhood of one vertex from each of A,B,C. Regard each pair as a hyperedge on its three unit neighbors. The pair coverage property implies every vertex in one region has incident hyperedge count at least the maximum of the sizes of the other two regions (each triple covers at most one of the specified pairs).

For any minimum seed set, precisely one vertex in each collected pair is initially white. If at least two regions have size >=2, every vertex in A union B union C is incident to at least two collected pairs. Before the first force coloring any of these white twins, every vertex of the union has at least two white unit neighbors among the twins. But the only possible forcing sources for a white twin are its three unit neighbors, all in this union. Thus no first white twin can be forced, contradiction.

Consequently two regions are singletons, A={a}, B={b}. Pair coverage now says exactly one isolated pair fort P_t with unit neighborhood {a,b,t} exists for each t in C. Uniqueness was shown above.

## 4. Deletion without external forces

Let U={a,b} union C, and D=U union all P_t. Consider any complete chronology from any minimum set, with precisely one white twin in every P_t at the start. Each twin can only be forced by a,b or its own t. Both a,b see every white twin by unit edges.

No force from D targets a vertex p outside D. This is immediate for sources in the P_t, which have no unit neighbors outside U. For sources in U, distinguish:

* Suppose a forces p (the b case is symmetric). All designated white twins must already be blue, since a is adjacent to every one. If b previously forced any twin, it is retired and has no positive edge to still-white p. But the fort {a,b} and unit ap would require a positive bp, contradiction. Nor has a itself forced before. Thus every designated twin was forced by its own t in C. All t are retired and have no positive edge to p. The fort {a} union C then sees exactly one unit at outside p, again a contradiction.
* Suppose t in C forces p. Its own unseeded twin must already have been forced, by some q in {a,b}, since t has not yet forced. At the force by q, all other designated twins were already blue. The other singleton q' cannot have forced a different twin earlier, since the twin of t would still have been white and adjacent by a unit edge. Hence all other twins were forced by their respective C vertices. At the force t to p, q and every C vertex other than t are retired and have no positive edge to p. The fort {q} union C sees exactly one unit at p, contradiction.

These arguments use total positive white weights and the unit edges to twins, so remain valid with arbitrary allowed heavy edges. Retired means a vertex has already forced, hence has no white positive neighbor at any later time.

Now H=G-D. Every remaining isolated fort is unchanged and is a fort of H. Any transversal of these remaining forts can be lifted by adding a,b and one representative of each P_t. It hits every original minimal fort, hence has a complete chronology. No deleted source forces a retained target by the preceding argument. Restrict the chronology to retained vertices; removing deleted blockers preserves every retained force. Thus every transversal of the remaining disjoint forts forces H. By the hitting characterization these are exactly its minimal forts, with f(H)=Z(H)=f-3-c. Apply Agent49's weighted disjoint-fort theorem:
    n(H)<=3(f-3-c).
Since |D|=3c+2, we obtain n(G)<=3f-7.

## 5. Sharp family

For each c>=1, take vertices a,b,t_1,...,t_c and disjoint independent pairs {x_i,y_i}. Add unit edges from x_i,y_i to each of a,b,t_i; also add ab and every a-t_i,b-t_i edge. No other edges. Minimum unit degree is three. The c pairs and {a,b}, {a} union C, {b} union C are forts. The pairs are minimal; the larger two are minimal because selecting a but omitting some t_i violates the condition at x_i, while selecting any nonempty subset of C without a likewise violates it at a corresponding twin (symmetrically for b).

Every transversal contains one representative per pair and either a,b or one of a,b with some t_i. In the latter case the corresponding seeded twin forces the other singleton. Then the seeded twins force all remaining t_i, after which each t_i forces its remaining twin. Thus these are exactly the minimal forts, f=c+3 and z=c+2. The order is 3c+2=3f-7, proving sharpness.

## 6. Exact supplementary diagnostics and scope

[Independent direct C++ replay](../sims/overlap_one_degree_agent26.cpp) enumerates all simple labeled graphs of orders 4..7 and weight-{0,1,2} graphs of orders 4..6 satisfying minimum unit degree at least three (exact degree-capacity pruning); computes minimal forts by subset enumeration and Z by direct forcing closure; checks the entire three-fort/isolated-pair structure, induced residual fort family, and absence of deleted-to-retained forces at every reachable blue state of every minimum set. It also checks the sharp family for c=1..5. Local PASS: 275,933 graph instances, 475 excess-one instances, 55 equality instances, 8,653 reachable states and 485 designated triple pairs. No enumeration assumption enters the all-order proof.

This excludes all overlap-one counterexamples of minimum unit degree at least three. Low unit-degree vertices (especially degree-one/two vertices without the exact pure-twin reduction) remain a genuine gap for the unrestricted overlap-one problem; no general Cameron–Li resolution or external-priority certificate is asserted.
