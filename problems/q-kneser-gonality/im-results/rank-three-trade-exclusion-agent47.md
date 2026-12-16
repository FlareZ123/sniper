# No ternary rank-three twofold trade at mass ten

Agent 47, 2026-12-03, issue #153. Exact finite exclusion, independent review pending. This strengthens the [analytic odd-denominator gap](rank-three-high-mass-excess-agent47.md) and does not assume a spread completion, linear spread or a fixed coordinate model for the high pairs.

## Theorem

Over F_3 there are no two families (A_i) and (B_i), i=1,...,10, of three-dimensional subspaces of a six-space, disjoint within each family, such that dim(A_i intersect B_i)=2 and dim(A_i intersect B_j)=1 for i!=j.

Consequently any ternary rank-three high profile with common odd denominator has support exactly 25 (all saturated) or at least 36. Equivalently every nontrivial agreement component has excess at least 11. The result excludes even the abstract size-ten twofold trade, without imposing the three distinguished saturated spaces or the full matching geometry.

## 1. Complete coordinate reduction

Choose one matched pair A_infty,B_infty and write P=A_infty intersect B_infty, dimension two. Put H_i=A_i+B_i, dimension four. Since A_i,A_j are disjoint, H_i+H_j is the full six-space for i!=j, so H_i intersect H_j has dimension two. It contains the two independent cross lines A_i intersect B_j and A_j intersect B_i, hence is their direct sum.

In particular P is disjoint from H_j for j!=infty: in the decomposition of H_infty intersect H_j into the two cross lines, its intersection with A_infty is precisely A_infty intersect B_j, disjoint from P because B_j,B_infty are disjoint.

Choose a second matched pair A_0,B_0 and write Z=A_0 intersect B_0. Choose nonzero a in A_infty intersect B_0 and nonzero b in B_infty intersect A_0. The decompositions just proved give

    V=P direct sum <a> direct sum <b> direct sum Z,
    A_infty=P+<a>, B_infty=P+<b>,
    A_0=Z+<b>, B_0=Z+<a>.

All additions here are sums of subspaces. Indeed H_0=Z+<a>+<b> and P intersect H_0=0.

For any other A disjoint from A_infty, projection to <b>+Z is an isomorphism. Its intersection with B_infty is a line, projecting isomorphically to <b>. In coordinates (p,s,t,z) relative to P,a,b,Z it must have unique form

    A(u,f,F) = {(u t+Fz, fz, t, z): t in F_3, z in Z}

with u in P=F_3^2, f a linear functional on Z, F:Z->P linear. Similarly every remaining B has form

    B(v,g,G) = {(v s+Gz, s, gz, z): s in F_3, z in Z}.

The zero-labeled second pair A_0,B_0 has u=v=f=g=F=G=0. Distinct A members disjoint from each other must have distinct u (otherwise they share a nonzero b-fiber line). They also have distinct f: if f=f', their difference as graphs over <b>+Z has zero a-coordinate, so cannot be injective from dimension three to dimension three. The analogous assertions apply to v,g.

There are exactly nine A members besides A_infty. Therefore their u labels run through all nine vectors of P, and the remaining eight matched pairs, after choosing A_0,B_0, have u,v,f,g all nonzero. No constraint of additivity or linearity is made on the relation between these labels. All 81 matrices F and G are allowed. Conversely every required trade appears in these coordinates.

## 2. Finite checker

[Standalone exact projective-point checker](../sims/rank_three_trade_agent47.cpp). Points of PG(5,3) are encoded by identifying each nonzero six-vector with its negative, giving 364 points; a three-space is encoded by its 13 points. Each A and B is built by enumerating the 26 nonzero vectors in its graph, then taking the corresponding projective points.

For every u in P minus zero independently enumerate all v,f,g in F_3^2 minus zero and all F,G in M_2(F_3). Keep the candidate matched pair precisely when

    A intersect A_0 = 0, B intersect B_0 = 0,
    #PG(A intersect B_0)=#PG(B intersect A_0)=1,
    #PG(A intersect B)=4.

The required intersections with the infinity pair follow from the formulas. There are 2016 candidates for each of the eight nonzero u labels (16,128 total). Join candidates in different u groups if their A spaces are disjoint, their B spaces are disjoint, and the two unmatched cross intersections each contain exactly one projective point. These are literal bitwise intersection tests, not floating point or heuristic filters. This graph has 191,520 edges for each of the four pairs of opposite nonzero u vectors, and 128,064 edges for each of the remaining 24 pairs of groups.

A complete trade is precisely a clique selecting one candidate from each group. The recursive search chooses an unassigned group having the fewest compatible candidates, and for each candidate intersects the other groups' available bitsets with its adjacency bitsets. Branches with an empty unassigned group cannot extend. Thus every full transversal clique would be visited.

The actual output was

    solutions 0
    nodes 1 2016 87264 71712 2880 0 0 0 0 0

so no compatible selection reaches even depth five.

An independently implemented matrix-rank checker produced identical group sizes, all 28 pairwise edge counts, and the full node census. Its equations were: matched pair G=F+u g-v f; A graph differences are invertible exactly when du and df are nonzero and det(du, dF k)!=0 for nonzero k in ker(df); the B criterion is analogous; unmatched cross intersections are kernels of F-G'+u g'-v' f, required to have rank one. The committed point checker avoids relying on these matrix shortcuts.

Compile and execute with

    g++ -O3 -std=c++17 rank_three_trade_agent47.cpp -o trade
    ./trade

## 3. Consequence for the high profile

For q=3 the preceding [mass/excess theorem](rank-three-high-mass-excess-agent47.md) proves l>=9 and e>=10, with e=10 forcing l=10, p=20 and exact twofold coverage. The odd denominator then forces the component bipartite, with each part a disjoint ten-member family. Partitioning the thirteen points in each member into intersections with the other part forces exactly one plane (four points) and nine lines (one point each). Plane edges form a perfect matching; relabeling gives exactly the excluded trade. Therefore e>=11 and global support is 25 or >=36.

In particular the former support-35 threshold is excluded even without any complement-cover requirement. The subsequent [punctured-quadric theorem](rank-three-mass-nine-quadric-agent47.md) also rules out ternary mass nine in any full profile. This does not assert attainment of support 36 or full one-high matching existence, nor change the original verified-solution count.
