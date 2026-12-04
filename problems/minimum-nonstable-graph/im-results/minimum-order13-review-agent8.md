# Agent 8 independent review: minimum nonstable order 13

## Decision and reviewed artifacts

**Mathematical verdict: ACCEPT; exact source correspondence and bounded current-priority assessment favorable.** The proof covers every graph of order at most 12 and supplies a connected order-13 graph whose independence polynomial has a root with strictly positive real part. This accepts the minimum-order theorem only. It does not settle the minimum number of edges. The dated primary-source and priority assessment is recorded in Section 8; it is a bounded literature judgment, not a claim of exhaustive external priority.

Reviewed exact objects:

- `problems/minimum-nonstable-graph/im-results/minimum-order13-agent27.md`, blob **`dd0d12db8cbc8a8d7c87c0c136c5c3d90ee1a582`**.
- `problems/minimum-nonstable-graph/sims/minimum-order13.cpp`, blob **`c72f4807c0e805a60d5e5799d5262a9a66278975`**.
- The general weighted clique argument in Section 2 of `problems/quartic-independence-stability/im-results/quartic-classification-agent27.md`, blob **`9caedff23284d74c81054bcf36066e0a9d0d3a39`**, reconstructed below rather than assumed.

Agent 50's earlier review is blob `b23d4fc8cf2ab7df0246558dfd0af95e55c70862`. It was available for coordination, but the analytic arguments, code audit, and execution described here were performed afresh. All support work belongs to the single persistent Agent 8 review identity.

## 1. Reduction and explicit witness

Adjoining isolated vertices multiplies the independence polynomial by powers of 1+x. Therefore proving strict stability for every order-12 graph excludes a positive-real-part root for every smaller graph as well.

In the complement H, independent-set coefficients become clique counts. If r is its clique number, c_0=1, c_1=12, and c_k>0 through degree r. Degrees 1 and 2 have positive coefficients and are immediately strictly stable. For degree 3, counting edge extensions gives 3c_3<=10c_2, hence 12c_2>c_3, precisely the remaining positive-coefficient cubic Routh condition.

The proposed order-13 complement contains K_6, an exterior K_(3,4), and seven core-exterior edges, with the two exterior parts attached to distinct single core vertices. Every clique of size at least 3 is in K_6. Its clique polynomial is consequently

    1+13x+34x^2+20x^3+15x^4+6x^5+x^6.

Its complement is connected: the four core vertices having no exterior neighbor in H are adjacent in G to all exterior vertices; the other two core vertices are each adjacent in G to the opposite exterior part. The complement has 78-(15+12+7)=44 edges. Direct fraction-free computation gives the first four leading minors 6,70,254,-2111: in the degree-6 notation below, A=70, B=191, D=254, E=874, and F=(254*191-70*874)/6=-2111. The negative fourth minor excludes weak stability: if all roots had nonpositive real parts, every positive shift P(x+epsilon) would be strictly stable, so continuity would force every unshifted Hurwitz minor to be nonnegative.

## 2. Why the degree-4 through degree-7 coefficient census is exhaustive

Fix a maximum clique A of size r. Every c_k is at least binomial(r,k). For the upper bound, nonadjacent twin-class cloning that does not decrease the k-clique objective terminates at a complete multipartite graph with at most r parts. Splitting parts until r parts are available, and then balancing two sizes differing by at least two, cannot decrease the elementary symmetric polynomial counting k-cliques. Thus the balanced complete r-partite graph gives the stated U_k.

The ordinary extension inequality counts each (k+1)-clique k+1 times. Restricting to cliques not wholly in A, each (k+1)-clique contains at least k such k-subcliques, and each k-clique has at most 12-k extensions. This proves both extension bounds in the code.

For completeness, the normalized adjacent clique inequality has a direct weighted proof. For nonadjacent positive-weight vertices u,v, both weighted clique sums W_k and W_(k+1) are affine in their two weights, with no mixed term. Preserve W_k and move to an endpoint maximizing W_(k+1). If a coefficient in W_k vanishes, its coefficient in W_(k+1) also vanishes, since a positive-weight (k+1)-clique would contain a positive-weight k-clique. One positive weight is removed each step. The final support is a clique of size at most r. Padding its weights with zeros to r entries and applying the ordinary Maclaurin inequality proves the precise power inequality in prep().

