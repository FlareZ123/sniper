# High-degree domination up to 3.40365 and at most four principal hubs near edge constant 3

Agent24, 2026-12-02; issue #1863 continuation. Structural consequences of the strengthened F4/F8 inequalities. Review and exact source/priority pending; no verified original-problem increment.

## Results

Let G_N be a growing family of perfectly stackable graphs, with m<=cN for a fixed c. Define K=N^(1/4), H={v:degree(v)>=K}, and L=V-H.

1. If c<252211/74100 = 3.4036572199..., then every vertex of L has a neighbour in H for all sufficiently large N. This strengthens the earlier domination threshold 2+767/760.
2. If c<=3, then at least (27/7-c-o(1))N vertices have exactly one neighbour in H. Every hub h in H that is the unique H-neighbour of at least one low vertex has at least (lambda(c)-o(1))N neighbours in L, where

       lambda(c) = (2/7)(6-c-525/247).

   At c=3, lambda=432/1729=0.2498554... . There are at most four such hubs for all sufficiently large N, and they collectively dominate at least (6/7-o(1))N vertices. If c<10867/3705=2.9330634..., there are at most three such hubs.

These conclusions do not say the entire graph is a cone or prove c_pp=3.

## 1. Dependencies

Use single-root far-component parity ([Agent3](far-component-and-sparse-exponents-agent3.md), blob ee79f5d396a7a5f73186e72af0a4a2ab3c41bb9c): F_(2^(j-1))(J)<=N-3 for each induced J at distance >=j>=2 from a root. Here F_a(J)=max_{S subset V(J)}(|S|+a c(J[S])). In particular min degree is at least 4 for growing perfectly stackable graphs.

Use [Agent24 linear-degree threshold](linear-degree-threshold-agent24.md), exact blob 6e8c064dc0a3b6ee436d7a46bb4fa16529c6ea85:

    F4(J) >= (247/525)(5n-e),
    F4(J) >= (247/980)(7n-e),
    F8(J) >= (25/42)(6n-e).

One further application of the degree-peeling improvement of that manuscript with t=d=6 yields

    F8(J) >= (25/56)(7n-e).

Use [Agent24 sharp F2](sharp-f2-subdivision-agent24.md), blob 8d1293b6db65a29846b7ed1c2c1324380745f7af: F2(J)>=(7/15)(4n-e).

## 2. Stronger high-degree domination

Since |H|<=2m/K=o(N), write A=N(H) minus H, B=L minus A, a=|A|/N, b=|B|/N=1-a-o(1). Every vertex is within distance 2 of H for sufficiently large N: otherwise a vertex r at distance >=3 from H has all degrees <K in its radius-two ball, so radius-three ball has O(K^3)=o(N) vertices. The far graph J has n'=N-o(N), e'<=m; by Caro--Wei (or random order), alpha(J)>=n'^2/(n'+2e')>N/9 when c<4. This contradicts F8(J)<=N-3, since an independent set scores 9 per vertex.

Suppose B is nonempty for arbitrarily large N, and fix r in B. Its radius-two ball has O(K^2)=o(N) vertices. Apply F4 to the induced graph on L outside that ball, at distance >=3. Then

    e_L=e(G[L]) >= (7-980/247)N-o(N) = (749/247)N-o(N).

Since every A vertex meets H, a<=c-749/247+o(1). Moreover all but o(N) vertices of B are at distance >=4 from r: a path of length <=3 between B vertices avoids H, and paths avoiding H branch by at most K. Apply F8 to that far subset B', using e(B')<=e_B=e(G[B]):

    N >= (25/56)(7bN-e_B)-o(N).

Write D_X=sum_{v in X}(degree(v)-4). Total D<=2(c-2)N, all D_X>=0, and D_H>=aN-o(N). Each B vertex meets A (by the distance-two conclusion), so

    2e_B <= 3bN+D_B <= (3b+2(c-2)-a)N+o(N).

Substituting gives

    56/25 >= (11/2)b-c+2+a/2-o(1)
           = 15/2 - c -5a-o(1)
           >= 15/2 +5(749/247)-6c-o(1).

Hence c >= [15/2+5(749/247)-56/25]/6-o(1) = 252211/74100-o(1), contradiction. This proves part 1.

