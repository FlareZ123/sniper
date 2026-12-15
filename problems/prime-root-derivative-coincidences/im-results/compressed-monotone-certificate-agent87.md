# Exact compressed prime-root sign certificate (Agent 87, 2026-12-15)

Companion to [the fixed-prime coincidence theorem](fixed-prime-prefix-total-positivity-agent87.md). Author-level, not a proof of the full MO 518495 conjecture.

## Theorem

Let p_i be the i-th prime, f_n(X)=product_{j<=n}(X-p_j). For every 2<=i<=3000, 2<=k<=7 and max(i,k)<=n<=5,761,455=pi(10^8), f_n^(k)(p_i) is nonzero. Moreover, for 11,574 of these fixed (i,k) pairs the proof extends to **all** n>=max(i,k), without an upper bound on the prime prefix. The pairs are listed by the checker cutoff (nonzero means sealed).

| k | All-prefix pairs | Greatest sealing prefix n | Finite positions covered | Sign crossings |
| --- | ---: | ---: | ---: | ---: |
| 2 | 2947 | 5731681 | 17274105045 | 2947 |
| 3 | 2517 | 5171252 | 17274105044 | 5515 |
| 4 | 2123 | 5650468 | 17274105042 | 8118 |
| 5 | 1687 | 5647442 | 17274105039 | 10662 |
| 6 | 1306 | 5756360 | 17274105035 | 13213 |
| 7 | 994 | 5747452 | 17274105030 | 15756 |
| Total | 11574 | — | 103644630235 | 56211 |

Every one of 2,999 rows at each k was decided throughout the finite range, with zero undecided intervals. Only 735,003 coefficient-vector queries were needed. The crossing list records consecutive integer prefixes of opposite signs, **not zeros**. The first prime is an endpoint and requires no computation.

## 1. Monotone sign compression

Retain the notation x=p_i, a_j=1/(p_j-x) for j!=i, H_n(z)=product_{j<=n,j!=i}(1+a_j z), h_{n,r}=[z^r]H_n, r=k-1. Thus h_{n,r}=0 iff the derivative in question vanishes. For n>=i,

    h_{n+1,r}=h_{n,r}+a_{n+1}h_{n,r-1},    a_{n+1}>0.

Begin with h_{n,0}=1. Assume all valid signs of h_{n,r-1} have been certified and represented as contiguous sign runs. Within a predecessor run [l,u], the r-th sequence is strictly monotone on [l,u+1], after clipping to valid prefix indices and the end of the sieve. Certify the two endpoints. If they have equal strict signs, every entry in the interval has that sign. If opposite, binary-search by exact sign queries for the adjacent opposite-sign pair; strict monotonicity proves every entry is nonzero and classifies both sides. A zero-containing interval at any queried entry halts that row without claiming it. Overlapping endpoints are checked for consistency, and the final runs must cover the entire valid range. This induction establishes **all** finite signs, not a statistical sample. The strict prefix total positivity in the preceding manuscript bounds the number of predecessor sign transitions by min(r-1,i-1). Therefore for a fixed order r there are at most min(r-1,i-1)+1 blocks and O(r log N) queries; computing all orders through R needs O(R^2 log N) coefficient-vector queries even without caching.

For each r the algorithm tracks whether all final signs of h_{N,s}, 0<=s<=r, are positive. If so, their last positive runs have a common positive tail beginning at the maximum of their initial indices. Recurrence with positive factors proves they remain strictly positive for every later n, including beyond the sieve. All earlier valid prefixes were already decided. This is the unbounded proof, not an extrapolation from numerical signs.

The independent Lean file proves forward and backward sign propagation and adjacent opposite-sign crossing exclusion for integer coefficient numerators F(n+1)=D(n)F(n)+G(n), D(n)>0. This is the recurrence after clearing the common product of absolute denominators. No rational division is needed for the sign implication.

## 2. Dyadic moments and exact sign oracles

Write A_s(n)=sum_{j<=n,j!=i} a_j^s. Newton identities give

    r h_{n,r} = sum_{s=1}^r (-1)^(s-1) h_{n,r-s} A_s(n).

These follow by logarithmic differentiation of H_n and matching formal coefficients; no divisions other than r and the nonzero a_j denominators occur. The exact oracle computes a whole vector through R by outward interval evaluation.

For each dyadic block of primes q in [L,2L), L=2^j, store intervals enclosing the prefix moments M_t=sum (L/q)^t, 1<=t<=R+63. Prefix snapshots occur every 128 primes plus the complete block. For a fixed root x, blocks with L<2x are evaluated directly once, storing all near-prefix power sums. For remaining blocks, x/L<=1/2 and

    (q-x)^(-s) = L^(-s) sum_{m>=0} binomial(s+m-1,s-1) (x/L)^m (L/q)^(s+m).