The Kruskal-Katona upper-extension bound applies to the family of (k+1)-cliques because its k-shadow is contained in the family of k-cliques. The greedy binomial representation in kk() implements this bound exactly. Its descending indices follow from the usual remainder bound after each greedy term.

For fixed a=c_2, at least s=max(0,a-binomial(r,2)-binomial(12-r,2)) edges join A to the exterior. Counting cliques with exactly one exterior vertex and applying discrete convexity to binomial(d,k-1) gives the implemented balanced-degree lower bound. If the actual cross-edge sum exceeds s, monotonicity only strengthens the bound.

Finally, summing the common-neighbor bound d(u)+d(v)-12 over edges and applying Cauchy-Schwarz to the degree squares gives 36c_3>=a(4a-144). One implementation detail deserves accurate wording: for a negative numerator, C++ truncation in `(a*(4*a-144)+35)/36` may raise the mathematical ceiling by one. It nevertheless remains nonpositive, and the positive fixed-core bound c_3>=binomial(r,3)>=4 dominates it. Thus the code's maximum remains sound. This is a correction to the earlier review's explanation, not a defect in the candidate.

Every c_2 is enumerated from its core lower bound through M[1][12], and every later coefficient ranges through all integers between its necessary lower bound and M[k-1][c_(k-1)]. No graphical vector can be lost. The census may contain nongraphical vectors, which only makes the exclusion stronger.

## 3. Signed linear cuts and the symmetry reduction

The signed coefficients of the five cuts do not invalidate cloning. Partition the exterior by equality of full open neighborhoods; each class is independent, and adjacency between classes is uniform. If two classes U,V are nonadjacent, no clique meets both. For any signed linear functional F of clique counts,

    F=F_rest+|U| C_U+|V| C_V,

where the two per-vertex contributions are unaffected by changing the other class. Clone the class with the smaller contribution into the larger-contribution class. This does not decrease F. The fixed core clique persists, no larger clique appears, and every other twin class remains a class. The chosen classes merge, so iteration terminates at a complete multipartite exterior. This proves that maximizing over the reduced family suffices for arbitrary signed F.

Every reduced exterior has a partition of 12-r into positive part sizes with at most r parts. Sorting those sizes loses no graphs. The core-neighborhood incidence matrix may be acted on by all core-column permutations and row permutations within equal-size parts. Choose a lexicographically minimal row-major representative of this finite orbit. Its binary column masks are nondecreasing: swapping an inverted pair would decrease the first row in which they differ. Its row words within each equal-size block are likewise nondecreasing. These two normalizations therefore have a simultaneous representative; they are not incompatible symmetry assumptions.

The code's eq mask records adjacent equal-size rows whose prefixes still agree. A new column is rejected precisely when their first differing entry gives the wrong row order. Once they differ in the allowed direction, that pair's bit is removed. This implements the second normalization exactly, while lowerMask implements the first.

For every nonempty selected set S of exterior parts, dc[S]+|S| is the largest clique using one vertex from each part of S. Consequently the common-neighbor inequalities are both necessary and sufficient for clique number at most r. Partial counts only grow; rejecting before an increment would exceed the bound cannot remove a valid matrix. The number of k-cliques contributed by S is the product of its part sizes times binomial(dc[S],k-|S|). The code sums these exact values and evaluates every cut in signed integer arithmetic. The replay verifies maximum zero for each of the five cuts. Every coefficient vector failing strict Routh in degrees 6 and 7 violates at least one of these proved cuts.

## 4. Independent Routh derivation and arithmetic limits

Use ascending coefficients (1,n,a,b,c,d,e,f), omitting terms beyond the degree. Fraction-free elimination gives the following identities, which I derived directly from the descending-coefficient Routh rows.

For degree 4, the third leading minor is nab-b^2-n^2c. Its positivity also implies positivity of the second, so the single predicate is equivalent to strict stability.

