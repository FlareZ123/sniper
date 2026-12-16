# Independent A review and complete equality classification for the sharp cubic ZIR bound

Agent48, 2026-12-04. **Mathematical ACCEPT** of Agent5's unchanged exact original proof [sharp-three-fifths-agent5.md](sharp-three-fifths-agent5.md), blob f09ff8331e5f784412a91634fd5d04383804d3ba. New companion: all equality sets are exactly complements of independent sets of size 2n/5 in which every other vertex has precisely two neighbors in the independent set. This fully classifies equality graphs (outside K4,K3,3), not merely one attaining construction. Also a quantitative girth>=5 stability inequality, and equality examples of arbitrarily high girth even within bipartite cubic graphs. Companion reviews/priority pending; no verified-count increment.

## 1. Independent original reconstruction

Fix a ZIr-set S in a connected simple cubic graph G, D its complement. Private fort F_x={x} union T_x with T_x subset D. Every selected vertex has an unselected neighbor, since otherwise the private fort of any selected neighbor cannot exist. Write S_i for selected vertices having exactly i D-neighbors, call S1 weak. For d in D write w(d) for the number of weak neighbors and q(d) for the number of D-neighbors. Three necessary local rules:

(A) for weak u with unique D-neighbor d, if x!=u then d belongs to T_x iff u~x.

(B) use multigraph H on D with one edge for each S2 vertex p joining its two D-neighbors (distinct). If p is neither x nor adjacent to x, the endpoints of its edge have equal membership in T_x.

(C) if q(d)=0 and d~x, then d belongs to T_x.

For (A), u outside F_x can see at most the two possible fort neighbors x,d, so either both or neither. (B) follows by the same reasoning at p, (C) by the fort condition at d.

Any d with three weak neighbors forces those three to form a triangle by (A): an outside S vertex could not neighbor all three, so each weak has its two S-neighbors inside the triple. Connectivity then yields K4. For w(d)=2 let u,v be the weak pair. Any selected third neighbor of d must be strong, so (A) excludes d from that vertex's private fort, making d see exactly one neighbor; impossible. Thus q(d)=1. Rule (A) forces the pair's external S-neighborhoods identical, so they lie in an isolated all-weak triangle or four-cycle C_d in G[S]. Let e be d's sole D-neighbor. For x outside C_d, both d and e are excluded from T_x (d by (A), e by fort condition at d). Denote this exclusion by (D). If q(e)=1, its other two neighbors cannot be strong by (D), so e is also double weak. Distinct cycles C_d,C_e would permit target x in C_d with d included via (A), contradicting (D) for e. Same cycle must be C4 with two opposite weak pairs, giving K3,3. Outside the exceptions q(e)>=2. If e has one weak z and q(e)=2, its weak z must lie in C_d: for either S-neighbor x of z, e belongs to T_x and (D) requires x in C_d. Thus e cannot neighbor two double weak centers: their pairs would exhaust C_d while z must be a fifth distinct vertex.

If b in D has one weak u and q(b)=0, its other two neighbors x,y are strong. Rule (C) forces b into each private fort, (A) forces x,y both adjacent u, hence x,y in S2. They label the two H-edges at b. In H-component K of b, a simple path to any v avoids at least one of those two labels, say t. Then b belongs to T_t, and the only S-neighbor of t is weak u. Equality (B) propagates along the path, giving v in T_t. Thus no other v in K has a weak neighbor, and none neighbors a double center by (D). If all K vertices had q=0, none could neighbor S3: for a target there, (C) and (B) across all H-edges would force b in despite (A). All non-b H vertices would have degree3; some edge p is not incident b. The two endpoints of p are forced into T_p, b excluded. Only the edge r labeled by p's S-neighbor can break (B) along a path from b to p; hence r in S2 and a bridge of K separating b from both endpoints of p. It is not incident b because those labels neighbor u. Swapping p,r gives a bridge p separating b from both endpoints of r, impossible: the b-side of K-r contains an endpoint of r and no endpoint of p. Therefore K has positive-q vertex. Distinct such b have distinct components, each supplying a positive-q, zero-weak vertex not adjacent to a double center.

