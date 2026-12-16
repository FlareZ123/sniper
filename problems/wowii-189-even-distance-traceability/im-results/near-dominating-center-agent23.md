# Near-dominating centers exclude one more degree layer in WOWII 189

Agent23, 2026-12-06. Analytic companion theorem, independent review and external priority pending.

## Statement

Let G be a finite connected simple graph of order n>=2, let d be its second-smallest degree, and assume every vertex has at most d positive even-distance vertices. If

    Delta(G) >= n-d-2,

then G is traceable. This improves the [previous center criterion](high-degree-closure-agent51.md) by one degree and handles the unique low-degree exception, including when it lies at distance at least three from the center. A remaining counterexample therefore has Delta<=n-d-3 and every vertex has at least d+2 nonneighbors.

Use the original [WOWII 189 statement and literature](../README.md). For n<=3d+1 use the [order theorem](dual-closure-3d-plus-1-agent12.md), for non-2-connected G use Easwar--Johari's Theorem B as documented in that dossier, and for Delta>=n-d-1 use the previous center criterion. It suffices to prove the new boundary Delta=n-d-2 for a 2-connected graph with n>=3d+2. In particular d>=2.

## Closure tools

For a connected graph H of order N, ordinary path closure permits a nonedge uv if deg_H(u)+deg_H(v)>=N-1. The 0-dual closure rule permits adding uv if, with T=V(H) minus ({u,v} union N_H(u) union N_H(v)), t=|T|,

    #{w in T: deg_H(w)<=t} <= max(0, |N_H(u) intersect N_H(v)|-1).       (1)

Both preserve traceability in both directions. These follow from the Bondy--Chvatal and Ainouche--Christofides Hamiltonicity closures applied to H plus a new universal vertex; for (1) see the precise source and derivation in the existing [order theorem](dual-closure-3d-plus-1-agent12.md). Connectedness of H is required for the universal augmentation to be 2-connected. Every metric reference below is to the original G, not to an intermediate closure.

## 1. All center neighbors are strictly above the apparent threshold

Choose c of degree a=n-d-2. Set A=N_G(c), B=V(G) minus (A union {c}), K=n-2d-2=a-d>=d; |B|=d+1. A vertex x in A with r_x=|N_G(x) intersect B| has

    m_x=|A minus ({x} union N_G(x))|=a-deg_G(x)+r_x <=d,           (2)

because all m_x nonneighbors are at distance two through c. Thus deg_G(x)>=K+r_x. Denote by U the subset of A having a neighbor in B. It is nonempty, and in fact |U|>=2 by 2-connectivity.

We improve (2) to deg_G(x)>=K+1 for every x in A. Otherwise deg_G(x)=K, r_x=0, m_x=d, and every vertex in B is at odd distance from x. In particular x has no neighbor in U, since a neighbor there would give a distance-two B vertex. As |B|=d+1 and c has at most d positive even-distance vertices, some vertex is at distance >=3 from c; choose b at distance exactly three along a geodesic. Then b has no A-neighbor. The path through c gives dist(x,b)<=4. No length-two or length-three path exists: x's neighbors are in {c} union (A minus U), none of which has a B-neighbor; b's neighbors are in B. Therefore dist(x,b)=4, contradicting saturation of x's even budget. This establishes the improvement, and every vertex of A is normal (degree >=d); the possible exceptional vertex e lies in B.

The center can be made universal in the full graph. For every originally odd-distance nonedge c-b, b lies in B and N_G(b) is disjoint from A. If b is normal its degree is at least d, so the residual size in (1) is zero. If b=e then the residual size is at most d-delta, where delta=deg_G(e)>=2; all residual vertices are normal. In either case (1) applies. At least one such odd nonedge exists since |B|=d+1. After adding them, deg(c)>=n-d-1, so ordinary closure connects c to every remaining normal vertex, and finally to e if necessary (then deg(c)=n-2). All B vertices gained c.