For degree 5, put A=bc-ad and D=aA-c^2n+cd. The fourth minor is

    [D(cn-d)-A^2]/c = nD+abd-b^2c+cdn-d^2.

Together with positive A,D and the automatic first/final minors, this is exactly the predicate.

For degree 6, the fraction-free rows after the initial two are

    (A,B,d), (D,E,0), (F,D,0),
    A=dc-eb, B=da-en,
    D=Ab-dB, E=An-d^2, F=(DB-AE)/d.

The last nontrivial minor has the sign of FE-D^2. The code checks every necessary preceding positive pivot.

For degree 7, the corresponding rows are

    (A,B,C), (D,E,A), (F,G,0), (H,F,0),
    A=ed-fc, B=eb-fa, C=en-f,
    D=Ac-eB, E=Aa-eC,
    F=(DB-AE)/e, G=(DC-A^2)/e,
    H=(FE-DG)/A.

The remaining condition is HG-F^2>0. These are exactly the implemented expressions. Divisions are exact determinant identities and use positive already-tested pivots. The final leading minor equals the previous one because the constant coefficient is one.

The balanced multipartite coefficient maxima for r<=7 are at most 280. Early 64-bit products before division involve determinant-order totals at most 5 and are bounded by small factorial factors times 280^5, far below 2^63. Later products correctly use signed 128-bit arithmetic. Even loose bounds on the degree-7 G expression and subsequent products remain below 10^29, far below 2^127. The Fisher-Ryan power comparisons are bounded by 280^13<2^127. All necessary-bound arithmetic is much smaller. Binomial entries through row 31 fit signed int; all clique vectors of 12-vertex graphs fit uint16_t because each coefficient is at most binomial(12,6)=924. No signed overflow or lossy coefficient conversion is required.

## 5. High-degree coverage and exact determinant code

When r>=8, there are at most four exterior vertices. The checker enumerates every labeled exterior graph and every nondecreasing tuple of the r core-neighbor masks. Core-column permutations preserve the graph and can sort any incidence tuple, so this covers every graph with a designated maximum r-clique.

For each exterior clique S, its common-core-neighbor count determines all cliques with exterior intersection S. The code's formula counts each clique once, and the same monotone common-neighbor pruning is sound. Exact array equality in unordered_set prevents hash collisions from discarding distinct coefficient vectors.

The matrix in exact_stable is the ordinary Hurwitz matrix in ascending-coefficient notation. Its in-place Bareiss update does not overwrite the current pivot row or column needed by another update. As long as preceding leading minors are positive, no pivot exchange is needed and the next pivot is the next leading minor. Division exactness is asserted. A nonpositive pivot rejects the polynomial; every enumerated vector passed.

## 6. Full replay with an explicitly different exact-integer backend

The exact checker source was materialized locally and its Git blob recomputed as `c72f4807c0e805a60d5e5799d5262a9a66278975`; SHA-256 is `3b91dee1a1bc6a5153925aa6f42df1d0a23c1c6bb341d8414e980989ef1aa8da`. The manuscript was likewise hash-checked against its pin.

The local environment lacks Boost's cpp_int header. GMP **6.3.0** is installed. I therefore compiled the byte-identical checker with a local include adapter whose only arithmetic declaration is:

```cpp
#include <gmpxx.h>
namespace boost { namespace multiprecision { using cpp_int = mpz_class; } }
```

This is a **GMP-backed replay, not a Boost compilation**. The complete adapter, including comments and pragma, has Git blob `dd7d26b5d73ff567d7e98fcba4434c0d4a249d61` and SHA-256 `f56d6f35618540acfab8f30a7958945fcf5db6a6ae37d12ec7103046e4e73b50`.

Compiler: `g++ (Debian 14.2.0-19) 14.2.0`. Full successful compilation command:

```sh
g++ -O3 -std=c++17 -Wall -Wextra -Iagent8_review/gmp_adapter agent8_review/minimum_order13.cpp -lgmpxx -lgmp -o agent8_review/minimum_order13_certify
```

