# Exact fixed-order extrema of the square PI index (candidate solution of Problem 4.1)

**Original problem.** L. Alex, I. Gutman, D. Heidari, M. Rostami, “On the square PI index of graphs,” Discrete Mathematics Letters 16 (2025), 73–79, DOI [10.47443/dml.2025.118](https://doi.org/10.47443/dml.2025.118), published 8 December 2025, Section 4, p. 79, Problem 4.1: determine the graphs attaining the extremal square PI indices among connected graphs of a fixed order. The paper concerns finite simple connected undirected graphs. Source [PDF](https://www.dmlett.com/archive/v16/DML25_v16_pp73-79.pdf#page=7). This is a complete candidate answer, not yet independently reviewed. A scoped search on 1 December 2026 for the exact paper, problem number, and balanced-complete-bipartite maximum did not locate a resolution; that is not an exhaustive priority claim.

**Theorem.** For every connected graph G of order n, put a=floor(n/2), b=ceil(n/2). Then

    n(n-1) <= SPI(G) <= ab(a²+b²).

For n>=2 the unique minimizer up to isomorphism is K_n and the unique maximizer is K_{a,b}. For n=1 the sole connected graph K_1 has index zero. Both equalities coincide for n=2. The maximum is n^4/8 for even n and (n^4-1)/8 for odd n.

## 1. Definitions and minimum

For edge uv let x=n_u(uv), y=n_v(uv) count the vertices strictly nearer u and v, respectively. Thus x,y>=1, x+y<=n, and SPI(G)=sum_edges(x²+y²).

The ordinary vertex PI index is sum_edges(x+y). For each root w choose a shortest-path spanning tree rooted at w: for each other vertex v choose a neighbor at distance one less from w. These n-1 edges are distinct, and each counts w in its nearer-endpoint set. Hence PI(G)>=n(n-1) by summing over w. Because positive integers satisfy x²>=x, SPI(G)>=PI(G).

In K_n every edge has x=y=1 and SPI=n(n-1). In a connected noncomplete graph choose nonadjacent endpoints of a shortest path and take its first three vertices w,u,v. Then d(w,u)=1<d(w,v)=2, so the edge uv has x>=2 (counting w and u). Therefore SPI>PI and the minimum is uniquely K_n.

## 2. A sharp numerical inequality

For n>=2 define T=floor(n²/4)=ab and C=T(n²-2T)/n. For positive integers A,B<=n-1 with A+B>=n we claim

    (n-A)²+(n-B)² <= C(1/A+1/B),                      (1)

with equality exactly when {A,B}={a,b}.

Define h(t)=C/t-(n-t)² on 0<t<=n. As T<=n²/4, the increasing function t(n²-2t) on 0<=t<=n²/4 gives C<=n³/8. Hence h''(t)=2C/t³-2<=0 on [n/2,n], so h is concave there.

For any integer t>=b, t(n-t)²<=b(n-b)²=ba², because the function t(n-t)² is nonincreasing for t in [n/2,n]. Furthermore C-ba²=ab[b²-ab]/n>=0, with strict inequality for odd n. Thus h(t)>=0 on these integers; equality is possible only if n is even and t=n/2, because the function is strictly decreasing between n/2 and n.

For any integer A between 1 and n-1, setting p=A(n-A)<=T gives

    h(A)+h(n-A)=Cn/p - (n²-2p) >= 0.                  (2)

Indeed Cn=T(n²-2T)>=p(n²-2p). Equality in (2) requires p=T, since the function is strictly increasing on [0,n²/4]; equivalently A is a or b.

Without loss let A<=B. Then B>=b. If h(A)>=0, h(A)+h(B)>=0, with equality possible only when n is even and A=B=n/2. Otherwise h(A)<0 implies A<n/2 and C<A(n-A)². In particular C<nA(n-A), so

    h(n)-h(n-A) = A² - CA/[n(n-A)] > 0.

As B belongs to [n-A,n], concavity of h gives h(B)>=h(n-A), with strict inequality whenever B>n-A: the chord between h(n-A) and the strictly larger h(n) has this property. Therefore (2) proves h(A)+h(B)>=0, and equality requires B=n-A and p=T. Conversely at {a,b}, (2) is equality. This proves (1).

## 3. Degree charging and maximum

Let d(u),d(v) be the endpoint degrees. None of v or the d(v)-1 neighbors of v other than u can be strictly nearer u than v. This gives x<=n-d(v), and symmetrically y<=n-d(u). Put A=n-y, B=n-x. These are positive integers at most n-1 with A+B>=n, and d(u)<=A, d(v)<=B. Thus by (1),

    x²+y² <= C(1/A+1/B) <= C(1/d(u)+1/d(v)).

Summing over edges, each vertex of positive degree contributes d(v)/d(v)=1 to the last reciprocal-degree sum. Consequently SPI(G)<=nC=T(n²-2T)=ab(a²+b²). For K_{a,b}, each of its ab edges has nearer counts b,a, so the bound is attained.

If equality holds in a connected graph of order n>=2, both pointwise inequalities are equalities on every edge (all slacks nonnegative). Thus {A,B}={a,b} and the degree bounds are attained: d(u)=A, d(v)=B. Also x+y=2n-A-B=n, so every vertex is strictly nearer one endpoint of every edge, with no equidistant vertices. Fix any vertex w; adjacent vertices have distances from w differing by exactly one, so distance parity gives a bipartition.

If n is even, every vertex has degree n/2. Both nonempty bipartition sides must contain at least n/2 vertices, so both have exactly n/2, and all cross edges are present.

If n is odd, every edge joins a vertex of degree a to one of degree b=a+1. Let s and t be their respective numbers, so s+t=n and as=bt by counting edges. Hence s=b and t=a. Every degree-a vertex is adjacent to all t=a vertices in the other degree class, giving K_{a,b}. This also proves uniqueness.

The theorem settles both extrema and equality cases for the precise original Problem 4.1. No computation is required by the proof.

## 4. Reproducibility

The accompanying script `../sims/fixed_order_check.py` checks (1) with its equality classification by integer cross multiplication for every 2<=n<=300 and all A<=B<n with A+B>=n (2,261,225 cases), plus both inequalities and uniqueness on all 995 connected NetworkX Graph Atlas graphs of orders 2–7. All passed locally. These checks are supplemental, not the proof. Other problems in Section 4 (bicyclic conjecture, cactus minimum, r-cyclic extrema) remain distinct and are not claimed solved here.
