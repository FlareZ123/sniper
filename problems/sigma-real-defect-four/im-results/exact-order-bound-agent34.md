# Exact order-12 extension of the defect-four sigma-realness census

## Original question and status

Brown–Erey, *On the roots of sigma-polynomials*, arXiv:1311.6426, Section 4, ask whether a graph of chromatic number n−4 can have a nonreal sigma root. They checked graphs up to order ten. The unrestricted question remains open here.

**Result (candidate, exact computational finite theorem):** every graph of order at most 12 and chromatic defect at most four has real-rooted sigma polynomial. No floating-point root estimates are used.

## Method and completeness

Work with the complement H. Write p_j(H) for the number of partitions into cliques with total rank j = number of vertices minus number of blocks. Set P_H(t)=sum_j p_j t^j and m(H)=deg P_H. The reversed polynomial, after removing zero factors, is the sigma polynomial of the original graph. Rank m is hereditary under vertex deletion and is precisely chromatic defect.

For any induced subset S, choose its least vertex v. The exact recurrence is
```
P_{H[S]}(t) = sum_{B subset S, v in B, B clique} t^(|B|-1) P_{H[S-B]}(t).
P_empty = 1.
```
For a new vertex with neighborhood T in H,
```
P_new(t) = P_H(t) + sum_{nonempty B subset T, B clique} t^|B| P_{H-B}(t).
```
All coefficients are nonnegative, so the extension has rank <=4 exactly when every term satisfies m(H-B)+|B|<=4. A clique B of size five already violates the bound. Moreover when m(H)=4, T can contain only vertices e for which m(H-e)<4: otherwise B={e} creates rank five. These essential vertices all lie among the at most eight non-singleton vertices of any maximum-rank partition. Thus neighborhood enumeration is exact and, at rank four, bounded by 256 candidates per host.

Induction enumerates all rank<=4 graphs by extending all representatives of the previous order. Isomorphism deduplication uses invariant color refinement (degrees, then old color and the multiset of neighbor colors), followed by exact minimization over permutations within final color classes. Interchangeable twins can be treated as repeated letters in these permutations because their transposition is an automorphism. The color refinement is invariant under relabeling, and final masks are actual graph relabelings, so equal masks imply isomorphism. Rank is recorded separately in the high bits. Removing a vertex from any target retains rank<=4, proving no target is missed.

For m=4 the polynomial q(x)=x^4-p_1 x^3+p_2 x^2-p_3 x+p_4 has the negated nonzero sigma roots. Compute integer Newton sums s_0=4, s_1,...,s_6. Its Hermite matrix H=(s_{i+j})_{0<=i,j<=3} is positive semidefinite iff all roots are real: for a real coefficient vector of a polynomial g of degree <=3, its quadratic form is sum over roots of g(r)^2, with multiplicity. For a nonreal conjugate pair, interpolation on the distinct roots gives a real polynomial taking i and -i at the pair and zero at all others, producing a negative quadratic form. Hence PSD is sufficient and necessary even for repeated roots. The algorithm first checks leading minors; if they are all positive, the matrix is positive definite, and if a zero occurs checks all 15 principal minors. A negative leading minor is already a certificate of failure. For smaller defect we invoke the established Brown–Erey real-rootedness theorem.

Integer safety for the supported n<=15: p_1=a<=105, and p_j<=binom(a,j)<=a^j via the canonical-star encoding of a partition as its rank-many edges. On |x|>=2a the sum of the ratios of the lower terms to the leading term is at most 1/2+1/4+1/8+1/16<1, so |r|<2a (a=0 is trivial). A determinant of any principal submatrix of the Hermite matrix has at most 24 summands, each at most 4^4(2a)^12 in absolute value, and the sum of absolute values is <2^127. Thus signed 128-bit arithmetic is sufficient, including intermediate products. The Newton sums and subset-DP counts are also bounded well within their respective integer types.

## Executed certificate

Compile and run the [standalone C++ enumerator](../sims/exhaustive-rank-four.cpp):

```sh
g++ -O3 -std=c++17 -fopenmp exhaustive-rank-four.cpp -o rank4
OMP_NUM_THREADS=4 ./rank4 12
```

All graphs of ranks 0–4 are included (including isolated vertices in H). Unique unlabeled counts:

| order | rank 0 | rank 1 | rank 2 | rank 3 | rank 4 | total |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 1 | 4 | 16 | 12 | 1 | 34 |
| 6 | 1 | 5 | 31 | 84 | 34 | 155 |
| 7 | 1 | 6 | 52 | 318 | 579 | 956 |
| 8 | 1 | 7 | 81 | 867 | 5366 | 6322 |
| 9 | 1 | 8 | 118 | 2028 | 28722 | 30877 |
| 10 | 1 | 9 | 165 | 4251 | 115391 | 119817 |
| 11 | 1 | 10 | 222 | 8214 | 393963 | 402410 |
| 12 | 1 | 11 | 291 | 14895 | 1192637 | 1207835 |

All tested rank-four Hermite matrices passed. The two versions (ordinary equal-color permutations and twin-optimized permutations) agreed through order twelve. The published count 113272 at order ten concerns connected original graphs of chromatic number six; our count includes 2119 disconnected ones. A disconnected such graph has exactly one component of chromatic number six. Connected six-chromatic counts of orders 6,7,8,9 are 1,5,74,1940, so the disconnected count is 1940*1+74*2+5*4+1*11=2119, matching the prior census.

This is finite progress, not an unrestricted solution. Independent mathematical and computational review pending. A follow-up should exploit Li's structural decomposition and the finite vertex-cover-four template types to settle arbitrary multiplicities, or use the hereditary census to locate a counterexample.