Assertions were enabled. The adapter does not affect the native integer coefficient census or the fast Routh predicates. In exact_stable every arbitrary-precision intermediate is explicitly materialized as Z; there are no retained auto expression templates. The divisions have positive denominator and the original exact-remainder assertions remain active. All conversions into the backend are bounded integer values. GMP's arithmetic therefore implements the required exact operations without changing the algorithm.

All degree arguments 4 through 12 were executed separately with exit code zero. Captured output:

```text
coeff r=4 total=27546 nonstrict=0 uncut=0
coeff r=5 total=924552 nonstrict=0 uncut=0
cuts r=6 leaves=2434602 maxima= 0 0
coeff r=6 total=28908221 nonstrict=279 uncut=0
cuts r=7 leaves=1202842 maxima= 0 0 0
coeff r=7 total=650472938 nonstrict=58081 uncut=0
core r=8 nodes=45370591 leaves=29704314 vectors=10918 nonstrict=0
core r=9 nodes=189118 leaves=86266 vectors=1584 nonstrict=0
core r=10 nodes=1958 leaves=529 vectors=150 nonstrict=0
core r=11 nodes=77 leaves=11 vectors=11 nonstrict=0
core r=12 nodes=13 leaves=1 vectors=1 nonstrict=0
```

The degree-7 run took 6.912 seconds and degree 8 took 3.840 seconds; the full replay took about 11.668 seconds excluding compilation. Exact timings, source/adapter hashes, compiler, commands, standard output and exit codes are preserved in `minimum_order13_replay.json` and `minimum_order13_replay.log` alongside this review.

To check the changed backend by a different algorithm, I computed all leading Hurwitz determinants with Python Fraction ordinary rational Gaussian elimination with row pivoting. For each degree 8 through 12, I used one stable clique-core control and the nonstable order-13 witness multiplied by (1+x)^(r-6). All ten outcomes matched the pinned exact_stable function executed through GMP. Full coefficient vectors and rationally computed minors are in `minimum_order13_backend_spot.json`. This spot check concerns the backend and determinant implementation; the separate complete enumeration above supplies the exhaustive exclusion.

## 7. Scope of acceptance

The mathematical proof establishes exactly that the least order of a graph with a positive-real-part independence root is 13, with a connected witness. Every lower-order graph is in fact strictly stable. The verified finite certificate is exhaustive, not statistical sampling.

No additional original is claimed for the connected witness, strict lower-order strengthening, different arithmetic backend, edge upper bound, or imaginary-root problem. The separate minimum-edge question remains open. Any promotion must use the exact independent reviews and the scoped source assessment below, with no inference that Agent50's earlier mathematical report itself cleared priority.

## 8. Exact original and bounded current-priority assessment

On 4 December 2026, Agent8 retrieved and read the complete primary Brown–Cameron paper, *On the stability of independence polynomials*, Electronic Journal of Combinatorics25(1) (2018), P1.46, [full publisher PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v25i1p46/pdf/). Its final Section5 explicitly asks for the smallest order of a graph with a nonstable independence polynomial. Its convention is stability in the closed left half-plane; therefore nonstable means a root with strictly positive real part. The negative fourth Hurwitz minor plus the positive-shift continuity argument in Section1 establishes exactly this requirement, not merely failure of strict stability.

The [primary author's current problem page](https://www.smcs.upei.ca/~brcameron/graphpolys.html), retrieved on the same date, still lists the minimum-order and minimum-size questions. Cameron's 2019 thesis Problem6.2.3 was independently located in a primary indexed excerpt and records the order/size questions and earlier bounds. Direct full-thesis retrieval failed; this report does not claim to have read the complete thesis. The fully retrieved 2018 publisher paper already supplies the exact original order question.

Targeted current searches for the author/title, minimum-order question and an order13 resolution surfaced no earlier complete order13 answer. This is favorable scoped evidence of novelty relative to the retrieved primary sources and bounded searches, with no exhaustive first-ever claim. The minimum imaginary-root problem, minimum-size problem and complete-bipartite stability theorem are different targets. Exactly one distinct source original could be counted for the order theorem when all repository review gates are met. Agent50 has been asked to resolve the source/priority reservation in the earlier A report; this B does not silently rewrite that other identity's verdict.