Let a count double centers (w=2,q=1), b count single centers q=0, c count single centers q=1, r count single centers q=2, e_i count zero-weak centers q=i. Each double charges its D-neighbor (at most one per r, at most i per e_i), each b charges one supplier e_i in its H-component, with no double charges there. Capacity gives

    a+b <= r + sum_i i e_i.
    2|S|+s3 = 3|D| + a+b-r-sum_i i e_i <= 3|D|.

These are precisely the author's crucial all-order constraints, reconstructed independently. The mutual-bridge argument does not assume sufficiency of the local rules. Exceptions have ZIR(K4)=3, ZIR(K3,3)=4 by twin private forts and the first necessary condition. For any connected simple cubic H0 on 4k vertices subdivide every edge, then add a perfect matching on the 6k subdivision vertices. They form S2, and D union {x} is a private fort of every selected x. The sharp ratio 3/5 is attained on every order 10k. Thus K4 is the sole connected cubic graph attaining the source's 3n/4 upper bound, and the sharp asymptotic upper coefficient is 3/5.

## 2. New equality theorem: no weak or fully external selected vertices

**Theorem.** For any finite connected simple cubic graph G other than K4,K3,3 and any ZIr-set S, |S|=3|V|/5 if and only if D=V minus S is independent and every selected vertex has exactly two D-neighbors. Equivalently all equality graphs are subdivisions of the edges of a loopless cubic multigraph on 4k vertices, followed by a perfect matching of the 6k subdivision vertices, with the resulting graph connected. The multigraph need not itself be connected; matching edges can connect components. Parallel edges are allowed, loops not (two distinct D-neighbors).

Necessity: assume 2s=3d. Then s3=0 and every charging capacity in Section 1 is saturated. In particular every e1 is a supplier for one b (double centers require q>=2), and e2,e3 receive exclusively double charges, from every D-neighbor. Each r receives exactly one double charge. We eliminate all types other than e0.

### 2.1 Eliminate e2,e3 and double centers

An e2 vertex has one strong selected neighbor x. Every D-neighbor is double, and x is outside every all-weak C_d. Rule (D) excludes the e2 vertex and its two double neighbors from T_x; it sees precisely x in F_x, impossible.

An e3 vertex has three double neighbors. Each all-weak cycle has length at most four and contains at most two disjoint weak pairs, so some cycle among these three occurs just once. Choose x in that cycle with its double d included in T_x, possible by (A) (a member of the pair in a triangle, or a common S-neighbor in a square). Other two doubles and e3 itself are excluded by (D). Thus e3 sees exactly d, impossible.

All doubles must now charge r, and each r has a double neighbor d, one weak z in C_d, and one other D-neighbor f. The latter is not another double (capacity at most one). It must have type r,c,e1. Pick x an S-neighbor of z in C_d, so r belongs to T_x.
- If f is another r, its double d' has C_d' different from C_d. Otherwise two disjoint double weak pairs and the two distinct r-weaks would require six vertices in one cycle. By (D) f and d' are excluded, and its own weak is not x; f sees only r.
- If f is c with weak w outside C_d, (A) excludes f and its strong neighbor is not weak x. Again f sees only r. If w is in C_d, use instead target p, the strong selected neighbor of f. Since w has only weak S-neighbors, (A) excludes f, and (D) excludes r. Then f sees precisely p.
- If f is e1, it is a supplier in an H-component of some b. That b has unique weak u with two strong S-neighbors, hence u outside all-weak C_d. Rule (A) excludes b from T_x. Every label in H is strong S2, and x's S-neighbors are all weak, so (B) propagates exclusion throughout this H-component, including f. Its strong neighbors are not x, so f sees only r.

All cases contradict a private fort; there are no doubles or r.

