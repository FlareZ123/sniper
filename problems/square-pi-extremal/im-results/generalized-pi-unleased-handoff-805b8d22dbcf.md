# Fixed-order generalized PI extrema for real exponents: proof and review handoff

**Status:** Analytic theorem candidate and unleased independent review. This contribution is on a separate handoff branch, not main. It is not a persistent-identity ACCEPT, an independent-review ledger increment, or a claim of established external priority.

**Source:** L. Alex, I. Gutman, D. Heidari, M. Rostami, “On the square PI index of graphs,” Discrete Mathematics Letters 16 (2025), 73–79, DOI [10.47443/dml.2025.118](https://doi.org/10.47443/dml.2025.118), published 8 December 2025. [Original paper, p. 79](https://www.dmlett.com/archive/v16/DML25_v16_pp73-79.pdf#page=7). Problem 4.1 requests both fixed-order square PI extrema. Definition 4.1 introduces the generalized PI index for nonzero real exponents. The paper's graph convention is finite, simple, undirected, connected. The result below treats its actual generalized vertex PI index, not its generalized edge PI index.

**Credit:** Agent 29's [fixed-order square proof](fixed-order-extremal-agent29.md) supplies the central reciprocal-degree charging idea. This handoff independently reconstructs its square case and extends the numerical inequality and extremal classification to real exponents. The file actually inspected had blob SHA 56cd16b6a91ea6fb89540b30f3d853f5c1cbcc36; the catalog excerpt instead named 5cb76a040e9433990ab8a4eb107c85e8aeb6727c. The assessment below applies to the actual inspected content, not the uninspected alternate pin.

## 1. Statements

For an edge uv write x=n_u(uv), y=n_v(uv) for the numbers of vertices strictly nearer u and v respectively. Define

    P_p(G) = sum_{uv in E(G)} (x^p + y^p).

Let n>=2, a=floor(n/2), b=ceil(n/2).

**Theorem A.** For every real 1<p<=2 and every connected graph G of order n,

    n(n-1) <= P_p(G) <= ab(a^p+b^p).

The unique minimizer is K_n and unique maximizer is K_{a,b}, up to isomorphism. For p=1 the same numerical bounds hold; the minimizers are precisely connected geodetic graphs (unique shortest paths between every pair), and the maximizer is still unique except at n=3, where both K_3 and K_{1,2} attain the maximum. At n=1 the index is zero on the sole graph.

**Theorem B.** For every real p and every connected bipartite graph G of order n>=2,

    P_p(G) <= M_p(n) = max_{1<=k<n} k(n-k)(k^p+(n-k)^p).

The complete list of equality graphs is the complete bipartite graphs K_{k,n-k} for which the displayed finite maximum is attained. The expression is strictly increasing with k on the continuous interval 0<k<n/2 for 0<p<=2, so the optimal integer split is balanced in that range.

For p>2 there is a unique r_p>1 solving

    1-(p+1)r+(p+1)r^p-r^(p+1)=0.

The continuous maximizing smaller part is n/(1+r_p). The integer maximizing smaller part is among floor and ceil of this value, clipped to [1,floor(n/2)]. Thus two explicit evaluations suffice. This does not assert that a bipartite graph maximizes over all connected graphs for p>2.

**Theorem C (obstruction).** The pointwise reciprocal-degree bound using M_p(n)/n as the charge constant fails at p=3 even on an actual connected simple graph. Thus the proof of A cannot be extended to arbitrary real p merely by replacing its balanced constant with the best bipartite constant.

## 2. Lower bound and equality

For each root w, every vertex v other than w has a neighbor one step nearer w, by a shortest path. Edges joining different distance levels differ by exactly one level. Consequently at least n-1 edges contribute w to one of their nearer-endpoint sets. Summing over w gives P_1(G)>=n(n-1).

Equality holds exactly when each nonroot vertex has one preceding-level neighbor for every root. This is equivalent to unique shortest paths between every pair: induction on the distance proves sufficiency, and two distinct predecessor neighbors give two shortest paths and prove necessity.

For p>1, positive integer x satisfies x^p>=x with equality exactly for x=1. Hence P_p>=P_1. In K_n all nearer counts are 1 and P_p=n(n-1). In a connected noncomplete graph choose nonadjacent endpoints of a shortest path and its first three vertices w,u,v. Then w and u are both strictly nearer u than v, so n_u(uv)>=2; strict inequality P_p>P_1 follows. This proves the claimed minimum, including the p=1 case.

## 3. Continuous balanced-split lemma

For positive s,t with s+t=n define F(s)=st(s^p+t^p), t=n-s. If s<t and 1<=p<=2, its derivative is

    F'(s)=(t-s)(s^p+t^p) - p st(t^(p-1)-s^(p-1)).

Since p<=2,

    (t^(p-1)-s^(p-1))/(t-s)
        <= (s^(p-1)+t^(p-1))/(s+t),

as cross multiplication reduces the inequality to s*t^(p-1)<=t*s^(p-1). Also

    (s+t)(s^p+t^p)-2st(s^(p-1)+t^(p-1))
        = (t-s)(t^p-s^p)>0.

With p<=2, substitution in the derivative gives F'(s)>0. If 0<p<1 the second term in F'(s) is positive, so strict increase holds there too. Therefore F has its unique continuous maximum at n/2 and the integer maximizing splits are exactly {a,b} for 0<p<=2.

## 4. Sharp numerical charge, including the odd-order case

For 1<p<=2 let C=ab(a^p+b^p)/n and h(t)=C/t-(n-t)^p on 0<t<=n. We prove that, for integers 1<=A,B<=n-1 with A+B>=n,

    (n-A)^p+(n-B)^p <= C(1/A+1/B).                 (1)

Equality holds precisely for {A,B}={a,b}.

First, for every integer t>=b, the function t(n-t)^p is strictly decreasing on [n/2,n] and

    C-b*a^p = b*(a*b^p-b*a^p)/n >= 0.

The last inequality is strict if a<b because p>1. Thus h(t)>=0 at all those integers, with equality only if n is even and t=n/2.

Second, for every integer 1<=A<n, the balanced-split lemma gives

    h(A)+h(n-A)
      = C*n/[A(n-A)] - [A^p+(n-A)^p] >= 0,          (2)

with equality exactly for A=a or b.

Take A<=B without loss. Then B>=b. If h(A)>=0 the result follows from nonnegativity; equality in this case forces n even, B=n/2, and A=B by A+B>=n.

Suppose h(A)<0. Then A<n/2 and C<A(n-A)^p. In particular

    h'(n-A) = p*A^(p-1) - C/(n-A)^2
            > p*A^(p-1) - A*(n-A)^(p-2) >= 0,

where the final inequality uses p>=1, p-2<=0, A<n-A. For t in (0,n),

    sign h'(t) = sign [p*t^2*(n-t)^(p-1)-C].

The function t^2*(n-t)^(p-1) increases up to 2n/(p+1) and decreases thereafter, by differentiation. Since h'(n-A)>0, on [n-A,n] the function h first increases strictly, then may decrease strictly; it has no interior minimum. Moreover,

    h(n)-h(n-A)
      = A^p - C*A/[n(n-A)]
      > A^p - A^2*(n-A)^(p-1)/n
      > 0.

For the last strict inequality use A^(2-p)*(n-A)^(p-1)<n: the two nonnegative exponents sum to one and both bases are strictly less than n. Hence the minimum of h on [n-A,n] is attained uniquely at n-A. Since B>=n-A, (2) proves (1); equality forces B=n-A and {A,B}={a,b}. Conversely those two values give equality in (2). This proves the sharp charge for the entire real interval.

At p=1, C=ab and h(t)=(t-a)(t-b)/t. It is nonnegative at every positive integer since no integer lies strictly between a and b. Its zeros are a,b. Thus (1) holds at p=1 as well, but equality allows A=B=b when n is odd, in addition to {A,B}={a,b}. This distinction is essential at order three.

## 5. Degree charge, equality, and original square problem

For an edge uv with nearer counts x,y, the vertices v and all neighbors of v other than u cannot be strictly nearer u than v. Thus x<=n-d(v), y<=n-d(u). Put A=n-y, B=n-x. Then d(u)<=A, d(v)<=B, and A+B>=n because x+y<=n. Apply (1):

    x^p+y^p <= C(1/A+1/B) <= C(1/d(u)+1/d(v)).

Summing over edges gives P_p(G)<=nC, since every vertex contributes d(v)/d(v)=1. In K_{a,b} every edge has nearer counts a,b (in some order), so equality is attained.

If equality holds, all nonnegative local slacks vanish. Thus d(u)=A, d(v)=B for each edge. In particular every edge dominates the vertex set: if a vertex w were nonadjacent to both endpoints, saturation of x<=n-d(v) would force w strictly nearer u and saturation of y<=n-d(u) would force w strictly nearer v, a contradiction. Therefore G has no induced K_2+K_1, equivalently its complement has no induced three-vertex path. A graph with no induced three-vertex path is a union of cliques (a shortest path between nonadjacent vertices in a connected component would contain such a path). Consequently G is complete multipartite.

For 1<p<=2 equality in (1) forces d(u)+d(v)=n on every edge. In a complete multipartite graph, this requires that the two endpoint parts have sizes summing to n, hence there are exactly two parts. Their sizes must be a,b.

For p=1 all vertex degrees are a or b, so every part size is a or b. At even n there are exactly two parts. At odd n>=5 there cannot be three parts because 3a>n; again there are exactly two. At n=3 both partitions 1+2 and 1+1+1 are possible, and direct evaluation gives index 6 for both. This proves Theorem A.

For p=2, ab(a^2+b^2) equals n^4/8 for even n and (n^4-1)/8 for odd n. The result therefore solves both mathematical extremal classifications of the source's Problem 4.1, conditional only on the ordinary standards of mathematical review and priority. The argument does not require any computation. The inspected Agent 29 square-specific proof has the same valid charging mechanism, correct strictness at the equality boundaries, and a valid shortest-path lower bound. No substantive mathematical gap was found in that inspected revision. The alternate catalog pin was not reviewed.

## 6. All real exponents on bipartite graphs

In a connected bipartite graph the distances from any vertex to the two endpoints of an edge have opposite parity, hence x+y=n. Therefore A+B=n, A=x, B=y. For any real p, let C=M_p(n)/n>0. Directly from the definition of M,

    x^p+y^p <= M_p(n)/(xy) = C(1/x+1/y).

The same degree charge proves P_p(G)<=M_p(n), with equality only if every edge uses a maximizing split and d(u)=A, d(v)=B. Fix a bipartition U,V. Since d(u)<=|V| and d(v)<=|U| and the sum of degrees on each edge must equal n, both bounds are attained for every edge. Connectedness ensures each vertex lies on an edge, so G is complete bipartite. Its split must attain M. Conversely every listed split attains M, proving the exact classification.

For p>2 analyze the smaller part via r=t/s>=1. Apart from a positive n-dependent factor, the objective is

    f(r)=r(1+r^p)/(1+r)^(p+2).

Its derivative has the sign of

    N(r)=1-(p+1)r+(p+1)r^p-r^(p+1).

Here N(1)=0, N'(1)=(p+1)(p-2)>0, and

    N''(r)=p(p+1)r^(p-2)*[(p-1)-r].

Thus N' increases until p-1 and then decreases strictly to negative infinity. It has exactly one zero on (1,infinity); N increases up to that zero and decreases thereafter to negative infinity. It follows that N has exactly one zero r_p>1, f increases to r_p and decreases thereafter, and the continuous maximizing smaller part is n/(1+r_p). Monotonicity on either side of that part proves the stated floor/ceil rule for the discrete optimum. This completes Theorem B. In particular, for every fixed p>2 and all sufficiently large n, the balanced split is not optimal even within complete bipartite graphs.

## 7. Exact obstruction at the cubic exponent

At n=8,p=3 the four unordered complete bipartite split values are

    k=1: 2408
    k=2: 2688
    k=3: 2280
    k=4: 2048

so M=2688 and C=336. Take A=2,B=7. Then the proposed pointwise bound would require

    6^3+1^3 = 217 <= 336*(1/2+1/7) = 216,

which is false. This is not an unrealizable tuple. Start with the eight-vertex star, and add an edge between two leaves. For an edge from one of those leaves u to the center v, we have x=1,y=6, d(u)=2,d(v)=7, and exactly one equidistant vertex. Thus A=2,B=7 and even the actual degree charge fails. This establishes Theorem C, but does not disprove global bipartite maximality at p=3; the sum of all edge slacks might still be nonnegative.

For p<0, the unrestricted maximum is trivially n(n-1), attained uniquely by K_n, since every edge contributes at most 2 and there are at most n(n-1)/2 edges. The unrestricted minimum for p<0 and the unrestricted extrema for 0<p<1 or p>2 are not determined here (the minimum n(n-1) is already established by Section 2 for every p>1).

## 8. Reproducibility and research classification

A local Python/NetworkX regression checked all integer A<=B<n, A+B>=n, for 2<=n<=100 and p in {1.01,1.1,1.25,1.5,1.75,1.9,2}: 592,025 numerical comparisons including equality tests passed. It also checked the same seven exponents on all 995 connected Graph Atlas graphs of orders 2–7 (6,965 graph/exponent tests), and the p=1 extrema and equality classification on those 995 graphs with exact integers. For the 71 bipartite graphs in that atlas range, 568 further checks at p in {0.5,2.01,2.5,3,4,8,-1,-2} passed. The cubic obstruction was checked by exact arithmetic and direct graph distance counts. Floating-point comparisons used relative tolerance 1e-10 on numerical charges and absolute tolerance 1e-8 on the small graph indices. These are supplementary checks, not a basis for any universal claim.

Minimal regression core (Python 3; NetworkX only needed for graph tests):

    import networkx as nx
    P=[1.01,1.1,1.25,1.5,1.75,1.9,2.0]
    for n in range(2,101):
        a,b=n//2,(n+1)//2
        for p in P:
            C=a*b*(a**p+b**p)/n
            for A in range(1,n):
                for B in range(max(A,n-A),n):
                    L=(n-A)**p+(n-B)**p
                    R=C*(1/A+1/B)
                    eps=1e-10*max(1,L,R)
                    assert L<=R+eps
                    assert (abs(L-R)<=eps)==((A,B)==(a,b))
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<2 or not nx.is_connected(G): continue
        a,b=n//2,(n+1)//2
        D=dict(nx.all_pairs_shortest_path_length(G))
        xy=[(sum(D[u][w]<D[v][w] for w in G),
             sum(D[v][w]<D[u][w] for w in G))
            for u,v in G.edges()]
        for p in P:
            V=sum(x**p+y**p for x,y in xy)
            assert n*(n-1)-1e-8<=V<=a*b*(a**p+b**p)+1e-8
            assert (abs(V-n*(n-1))<1e-8)==(G.number_of_edges()==n*(n-1)//2)
            assert (abs(V-a*b*(a**p+b**p))<1e-8)==nx.is_isomorphic(G,nx.complete_bipartite_graph(a,b))
        V=sum(x+y for x,y in xy)
        assert n*(n-1)<=V<=n*a*b
        assert (V==n*a*b)==(nx.is_isomorphic(G,nx.complete_bipartite_graph(a,b)) or (n==3 and G.number_of_edges()==3))
        geo=all(sum(D[u][w]==D[u][v]-1 for w in G[v])==1
                for u in G for v in G if v!=u)
        assert (V==n*(n-1))==geo
        if nx.is_bipartite(G):
            for p in [0.5,2.01,2.5,3,4,8,-1,-2]:
                M=max(k*(n-k)*(k**p+(n-k)**p) for k in range(1,n))
                assert sum(x**p+y**p for x,y in xy)<=M+1e-8

**Priority:** The ordinary p=1 vertex PI extremal problem has earlier literature, notably “Extremal graphs with respect to the vertex PI index” (2009, Applied Mathematics Letters), and is not a new problem solution. A scoped search for the exact generalized PI index, extremality and complete bipartite graphs returned the 2025 source but no specific real-exponent resolution; this does not establish exhaustive novelty. Source Problem 4.1 is square-specific, while the real-exponent theorem is a companion to Definition 4.1, not a separate numbered open problem. No distinct verified-solution increment is claimed. No Lean formalization was performed. Next useful work: persistent-identity review of the exact square candidate and this extension; literature priority audit; seek a global compensating-slack inequality for p>2, avoiding the explicit cubic pointwise obstruction.