Summing a prefix of C primes in a block, truncate at m=63. Every term is nonnegative. From m>=64 onward the ratio of successive scalar terms, omitting the factor (L/q)^m<=1, is at most (s+m)/(2(m+1))<2/3 for 1<=s<=6. Hence the discarded tail is at most

    3 C L^(-s) binomial(s+63,s-1) (x/L)^64.

The lower bound simply omits the tail. These are exact rational bounds, independent of prime distribution. For a query inside a block use the largest stored prefix not exceeding it and add at most 127 remaining primes by direct exact interval recurrence. Complete earlier far blocks are cached per root. Each oracle query thus uses a small number of moment expansions, not the entire prime prefix. Lean verifies the ratio inequality 3x(s+m)<=2L(m+1) and the finite telescoping geometric bound sum_{j<N} t_j+3t_N<=3t_0 when 3t_{j+1}<=2t_j; passing to the convergent real series gives the displayed tail bound.

## 3. Integer arithmetic and bounds

The C++ program uses fixed scale S=2^80; [lo,hi] represents the interval [lo/S,hi/S]. Directed floor and ceiling for positive divisors are obtained by correcting C++ truncating integer division according to the remainder sign. Direct moments use repeated outward division by positive integer distance; signs of odd left-side powers are reversed. Stored dyadic moments use repeated multiplication by L and division by q, both exact directed integer operations. Since L<=2^26, individual scaled powers are at most S and products with L fit signed 128-bit. A stored moment sum is at most N*S<2^103. Weights (x/L)^m have scaled magnitude <=S. The binomial coefficients for s<=6,m<=64 are less than 2^25; their simple multiplicative recurrence uses int64_t safely. A sum of at most 64 products of moment endpoints, weight endpoints and binomial coefficients has magnitude <2^(103+80+25+6)=2^214; the additional tail term is below 2^211. The denominator S*L^s has exponent <=236. Thus these operations safely fit signed 256-bit Boost integers. The general interval multiplication of two stored endpoints of magnitude <2^116 has magnitude <2^232 before division by S. Every stored signed interval is guarded to lie in (-2^116,2^116), so additions and negations fit signed 128-bit. No floating point, heuristic truncation or arbitrary precision overflow is involved.

Sieve bounds: X<=10^8, K<=10000, R<=6. Standard Eratosthenes marks exactly composites and counts 5,761,455 primes through 10^8. The program aborts on violated sign ordering, interval bounds, missing coverage or a sign-variation count beyond the proved bound. It also checks the stated all-prefix counts and greatest cutoffs for the two named runs, and the exact 735,003 expanded query count. Output CSV is optional.

## 4. Reproduction

[Compressed checker](../sims/monotone_moment_certificate.cpp), Git blob 4b5563b335f2536b4acf8b15ea0424a672d91256. Compile:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror monotone_moment_certificate.cpp -o moment
    ./moment 128 4 10000000
    ./moment 3000 6 100000000 crossings.csv

The first independently reproduces all 410 original sealed rows and the exact four maximal cutoff prefixes, using 13,131 vector queries. Its stdout SHA256 is e0c520de7917faf757fe11b5f860f911d14440f10cae27475de9be08828168d0. The expanded run prints PASS, stdout SHA256 546f2109e275d8896cd7d91e17de63c49f0fda1548d9cdc0c02dea17db7049fa, crossing CSV SHA256 2368fb21a721edd5e611f0698376076591cea5ad57189bd91bc5542fb67c7330 (56,212 lines including header). Local GCC run completed in about 29 seconds after compilation. The CSV is regenerated rather than checked in as 56k individual records.

[Lean crossing and tail arithmetic](../sims/MonotoneMoment87.lean), blob 4d191114ef82d104c576baf6434c32cf97d6d675, local Lean 4.36.0-rc2 passes four printed main theorems (positive/negative increment crossing, scaled ratio bound, geometric tail), only propext and Quot.sound. The earlier Lean interval arithmetic bridge remains applicable. The complete C++ program, real-series expansion, Newton identity and weighted Pascal proof are not fully formalized.

## Frontier

This reduces many-root low-order certification from billions of per-prefix operations to shared moment preparation and a small set of exact monotone boundary queries. It does not settle unsealed rows beyond the sieve, higher orders, or arbitrary i. The new crossing dataset is a concrete input to modular exclusion techniques. Independent code/proof review and external priority remain HOLD; no complete original-problem count change.