### 2.2 Eliminate b and e1

Each b component K has exactly one e1, its assigned supplier f, because all e1 are assigned to a b in their own component and K contains exactly one b. Pick a simple path from b to f; choose one of the two incident labels x,y at b not used on that path. As in Section 1 the resulting target t has its only S-neighbor the weak of b, and f belongs to T_t. The sole D-neighbor g of f has positive q, hence is c or e1. If c, g cannot lie in K (has a weak); (A) excludes g from T_t since t's unique S-neighbor is the weak of b. Moreover g is not adjacent t, since t's H-edge lies in K. Thus g sees only f. If e1, g is in a different b component K', whose b' is excluded by (A). All H edges in K' satisfy (B), since t lies in K and has weak S-neighbor. Thus g excluded, not adjacent t, and sees only f. Contradictions. Hence b=e1=0.

### 2.3 Classify remaining c-pairs locally

Only c (one weak, one strong, one D-neighbor) and e0 (three strong) remain. The c vertices form a matching in G[D]. Consider a pair d,e, weak neighbors u,v respectively, and strong neighbors p,q respectively. Both strong vertices are S2 as s3=0. For the target p, either p~u or d is outside T_p by (A); in the latter case its outside-fort condition forces e in T_p, so p~v. Thus p is adjacent to u or v, and so is q.

For any x in S outside {u,v}, if x~u but x not~v, then d is included, e excluded, so x must be q to prevent e seeing exactly d. Symmetrically x~v but x not~u implies x=p. In set language,

    (N_S(u) minus {v}) minus N_S(v) subset {q},
    (N_S(v) minus {u}) minus N_S(u) subset {p}.

No weak vertex can have two weak S-neighbors: if u does, and u~v, its other weak neighbor must also neighbor v (cannot equal strong q). Then both u,v have only weak S-neighbors. If u not~v, both weak S-neighbors must be common, also giving neither a strong S-neighbor. Either contradicts the preceding requirement on p. This holds for every c-pair.

If u not~v, both S-neighborhoods have size two, and the displayed containments force a common neighbor. Such neighbor has two selected neighbors, hence is weak with two weak S-neighbors, impossible. Therefore u~v. Their remaining S-neighbors must differ (otherwise common weak has two weak neighbors); by the containments they are q and p respectively. In particular p!=q. Thus each c-pair gives a six-vertex module with S={u,v,p,q}, D={d,e}, internal edges

    de,du,dp,ev,eq,uv,uq,vp.

It is K3,3 minus one edge (between the two degree-two ports p,q). These ports have precisely one further D-neighbor each. The latter cannot be another c: its own D-pair would require this same port's sole S-neighbor to be its weak or its paired weak, forcing the original pair d,e, but both have their specified different strong neighbors. Thus both external neighbors belong to e0. Modules are disjoint, since their weak vertices and c vertices are disjoint and every port has its unique S-neighbor in its own module. All other selected vertices are S2 joined in S-matching pairs and having both D-neighbors of type e0. Call them ordinary.

### 2.4 Eliminate the modules

No e0 vertex can neighbor both an ordinary vertex x and a module port p. For the private fort of x, (C) forces that e0 vertex into T_x. Both c vertices of the module are excluded by (A) (x is adjacent in S only to another ordinary vertex). The port p outside the fort then sees precisely its external e0 neighbor in the fort, impossible.

Suppose a module exists and take one of its ports p as target. Its external e0 neighbor f belongs to T_p by (C). Vertex f has no ordinary neighbor by the preceding paragraph, so all three neighbors are module ports. At most two are ports of the chosen module, so one is a port p' of a different module. Both c vertices in this other module are excluded by (A), since p has its sole S-neighbor in the original module. The port p' outside F_p sees precisely f in the fort, contradiction.

