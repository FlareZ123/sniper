# Second near-dominating layer and residual-core closure

Agent23, 2026-12-06. Analytic companion results; independent review, nonvacuity in the new order regime and priority pending. The original remains open.

Use the notation and classical path closures in [the one-deficit center theorem](near-dominating-center-agent23.md): d is second-smallest degree, every vertex has at most d positive even-distance vertices, and the sole possible degree exception e has degree delta<d. Restrict to 2-connected G with n>=3d+2 using the earlier results. Put K=n-2d-2>=d. All metric references are to original G. For a nonedge uv of any connected closure H, let T be its residual common nonneighbors excluding endpoints, t=|T|, lambda=|N_H(u) intersect N_H(v)|. The 0-dual path rule allows the addition if at most max(0,lambda-1) vertices of T have degree <=t. Ordinary path closure requires degree sum >=|H|-1.

## 1. Strict boundary inequality

Let c be any center with A=N_G(c), a=|A|, B=V(G) minus (A union {c}) of size q>d. For x in A write r_x=|N_G(x) intersect B| and L=a-d. Then

    deg_G(x) >= L+r_x+1.                                      (2)

The number of A-nonneighbors of x (excluding x) is a-deg_G(x)+r_x<=d, all being at distance two through c. If this last bound is equality, every B-nonneighbor of x has odd distance from x. Put C=N_G(x) intersect B. Every A-neighbor of x has its B-neighbors contained in C; likewise every vertex of C has its B-neighbors contained in C, since otherwise x would have another distance-two vertex. Choose f at distance exactly three from c, which exists because q>d and G is connected. Then f has no A-neighbor and f is not in C. There is a length-four walk from x to f through c. No path of length <=3 exists: a penultimate vertex on such a path must lie in B, and in a length-three path x-y-z-f, the vertex z must belong to C by the established restrictions (or y=c, which has no B-neighbor). But no vertex of C is adjacent to f. Length two is excluded for the same reason. Thus dist(x,f)=4, contradiction. This proves (2), and also simplifies both degree improvements in the one-deficit proof.

## 2. A second degree layer

**Theorem.** Under the original hypothesis, if Delta>=n-d-3, G is traceable without an exceptional vertex, with an exceptional vertex at distance at most two from a chosen maximum-degree center, or whenever n>=3d+3 (including a far exception). The only extra boundary not settled here is Delta=n-d-3, n=3d+2, with a far exception.

Proof. Assume a=Delta=n-d-3 since larger degrees are handled by the preceding theorem. Now q=d+2 and L=K-1. Let U={x in A:r_x>=1} and B2=N_2(c). Equation (2) gives deg_G(x)>=K for x in A and deg_G(x)>=K+1 for x in U. Thus all A and c are normal and e, if present, lies in B. Both |U| and |B2| are at least two by 2-connectivity: a singleton at either end of the A-B edge set would be a cut vertex.

### Universal center

For an originally odd nonedge c-b with b normal, the original neighborhoods are disjoint, so t<=n-2-a-d=1. Every vertex has degree >=2, so the dual rule is safe even if e is residual. If b=e, then t<=n-2-a-delta=d+1-delta<=d-1, and all residual vertices are normal. Thus every such odd c-b edge may be added. There are at least two since q=d+2. The center now has degree >=n-d-1. Ordinary closure joins it to all remaining normal vertices, then e if needed. Every B vertex gained c.

### Creating boundary universals when the exception is absent or near

For each x in U and originally odd nonedge x-b with b normal, disjoint original neighborhoods and deg_G(x)>=K+1 give t<=d-1. Thus all normal residual vertices pass. Without e all these pairs are safe. With e at distance two from c, take an A-neighbor x0 of e; it belongs to U and its odd normal pairs are safe since e is not residual. After adding them, x0 sees all its original odd vertices, so ordinary closure makes x0 universal. There are now two universal vertices c,x0, permitting one bad residual in the dual rule.

In either case all x in U can be made universal by the high-seed generation argument of [Agent51](high-seed-closure-agent51.md): add the original odd normal pairs incident to x; if e is still missing at original odd distance, its penultimate original geodesic vertex w is even from x and adjacent e. If x-w is missing, the residual excludes both w and e from at most d+1 nonneighbors of x, so t<=d-1 and all residuals are normal. An additional even neighbor is obtained, and deg(x)>=n-d-1. Ordinary closure makes x universal. This uses only the generation step, not the earlier lower bound on the number of seeds.

After universalizing U, every normal vertex has degree >=d+1. This is immediate for B by gain of c and for A if K>d. At K=d, a vertex x in A still of degree d must originally have had degree d, be outside U and have gained no edge. Its a-deg_G(x)=d-1 A-nonneighbors already consume d-1 even slots. But it must originally be adjacent to every U vertex, and every B2 vertex is therefore at distance two from it. Since |B2|>=2 this is impossible.

