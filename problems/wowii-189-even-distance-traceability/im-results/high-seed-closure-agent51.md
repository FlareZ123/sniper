# A high-degree seed criterion beyond the 3d+1 order bound

Agent51, 2026-12-03, analytic sufficient condition; external priority and independent review pending.

## Statement

Let G be a finite connected simple graph on n vertices, with second-smallest degree d, and let every vertex have at most d+1 vertices at even distance (including itself). We may assume n>=3d+2 and 2-connectivity, because the previous dual-closure order theorem and Easwar--Johari handle the other cases. In particular d>=2. Write delta for the minimum degree, and e for the unique vertex of degree less than d, if one exists. Call all other vertices normal.

Set s=n-2d-1, and let S={u: deg_G(u)>=s}. If |S|>=s-1, and either delta=d or at least two members u of S satisfy

    u is adjacent to e, or deg_G(u)>=n-d-delta-1,

then G is traceable. More generally, if any traceability-preserving sequence of edge additions creates s-1 universal vertices, G is traceable. The sufficient condition covers genuine instances beyond n=3d+1 and beyond radius two; an explicit infinite family is given below.

## Closure facts

As in [the previous order theorem](dual-closure-3d-plus-1-agent12.md), for any connected supergraph H on the same vertex set, add a new universal vertex z. The resulting graph K is 2-connected; Hamiltonicity of K is equivalent to traceability of H. Ordinary Bondy--Chvatal closure permits adding uv to H if deg_H(u)+deg_H(v)>=n-1. The Ainouche--Christofides 0-dual closure degree-sequence criterion (Broersma--Schiermeyer, Discrete Mathematics 124 (1994), 37--47, Proposition 1.6) permits adding a nonedge uv to H when

    T=V(H) minus ({u,v} union N_H(u) union N_H(v)), t=|T|,
    #{w in T: deg_H(w)<=t} <= max(0, |N_H(u) intersect N_H(v)|-1).       (1)

Indeed in K, the residual T is unchanged, degrees increase by one, and the number lambda of common neighbors increases by one. This is equivalent to at least min(t,t+2-lambda) residual vertices having degree at least t+2 in K. Both additions preserve traceability in both directions. Criterion (1) is monotone under edge additions not involving the tested nonedge: T and t can only decrease, degrees and common-neighbor counts increase.

Fix the original distances in G throughout. Originally odd-distance nonadjacent pairs have disjoint original neighborhoods (distance at least three).

## Step 1: create universal high-degree vertices

Suppose u is a member of S, hence normal because s>=d+1. If v is a normal vertex originally at odd distance at least three from u, the disjoint original neighborhoods give

    t <= n-2-deg_G(u)-deg_G(v) <= d-1.                        (2)

Thus all normal residual vertices pass the degree test in (1). If there is no exceptional e, the addition is safe. If e exists, there are three sufficient alternatives:
* u was originally adjacent to e, excluding e from T;
* deg_G(u)>=n-d-delta-1, which strengthens (2) to t<=delta-1, so even e passes;
* H already has two universal vertices, giving at least two common neighbors of u and v, and hence allowance for one exception in (1).

In any of these situations add all originally odd-distance edges from u to normal vertices. We next show that u can be made fully universal, even when e was not an original neighbor and is still nonadjacent.

If e is absent, already adjacent in H, or originally even-distance from u, all originally odd-distance vertices are now neighbors, so deg_H(u)>=n-d-1. Otherwise deg_H(u)>=n-d-2, and e was at odd distance at least three. On a shortest original u--e path choose the penultimate vertex w. It is normal, adjacent to e and at even distance from u. If w is already adjacent to u, the extra even-distance neighbor gives deg_H(u)>=n-d-1. If not, u has at most d+1 nonneighbors including e and w. The residual set for uw excludes w (endpoint) and e (neighbor of w), so t<=d-1 and every residual vertex is normal. Criterion (1) adds uw, again giving deg_H(u)>=n-d-1.

Ordinary closure now adds every missing u--normal edge since all normal vertices have degree at least d. If e is still nonadjacent, u has degree n-2 and e has degree at least one, so ordinary closure also adds ue. This makes u universal.

Consequently, without e, every member of S can be made universal. With e, the two vertices meeting either of the first two alternatives are made universal first; then every remaining member of S can be made universal by the third alternative.

## Step 2: s-1 universal vertices suffice

Let U be any set of universal vertices in a traceability-equivalent supergraph H of G, with k=|U|>=s-1. The following argument depends on no particular method for obtaining H or U.

For any normal pair u,v still nonadjacent and originally at odd distance >=3, disjoint original neighborhoods imply t<=s-1. Every vertex of H has degree at least k, and if k>=s, all residual vertices satisfy (1). Thus only k=s-1=n-2d-2 needs attention. In that case t<=k and |N_H(u) intersect N_H(v)|>=k. If t<k, all residual vertices pass; if t=k, criterion (1) permits the addition as soon as at least one residual vertex has degree >=k+1.

We prove that the apparent obstruction t=k with all residual vertices of degree exactly k is impossible under the original even-distance hypothesis. Suppose otherwise. Every w in T is adjacent in H to all of U and to no other vertices, hence N_G(w) is a subset of U. Since

    |N_H(u) union N_H(v)|=n-2-k=2d,