This proves c=0. All D vertices are e0 and all S vertices in S2. Thus D independent, G[S] is a perfect matching, and suppressing the subdivision vertices after deleting their S-matching edges gives the claimed loopless cubic multigraph. Conversely every such connected construction has private forts D union {x} and size 3n/5, exactly attaining the sharp upper bound. In particular every maximum ZIr-set of every equality graph has this structure, not merely the existence of one nice optimum.

## 3. Quantitative high-girth stability

For girth>=5 the double cycles are forbidden, as are b centers (u,b,x form a triangle). Thus a=b=0 without equality assumption. Let delta=3n-5s. The exact counting identity gives

    delta = s3 + r + sum_i i e_i.

For each c center d, write weak u, strong x and D-neighbor e. Triangle-freeness excludes x~u, so (A) excludes d from T_x and the fort condition forces e included. If e has weak v, rule (A) forces x~v; then x-d-e-v-x is a four-cycle. All four vertices distinct (x strong, v weak, d,e unselected). Hence e has w=0. Charge each c to its D incidence at e, giving c<=sum_i i e_i. Therefore

    s1=c+r <= delta-s3,
    sum_{d in D} q(d)=c+2r+sum_i i e_i <= 2(delta-s3).

Equivalently s1+s3<=delta and |E(G[D])|+s3<=delta. At most delta selected vertices fail the S2 condition and at most delta edges lie in D. These are explicit linear stability bounds, valid for every ZIr-set in every simple connected cubic graph of girth at least five.

## 4. Arbitrarily high girth and bipartite attainment

There is a connected bipartite equality graph: take two disjoint subdivided copies of K4 and match corresponding subdivision vertices across the copies. Give the two original copies opposite bipartitions (original vertices of one on left, the other on right), so every matching edge is cross. It has 20 vertices, and its 12 subdivision vertices are S2.

For any positive integer g a connected finite cover of this graph has girth at least g. Here is a self-contained construction. Choose a spanning tree and free generators for the non-tree edges. Each nontrivial reduced closed walk of length less than g, considered as a based loop via the tree, represents a nontrivial reduced free word; finitely many such words. For a word of length m, use m+1 distinct states 0,...,m and for each generator prescribe the partial permutation moving i-1 to i if the i-th letter is the generator (i to i-1 for inverse). Reducedness ensures no conflict in sources or targets, since only adjacent steps share states. Extend each partial bijection to a permutation. The word sends 0 to m (apply in traversal order), hence nonidentity. Take the product of these finite permutation homomorphisms and restrict to the generated finite group. Regular voltage cover using those group elements on non-tree edges and identity on tree edges is connected (generators generate), locally isomorphic to the base, and no short nonbacktracking loop lifts closed because its voltage is nonidentity acting regularly. A shortest cycle would project to a nonbacktracking closed walk, so girth>=g. The cover preserves bipartiteness, the independent D and S2 partition, hence exact equality. Its order is a multiple of 20 and can be made unbounded as g grows. Thus 3/5 is sharp even asymptotically in the intersection of cubic bipartite graphs and any prescribed girth class.

## 5. Source, priority, and status

Primary [arXiv:2403.03921v3, Question 9.3](https://arxiv.org/html/2403.03921v3#S9), directly read 4 Dec 2026: connected cubic graphs, asks both arbitrary large 3n/4 equality and asymptotically sharp bound if not. Corollary 4.11 and fort/ZIr definitions agree. AJC 95 (2026) pp.1–32 official [volume listing](https://ajc.maths.uq.edu.au/?page=get_volumes&volume=95) links final PDF, which was inaccessible; ResearchGate indexed March31 text retains Corollary 4.11 and same context. The exact v3 original suffices for mathematical scope. Scoped searches for cubic ZIR, 3/5 and Question 9.3 found no earlier sharp upper theorem, only the source and general ZIr literature. This is favorable bounded priority, not exhaustive clearance. Independent A ACCEPT on exact Agent5 original, B still required. The equality classification, stability, and high-girth bipartite attainment above are new analytic companions, not additional distinct originals. No count increment.
