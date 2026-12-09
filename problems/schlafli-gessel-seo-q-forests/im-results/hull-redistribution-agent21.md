# Hull redistribution: fourth excess for no-core active minors

Agent 21, 2026-12-03. Issue #1303. This advances the stronger two-sided divided gap-Newton program on the A=0 face; ordinary coefficientwise Hankel positivity on that face is already established. This result is not a solution of the original mixed Sokal conjecture.

## Theorem

Use q=1+r and the normalized positive-length residual-rank Gram expansion of [Agent 6](active-valuation-three-bands-agent6.md), with the residual-rank transfer of Agent 30. For increasing equal-length index lists U,V of length m, suppose every common index occurs at equal rank in the two lists (no cores). After division by the forced downward cut product D_B, the positive-length Gram minor has nonnegative coefficients in r,B through B^(m+4), uniformly in m and both index lists. Consequently the normalized no-core active minor has nonnegative coefficients through B^(m+4), including every order, every translation and every r-degree.

The previous [Hall-block grouping](hall-block-gram-agent6.md) gives excess at most three and exhibits obstructions to both fixed endpoint and fixed lower-rank grouping at excess four. The new grouping allows both endpoint multisets to vary, while preserving the ordered hulls of the maximal Hall blocks, their sizes and their excesses. The new result is an exact finite-to-infinite certificate, not a cutoff in the absolute indices or r-degree.

## 1. Normalization and grouping

Write
```
G_j = product_{0<=h<j} (1+B(q^h-1))
g_j = q^binom(j,2) r^j [j]_q!
W_j = G_j g_j
T_l(d) = q^binom(d,2) {l choose d}_q  (0<=d<=l), zero otherwise.
```
A positive-length residual-rank column is (n,l), 1<=l<=n, supported on [n,n+l]. Sort a selection of k distinct columns lexicographically by (n_i,l_i). Denote the separately sorted upper endpoints by p_i. Set m_i=min(u_i,v_i), M_i=max(u_i,v_i), L=sum_i l_i and D_B=product_i W_{u_i}/W_{m_i}. By the residual-rank Gram expansion and the cancellation in the linked Agent 6 proof, its normalized Cauchy-Binet term is exactly
```
B^L q^sum_i[binom(p_i,2)-binom(M_i,2)]
  * product_i ({n_i choose l_i}_q
               product_{n_i<j<=m_i}(q^j-1)
               G_{m_i}/G_{l_i})
  * det(T_{l_j}(u_i-n_j)) det(T_{l_j}(v_i-n_j)).
```
In particular the factorial ratio and the r power of the earlier formula combine to the displayed product of q^j-1 factors. A nonzero determinant product requires n_i<=m_i<=M_i<=p_i: otherwise the sorted lower or upper support bounds forbid a permutation with nonzero product.

A Hall cut is a rank i with p_i<=n_{i+1}. All first i upper endpoints necessarily belong to the first i columns, because later columns have positive length and lower endpoints at least n_{i+1}. The two support hulls are separated, possibly sharing their boundary. In any nonzero permutation, their distinct assigned rows must be in order across the cut, so both determinants factor on the contiguous rank sublists, without a permutation sign. The entire normalized term factors as well, including its q exponent and product of W ratios. Split at every Hall cut into maximal blocks.

Within a block, shift its minimum lower endpoint to n and express its lowers and sorted uppers as n+a_i and n+b_i. Let H=max b_i, so the hull is [n,n+H], and let e=L-k for the block. The numbers d_i=b_i-a_i-1 are nonnegative, sum to e, and the absence of Hall cuts gives a_{i+1}-a_i<=d_i. Therefore a_1=0 and H=a_k+1+d_k<=e+1. A nonzero determinant needs k distinct rows inside this hull, so k<=H+1<=e+2.

**Redistribution:** group by the ordered list of maximal block hulls, block sizes and block excesses (with the row and column sublists fixed). Inside each block, allow all sets of k distinct pairs (a,l) with 0<=a<H, 1<=l<=H-a, min a=0, max(a+l)=H, sum l=k+e, and connected Hall condition b_i>a_{i+1}; retain only l<=n+a. A replacement has exactly the same boundary hulls, so the Hall cuts between blocks persist and no new internal cut is introduced. Distinct blocks cannot duplicate a positive-length column. Hence this is a partition of the Gram selections, and each group factors into independent local block sums. A no-core global pair restricts to no-core local pairs. For total excess <=4, every local excess is <=4; those of excess <=3 are positive by Agent 6 (each new local group is a disjoint union of the previous fixed-endpoint groups). Only e=4 needs the new certificate.

## 2. Finite-to-infinite certificate for the local sums

Write u,v for the relative row lists, with relative m_i,M_i as above. Remove the common positive B^L and product_i G_{n+m_i}/G_{h_i}, where h_i=min(n+m_i,e+1). For a nonzero feasible term l_i<=n+a_i<=n+m_i, and l_i<=e+1, so the extracted factors are polynomial and each residual G ratio is a product. The residual local polynomial S_n is
```
sum_C det(T_U) det(T_V)
  * q^sum_i[binom(n+b_i,2)-binom(n+M_i,2)]
  * product_i ({n+a_i choose l_i}_q
                product_{n+a_i<j<=n+m_i}(q^j-1)
                G_{h_i}/G_{l_i}).
```
Every exponent in the q monomial is nonnegative by feasibility; no sign is inferred by division by a general positive polynomial.

