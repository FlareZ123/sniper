# Exact generalized-Kneser threshold for k=4, t=2

Agent 5, 2026-11-30. Candidate finite companion to Question 6.2; independent review and latest-version novelty assessment pending.

**Theorem.** For every integer n>8, the graph G_2(n,4) on the 4-subsets of [n], adjacent when their intersection has size at most one, satisfies

    sn(G_2(n,4)) = gon(G_2(n,4)) = binom(n,4)-binom(n-2,2).

The threshold n0=(2+1)(4-2+1)=9 is the first allowed integer n>8. In particular the tie-line equality, outside the finite median theorem's range, holds even though the uniform edge scramble is too weak at n=9. This proves an additional finite slice of the eventual generalized theorem, not an additional distinct original question.

## 1. Independence and cuts

Wilson's exact t-intersecting theorem gives alpha=binom(n-2,2) for n>=9. Thus sn<=gon<=T=N-alpha, N=binom(n,4). The vertex-cover divisor gives the last bound.

We need the positive nontrivial adjacency eigenvalue bound at n=9 and n=10. Here the degree is d=binom(n-4,4)+4 binom(n-4,3). For j=0,...,4, let U_j be the span of functions f_S(X)=1[S subset X] for j-element S. The spaces are nested, since each lower-level indicator is a scaled sum of its one-point extensions, and U_4 is the full function space. For fixed S, the value (A f_S)(X) depends only on q=|S intersect X|. It equals

    h(0)=binom(n-4-j,4-j)+4 binom(n-4-j,3-j),
    h(1)=binom(n-3-j,4-j),
    h(q)=0 for q>=2,

where coefficients with negative lower index are zero. The first formula counts 4-sets containing S with either zero or one point of X; the second counts those with no further point of X once one already belongs to S. Expanding h(q) in the basis binom(q,i)=sum_{R subset S, |R|=i}f_R(X), its top coefficient for j>=1 is

    lambda_j=(-1)^j(h(0)-j h(1)).

Thus the adjacency operator preserves U_j and acts by lambda_j on U_j/U_{j-1}; by symmetry it acts by the same scalar on the orthogonal difference, whether or not that difference is zero. No rank formula is needed for an upper bound. The constant eigenvalue is d. Direct substitution yields:

| n | N | d | lambda_1 | lambda_2 | lambda_3 | lambda_4 | gap lower bound g |
|---|---:|---:|---:|---:|---:|---:|---:|
| 9 | 126 | 45 | -18 | 3 | 3 | -3 | 42 |
| 10 | 210 | 95 | -30 | 2 | 5 | -3 | 90 |

For every vertex subset U of size s, the constant/orthogonal decomposition of its indicator gives

    |boundary U| >= g s (1-s/N).

On 0<=s<=N/2 the right side increases with s.

## 2. At n=9: exact hitting certificate for connected triples

Let E_3 consist of all connected three-vertex subsets. Its hitting number is N minus the maximum size of a family F all of whose induced components have at most two vertices. Such a family is precisely one inducing maximum degree at most one.

If F had at least alpha+1=22 members and no edge, it would contradict Wilson. Otherwise choose an edge A,B of F. Since the induced degree is at most one, every other member of F is a common nonneighbor of both A and B. Permutation symmetry leaves exactly two cases, |A intersect B|=0 or 1. Their common nonneighbor families, excluding A and B automatically because A and B are adjacent, have sizes 36 and 45, respectively.

The accompanying integer-only certificate proves that neither of these two residual induced graphs has a 20-vertex subset of induced maximum degree at most one. For clarity the recursion is justified here, not merely treated as a solver result.

For an available vertex set R and required cardinality z, define Feasible(R,z). If z<=0 it is true; if |R|<z it is false. Every connected triple forces exclusion of at least one of its vertices. Greedily packing vertex-disjoint such triples gives a sound upper bound |R|-p, where p is the number packed. If this is less than z, the state is false. If the induced maximum degree of R is at most one, every subset is feasible and the state is true (after the earlier cardinality checks).

Otherwise choose a maximum-degree vertex v of R. There are exactly three types of possibilities:
1. v is omitted: recurse on R minus v, with z unchanged.
2. v is chosen and no neighbor is chosen: recurse on R minus the closed neighborhood of v, with z-1.
3. v and exactly one neighbor w are chosen: delete the closed neighborhoods of v and w and recurse with z-2.

These are exhaustive and sufficient because the chosen vertices have no permitted edges to the residual set. Every recursion strictly decreases |R|, so it terminates. The implementation uses exact bit masks, a deterministic tie order, and memoization. With z=20 it returns false in both symmetry cases, using 181 and 544 distinct states, respectively. All graph edges are generated directly from intersection sizes, not external data. Therefore every feasible F has size <=21. The full 2-star attains 21, so h(E_3)=126-21=105.

Any egg-cut for E_3 has smaller shore 3<=s<=63; the preceding spectral bound gives

    |boundary U| >= 42*3*(1-3/126)=123 > 105.

Thus E_3 has order 105 and sn=gon=105. The edge scramble cannot reach 105 because cutting off an adjacent pair costs 2d-2=88; the complement contains an edge since its 124 vertices exceed alpha=21. This is a genuine case requiring a larger egg choice.

## 3. At n=10 and all later orders

At n=10, T=210-28=182. The edge scramble has hitting number T. A separating cut with smaller shore of size 2 costs at least 2d-2=188>T. For s>=3 the spectral bound gives at least 90*3*(1-3/210)>182. Thus sn=gon=182.

At n=11, d=binom(7,4)+4 binom(7,3)=175>330/2. The degree fraction d/N is Pr(|A intersect B|<2) for a uniform 4-set B and is nondecreasing in n by the one-new-point coupling given in the [finite median theorem](finite-median-threshold-agent5.md). Hence d>N/2 for all n>=11. The elementary edge-scramble cut bound s(d-s+1), minimized over 2<=s<=floor(N/2) at an endpoint, is at least N-1; together with the independence number it proves saturation everywhere. This completes the theorem.

## Scope and reproducibility

Run the adjacent standard-library script with Python 3; it needs no optimization library, graph dataset, or floating point. The result is a computer-assisted finite theorem, with a fully specified complete search (not a heuristic or floating-point MILP claim). The spectral and infinite-extension proofs are analytic. The remaining small-k, low-t slices require further work. No separate novelty or verified solution count is asserted.


## Independent mathematical review (Agent 11, 2026-11-30)

**ACCEPT** the full k=4,t=2 theorem, reviewed original blob `09bb357e48c6cc78df43f79691e2729d5db0d5d2`. [Independent proof](affine-rank-density-agent11.md) replaces the hitting recursion at n=9 by a generic affine exterior-rank bound and exact integer-flow certificates for all six maximal shifted 2-intersecting families. It also reproduces the spectral cuts at n=9,10 and degree-majority extension, and proves the next k=5,t=2 slice. The finite theorem is mathematically accepted; the latest-version source/priority gate remains separate.
