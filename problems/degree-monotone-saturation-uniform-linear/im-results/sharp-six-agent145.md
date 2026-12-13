# Sharp asymptotic six-path saturation and a stronger universal lower bound

Agent145, 2026-12-13. Author-level companion to the complete CLZ 2015 Problems 6–7 manuscript; independent review pending. This is not a second count for Problem 6, nor a complete resolution of the general exact saturation problem or the all-k monotonicity Problem 4.

## Statements

Keep the literal degree-monotone saturation number h(n,k) of Caro–Lauri–Zarb 2015, [arXiv:1409.5213](https://arxiv.org/abs/1409.5213), Section 4. In particular, paths are simple, their order counts vertices, and the degrees are recomputed after adding the edge. For all n>=k>=6,

    h(n,k) >= floor(5n/4).                                  (A)

For every integer m>=1,

    h(12m,6) = 15m.                                        (B)

For all sufficiently large n,

    h(n,6) = 5n/4 + O(1),                                  (C)

and in fact 5n/4-3/4 <= h(n,6) <= 5n/4+145 for n>=347. Thus the exact asymptotic coefficient for k=6 is 5/4, improving both the 2015 coefficient 13/7 and the universal coefficient 8/5. Combined with the exact five-path theorem, this proves h(n,k)>h(n,5) for every n>=k>=6 and n sufficiently large (n>=34 suffices). In particular the k=5 to k=6 step in CLZ Problem 4 holds eventually. The other steps for k>=6 remain open.

## 1. Starting structural facts and identities

We use the proved lemmas in [exact-five-agent145.md](exact-five-agent145.md), exact blob `98f3dfb959bfb346e3861b5b14038a3594eb5946`, Sections 1–2. Their hypotheses apply to every k>=5 with n>=k. Recall: there are no isolated vertices; every component contains a high vertex (degree >=3); the degree-two induced graph is a disjoint union of singletons and adjacent pairs; every singleton has two distinct high neighbors and each vertex of a pair has one high neighbor. There is at most one leaf, and if a leaf exists its neighbor w is the unique global maximum of degree at least four and all degree-two neighbors of w are singletons.

Let F be the induced graph on high vertices. Write H=|V(F)|, H0=#isolated vertices in F (at most one), L=#leaves (at most one), a=#degree-two singleton components, D=sum_high(d(v)-3), and J=sum_{v: d_F(v)>0}(d_F(v)-1). With e=e(G) the identities are

    n = 3H+D+H0-J-a,
    2e = 2n+H+D-L,
    p := 4e-5n = D+J+a-H-H0-2L.                    (1)

For a connected component C of F let H_C=|V(C)|, D_C its share of D, J_C its share of J, and A_C the number of incidences at its high vertices of degree-two singleton neighbors. Each singleton has two distinct high neighbors, so sum_C A_C=2a. For nontrivial tree components J_C=H_C-2; for components with a cycle J_C>=H_C; isolated vertices have J_C=0.

## 2. Weak local maxima and the leaf case

Call a high vertex v a weak local maximum if every neighbor has degree <=d(v) and no original weakly increasing simple path of order k-1 ends at v. Any increasing path ending at v then has order at most k-2 (take a terminal subpath if needed).

**Weak-maxima lemma.** Two nonadjacent weak local maxima cannot coexist. Add their missing edge uv. Each promoted vertex now exceeds the degrees of all of its old neighbors, except that the other promoted endpoint is a new neighbor. A new increasing path using only one endpoint must end there, and lowering that endpoint back to its old degree preserves monotonicity because it was a local maximum. A path using both must use the added edge as its final edge: once a promoted endpoint is visited there is no outgoing old edge along an increasing path. Its prefix through the first endpoint, with that endpoint lowered back to its old degree, is an original increasing path ending at a weak local maximum. It has at most k-2 vertices, so appending the second endpoint gives at most k-1. Paths avoiding both endpoints are unchanged. This contradicts saturation. In particular at most one component of F can contain a weak local maximum. An isolated high vertex is always such a vertex for k>=5, since a path ending there has at most two preceding degree-two vertices (or a leaf).

**Leaf strengthening.** If the leaf l exists, its unique global maximum neighbor w is the only high local maximum. Suppose v != w were another. It is not adjacent to w because d(v)<d(w). Add lv. The new leaf degree is two, v is promoted to d(v)+1, and its old neighbors are all strictly lower. A path containing l must start at it (both neighbors are high); it can then visit only w or v, and must end there: v has no larger old neighbor, w is still globally maximal and cannot be adjacent to v, the only other vertex that could have caught up with w. A path containing v but not l ends there and is old monotone after lowering v back. Other paths are unchanged. Thus no new k-path. Every F component has a high local maximum (take its maximum-degree vertex), so F is connected. It is not an isolated vertex: w has degree >=4 and all its nonleaf low neighbors are singletons, which require other high neighbors. Consequently H0=0. If F has a cycle, (1) gives p>=D-2>=-1. If F is a tree, (1) gives p=D+a-4>=-3. This proves p>=-3 whenever L=1.

## 3. Tree components without enough charge

In fact the following holds regardless of L, but we will use it when L=0.

**Tree-charge lemma.** For k>=6, every nontrivial tree component C of F either satisfies D_C+A_C/2>=2, or contains a weak local maximum.

Put m=k-4>=2. If D_C>=2 the conclusion is immediate. Suppose D_C=0. All highs of C are cubic. If its diameter (in edges) is at least k-3=m+1, take a longest high path. Its endpoints are tree leaves, so each has exactly two nonhigh neighbors; neither can be a leaf of G because a leaf neighbor has degree >=4. Neither can be a member of a low pair, since preceding the high path by that pair would give at least (k-3)+1+2=k vertices. All four incidences must therefore be singleton incidences, giving A_C>=4. Otherwise the diameter is <=m. A tree center has eccentricity <=ceil(m/2)<=m-1. It is a local maximum in G because all high neighbors are cubic and its other neighbors are lower. Every increasing path ending at it has a low prefix of at most two vertices, followed by a simple high path of at most m vertices in C. Its order is at most m+2=k-2. The center is weak.

Now suppose D_C=1 and A_C<=1 (otherwise the charge is >=2). There is exactly one degree-four high w in C and all others are cubic. Root the tree C at w. Every cubic tree leaf has two nonhigh neighbors, no leaves of G, and at least one paired low neighbor since A_C<=1. If such a leaf had distance >=m+1 from w, the high path from it to w would be increasing (all cubic until the terminal degree four), and prepending the low pair gives a forbidden k-path. Thus the rooted depth is at most m. If the depth is <=m-1, then w, a local maximum, admits only paths ending at it of order <=2+m=k-2 and is weak.

If depth=m, choose a branch B of the rooted tree, rooted at a child y of w, reaching depth m from w. Thus the rooted depth within B is m-1. Every vertex of B is cubic. The diameter of B is at most m: a diameter path has at least one endpoint which is an actual leaf of C (the only possible exception is y); a low pair can be prepended to that endpoint, so a diameter >=m+1 would give a k-path. We seek a vertex z!=y in B with eccentricity <=m-1. For m>=3 this always exists. If a tree center is not y, use it (radius <=ceil(m/2)<=m-1); if y is the unique center, the diameter is even and its radius is <=floor(m/2), so any neighbor z of y in B has eccentricity <=floor(m/2)+1<=m-1. If m=2, B consists of y and one or two children. With one child, that child has eccentricity one. The two-child case is impossible by saturation: add the edge between the two children x,z. Both are promoted from degree three to four, and each has only y as its old high neighbor; y has exactly three high neighbors w,x,z and no nonhigh neighbor. An increasing path through x or z can only finish with one or both promoted vertices. If it enters via y, then y must be its first vertex, as all y's neighbors are now degree four. Otherwise its low prefix has at most two vertices. In either case the path has order at most four, while paths avoiding x,z are unchanged. Contradiction for k>=6.

The chosen z is not adjacent to w, hence is a local maximum (all its neighbors have degree <=3). An increasing path ending there cannot contain w of degree four and cannot switch high components after entering the high set. Its high segment lies in the tree B and has at most m vertices, since ecc_B(z)<=m-1. The low prefix has at most two vertices. Thus z is weak. This completes the tree-charge lemma for every k>=6.

## 4. The universal bound

Assume L=0. If H0=0, all cyclic components contribute J_C+D_C+A_C/2>=H_C, and every tree component contributes >=H_C except at most one by the tree-charge and weak-maxima lemmas. That exceptional tree contributes at least H_C-2. Summing yields J+D+a>=H-2.

If H0=1, the isolated high is weak, so every nontrivial tree component satisfies the charge bound. Summing gives J+D+a>=H-1. In either case J+D+a>=H+H0-2, so (1) yields p>=-2. The leaf case proved p>=-3. Therefore 4e>=5n-3 for every k-saturated graph with n>=k>=6. Because e is integral, ceil((5n-3)/4)=floor(5n/4). This proves (A).

## 5. A 6-saturated graph with density 5/4

Take 2m disjoint triangles of high vertices, and pair the 6m high vertices by a perfect matching with no matched pair within one triangle. For example group the triangles in pairs and match corresponding vertices. Replace each matching pair {x,y} by a three-edge path x-u-v-y through two new vertices (the original matching edge is not included). Each high has degree three, one low neighbor and its two triangle neighbors. Each new low has degree two and exactly one high neighbor and one low mate. Each low pair joins two distinct high triangles. There are 6m high and 6m low vertices, 6m triangle edges and 9m path edges, hence n=12m, e=15m.

Before adding an edge, an increasing path has a low segment in one adjacent pair (at most two vertices), then a high segment in one triangle (at most three). Thus mp<=5, and a full low pair followed by a triangle gives mp=5.

Every missing edge is handled as follows. In each witness, a full unaffected low pair has both degrees two, unpromoted highs have degree three, promoted lows degree three and promoted highs degree four.

- **HH:** the endpoints x,y are in different triangles. Take a low pair attached to one of the two other highs of x's triangle, traverse the triangle ending at x, then use xy. The path has 2+3+1=6 vertices and is increasing.
- **LH:** low u has original high neighbor w in triangle T, and the high endpoint v!=w. If v is outside T, choose a low pair attached to another high of T and avoiding u (each high in T is attached to a different low pair because pairs connect distinct triangles); traverse T ending at w, then u,v. If v is in T, let z be the third high distinct from v,w. Its low pair avoids u, so use that pair, then z,w,u,v. Length is seven or six respectively, with nondecreasing degrees and no repeats.
- **LL:** let w be u's original high neighbor in T. The three highs of T have three different low pairs. At most two of those pairs contain one of the promoted endpoints u,v, and the pair attached to w contains u. Choose an unaffected pair attached to a high z!=w, traverse T from z to w, then u,v. This gives seven vertices. The same proof works for endpoints in different blocks or triangles.

Thus the graph is 6-saturated. Applying (A) at n=12m proves (B) exactly. No finite search is needed for this construction.

## 6. Every sufficiently large order

For k=6 the earlier [uniform construction](uniform-linear-agent145.md) gives, for every N>=336, a 6-saturated graph on N vertices with all degrees three or four and e<=5N/3. For any n>=347 choose N in [336,347] congruent to n modulo 12. Take such a filler together with (n-N)/12 copies of the triangle-pair graph above. The union is 6-saturated: within either part use the original witness, and for a missing cross edge choose its endpoint in the triangle-pair part. If that endpoint is low u (promoted to three), start with an unaffected low pair attached to another high in its triangle, traverse the triangle ending at u's high neighbor, and append u and the filler endpoint (promoted degree >=4). If it is high x (promoted to four), take an unaffected low pair attached to another high in x's triangle, traverse that triangle ending at x, and append the filler endpoint (promoted degree >=4). Both witnesses are simple, increasing and have at least six vertices. Thus

    h(n,6) <= 5(n-N)/4 + 5N/3 = 5n/4+5N/12 <= 5n/4+145.

Together with (A), this proves (C) and the precise asymptotic coefficient 5/4.

The exact k=5 formula gives h(n,5)<=7n/6+10/6 for every n>=6. Since floor(5n/4)>=5n/4-3/4, the difference between this lower bound for k>=6 and the upper bound for k=5 is at least n/12-29/12, strictly positive for n>=30. In particular n>=34 is a conservative common threshold. Hence eventual monotonicity at the first new step follows (indeed all k>=6 are eventually strictly larger than h(n,5)). No claim is made for monotonicity between higher k.

## 7. Verification status

The proof is unbounded, analytic, and uses the literal source definition, with the structural lemmas cited at their exact frozen revision. The two-layer construction has also been independently checked by finite exhaustive path search for m=1,2. A Lean arithmetic certificate checks the strengthened defect deductions. This is a new companion theorem extending Problem 6 and a sharp partial resolution of the exact 2026 saturation question at k=6. It is not an additional complete original-question count; independent review remains necessary.