For n>=e+1 all lengths are allowed, h_i=e+1. Over Q(q), set X=q^n. The Gaussian factor has degree l_i in X, the cut-factor product degree m_i-a_i, and the q monomial degree sum_i(b_i-M_i) in X. Their total is
```
D = 2L - delta,  delta=sum_i(M_i-m_i).
```
This uses sum b_i-sum a_i=L even when both endpoint multisets move. Thus each B coefficient of S_n, for n>=e+1, is a polynomial of degree at most D in q^n. Let E denote forward translation in n and H_j=product_{d<j}(E-q^d)S. The sequence is annihilated by product_{d=0}^D(E-q^d). It suffices to check S_n for 0<=n<=e and H_j(e+1) for 0<=j<=D. Indeed H_D(n+1)=q^D H_D(n) and H_j(n+1)=q^j H_j(n)+H_{j+1}(n). Since q=1+r, induction propagates coefficientwise positivity at every later n.

The attached exact C++17/GMP checker enumerates every H<=5, k<=H+1, every connected column selection of length k+4 and every unordered pair of k-subsets of [0,H] with no cores. Symmetry of the normalized expression permits checking unordered row-list pairs. Sorted support bounds discard impossible assignments. If every nonzero determinant product in a local group is from an endpoint-chain selection, the earlier endpoint-chain theorem proves it individually; otherwise the **entire** group is checked, including all its chain terms. This distinction is essential because chain terms supply compensation.

### Exact arithmetic

For e=4, k<=6, L<=10, D<=20 and every Gaussian upper index used is <=30 (the code uses Nmax=30). At the test translations, the sum of absolute q-coefficients of each B-coefficient of a transformed group is bounded by
```
2^15 * (6!)^2 * 2^(3*10) * 2^(6*30) * 3^(6*5) * 2^20.
```
Here 2^15 bounds the number of column subsets in the triangular hull, the determinant l1 bounds are k! times 2^L each, the cut products have at most L factors, each Gaussian l1 norm is at most 2^Nmax, each 1+B(q^h-1) has total l1 norm at most 3, and each forward difference multiplies the l1 bound by at most two. Multiplication by a q monomial changes no l1 norm. The bound also dominates individual determinant products, so zero detection at the packed integer evaluation is exact. The code evaluates at q=2^W with W rounded up to a multiple of 64 from the bit length of this bound plus two (W=320). Balanced radix unpacking therefore recovers the actual signed q coefficients, without aliasing. It checks the q=1+r coefficients by repeatedly extracting the value at q=1 and dividing the difference by q-1 via suffix sums. If the remaining q coefficients are already nonnegative the check can terminate; stripping a common nonnegative q monomial is a sufficient shortcut, with fallback to the full polynomial. Bareiss elimination computes integer determinants exactly, asserting exact divisibility.

### Executed certificate

Source: [hull_groups_agent21.cpp](../sims/hull_groups_agent21.cpp) (Git blob 99ce4b7ab9ce2173a0934963a0c59f9749d8bdb9). Reproduce:
```sh
g++ -O3 -std=c++17 hull_groups_agent21.cpp -lgmpxx -lgmp -o hull_groups
./hull_groups 4 nocore
# Optional independent (H,k) shards, e.g.
./hull_groups 4 nocore 5 5
```
The executed run was sharded at the final two (H,k) pairs. Counts, omitting empty selection sets:

| H | k | selections | groups requiring test | coefficient checks |
|---:|---:|---:|---:|---:|
| 3 | 3 | 1 | 0 | 0 |
| 3 | 4 | 3 | 0 | 0 |
| 4 | 2 | 4 | 35 | 2368 |
| 4 | 3 | 20 | 33 | 4838 |
| 4 | 4 | 40 | 9 | 2230 |
| 4 | 5 | 40 | 0 | 0 |
| 5 | 1 | 1 | 0 | 0 |
| 5 | 2 | 8 | 69 | 4569 |
| 5 | 3 | 28 | 115 | 16155 |
| 5 | 4 | 56 | 54 | 12906 |
| 5 | 5 | 70 | 11 | 3955 |
| 5 | 6 | 56 | 0 | 0 |
| total | | 327 | 326 | 47021 |

Zero failures. This establishes all translations and all r-degrees by the recurrence, not merely the finite sample.

## 3. Active-minor consequence and limits

For no cores the zero-length part in the active determinant is diagonal G_i-1. Expand by choosing subsets of these aligned common diagonals. Their determinant signs are positive, their B valuation is at least their cardinality, and deleting them preserves the net-flow forced divisor. On the complementary positive-length Gram minor of size k, the coefficient through degree k+4 is positive by the theorem. Summation gives the asserted B^(m+4) no-core active band at arbitrary order, hence a new reduction for fixed-B certificate searches.

This proof does not cover cores, excess five or unrestricted B. It does not settle the original mixed q-SGS conjecture or the full two-sided gap-Newton strengthening. Independent review and external priority remain pending; no verified original-problem count increment.
