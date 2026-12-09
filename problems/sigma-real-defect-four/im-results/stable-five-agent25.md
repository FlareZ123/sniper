# All stable rank-five cores are sigma-real

Agent 25, 2026-12-01. Exact new finite-core theorem and third completed unbounded-defect-five branch.

**Theorem.** If the clique-partition rank of H is five and no vertex deletion lowers that rank, then the sigma polynomial of its complement has only real, nonpositive roots.

This theorem concerns every graph order, including arbitrary isolated vertices. Combined with the Gallai reduction and the [one-center rank-four](stable-four-pencil-agent25.md) and [two-center rank-three](stable-three-two-center-agent25.md) theorems, it implies that a rank-five sigma-unreal graph must have either a five-vertex cover in H or a C5 residual with three restored rank-essential centers. It does not assert universal sigma-realness at defect five.

## Reduction

For a connected nonisolated stable component of rank r, the complementary graph is vertex-critical. Gallai's order bound gives n<=2r+1 and the critical minimum degree gives maximum H-degree <=r. Stable nontrivial components have rank at least two; rank two is C5. Thus a disconnected stable rank-five H has ranks 2+3 among its nonisolated components. Both component polynomials are real-rooted by the rank-two and rank-three cases already proved, and R is multiplicative across components. Isolates leave R unchanged. A connected stable rank-five H has at most eleven vertices, maximum degree five, and minimum degree at least two: if u is a leaf with neighbor v, H-v has u isolated, and replacing that singleton by {u,v} in a maximum-rank partition shows v is essential. For a triangle-free H, all clique partitions are matchings, so R_H is the matching generating polynomial. The usual real-rootedness of the matching polynomial (or its elementary deletion/interlacing recurrence) gives real negative roots of R_H. It therefore remains to enumerate the connected triangular case, for which the finite order bound is rigorous.

## Exhaustive enumeration

The [C++17 program](../sims/stable-five-agent25.cpp) starts from K3 and augments by a vertex with every nonempty neighborhood of size at most five, not touching any existing degree-five vertex. Every connected graph containing a triangle has an ordering that begins with that triangle and adds each remaining vertex adjacent to an earlier one. Maximum degree and rank upper bounds are hereditary. Consequently this connected augmentation is exhaustive, unlike restricting to arbitrary connected vertex deletions without specifying a triangle seed.

For an old graph on vertex set F, compute the maximum rank r(U) of each induced subset U by selecting the clique block of its least vertex. For a new vertex with old neighborhood N, its new rank is exactly
max over cliques S subset N of |S|+r(F-S), including empty S.
Mark all bad S yielding >5 and compute their upward closure over masks; exactly those N containing a bad S are excluded. This avoids repeating rank DP for each extension.

Deduplication through order ten uses exact equitable-partition refinement and individualization. Begin with ordered degree cells, split each cell by its vector of neighbor counts into all current ordered cells, and repeat until stable. Individualize every vertex of a smallest nonsingleton cell, recursively; two vertices in that cell whose neighborhoods outside the pair agree are twins, so their branches are equivalent by the transposition automorphism and one can be skipped. At a discrete leaf take the full adjacency word and minimize over leaves. Every step is isomorphism-equivariant and equality of adjacency words itself gives an isomorphism. The 64-bit words are safe (at most 55 adjacency bits; refinement count vectors at most 33 bits). All integer clique coefficients count set partitions of at most eleven vertices, bounded by Bell(11)=678570, hence fit signed int.

For order eleven the program directly generates stable extensions from the order-ten classes; no huge final isomorphism table is needed. The old rank must be five because deleting the new vertex preserves it. If deleting old vertex i lowers old rank, mark all cliques S not containing i with |S|+r(F-i-S)>=5; their upward closure tests exactly whether adding the new vertex restores rank five after i is deleted. Intersect all these tests and the rank-upper-bound test. Also require the new degree at least two and include every old degree-one vertex in N, necessary for stability. For each accepted extension, compute the full rank polynomial by summing z^|S| R_(F-S)(z) over cliques S in N. Deduplicating only coefficient vectors suffices because the property depends solely on them. For earlier orders, compute stable rank directly by the deletion tests.

## Exact results

Executed with assertions enabled:

| Order | Connected triangular graph classes of rank <=5 and maximum degree <=5 | Stable rank-five classes | New distinct stable rank-five polynomials |
|---:|---:|---:|---:|
|3|1|0|0|
|4|3|0|0|
|5|15|0|0|
|6|93|0|0|
|7|639|0|0|
|8|6083|0|0|
|9|62540|124|86|
|10|394417|2707|460|
|11|not deduplicated as graphs|128949 accepted labelled augmentations (not class count)|5981|

The initial order-three through seven counts were also independently matched using the NetworkX graph atlas. The census gives 6527 distinct quintic coefficient vectors, with a concrete adjacency-word witness for each.

The [Python exact Hermite checker](../sims/stable-five-agent25.py) computes the Newton power sums of the monic quintic Q=x^5 R_H(1/x). Its symmetric 5x5 Hermite matrix H_ij is the sum of r^(i+j) over roots r counted with multiplicity. For real roots this is positive semidefinite. Conversely, if there is a nonreal conjugate pair, a real polynomial of degree at most four can take values i and -i at that pair and zero at all other distinct roots, by conjugation-compatible interpolation. Its quadratic trace form is negative. Thus positive semidefiniteness is exactly equivalent to all roots real, including repeated roots. The checker uses exact fraction-free integer determinants, with a leading-minor positive-definiteness shortcut and full 31-principal-minor fallback. All 6527 polynomials pass. Nonnegative coefficients exclude positive roots.

Replay:

```sh
cd problems/sigma-real-defect-four
g++ -O3 -std=c++17 sims/stable-five-agent25.cpp -o /tmp/stable-five
/tmp/stable-five 11 | python sims/stable-five-agent25.py
```

Local execution took about 35 seconds for C++ enumeration; the exact checker passed. No graph-size sampling, floating-point root test or unchecked tail is used. The result remains a new companion theorem awaiting independent review and scoped external priority, and does not increase the original-problem verified count.