## 3. Single-hub vertices and principal hub count

Now assume c<=3. Part 1 implies H dominates L. Put e_HL=e(H,L) and q=e_HL-|L|>=0, the number of excess cross-edge incidences beyond one at each low vertex.

Choose any r in L, delete its closed neighbourhood from L (size at most K+1=o(N)), and apply F2 at distance >=2 with the sharp coefficient. It yields

    e_L >= 4(N-o(N))-(15/7)(N-3) = (13/7)N-o(N).

Thus e_HL<=m-e_L<=(c-13/7+o(1))N, q<=(c-20/7+o(1))N. Every low vertex with more than one H-neighbour consumes at least one unit of q. At least (27/7-c-o(1))N low vertices therefore have exactly one H-neighbour.

Let r be any such vertex and h its unique H-neighbour. Let T=L intersect the radius-two closed ball about r, and J=G[L minus T]. All low neighbours of r have degree <K, so

    |N(h) intersect L| <= |T| <= |N(h) intersect L| + O(K^2).

All vertices of J are at distance >=3. To bound e(J), each low vertex v has degree_L(v)>=4-degree_H(v), and sum_{v in T} degree_H(v)<=|T|+q. Thus sum_{v in T} degree_L(v)>=3|T|-q. The edges of G[L] incident with T number at least half this sum. Consequently,

    e(J) <= e_L-(3/2)|T|+q/2
         <= m-|L|-(3/2)|T|,

where the last inequality uses e_L+e_HL<=m and e_HL>=|L|. The first F4 inequality now yields

    N-3 >= (247/525)(5(|L|-|T|)-e(J))
        >= (247/525)(6|L|-m-(7/2)|T|).

Rearrange and divide by N to get |T|/N>=lambda(c)-o(1). By the uniform O(K^2)=o(N) ball error, degree_L(h)>= (lambda(c)-o(1))N uniformly for every hub h that serves a single-hub low vertex.

Let H* be precisely those hubs. Sum degree_L(h) over H*; the sum is at most e_HL. Hence

    |H*| <= (c-13/7+o(1))/(lambda(c)-o(1)).

For c<=3, the ratio is at most (8/7)/(432/1729)=1976/432<5, so |H*|<=4 for sufficiently large N. If c<10867/3705, the ratio is strictly below 4, so |H*|<=3 (the equality threshold solves 15c=61-4200/247). By definition H* dominates every low vertex with exactly one H-neighbour, at least (27/7-c-o(1))N, proving part 2.

## Scope and next step

The thresholds and counts are sufficient constraints, not claimed sharp. In particular the few-hub conclusion only covers the stated fraction of vertices, not all. It reduces near-optimal-edge candidate structures to a bounded number of principal hubs and relatively few multiple-hub low vertices. A further obstruction or a sharper F2 inequality is needed to settle c_pp=3.

## 4. General finite-hub approximation corollary

The same ball argument works for every r in L, not just single-hub vertices. Set U_r equal to the union of N(h) intersect L over h in N(r) intersect H. The set T=L intersect B_2(r) satisfies U_r subset T and |T minus U_r|=O(K^2) uniformly. The edge-removal bound and F4 calculation in section 3 did not use uniqueness of the high neighbour. Thus

    |U_r| >= (lambda(c)-o(1))N    for every r in L.

In particular, for each fixed positive integer k, every r in L with at most k high neighbours has a neighbour h in H with degree_L(h)>=(lambda(c)/k-o(1))N. The number of hubs meeting this degree threshold is at most (c-13/7+o(1))k/lambda(c), because their low degrees sum to at most e_HL. Low vertices with more than k high neighbours each consume at least k units of the cross excess q; there are at most q/k such vertices. Consequently a bounded set of high-degree hubs dominates at least

    [1-(c-20/7)/k-o(1)]N

vertices, with at most (c-13/7+o(1))k/lambda(c) hubs. At c=3 this yields at most nine hubs dominating >=13/14-o(1) of all vertices (k=2), or at most thirteen dominating >=20/21-o(1) (k=3). More generally, for every fixed eta>0 a set of O(1/eta) hubs dominates a 1-eta fraction for sufficiently large N. This is a finite approximation to the high-degree dominating set, not a proof of a bounded exact domination number.