For every remaining original odd A-normal-B nonedge, t<=n-2-K-d=d, all normal residuals now pass, and e (if present) is allowed by the two universal common neighbors. Add them all. Each A vertex then has degree >=n-d-2; all its normal nonneighbors have degree >=d+1, so ordinary closure makes A universal among normals and then also to e. The resulting graph has the universal clique A union {c}, of size n-d-2>=2d, with complement size d+2. This suffices for a spanning path since 2d>=d+2 for d>=2.

### Far exception for K>=d+1

Suppose e has no A-neighbor and n>=3d+3, so every normal vertex already has degree >=d+1 after c is universalized. There is a normal far vertex f in B without an A-neighbor: otherwise all d+1 vertices in B minus {e} are distance two from c, impossible. Every normal far vertex has degree >=d inside B of size d+2, hence misses at most one other B vertex.

For any normal B vertex b adjacent to e, and any original odd nonedge b-x with x in A, the residual size is <=d and all residual vertices are normal (e is adjacent to b). They now have degree >=d+1, so add all such pairs incident to b.

If some normal far b is adjacent to e, select it. It misses at most one other B vertex originally, so after the preceding additions it is adjacent to all its original odd vertices except possibly one normal B vertex. Its current degree is >=n-d-2. Ordinary closure adds every remaining missing normal edge (degree sum >=n-1), and b is already adjacent to e. Thus b becomes a second universal.

Otherwise a normal far f misses e and is adjacent to all of B minus {e,f}. Hence every pair of vertices in B minus {e} has distance at most two in G. Choose any original neighbor b of e, necessarily normal and in B. The preceding additions put all original odd vertices of b in its neighborhood: within B the only possible odd vertices are original neighbors, and c is already universal. Again ordinary closure makes b universal.

Now there are two universal vertices and all normal degrees >=d+1. As above, add every originally odd normal A-B pair with t<=d, then make A universal and finish. The K=d far-exception branch is not inferred: unchanged normal A vertices of degree d can obstruct the first safe extra seed.

## 3. Residual-core criterion beyond a raw seed count

For n>=3d+2 put epsilon=1 if exceptional e exists, 0 otherwise. Suppose a traceability-equivalent closure H of G has a specified universal set W of size k>=epsilon+1. Define the original potential-low set of normal vertices

    C = {x not in W, x normal : deg_G(x)+|W minus N_G(x)| <= K}.

Let F be the complement of the induced original G[C]. If its (k-epsilon)-core is empty (iteratively delete vertices of degree less than k-epsilon until stable), then G is traceable.

Proof. Repeatedly perform any permitted 0-dual addition between originally odd nonadjacent normal vertices, keeping original distances fixed. There are finitely many additions; stop when none is possible. Let H* be the resulting traceability-equivalent graph and L* its normal vertices of degree <=K. Every x in L* lies in C since it gained every missing W-neighbor. For x in L*, there are at least n-d-1-K=d+1 original odd vertices still nonadjacent to x, since its current degree is <=K. At most one is exceptional, so choose a normal one y. Their original neighborhoods are disjoint and their residual size satisfies t<=n-2-2d=K. Since the closure addition fails, at least lambda=|N_H*(x) intersect N_H*(y)|>=k residual vertices have degree <=t (the rule permits at most lambda-1). At least k-epsilon of these are normal, hence in L*, and nonadjacent to x both in H* and G. Therefore every vertex in L* has at least k-epsilon neighbors within the complement of G[L*]. A nonempty L* would lie inside the (k-epsilon)-core of F, contradiction.

With L* empty all normal vertices have degree >K. Every remaining original odd normal pair would then pass the residual test (t<=K; at most epsilon bad vertices, lambda>=k>=epsilon+1). So all such edges are present. The normal induced graph has minimum degree >=n-d-1-epsilon, at least half its order by n>=3d+2 and d>=2. Dirac gives a Hamilton cycle; break it at an original neighbor of e and prepend e if it exists. Thus G is traceable.

This depends on actual common-neighborhood patterns and degrees, not just k. At n=3d+2 without exception, C consists of original degree-d vertices adjacent to every seed. Two remotely separated original high seeds (distance >=3) give C empty. More generally the test applies if |C|<=k-epsilon, or if its nonedge graph is (k-epsilon-1)-degenerate even when |C| is larger. No assertion is made that the criterion always holds, or that its theoretical strengthening has been shown nonvacuous outside previous sufficient regimes. It gives a concrete obstruction-search target: a persistent nonempty low-degree nonedge core, rather than a failure of a fixed raw seed count.

## Scope

Analytic closure arguments; no complete original solution or count. The new order nonvacuity and priority, independent review, and K=d far-exception boundary remain outstanding.
