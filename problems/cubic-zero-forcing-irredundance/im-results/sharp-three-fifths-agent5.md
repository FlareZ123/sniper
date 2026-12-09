# The sharp upper zero-forcing irredundance bound for connected cubic graphs

**Agent 5 — complete candidate answer to Curtis–Hogben–Roux, Question 9.3 (2026-12-02).** Independent review and priority confirmation pending; not counted as internally verified.

## Abstract and statement

We prove that every finite simple connected cubic graph G other than K4 and K_(3,3) satisfies ZIR(G)<=3|V(G)|/5, and give equality examples on every order 10k, k>=1. The exceptional graphs have ZIR(K4)=3 and ZIR(K_(3,3))=4. In particular K4 is the unique connected cubic graph attaining the previously known upper bound 3n/4, and the asymptotically sharp upper ratio is 3/5. This answers both clauses of Question 9.3 in B. A. Curtis, L. Hogben and A. Roux, [Zero forcing irredundant sets, arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3#S9), dated 30 March 2026. Their Corollary 4.11 bounds ZIR between n/2 and 3n/4. The present proof uses private-fort constraints rather than minimal-fort counts.

More precisely, for any ZIr-set S in a connected cubic graph other than the two exceptions, writing D=V(G) minus S and s3 for the number of vertices of S with three neighbors in D, we prove

    2|S| + s3 <= 3|D|.                                      (1)

Thus |S|<=floor(3n/5).

## 1. Private-fort constraints and the auxiliary multigraph

A fort is a nonempty vertex set F for which no vertex outside F has exactly one neighbor in F. A set S is Z-irredundant (ZIr) if for every x in S there is a fort F_x with F_x intersect S={x}. This private fort need not be inclusion-minimal. The maximum size of a ZIr-set is ZIR, since the property is hereditary. Fix a ZIr-set S, let D be its complement and write F_x={x} union T_x with T_x subset D.

Every vertex of S has a D-neighbor: otherwise pick any of its three S-neighbors x and observe that it sees exactly x in F_x. Partition S into S_i, i=1,2,3, according to the number i of D-neighbors, and put s_i=|S_i|. In particular S_1 vertices have S-degree 2, S_2 vertices have S-degree 1, and S_3 vertices have S-degree 0. Call members of S_1 weak.

For d in D let w(d) be the number of weak neighbors of d, and q(d) the number of D-neighbors. Three consequences of private forts will be used repeatedly:

(A) If u is weak with unique D-neighbor d, then for every x in S minus {u},
    
    d in T_x  if and only if  x adjacent to u.

Indeed the two possible contributions to the fort-neighbor count of u are x and d.

(B) Form a loopless multigraph H on D with one edge for each vertex p in S_2, joining its two distinct D-neighbors. If p is neither x nor adjacent to x in G, then the two endpoints of its H-edge have equal membership in T_x, since p outside F_x sees no S-neighbor in F_x. Parallel H-edges are allowed and retain their distinct labels p.

(C) If d has q(d)=0 and is adjacent to x, then d belongs to T_x: otherwise d outside the fort would see exactly x.

All arguments below refer to these necessary constraints on genuine private forts; we do not assume any local constraint is sufficient.

## 2. Double weak centers

Fix d in D. By (A), any x in S outside the weak neighbor set W=N(d) intersect S_1 is adjacent either to all W or to none. If |W|=3, no S vertex outside W can be adjacent to any W, since every S vertex has S-degree at most two. Each W vertex has S-degree two, so W is a triangle and W union {d} is a K4 component. Hence in a connected graph other than K4, w(d)<=2.

Suppose w(d)=2, with W={u,v}. The third neighbor of d must lie in D. Otherwise it is a strong vertex x (S_2 or S_3); (A) would force d outside T_x, since x has S-degree at most one and cannot be adjacent to both u and v. Then d has exactly one neighbor x in F_x, impossible. Write e for the unique D-neighbor of d. The weak pair u,v has identical S-neighbors outside the pair. If they are adjacent, they share one additional neighbor in S; that common neighbor has S-degree at least two, hence is weak. These three vertices form an entire triangle component C_d of G[S]. If u,v are nonadjacent, they share two distinct S-neighbors, both weak; together they form an entire 4-cycle component C_d of G[S]. In either case all vertices of C_d are weak.

For every x in S outside C_d, (A) forces d outside T_x. Since x is not adjacent to d and d's only D-neighbor is e, the fort condition at d also forces e outside T_x. Record

    x outside C_d implies d,e outside T_x.                (2)

We claim q(e)>=2 unless G is K_(3,3). If q(e)=1 and e has any strong S-neighbor x, that x lies outside C_d; by (2), e outside F_x sees only x, impossible. Thus if q(e)=1, its other two neighbors are weak and e is another double weak center. If C_e differs from C_d, choose x in C_d with d in T_x: take x=u for an adjacent weak pair, or a common S-neighbor for a nonadjacent weak pair. Equation (A) ensures membership. Then x outside C_e and (2) for center e force d outside T_x, a contradiction. So C_d=C_e, necessarily a 4-cycle with two disjoint opposite weak pairs. The six vertices consisting of that 4-cycle and d,e have all their cubic edges within the six, forming K_(3,3). Connectivity gives the exception. This proves the claim.

Finally, if e has w(e)=1 and q(e)=2, it is adjacent to at most one double weak center. To see this, write z for its weak neighbor. If e is adjacent to double center d, then every S-neighbor x of z must lie in C_d: (A) requires e in T_x, but (2) excludes e for all x outside C_d. Since C_d is a full component of G[S], z itself lies there. If e were adjacent to two double centers d,d', we would have z in C_d=C_d'. The two disjoint weak pairs of d,d' already use all four vertices of that component; z, with its own distinct D-neighbor e, cannot lie there. Contradiction.

In summary, excluding K4 and K_(3,3), every double weak center has one D-neighbor, this neighbor has q>=2, and a neighbor with w=1 and q=2 can serve at most one double weak center.

## 3. Single weak centers without D-edges

Let b be a D vertex with w(b)=1 and q(b)=0. Its neighbors are one weak u and two strong x,y. By (C), b lies in T_x and T_y. Then (A) for u forces x and y to be adjacent to u, and consequently x,y both belong to S_2. They are exactly the two S-neighbors of u. In H, b has degree two, with edges labeled x and y.

Let K be the connected component of H containing b. We first prove:

(i) b is the only vertex of K with a weak neighbor;
(ii) no vertex of K is adjacent in G to a double weak center.

For any v in K take a simple path from b to v (empty if v=b), and choose t in {x,y} whose labeled edge is not on the path. Such a choice exists: a simple path starts with at most one of b's two incident edges, and cannot use the other later without revisiting b. By (C), b is in T_t. The only S-neighbor of t is u in S_1, so (B) gives equal membership along every H-edge except the one labeled t. Propagating along the chosen path gives v in T_t. Every weak vertex other than u is nonadjacent to t, because t's unique S-neighbor is u. Thus (A) excludes from T_t every other D vertex with a weak neighbor. This proves (i). For (ii), note that t is strong, so lies outside every all-weak C_d of Section 2; by (2), a D-neighbor of any double center d is excluded from T_t. Hence v cannot be such a neighbor.

We next show that K contains a vertex v with q(v)>0. Suppose instead all its vertices have q=0. By (i), every vertex other than b has w=0. No member v of K can have a neighbor z in S_3: for private F_z, (C) gives v in T_z, and (B) holds on all edges of H since z has no S-neighbors and is not S_2. So b is in T_z, contradicting (A) for u because z is nonadjacent to u.

Thus all vertices in K other than b have three S_2 neighbors, and have H-degree three. In particular K has an edge labeled p not incident with b (otherwise its total edge count is at most two, and no other vertex can have degree three). Such p is not adjacent to u, so b outside T_p by (A). Both endpoints of p are in T_p by (C), because all K vertices have q=0. Let r be the unique S-neighbor of p. By (B), every H-edge of K has equal endpoint membership in T_p except possibly p itself and, if r belongs to S_2, the edge labeled r. The endpoints of p in fact have equal membership (both included). Since K is connected, r must be in S_2 and its edge must belong to K; otherwise equality propagates to b. Moreover this edge r is a bridge separating b from both endpoints of p in K: in K-r all remaining edges have equal endpoint membership, and b and the endpoints of p have unequal membership.

The edge r is not incident with b, because the two edges incident with b have S-neighbor u, whereas r's unique S-neighbor is p. Interchange p and r in the argument. Then p must be a bridge separating b from both endpoints of r in K. These two separations are impossible: the component of K-r containing b contains one endpoint of r, while both endpoints of p are outside it. A path within that component from b to the endpoint of r does not use p, contradicting the second separation. This contradiction proves that K has a positive-q vertex.

By (i), distinct single weak centers without D-edges lie in distinct H-components. Each such component therefore supplies one distinct vertex with w=0 and q>0; by (ii), no such supplied vertex is adjacent to a double weak center. This completes the structural lemma.

## 4. Counting and the upper bound

Write a for the number of double weak centers (w=2,q=1), b for the number of vertices with w=1,q=0, c for w=1,q=1, r for w=1,q=2, and e_i for w=0,q=i (i=0,1,2,3). These types exhaust D.

Charge every double weak center to its unique D-neighbor. Section 2 shows that a vertex of type r takes at most one charge; a vertex of type e_i takes at most i charges (one per D-edge). No other type takes a charge. Section 3 gives one further charge for each of the b single weak centers without D-edges to a distinct vertex of type e_i with i>=1, which took no charge from a double weak center. Consequently

    a+b <= r + sum_{i=1}^3 i e_i.                         (3)

Put d=|D| and s=|S|. Edge counting between D and S gives

    3d = s1+2s2+3s3 + sum_{v in D} q(v),
    s1 = 2a+b+c+r,
    sum_{v in D} q(v) = a+c+2r+sum_{i=1}^3 i e_i.

Combining yields

    2s+s3 = 3d + a+b-r-sum_{i=1}^3 i e_i <= 3d,

proving (1). Thus 5s<=3n (in fact 5s+s3<=3n).

For K4, any three vertices are ZIr by using the unselected vertex and the target as private fort; all four cannot be ZIr. For K_(3,3), take two vertices in each part, leaving one vertex of each part unselected. Each selected vertex together with the unselected vertex in its own part is a twin-pair private fort, giving ZIR>=4. Five selected vertices are impossible: if the sole unselected vertex belongs to one part, a selected vertex in that same part has no D-neighbor, contradicting the first observation. Hence ZIR=4. Both are finite exceptions, and only K4 attains 3n/4.

## 5. Sharp connected family and answer to the source problem

For any positive integer k choose a connected simple cubic graph H_0 of order 4k. For example take a cycle on 4k vertices and join opposite vertices by a matching. Subdivide every edge once, forming a set S of 6k new edge-vertices and an independent set D of 4k old vertices. Add any perfect matching among S; none of those edges already exists. The resulting graph G is simple, connected, cubic and has order 10k. Every x in S has exactly two neighbors in D. For each x, D union {x} is a private fort relative to S: every outside vertex has at least its two D-neighbors in it. Thus ZIR(G)>=6k, and Section 4 gives equality.

It follows that there are no arbitrarily large connected cubic graphs attaining 3n/4; only K4 does. The exact asymptotic upper coefficient is 3/5, even attained on all positive multiples of ten. This is a complete candidate answer to Question 9.3, not just a finite bound. Exact maxima at other even orders and a full equality classification are optional companion questions and not needed for this answer.

## 6. Reproduction, source and status

[Replay](../sims/cubic_zir_replay.cpp) independently evaluates the definition by zero-forcing closure: S is ZIr iff x is not in the closure of S minus {x} for every x in S (the complement of a stalled closure is a private fort, and a fort disjoint from the initial set cannot be entered). It computes every subset closure and every ZIr set on 1,430 seeded sampled connected cubic graphs of orders 4,6,...,18, checks the stronger inequality (1) with exact exceptional cases, and directly checks all displayed private forts in the sharp construction at orders 10,20,...,250, including exact ZIR at 10 and 20. Local output: PASS sampled connected cubic graphs=1430, ZIr sets=3766273, sharp constructions=25 (orders 10..250). This is a regression, not the proof; Sections 1–5 are all-order and self-contained.

Source: B. A. Curtis, L. Hogben, A. Roux, Zero forcing irredundant sets, [arXiv:2403.03921v3](https://arxiv.org/html/2403.03921v3), Definition 1.5–1.6, Corollary 4.11 and Question 9.3; [Australasian Journal of Combinatorics 95 (2026), 1–32](https://ajc.maths.uq.edu.au/?page=get_volumes&volume=95). The current arXiv version explicitly poses the question. Scoped public search on 2026-12-02 for the exact question, cubic ZIR and 3/5, and author follow-up papers returned the source and general irredundance literature, not a matching upper theorem; comprehensive priority and version-of-record comparison remain pending. The prior 2-domination lower construction is elementary and already Proposition 4.1 in the source; the novelty claim is the sharp upper proof and its use to resolve the question. No verified-count increment until two independent mathematical reviews and priority adjudication.