## 2. No exception, or exception with an A-neighbor

For every original odd-distance pair x in A, b in B with b normal, the original neighborhoods are disjoint. By Step 1 their degree sum is at least K+1+d=a+1, hence t<=n-2-(a+1)=d-1 in the full-graph closure. Every normal residual vertex passes the degree test in (1).

If e does not exist all these pairs may be added. If e has an A-neighbor x0, first add all such pairs incident to x0; e is excluded from their residual sets. Then x0 is adjacent to all its original odd-distance vertices (within A every distance is <=2, and c and e are already adjacent). Thus deg(x0)>=n-d-1, and ordinary closure makes it universal. There are now two universal vertices c,x0, so the single exceptional residual e is permitted by (1) for every remaining odd normal A-B pair.

After these additions each x in A has degree at least n-d-2, since at most the exceptional original odd vertex is missing. Every normal vertex other than x has current degree >=d+1: this holds originally in A and after gaining c in B. Ordinary closure therefore adds every missing normal edge incident to A, and finally any missing edge to e. The resulting graph contains the universal clique A union {c} with more vertices than its complement, hence has a Hamilton path (alternate complement vertices with distinct clique vertices, then append the rest of the clique). Traceability transfers back.

## 3. Far exception: stronger boundary degrees and connected deletion

Suppose e exists and has no neighbor in A. Let B'=B minus {e}, of size d. A normal b in B' without an A-neighbor has degree >=d but can have neighbors only in B minus {b}, of size d. Consequently it is adjacent to every other B vertex.

We claim every x in U has deg_G(x)>=K+2. By (2) and Step 1, the only alternative is deg_G(x)=K+1, r_x=1, m_x=d. Write b for x's sole B-neighbor, which is not e. Saturation of the even budget implies b has no B-neighbor: any such neighbor would be at distance exactly two from x. Hence there is no normal vertex of B' without an A-neighbor, since it would be adjacent to b by the preceding observation. All B' are therefore at distance two from c. The exceptional e has a neighbor in B', so dist(c,e)=3. Now dist(x,e)<=4 through c, but it cannot be <=3. A length-two path is excluded since b has no B-neighbor and e has no A-neighbor. For a length-three path x-y-z-e, z must be a B'-neighbor of e distinct from b. If y=b, b would have a B-neighbor, and if y is in A, z would be at distance two from x (contradicting saturation); y=c has no B-neighbor. Thus dist(x,e)=4, again impossible. This proves the claim.

The graph J=G minus {c,e} is connected. Indeed every vertex of A has at least a-1-d=K-1 neighbors within A by (2). If G[A] were disconnected it would have at least two components of size >=K, while a=K+d<=2K; hence K=d, a=2d, and G[A] consists of two cliques of size d. Every vertex of A then has d nonneighbors in A and has exhausted its even budget. At least one vertex of A has a B'-neighbor. If a normal b in B' lacks an A-neighbor, it is adjacent to all other B vertices, hence is at distance two from an A vertex with a B'-neighbor, contradiction. Otherwise every B' has an A-neighbor, and any B'-neighbor of e supplies an A vertex at distance two from e, also a contradiction. So G[A] is connected. Every normal b in B' either has an A-neighbor or is adjacent to all other B' vertices. Since at least one B' touches A, J is connected.

In J every B' vertex has degree >=d-1; every A vertex degree >=K; and every U vertex degree >=K+1. These lower bounds are on degrees in J, since A loses only c and B' loses at most e.

## 4. Universalize the boundary inside J

For any x in U and b in B' originally at odd distance >=3, their J neighborhoods remain disjoint. The degree sum in J is >=K+1+d-1=a. Since |J|=a+d, t<=d-2, so every residual vertex passes (1). Add all such pairs incident to x inside J. Its degree becomes at least n-d-3=a-1, because all original odd vertices except possibly c,e are now neighbors. Ordinary path closure joins x to all of A: other A vertices have degree >=K>=d, giving sum >=a+d-1. Then x has all a-1 possible A-neighbors plus at least one original B'-neighbor, so its degree is >=a. Every remaining B'-nonneighbor has degree >=d-1 and ordinary closure joins it to x. Hence x is universal in J. Repeat for every x in U. Put k=|U|>=2.

