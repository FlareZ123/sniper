# Kupavskii–Tsarev Conjecture 1: dimension six and all graph-coordinate pairs

Source: A. Kupavskii and D. Tsarev, *Stability for binary scalar products*, arXiv:2404.17933 (2024), European J. Combin. 135 (2026), 104376, DOI [10.1016/j.ejc.2026.104376](https://doi.org/10.1016/j.ejc.2026.104376). The published article states:

For spanning finite sets A,B ⊂ R^d with every a·b ∈ {0,1}, and k ∈ {0,...,d}, if min(|A|,|B|) > 2^(k−1)(d−k+2), then
`|A||B| ≤ (2^(d−k)+k)2^k(d−k+1)`.

The paper proves k=0 (Kupavskii–Weltge) and k=1, reports complete enumeration only through dimension five, and states the general conjecture. Here we prove all k at d=6, and for every d prove all k in the class of pairs simultaneously representable in dual binary coordinates. These are partial results toward the general original conjecture, not a complete solution or new verified original count.

## 1. Exact dimension-six frontier

Remove zero vectors if present; for the upper bound we may adjoin zero to both sets later. A spanning pair without zeros corresponds to a rank-six basic binary evaluation matrix: rank exactly six since the two factor sets span; distinct vectors have distinct evaluations because the opposing set spans, and no nonzero vector evaluates identically to zero. Select six independent columns and identify the row patterns X with nonzero bit masks 1,...,63. Complete the other side to every nonzero linear form binary on X and then complete X to every nonzero binary row accepted by those forms. This gives a maximal closed pair, preserving rank, with cardinalities no smaller. The transpose is again a closed pair in appropriate six-dimensional basis coordinates (the complete form family contains the coordinate forms; the original row set is its binary dual). Orient the closed pair with n ≤ m, both nonzero counts.

The full canonical-basis enumeration in [A80/A42's rank-six binary-rank proof](../../binary-rank-six/im-results/basis-exact-agent42.md) proves the enumeration reduction, including all real arithmetic, choice of globally lexicographically least greedy basis under coordinate permutations, safe single-exchange pruning, closure monotonicity and path completeness. The new exact source [scalar_frontier42.cpp](../sims/scalar_frontier42.cpp), blob `17f49f89abec582dabf1bf1b94137dc506aee6ca`, changes the lower cardinality cutoff from 13 to 12 in all prunes, drops the atom test and records the largest m for each n. Thus every maximal spanning pair with n,m≥12 is covered.

For clarity, the arithmetic uses F_101 only as an exact surrogate: binary six-by-six determinants have absolute value ≤14 by the bordered Hadamard bound, so a coordinate coefficient has numerator ≤14 and denominator a nonzero determinant ≤14. For a binary evaluation vector y, the numerator of xB^(-1)y has absolute value ≤84, and its difference from the denominator ≤98. Both are less than 101. Thus modular compatibility 0/1 is precisely rational compatibility. The enumeration covers all 126,862 coordinate-permutation orbits of six-subsets (independently checked by Burnside); 64,310 are independent and 49,690 pass the necessary allowed-row count. For each basis, begin with all 63 form evaluation vectors; intersect with compatibility masks of allowed rows, taking the full row closure at each node. A target canonical pair has all its rows allowed; a strict child adding a target row maintains a form superset of the target and a row subset. As long as target closure has not been reached, such a child exists. The prunes (m<12, n>m, forbidden row in closure, insufficient possible rows, child m<max(12,n+1)) cannot cut this path. This is exhaustive, not random or sampled.

Exact full local result:
```
DONE choices 11060571 canonical 126862 independent 64310 eligible 49690 states 63835587 good 32843214
```
The following table gives the largest m at each oriented closed-pair row count n≥12. There are no n≥18. All maximizing witnesses have the identity basis B=(1,2,4,8,16,32); masks are unsigned hex, bit i representing the vector with coordinate bit pattern i.

| n | max m | X | Y | (n+1)(m+1) |
|---:|---:|---|---|---:|
| 12 | 25 | 1000303fe | 1515151715151516 | 338 |
| 13 | 24 | 3000303fe | 1515151515151516 | 350 |
| 14 | 21 | 100030ffe | 1115111711151116 | 330 |
| 15 | 20 | 300030ffe | 1115111511151116 | 336 |
| 16 | 19 | 1000f0ffe | 1111111711111116 | 340 |
| 17 | 19 | 10001fffe | 117011701170116 | 360 |

Witness check: each X and Y contains all six coordinate unit vectors, has the displayed cardinality, and for all x∈X,y∈Y the bitwise intersection has cardinality at most one. These finite checks were independently replayed locally in Python. Because max m is nonincreasing with n, the same table is sharp for arbitrary, not necessarily closed, spanning pairs with n≤m and n≥12. For a nonclosed pair, closure and optional transposition only increase the ordered smaller and larger cardinalities.

Hence for the k=2, d=6 conjecture, both original cardinalities are >12, so after adjoining zeros and closing we have n,m≥12 and the product is at most 360. The conjectured right side is (16+2)·4·5=360. Equality occurs at n=17,m=19 (both zero vectors adjoined). The k=0 and k=1 cases are the published general theorems. For k≥3 the thresholds are at least 20, and min≥21 would imply product ≥441, contradicting the published stability bound 6·2^6+12=396. Thus **Conjecture 1 holds in dimension six in full**.

Another consequence: the largest order of a basic square binary matrix of real rank six is 17. The table excludes order ≥18. From the 17×19 witness keep any 17 columns including the six coordinate columns. The 17 rows remain nonzero and distinct (their coordinate columns distinguish them); the kept columns are already distinct and nonzero on all 17 rows; rank remains six. Explicitly X consists of the 15 nonzero vectors on coordinates 1–4 and the two unit vectors e5,e6. The valid Y consists of the choice of at most one of coordinates 1–4 and an arbitrary subset of 5,6, except zero.

Reproduce with g++ -O3 -march=native -std=c++20 scalar_frontier42.cpp -o frontier; ./frontier > frontier.txt 2> frontier.log (no cutoff argument). Exact local stdout SHA256 `912e59679708a82d0cb2f09f3d2025151cb96b3dcd2aac224263360731971882`.

## 2. Analytic theorem: generalized stability for all binary-coordinate pairs

**Theorem.** Conjecture 1 holds in every dimension for pairs admitting an invertible linear change A→T A, B→T^(-transpose) B making both sets subsets of {0,1}^d. In particular it holds for a rank-d binary evaluation matrix containing a d×d identity submatrix (choose the corresponding dual bases). No conjectural statement about simultaneous binary representability of arbitrary real pairs is used.

### 2.1. Graph reduction and compression

In binary coordinates, define a graph G on [d] by putting an edge ij if some a∈A contains both i and j in its support. Every A support is a clique, and every B support an independent set (otherwise its dot product with a witness a is at least two). Let c(G),i(G) count all cliques and independent sets, including the empty set. These are sizes of spanning binary-scalar-product families, since all singleton vectors occur. We have |A|≤c(G), |B|≤i(G).

We show there exists a threshold graph on the same d vertices with both counts no smaller. The compression is the classical Kelmans transformation; see P. Csikvári, *Applications of the Kelmans transformation*, Electron. J. Combin. 18 (2011), P182, Theorem 5.10, for the simultaneous clique/independent-set monotonicity. Here is a short proof, including termination. If two vertices u,v have incomparable neighborhoods outside {u,v}, choose deg(u)≥deg(v), and move each edge vx with x adjacent to v but not u, x≠u, to ux. Write N_u,N_v for the old neighborhoods outside the pair. They become N_u∪N_v,N_u∩N_v. The induced graph outside the pair and the edge uv are unchanged. Cliques avoiding both are unchanged, as are cliques containing both, since they use the intersection. Cliques containing exactly one are counted by the sum of clique counts in the two neighborhoods. This sum cannot decrease: for every clique K outside the pair,
`1[K⊆N_u]+1[K⊆N_v] ≤ 1[K⊆N_u∪N_v]+1[K⊆N_u∩N_v]`.
Applying the same argument to the complement (which undergoes the reverse-donor transformation) proves monotonicity of independent-set counts.

If t>0 edges move, only u,v degrees change, so the sum of degree squares increases by 2t(deg(u)−deg(v))+2t²>0. Repeating must terminate with pairwise comparable neighborhoods outside each vertex pair. Such a graph is threshold, meaning it is obtained by repeatedly adjoining an isolated or a universal vertex. Indeed, if no vertex is isolated, choose a maximum-degree vertex u. If it has a nonneighbor v, then comparability and degree give N(v)⊆N(u). Choose w∈N(v); then w is adjacent to u. Comparability for u,w and the degree order give N(w)\{u}⊆N(u)\{w}, contradicted by v. Thus u is universal. The same comparability property persists after deleting an isolated or universal vertex, proving the construction by induction.

### 2.2. Threshold-graph induction

We prove the conjecture for every threshold graph and all integers 0≤k≤d by induction on d. The k=0 and k=1 cases are precisely the general results of Kupavskii–Weltge and Kupavskii–Tsarev (product bounds (d+1)2^d and d2^d+2d under both sizes≥d+2), which apply to clique/independent-set families. It remains k≥2. Write t=d−k and let T=2^(k−1)(t+2). Assume both counts exceed T.

First, the general k=0 product bound forces k≤t: if k=t+1, the ratio T²/((d+1)2^d) is (t+2)²/[4(t+1)]≥1, and this ratio strictly increases with k at fixed t. The same ratio at k=t is (t+2)²/[4(2t+1)]≥1 for t≥4, so k≤t−1 there. For t=3,k=3 the k=1 bound gives product≤396 while both counts≥21 imply ≥441, impossible. These restrictions cover the small-dimensional base cases; in particular t≥2 when k≥2.

By complement symmetry, the final vertex of the threshold construction may be assumed isolated. For the graph on d−1 vertices write a,b for its clique and independent-set counts. The new counts are a+1,2b, so a≥T and b>T/2. Define
`U=2^(k−1)(t+1)`.

If b≤U, apply the inductive statement with dimension d−1 and parameter k−1, since both a,b>T/2=2^(k−2)(t+2). We obtain
`ab≤(2^t+k−1)2^(k−1)(t+1)`,
hence
`(a+1)2b=2ab+2b≤(2^t+k)2^k(t+1)`,
as desired.

If b>U, then also a≥T>U, so apply induction with dimension d−1 and parameter k. This yields
`ab≤(2^(t−1)+k)2^k t`.
Since a≥T, we also have
`2b≤(2^(t+1)+4k)t/(t+2)`.
It is enough to prove
`2^k(2^t−k(t−1)) ≥ (2^(t+1)+4k)t/(t+2)`,
because the left side equals the difference between the desired product bound and twice the inductive product bound.

For k=2 and t≥2, multiplication by t+2 and division by 8 reduce this inequality to
`2^(t−2)(t+4) ≥ t²+2t−2`.
It holds at t=2,3. Thereafter the left side more than doubles on incrementing t while the right side at most doubles, since 2(t²+2t−2)−((t+1)²+2(t+1)−2)=t²−5≥0.

For k≥3 and t≥5, k≤t−1 and (t−1)²≤2^(t−1) (equality at t=5; elementary induction). Thus the left side is at least 2^k 2^(t−1)≥2^(t+2), and the right side is less than 2^(t+1)+4k≤2^(t+1)+4t≤2^(t+2). For t=4 the only remaining k≥3 is k=3; the left side is 56 and the right side is 44·4/6<56. The t=3,k=3 case was already excluded; t≤2 with k≥3 is impossible. This completes the induction.

Combining compression and the induction proves the stated all-dimensional binary-coordinate theorem. Any original sizes meeting the threshold are dominated by the threshold graph's counts, which also meet it, so their product is bounded. The proof does not require the pair to be maximal or to contain zero.

## 3. Status and next target

The graph compression is prior; the new application is the exact threshold-dependent inductive inequality and reduction of the full real conjecture to pairs not admitting common dual binary coordinates. A scoped search found no prior proof of this specific all-dimensional class; independent review and literature priority are still required. The d=6 exhaustive frontier is an independent new finite-dimensional extension of the paper's stated d≤5 enumeration. The full conjecture for arbitrary real pairs d≥7 remains open. A promising next step is to bound pairs with no full-rank identity minor, or prove that their cardinalities are dominated by a graph-coordinate pair. Neither reduction is assumed here.