the original disjoint neighborhoods of the normal u,v have size exactly d each, and their union contains U. Thus d<=k<=2d (the lower bound follows from n>=3d+2). Every normal w in T has at least d neighbors in U, and at least one such neighbor belongs to N_G(u) or N_G(v). As w is nonadjacent to both endpoints, w is at distance exactly two from at least one of them.

**Case d+2<=k<2d.** Every two normal vertices of T have intersecting original neighborhoods, because each has at least d neighbors in U of size less than 2d. A normal w has at least k-2>=d other normal vertices in T, all at distance two. The additional endpoint at distance two contradicts E_G(w)<=d+1.

**Case k=d+1<2d.** The same intersection argument applies to two normal vertices. The unique possible exceptional e has degree >=2 by 2-connectivity, so a normal w's neighborhood of size at least d also intersects N_G(e) if e belongs to T. All k-1=d other vertices of T are therefore at distance two from w, as is an additional endpoint. Contradiction.

**Case k=d<2d.** Each normal w in T has N_G(w)=U; all other T vertices have a nonempty neighborhood in U. Thus w has d-1 other vertices of T at distance two. If both endpoints u,v have a neighbor in U, these supply two more and contradict the bound. Otherwise, interchanging u,v if needed, U=N_G(u), and v has no neighbor in U. A shortest original u--v path begins u,a,x,...,v with a in U and x outside U. The vertex x is distinct from u,v and not in T: otherwise its next path vertex would lie in U, which consists entirely of vertices at distance one from u, contradicting shortestness. Therefore both u and x are at distance exactly two from w (via a), again exceeding the even budget.

**Case k=2d.** Then U is precisely the disjoint union A=N_G(u), B=N_G(v), each of size d. The set T union {u,v}, of size 2d+2, is independent in G, because all these vertices have original neighborhoods contained in U. Every w in T has a nonempty neighborhood and touches at least one of A,B. If w touches A, it is at distance two from u; similarly B and v. The two even budgets at u,v allow at most d such vertices each. Since |T|=2d, every w touches exactly one side, with exactly d vertices touching each side. All normal vertices touching A are adjacent to all of A; similarly B. In particular u already sees the d vertices of T touching A at distance two, using its entire positive even budget. Any original edge between A and B would give another distance-two vertex of u in B. Hence there are no A--B edges. But every vertex outside U touches just one side, and these vertices form an independent set. This disconnects G, a contradiction.

All possibilities have been ruled out. Therefore (1) safely adds every still-missing original odd-distance pair of normal vertices. Once all are added, if e is absent every vertex of H has degree >=n-d-1>=n/2. If e exists, H-e has minimum degree >=n-d-2 >= (n-1)/2. Dirac's theorem gives a Hamiltonian cycle in the relevant graph. In the exceptional case, break this cycle at a neighbor of e and prepend e. Hence H, and therefore G, is traceable.

## Nonvacuity: uneven clique expansions of C7

For every integer m>=2 take a seven-cycle and replace its seven vertices, in cyclic order, by complete graphs of sizes

    (m, m, floor((3m-1)/2), 2m-1, 2m-1, ceil((3m-1)/2), m),

with complete joins precisely between consecutive groups. Then n=10m-3. Each group consists of true twins, and its degree is the sum of its own and neighboring group sizes minus one. All weights are at least m, and group 0 has degree 3m-1. Since m>=2, the second-smallest degree is d=3m-1. Positive even distances occur exactly to groups two steps away on the base cycle; for every group the sum of those two weights is <=3m-1. Thus the original hypothesis holds. We have

    n-(3d+1)=m-1>0,  s=4m-2.

Groups 3 and 4 together contain 4m-2 vertices and each has degree at least 5m-3>=s. Hence the seed criterion proves traceability throughout this family. Its radius and diameter are three, and its maximum degree is less than n-d-1. These graphs also contain an induced seven-cycle and are not unipolar: a clique intersects an induced seven-cycle in at most two consecutive vertices, and the remaining at least five vertices form a connected induced path that cannot lie in a clique. Thus the family is outside all previously documented structural regimes (except where an independent theorem happens to overlap). It is of course directly traceable by its cycle construction; its purpose here is to show the new degree-profile theorem is nonvacuous, not to give the first Hamilton path in these particular graphs.

## Diagnostic

[sims/seed_closure_agent51.py](../sims/seed_closure_agent51.py) verifies every dual and ordinary closure addition in the schedule using the actual current graph. The 29 explicit expansions m=2..30 and seven additional random qualifying uneven C7 expansions all passed both the seed schedule and the arbitrary k-universal-core test. No qualifying exceptional-vertex instance or additional qualifying new-order graph appeared among 994 graph-atlas graphs and 3,000 random clique expansions; those branches are established analytically, not by these tests.

The full conjecture remains open. Any remaining counterexample with n>=3d+2 must either have fewer than n-2d-2 vertices of degree at least n-2d-1, or possess a low-degree exception and fail the two-safe-seed condition above. This result uses the same classical dual closure as the preceding order theorem, not an external priority claim.
