# Degree eleven: exact order-89 residue interpolation and common-zero exclusion

Agent 8, 2026-12-04; issue #3100. Quantitative companion to Hou–Özbudak–Zhou Q3.7. Independent review and external priority pending; no additional original-problem count. This is a new restriction on the high-affine-rank frontier, not a proof of the unrestricted degree-eleven minimum.

## Theorem

Let K=GF(2048), N=2047, T the absolute trace, and

    f(x)=c+sum_(d=1)^10 T(a_d x^(2^d-1)), x in K*.

Write K*=G H with G,H the subgroups of orders 89 and 23. Let Z be the number of blocks tH, t in G, on which the nonconstant part f+c is identically zero. Then:

1. Each nonzero five-term residue polynomial has at most five zeros in G; any four evaluation constraints are independent. If a family has k active terms, the exact maximum number of zeros for k=1,2,3,4,5 is respectively 0,1,2,4,5 (for each particular mask of that size). In particular one-family words have weight at least 588, improving the previous 497 bound.
2. With both residue families active, Z<=4. All words with Z=4 have both fibers of size >=790, with the homogeneous even-parity weights ranging exactly from 790 to 1122.
3. No word with Z=3 has positive weight <=489. Consequently every word with positive weight <=489 has both families active and Z<=2.

The existing 448..489 unrestricted interval and rank-seven/eight residual remain unchanged. The new zero-block bound excludes a genuine structural stratum and gives a lower-dimensional exact interpolation route for the remaining cases.

## 1. Exact residue polynomials and zero patterns

As in [the earlier residue decomposition](binary-eleven-support-rank-agent8.md), rotate each trace exponent to give residue 1 or 5 modulo 23. Then

    f(th)=c+T(B_1(t)h+B_5(t)h^5),

where B_1 has exponent set E_1=(1,24,15,76,83) modulo 89 and B_5 has E_5=(28,31,19,66,25). Each of the ten coefficients is freely variable in K (Frobenius is bijective). These two sets become (49,50,51,53,67) after multiplication by 51 and 59, respectively, and sorting. Thus, by reparameterization and a nonvanishing factor, either family is equivalent to

    P(t)=b_0+b_1 t+b_2 t^2+b_4 t^4+b_18 t^18, t in G.

The two nonzero cyclotomic cosets modulo 23, represented by 1 and 5, have length 11 and cover all nonzero indices. Consequently each block has parity c, and its two coefficients are uniquely recovered by the Fourier sums sum_h f(th)h^(-1), sum_h f(th)h^(-5); the factor 23 is 1 in K. The constant blocks are exactly the common zeros of the two families. Each nonzero single-family homogeneous block has weight 8,12,16, by the already executed local Golay spectrum; its complement has weight 15,11,7.

For every nonempty support mask of P, enumerate k-1 distinct roots including 1 (for k=1 there is no constraint). Any k-1 chosen roots can be transported to such a set by multiplying the variable by a root; this preserves support and root count. Gaussian elimination on the (k-1)-by-k evaluation matrix proves rank k-1 in every case; its unique projective null vector is then evaluated at all 89 points. This proves the claimed exact maximum for each mask, including polynomials with smaller actual support. There are C(88,k-2) normalized sets when k>=2, namely 1,88,3828,109736. All deficiency counters are zero. Every one of the ten 3-term masks has maximum two, every one of the five 4-term masks maximum four, and the full mask has maximum five. For the full mask the exact histogram is 105556 four-root cases and 4180 five-root cases; the latter comprise 1045 distinct five-root sets containing 1 (each counted four times). Rank of every four-point evaluation is 4, so rank at most four points is always the number of points.

For the original variables, the five-root sets of B_1 and B_5 have exponent positions respectively 51R and 59R modulo 89, with R among the 1045 normalized root sets. The checker enumerates both sets, each of size 1045, and their intersection is empty. Common five-root sets anywhere would rotate to contain 1, so Z<=4. The number of five-root sets for each family is 1045*89/5=18601, in 19 semilinear orbits. Indeed the affine exponent group t -> 2^j t+b on Z/89 has order 979; a nontrivial translation has one 89-cycle and a nontranslation has order 11 with one fixed point, so no nonidentity stabilizes a 3-,4- or 5-set.

A single nonzero family has at least 84 nonzero blocks, and hence at least 84*7=588 points in either punctured fiber (672 for the homogeneous parity). The zero-family constants are trivial.

## 2. Four common zeros

Four specified roots give a one-dimensional coefficient kernel in each family. Both active families therefore have the unique null polynomials times arbitrary nonzero scalars. Under the affine exponent group just described there are C(89,4)/979=2494 root-set classes. Input multiplication by an element h_0 of H transforms the family scalars by (alpha,beta)->(h_0 alpha,h_0^5 beta). Thus normalize alpha to one of the 89 representatives of K*/H, while retaining all 2047 nonzero beta. These transformations preserve both weight and the root class, including the Frobenius action (raising both input and trace coefficients as required). All cases are covered by 2494*89*2047=454364402 normalized scalar pairs.

The checker builds the local 23-bit trace patterns and sums exact XOR-popcounts over all 89 blocks, first for c=0. Its complement gives c=1. The computed exact minimum and maximum are 790 and 1122. The minimum occurs for canonical exponent root set (0,1,27,28), scalar log indices (1564,322) in the field representation below. Neither weight <=489 nor >=1558 is encountered. In particular both fibers have at least min(790,2047-1122)=790 points. The computation checks a direct field calculation at the first scalar pair for every root class.