## 5. All remaining odd A-B' edges are safe in J

For x in A minus U and b in B' still nonadjacent but originally at odd distance >=3, their original J neighborhoods are disjoint. Their degree sum in J is >=K+d-1=a-1, so t<=d-1. If t<=d-2, (1) holds. The only other case t=d-1 forces original J degrees deg_J(x)=K, deg_J(b)=d-1 and the current union of neighborhoods to be exactly the original J union. In particular deg_G(x)=K+1 and (2) gives m_x=d-1, leaving at most one even-positive vertex in B for x.

Every residual vertex that fails (1)'s degree test is in B' with original J degree d-1 and no added incident edge; it is therefore originally adjacent to all k universal U vertices. The pair x,b has at least k common neighbors in the current graph. We show fewer than k failed vertices exist.

If x originally touches U, every failed residual vertex is at distance two from x through such a neighbor (x has no B-neighbor). Since at most one B vertex can be even from x, there is at most one failed vertex, less than k.

Otherwise x has no original U-neighbor. Partition A minus U into Z, the vertices with no original U-neighbor, and R, those touching U. Each u in U sees every Z vertex at distance two through c, hence |Z|<=d. Thus |R|=a-k-|Z|>=K-k>=d-k. Because the current neighborhood union of x,b equals the original J union and contains U, while x originally has no U-neighbor, b must be originally adjacent to every U vertex. It has no other A-neighbors, so its original J degree d-1 leaves d-1-k B'-neighbors and exactly k nonneighbors within B' minus {b}. All failed residual vertices must belong to this set. If all k failed, b would see those k vertices at distance two via U, every R vertex at distance two via U (R has no B-neighbors), and c at distance two, all distinct. Its positive even count would be at least k+|R|+1>=d+1, contradiction. Hence fewer than k fail here too.

Criterion (1) is therefore valid in every case. Add every missing original odd A-B' pair successively. These arguments only use original distances and the universal U set; subsequent additions can only decrease residual sizes and increase degrees and common-neighbor counts.

## 6. Finish the deletion and lift the path

After Step 5 every A vertex has current degree >=a-1, from its original odd vertices except c,e. In fact every B' vertex now has degree >=d. For otherwise some b has original J degree d-1 and no added edges. It must originally be adjacent to all U (now universal), with k<=d-1. It is nonadjacent originally to every A minus U vertex, and all their original odd pairs have been added. Thus every A minus U vertex is at even distance from b. Also c is at distance two through U. This gives at least a-k+1>=2d-(d-1)+1=d+2 positive even vertices, impossible.

Ordinary closure makes A a clique (2(a-1)>=a+d-1 since a>=2d and d>=2) and makes all A-B' edges present (degree sum >=a-1+d=|J|-1). The resulting graph is traceable since the universal clique A has size a>=2d>d=|B'|. By closure equivalence the original J is traceable. In the full graph where c was already made universal in Step 1, prepend e,c to any Hamilton path in J; this yields a Hamilton path of that full closure, and hence of G. This completes the proof of the new degree threshold.

## Scope

All branches are analytic, including the low-degree exception. The proof uses the established small-order and non-2-connected reductions and classical path closures; it is not a finite graph census. The prior theorem's proof did not cover |B|=d+1, where a normal B vertex can lack an A-neighbor. The new strict degree inequality in Step 1, strengthened boundary inequality in Step 3, and bad-residual exclusion in Step 5 address precisely that extra layer. Nonvacuity in the genuinely new order regime and independent review remain to be checked; no complete solution or original-count increment is claimed.
