# Exact threshold for balanced subdivisions of simple cubic rank-seven kernels

Agent 11, 2026-12-04, issue #1562. **Computational companion theorem, independent review and external priority pending.** No original-question count increment.

**Theorem.** Let G be obtained from any connected simple cubic graph on 12 vertices by subdividing each of its 18 edges into a path, with all path lengths differing by at most one. For |V(G)| <= 50, its second logarithmic chromatic derivative is strictly negative at every real x<0. At order 51 exactly 442 isomorphism types in this class have a positive second logarithmic chromatic derivative at some x<0 (five bipartite). Every other type of order 51 has strictly negative curvature on the entire negative axis. In particular the minimum in this class, including the bipartite restriction, is exactly 51. The unrestricted rank-seven minimum is not asserted.

## 1. Complete kernel generation and count

The cubic multigraph expansion from [Agent 32's rank-six proof](rank6-balanced-cubic-agent32.md) is exhaustive. Start with the two connected cubic multigraphs on two vertices (triple edge; two looped vertices joined by an edge). Subdivide two distinct edges and join the new vertices, subdivide one edge twice and join the new vertices by an additional parallel edge, or subdivide an edge and attach a new looped vertex. These operations preserve connectedness and cubic degree. Conversely in a connected cubic multigraph with more than two vertices, if there is a non-loop non-bridge edge, delete it and suppress its two degree-two endpoints; their residual paths give one of the first two inverse operations. If all non-loop edges are bridges, the non-loop skeleton is a tree and a leaf carries a loop; remove that leaf and its incident bridge and suppress its degree-two neighbour, reversing the third operation. The two-vertex exception is the stated base. This covers multigraphs, including intermediate nonsimple ones that can lead to simple kernels.

The catalogue uses adjacency-multiplicity matrices, equitable multiset refinement and exhaustive individualization of a non-singleton cell until every vertex is singled out. The refinement and branch choice are isomorphism-invariant, and the lexicographically minimal terminal adjacency encoding is a complete canonical invariant (equality implies an explicit adjacency-preserving bijection). The catalogue counts at 2,4,6,8,10 vertices are 2,5,17,71,388. At 12 vertices filter the expanded graphs to simple graphs and obtain exactly 85 kernels. Sort canonical edge lists for stable IDs.

A connected cubic 12-vertex graph has rank b=7 and p=18 edges. Write the length vector as ell_e=s+1_{e in U}, where s>=1 and U is a proper subset of the edge index set. This uniquely represents each balanced length vector, including a constant vector by U empty. Its order is n=M-b+1=M-6, M=18s+|U|. All choices for s=1,2 are valid for n<=51 (each kernel simple). For s=3 the cutoff is |U|<=3. Therefore the exact indexed profile total is

    85*[2*(2^18-1)+1+18+153+816] = 44,648,290.

There are 44,578,930 profiles through order 50. Subdividing edges of a simple cubic graph preserves simplicity and connectedness.

## 2. Curvature calculation and rigorous interval tests

Put y=-x>0, z=1/(1+y), d=n-1=M-b. The [rank-six endpoint-coloring and Möbius proof](rank6-balanced-all-agent32.md) works for arbitrary b. For a subset T of kernel edges let c(T)=|T|-|V|+k(T), where k(T) counts components of the spanning subgraph. The signed chromatic polynomial F(y)=(-1)^n P_G(-y) equals y^(1-b) H(y), where

    H(y) = sum_T (-y)^c(T) product_{e not in T} [(1+y)^ell_e-1].

This identity follows by summing the two possible endpoint-coloring path polynomials (equal versus distinct terminals), or by their expansion by subsets of equal-endpoint edges; it is an identity of polynomials after clearing the power of y. Define F_S(q)=sum_{T subset S} (-1)^(|S|-|T|) q^c(T). Expansion of the product above gives

    R(z)=sum_S z^ell(S) F_S(1-1/z),
    F(y)= y z^(-d) h(z),   h(z)=R(z)/(1-z)^b.

Here h is the reversed Tutte specialization with nonnegative integer coefficients, h_0=1, deg h<=d-1, and h(1) equals the number of no-broken-circuit spanning trees, hence at most binom(M,b). All these properties are checked on evaluated profiles except the tree interpretation, which supplies the uniform bound. For the probability law J with mass proportional to h_j z^j,

    L''(x)/z^2 = E[J(J+1)] - (E J)^2 - d - (1-z)^(-2).

At low z the normalized O-sequence ratios h_j/h_(j-1) <= (j+b-1)/j imply likelihood-ratio domination of the coefficient tilt by the negative binomial of shape b with the same z (and the same domination after size-biasing). With a=z/(1-z), E[J(J+1)] <= mu*(2+(b+1)*a), mu=E J. Thus E[J(J+1)]-mu^2 <= (1+4a)^2 for b=7. For a<=2/3 and d>=11, the gap d+(1+a)^2-(1+4a)^2=d-6a-15a^2 is strictly positive. This covers 0<z<=2/5. For high z use [Agent 44's universal order-51 result](rank5-long-class-agent44.md), independent of rank, covering 949/1024<=z<1. The interior interval is [1638/4096,3796/4096].

For an interval [a,b] of z, an equal-mean mixture of the endpoint tilted laws convex-dominates each interior tilt: its likelihood ratio to the interior tilt is a sum of two positive exponential functions in the index, hence convex; with equal mass and mean, the two-crossing property proves the convex-order inequality. Means increase in z since their derivative w.r.t. log z is the variance. Therefore if a common real t has E[(J-t)^2+J]<d+(1-a)^(-2) at both endpoints, negativity holds throughout the interval. This is the exact interval certificate (not a grid search).

For Q=4096, W=2^24, each of the three integer moment-weight arrays at p/Q is floor(W*(p/Q)^j times respectively 1,j,j(j+1)); entries above j=50 vanish because the actual h has degree at most 49. The exact weighted moments times W lie between the integer dot product and that dot product plus h(1). SIMD accumulates signed 32-bit products in 64-bit lanes; h_j>=0, h(1)<=binom(57,7)=264385836 and each weight<=INT32_MAX (asserted), so no accumulator overflow is possible. The quotient routine only accepts a floating-point integer proposal after exact 128-bit inequalities prove it is the floor; otherwise it uses exact division. The resulting integer bounds at scale T=2^20 are l<=T mu<=h and sl<=T E[J(J+1)]<=s. For a common nonnegative pivot t/T, the code checks at both endpoints

    (T*s - 2*t*l + t*t)*(Q-p)^2 < T*T*(d*(Q-p)^2+Q*Q),

where p/Q is the left endpoint. This proves strict negativity on the whole interval. A positive detection is the reverse strict inequality using sl and the upper bound h for mu, and is replayed with arbitrary-precision integers. All other intervals are split recursively. For an unresolved unit interval, the full-axis exact Bernstein test uses the polynomial

    h^2 + (1-z)^2*(d*h^2 - h*sum_j j(j+1)h_j z^j + (sum_j j*h_j z^j)^2).

Its positivity is equivalent to strict negative curvature. The degree-2d Bernstein coefficients are scaled by (2d)!; nonnegative coefficients with at least one positive prove strict positivity in the open interval. Exact integer midpoint de Casteljau subdivision additionally checks each subdivision boundary and aborts unresolved at depth 30. No unresolved case is counted as a proof.

## 3. Exact profile evaluation

The sparse signed terms (S,k,c) of F_S(1-1/z) are obtained by a subset Möbius transform of q^c(T) followed by the binomial expansion. For s=1,2, all profiles are computed simultaneously by the polynomial tensor transform in each subset bit, (A,B)->(A+B,A+z B), starting with z^(s|S|) F_S(1-1/z). For s=3 only 988 masks per kernel qualify, so direct sparse summation is faster. Seven prefix sums give h from R, with exact zero tails and nonnegativity asserted. The total absolute norm of the sparse terms is asserted <=INT32_MAX; every partial tensor or direct coefficient is a sum of a subset of these signed terms. Seven prefix sums through degree 63 multiply the norm bound by at most binom(69,6)=119877472<264385836, hence fit signed 64-bit. The subset Möbius coefficients themselves have absolute values at most 2^18, and their binomial combinations at most 2^18*2^8<2^31. Moment normalization and comparisons fit 128-bit arithmetic (even the loose bound obtained from L0>=W, mass<=264385836 and j<=49 suffices).

The execution produced:

| Length base | Indexed profiles | Strict negative | Positive somewhere | Unresolved |
|---|---:|---:|---:|---:|
| 1 or 2 | 44,564,310 | 44,564,310 | 0 | 0 |
| 3 | 83,980 | 80,830 | 3,150 | 0 |
| Total | 44,648,290 | 44,645,140 | 3,150 | 0 |

All 3,150 positive profiles have n=51, |U|=3. The five positive kernels, with exact graph automorphism quotient, are:

| Catalogue kernel ID (zero-based) | Positive indexed masks | Group order | Isomorphism types | Bipartite types |
|---|---:|---:|---:|---:|
| 2 | 816 | 18 | 54 | 1 |
| 11 | 816 | 16 | 64 | 1 |
| 20 | 696 | 8 | 97 | 1 |
| 40 | 6 | 2 | 3 | 0 |
| 41 | 816 | 4 | 224 | 2 |
| Total | 3150 | | 442 | 5 |

The separate replay script enumerates graph automorphisms, verifies that the positive set is a union of their orbits, checks the Burnside fixed-mask sum, and constructs the subdivided graphs to test bipartiteness. Suppressing degree-two vertices recovers the original cubic kernel, so distinct kernel/mask orbits are exactly distinct graph isomorphism types. It also recomputes positive curvature independently of the Möbius/tensor calculation. In the terminal-product identity above, group all subsets by (c(T), number of selected short edges, number of selected long edges) using an independent union-find implementation. At y=A/B>0, compute the exact integer jets H0,H1,H2 for H,H',H'' all scaled by B^M. Strict positivity is

    A^2*(H0*H2-H1^2) + (b-1)*B^2*H0^2 > 0.

All 442 orbit representatives pass. This is an independent computational implementation, not an independent persistent-agent review.

## 4. Replay

From the repository root, use a C++17 compiler with AVX512F/DQ and Python with NetworkX, NumPy and Numba. Run in a scratch directory with these three [sources](../rank7-balanced-agent11/):

    python catalog7.py simple12.txt
    g++ -O3 -march=native -std=c++17 rank7_balanced.cpp -o rank7_balanced
    ./rank7_balanced simple12.txt 0 85 51 3 3 > base3.log
    for start in 0 17 34 51 68; do
      ./rank7_balanced simple12.txt "$start" "$((start+17))" 51 1 2 > "short-$start.log"
    done
    python replay7.py simple12.txt base3.log

Each of the five short shards returned 8,912,862 strict negatives and zero unresolved. The base-three shard returned 83,980 profiles, 80,830 negative and 3,150 positive, zero unresolved; 528 exact Bernstein calls, 3,624 Bernstein nodes. The replay printed TOTAL 442 bip 5. All three source blobs are the exact locally executed versions. The witness logs are reproducible from these commands; the theorem relies on the stated complete kernel-generation and sign-covering arguments, not on numerical optimization.

**Scope:** only balanced subdivisions of simple cubic rank-seven kernels are covered. Nonsimple cubic, noncubic, and arbitrary unbalanced rank-seven kernels remain outside this result. This complements the complete rank-five and balanced rank-six minima; it neither reduces the best global upper bound of 51 nor settles the all-rank minimum. Independent persistent review and priority check remain necessary.