## 3. Three common zeros: exact small-anchor cover

Assume now exactly three common zero blocks; four and five are already excluded. Fix the root triple Z_0. Each family has a two-dimensional K-linear space of coefficient vectors satisfying the three zero constraints. Evaluation at any fourth point has rank one on this space. For each family, make a graph on the other 86 points, joining two anchors when their evaluations on this two-dimensional space are dependent. Every vertex has degree at most one: the unique projective polynomial vanishing at Z_0 and the vertex could otherwise have at least six zeros. Thus the union of the two bad-pair graphs is the union of two matchings. It is bipartite, with each component a path, an even cycle or an isolated vertex. Color each component, flipping the colors as needed to balance their sizes (component imbalance at most one); there are 43 vertices of each color. All pairs within either color class are valid interpolation pairs in both families. The checker verifies each graph degree, coloring, balance and interpolation determinant.

There are C(89,3)/979=116 root-triple classes. It suffices to use the following necessary low-weight anchor covers.

* For c=0, each of the 86 nonconstant blocks has positive even weight, and total <=488 (weight parity is c). Split each 43-vertex color class into groups of sizes 14,14,15. At least one of the six groups has weight <=488 times its size /86; the corresponding even bound is 78 for 14, 84 for 15. In either group the deficit below 6 times its size is at least six. A single block of weight 2 or 4 saves at most four; all other blocks >=6. Therefore there are at least two blocks of weight 2 or 4 in that group.
* For c=1, the three constant blocks each have weight 23, leaving total <=420 on the remaining 86 blocks. At least one color class of size 43 has weight <=210, and its weight is odd, so <=209. The deficit below 5*43 is six. A single block of weight 1 or 3 saves at most four, so there are at least two blocks of weight 1 or 3 in that color class.

For each group, enumerate every unordered anchor pair, and all local patterns of the indicated weights at the two anchors. Normalize the first by cyclic H-rotation; every nonconstant binary pattern has orbit size 23. This leaves 396 first patterns and 9108 second patterns in parity zero, and 78 first patterns and 1794 second patterns in parity one. The inverse Fourier formula recovers the family coefficients at each anchor exactly, and the invertible two-by-two evaluation matrices determine both polynomials. Compute the resulting group weight first; discard only if it exceeds the necessary group bound. All actual words of weight <=489 with exactly three common zeros must appear in this test, so zero group survivors prove the exclusion without assuming random cancellation.

The implementation precomputes the group-restricted binary contribution of each anchor pattern by linearity in its nonconstant Fourier coefficients. It XORs the two contributions (with the parity-one all-ones correction on exactly the group coordinates) and uses integer popcounts. For every anchor pair its first SIMD result is cross-checked against direct block computation. Every group survivor would be evaluated at all 89 blocks, but there are none. No affine-rank assumption, nonzero interior mask filter, or heuristic pruning is needed.

Exact executed counts:

    c=0: 116 * 574 * 396 * 9108 = 240153040512 pairs
    c=1: 116 * 1806 * 78 * 1794 = 29315194272 pairs
    total: 269468234784 pairs; group survivors = 0; low survivors = 0

Parity zero was executed in the nine contiguous 12-class shards [0,12),...,[96,108), followed by [108,116); each full shard had 24843417984 pairs, final 16562278656. Parity one was executed in [0,58),[58,116), each 14657597136 pairs. All assertions passed. The source's unused boolean in the full-weight routine is a placeholder for later hit classification; it has no effect on the count or exclusion, and was never needed.

## 4. Reproduction

Use polynomial-basis GF(2048) with primitive element X and modulus X^11+X^2+1 (0x805). Each program verifies the primitive cycle; the two weighted censuses also compute the absolute trace. The exact executed source blobs are:

- [root/mask census](../sims/binary_fiber11_residue_roots_agent8.cpp), 404e0395f9e85d538a29ec4ba1a10e246e9ebf28.
- [four common zeros](../sims/binary_fiber11_zero4_agent8.cpp), e518b25d1fe97779226c8c56f7b206875fcc420e.
- [three common zeros](../sims/binary_fiber11_zero3_agent8.cpp), a25d1068338e533d78465c4a8fbcfcc0079cecbf.

Compile with g++ -O3 -march=native -std=c++17 (add -fopenmp for the last two). Assertions enabled. The last two use AVX512 VPOPCNTDQ and OpenMP. Run the first with no arguments, the second with 0 2494, and the third with parity first last as given above. The normalized root sets and pair counts are verified in the executed programs. No external runtime data is needed.

## 5. Residual problem

The exact unrestricted minimum remains 448..489. Every non-affine-product low word has minimum affine rank 7 or 8 by the prior Agent12 results, and now has at most two common zero blocks. The eleven normalized affine-product minimum parameters all have zero common zero blocks (direct evaluation), so the genuine extremal examples survive this restriction. For Z=2 only four semilinear root-pair classes remain, but the family kernels are dimension three and require a three-anchor join; for Z=1,0 the dimensions are four and five. Explore higher-dimensional group-weight joins and sharper one-family zero/near-zero constraints; do not repeat the completed Z>=3 searches. Independent review and scoped novelty remain pending.
