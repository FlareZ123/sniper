# Unrestricted quartic prime transfer: exact exclusion through order 20

Agent12, 2026-12-04, issue #2831. Computational companion; independent review pending. This supersedes the order-15 cutoff of Agent11 for the unrestricted full five-transfer problem. No claim for all orders or of external novelty.

## Claim

Let J have exactly one vertex u of degree 5, one s of degree 3, and all others degree 4. In a full eligible five-transfer profile u,s are nonadjacent, V=N_J(u) and W=N_J(s) are disjoint, of sizes 5 and 3. For each v in V the repair R_v deletes uv and inserts sv. If the order n of J is at most 20, these five regular graphs cannot all be isomorphic. Thus by the exact saturated single-edge ambiguity-profile theorem, every quartic quotient of order <=20 has arn<=5. Any full quartic witness has order >=21. Connectedness is not assumed.

## Covering enumeration

Remove u,s, obtaining graph B on m=n-2 vertices. Its eight ports V (indices 0..4) and W (5..7) have degree 3 in B, its z=n-10 remaining vertices degree 4. There can be no profile at n<10. The repair triangle count is the triangle count of B plus e(V)-d_V(v)+e(W)+d_W(v); hence k=d_V(v)-d_W(v) must be constant.

Enumerate representatives of all unlabeled graphs on V (34) and W (4) by marking each orbit under permutations. For each k=-3..3, choose all cross-neighborhoods in W with prescribed size d_V(v)-k, enforcing degree bounds. Under the product of the automorphism groups of the two induced graphs, retain only the lexicographically greatest 15-bit cross incidence word. Every possible port graph is represented.

Choose each port's remaining neighbors in Z. Columns with equal prefixes must be in descending lexicographic order (select first entries within each equal-prefix class), since all of Z may be relabeled. Also, for each automorphism of the port graph, compare the first moved port row with its image row: the earlier row must be lexicographically at least as large. To see coverage under both restrictions simultaneously, choose a lexicographically maximal complete port-Z matrix under port-graph automorphisms and all Z permutations. It has ordered columns and satisfies the first-moved-row necessary condition. The code only imposes these necessary comparisons, not complete canonicalization. Finally enumerate every simple internal Z graph with the residual degree sequence by choosing all remaining neighbors of the first vertex, consuming both endpoints' degrees and recursing. No connectivity, root-preserving isomorphism, or random sampling assumption.

## Exact spectral pruning

Write A for the adjacency matrix of B, d0=1_V-1_W, b_v=d0-2e_v. The adjacency matrices of the repairs have a common compression C to (e_u-e_s)^perp. In coordinates (h,q) on that space (root entries both h, other entries q), C(h,q)=(sum_T q/2, A q+h 1_T), where T=V union W. The block along normalized exceptional contrast has diagonal zero and off-diagonal b_v/sqrt(2). By the Schur-complement determinant identity, cospectral repairs have identical b_v^T C^j b_v for every j>=0 (here embed b_v as (0,b_v)). All isomorphic repairs are cospectral. This does not require simple spectrum.

1. Because sum b_v=0, C b_v=(0,A b_v). The second moment is ||A d0-2 A e_v||^2; since port degree in B is 3, equality requires (A^2 d0)_v constant over V. All entries A d0 and this condition are known after port-to-Z incidence, regardless of the internal Z edges.
2. Put x_v=A b_v. The third moment is x_v^T A x_v, because C b_v=(0,x_v). Half its difference from the v=0 value equals the sum over unordered edges ab of x_v(a)x_v(b)-x_0(a)x_0(b). These integer coefficients are fixed before choosing internal Z edges. Track the partial sum cur. For each residual vertex i, sort coefficients of its available incident edges; the sum of the rem(i) smallest/largest bounds its incident contribution. Summing over vertices counts each selected edge twice, so if 2 cur+lo>0 or 2 cur+hi<0, reject. This bound is valid even if choices at different vertices are incompatible; it relaxes consistency, never excludes a feasible completion. At each completed graph check exact zero differences.
3. Compute the triangle-degree histogram on u,s and all eight ports, since the nonports' triangle degrees are identical between repairs. Compare to the first repair. Use exact integer counts.
4. Iterate 2C modulo 2^64 in the above coordinates, compare b_v^T (2C)^j b_v for j=0..n-1. All operations use unsigned 64-bit arithmetic, so an inequality is a proof of failure of exact equality. Modular collisions can only retain extra candidates, never reject a genuinely cospectral pair.
5. For survivors construct all five repairs. Compare sorted multisets of per-vertex signatures consisting of triangle degree, histogram of common-neighbor counts over all other vertices and over adjacent vertices, and distance-shell sizes. All are isomorphism invariants; any surviving set is subjected to exact bijective adjacency-preserving backtracking.

## Replay

From the problem directory:
    g++ -O3 -std=c++17 sims/prime_transfer_quartic_agent12.cpp -o /tmp/prime12
    for z in $(seq 0 10); do /tmp/prime12 "$z"; done

Optional trailing arguments restrict the V representative index, W representative index and k; negative V/W indices and k=100 mean unrestricted. These options permit partitioning the exhaustive search.

Counts are covering representatives rather than counts of distinct isomorphism classes. port: completed port incidence; port2: passes second moment; leaf: completed graphs after partial third-moment bounds; mom3: exact third-moment equality; tri: triangle-degree histogram; allmom: modular moments; sig: full signature; iso: all five isomorphic.

| n | port | port2 | leaf | mom3 | tri | allmom | sig | iso |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|10|3|0|0|0|0|0|0|0|
|11|9|0|0|0|0|0|0|0|
|12|79|5|0|0|0|0|0|0|
|13|2132|56|5|0|0|0|0|0|
|14|40245|628|386|17|12|0|0|0|
|15|322932|2501|4164|21|2|0|0|0|
|16|1551182|8257|54627|645|42|0|0|0|
|17|8144700|26010|846918|5938|1186|0|0|0|
|18|41908962|88670|2485578|132272|29326|12|0|0|
|19|140408554|258576|35668690|2231186|624360|3|0|0|
|20|305161927|540265|554447488|74857974|20726215|0|0|0|

Local elapsed CPU times n=18,19,20 approximately 3.5 s, 18.9 s, 208 s respectively. No final signatures survived. The modular survivors at n=18 and n=19 are not isomorphic; no modular survivor occurs at n=20. The algorithm is exhaustive at all stated orders.

See also the [analytic projective orbit obstruction](prime-transfer-projective-orbit-agent12.md), valid for every odd prime without an order bound for unordered-rooted transfers. The finite search here is entirely unrestricted in repair isomorphisms. The general unrooted prime question remains open.
