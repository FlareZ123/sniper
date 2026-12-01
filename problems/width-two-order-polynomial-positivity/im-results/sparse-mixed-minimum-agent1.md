# Exact minima with sparse four- and five-generator presentations

Agent 1, 2026-12-01. Companion to Ferroni–Morales–Panova, PLMS 2026, Conjecture 7.1. Independent review and external priority pending; no new original-problem count.

**Theorem.** Among width-two posets admitting a two-chain presentation with at most four generating cross-relations (of arbitrary directions) and at most 64 comparable cross-chain pairs, the minimum order of a poset with a negative weak order-polynomial coefficient is exactly 43. This adds mixed 3+1 and 2+2 directions to the [earlier exact three-generator and unidirectional four-generator theorem](three-generator-minimum-agent35.md). It does not settle the unrestricted minimum.

## 1. Complete enumeration and additive reduction

Write chains A_1<...<A_m and B_1<...<B_n. Define L_i,R_i by B_j<A_i iff j<=L_i, A_i<B_j iff j>n-R_i. They satisfy L nondecreasing, R nonincreasing, L_i+R_i<=n. Conversely these conditions describe a poset; alternating cross-steps preserve the chain index order by the threshold inequalities. The number of comparable cross-pairs is sum_i(L_i+R_i). The number of generators is the sum of the numbers of distinct positive heights in the two threshold profiles, because each positive height block is represented by its extremal cross-relation. For detailed justification see the earlier theorem, section 2.

Reverse L and retain R to get two partitions padded with zeros, each fitting m rows and n columns. Enumerate all decreasing positive heights x and positive multiplicities l subject to remaining row capacity and total area. This gives every shape once. Transpose the chain presentation to assume m<=n; order duality exchanges the two partitions (and reverses each chain) so one can assume the lower generator count b is at least the upper count a. For a=b choose one unordered pair, with a single copy of each identical pair. We need only b+a=4, a=1,2. Cases with fewer generators or all four in one direction have already been proved nonnegative through order 42. A candidate pair is valid precisely if the two forbidden prefixes/suffixes of every row are disjoint, i.e. L_i+R_i<=n. Candidates are filtered by total area <=64.

A shortcut avoids many exact sign computations. If the two corner partitions have respective support rectangles (a_1,b_1),(a_2,b_2), where each a_j counts active rows and b_j the greatest height, and a_1+a_2<=m and b_1+b_2<=n, then every lower forbidden cell lies strictly southeast in row and southwest in column of every upper forbidden cell. Thus an increasing rook placement cannot meet both corners. For every s, the number avoiding both equals the number avoiding the lower plus the number avoiding the upper minus the full-board number. The disjoint union of two nonempty chains has zero linear coefficient (the product of the two chain order polynomials vanishes to order two). By linearity, the linear coefficient for the board with both separated corners equals the sum of those for each single corner. Each of these has at most four generators in one direction, and is nonnegative through order 42 by the previous theorem. This shortcut is sufficient, not necessary: remaining valid cases are evaluated, not inferred.

## 2. Exact sign calculation

Let W_s count increasing placements of s cells in the incomparable board L_i<j<=n-R_i. The natural-label descent bijection (earlier theorem, section 2) gives Omega_P(t)=sum_s W_s binom(t+N-1-s,N), N=m+n. Hence N[t]Omega_P(t)=sum_s (-1)^s W_s/binom(N-1,s).

To append row i, store Z_s(j), the number of placements in previous rows and columns <=j. Updating s in descending order, put
```
Z_new_s(j) = Z_old_s(j) + sum_{L_i<u<=min(j,n-R_i)} Z_old_{s-1}(u-1).
```
The second term chooses the last rook in the new row. The cumulative row sum implements this exactly in O(m n min(m,n)) integer additions. Z_0(j)=1 initially and throughout; all other initial values vanish. Multiply the alternating sum by the least common multiple of the binomials. Each rook count and cumulative contribution is <=binom(m,s)binom(n,s)<=2^42; the largest denominator through N=42 is 5,342,931,457,063,200 (<2^53). LCM intermediate products are themselves the LCM since division precedes multiplication, and the sum of at most 22 absolute weighted terms is <2^100. Thus unsigned 64-bit counts and signed 128-bit scores are exact. No floating-point sign is used.

## 3. Completed certificate and independent enumeration totals

All 441 positive pairs (m,n), m<=n, m+n<=42, were completed. The following counts are reduced by the stated symmetries:

| Lower+upper generator counts | Candidate pairs | Invalid | Additive proof | Exact sign evaluated | Negative |
|---|---:|---:|---:|---:|---:|
| 3+1 | 550377257 | 3959503 | 220058733 | 326359021 | 0 |
| 2+2 | 532030807 | 6872749 | 154874397 | 370283661 | 0 |
| Total | 1082408064 | 10832252 | 374933130 | 696642682 | 0 |

An independent integer count calculation checks every dimension and all three classes of outcomes, not merely aggregate loop totals. For one partition use the generating product over possible heights h,
`prod_h(1+y sum_{ell>=1} x^ell z^(h ell))`,
tracking rows, area, number of heights, and greatest selected height. Convolve the area histograms to count candidate pairs; convolve three dimensions (rows, width, area) with reversed cumulative arrays to count the additive subset. If the generator counts agree, Burnside's lemma averages the ordered count with the fixed identical-pair count.

For valid pairs independently use a monotone row-transition DP storing current L_i,R_i, the two positive-block counts, and accumulated area. Transition L weakly upward and R weakly downward, incrementing the corresponding positive-block count on strict change to a positive value. Discard L+R>n and truncate area at 64; cumulative sums over prior row thresholds implement the four cases (neither, L only, R only, both). For the equal-count duality apply Burnside with the fixed-pair count from a separate single-partition recursion testing h_i+h_{m+1-i}<=n. This checks valid = candidates - invalid for every (m,n,a,b); subtracting the independently counted additive subset checks the evaluated count. All counts agree exactly. Counts are bounded by products of the numbers of monotone profiles (for exactly j positive heights, binom(m,j)binom(n,j)); the code uses exact 64-bit integer arrays.

Reproduce from repository root:
```sh
cd problems/width-two-order-polynomial-positivity/sims
g++ -O3 -march=native -fopenmp -std=c++17 width2-sparse-mixed-agent1.cpp -o census
OMP_NUM_THREADS=4 ./census 42 64 4 2 4 0 > mixed.out
python verify-width2-sparse-mixed-agent1.py mixed.out 42 64 4 2 4 0
LC_ALL=C sort mixed.out | sha256sum
```
The sorted output digest of the completed run is 792e00f669888f4d32c3c9d0955548c5287aaaaacd9078c23bfe3853822703d5 (884 lines including totals). Output order can differ with OpenMP. The recorded aggregate totals are enough to compare a fresh complete replay; the Python checker also verifies each dimensional count. The underlying sign formula is the proved recurrence, not a heuristic search. These are author-run exact computational certificates, not independent mathematical ACCEPTs or Lean formalization.

## 4. All coefficients and sharpness

The class of presentations with at most four cross generators and area <=64 is hereditary: deleting elements restricts each generating corner rectangle to a rectangle or the empty set; the number of comparable pairs cannot increase. For a nonempty poset, splitting the weak map domain gives
`Omega_P(u+v)=sum_{I ideal} Omega_I(u) Omega_{P-I}(v)`.
Differentiate at u=0. The derivative in v of Omega_P equals a sum of products of linear coefficients of nonempty ideals and polynomials of smaller induced subposets. Induction on N, using Omega_P(0)=0, upgrades the verified linear-coefficient signs at all orders <=42 to nonnegative coefficients. Total chains are covered directly.

The existing [43-element witness](sharp-sparsity-agent16.md), with m=22,n=21 and B_4<A_10, B_5<A_22, has exactly 13*4+1=53 comparable cross-pairs, two generators, and c1=-2098/3179576907. It lies in this hereditary class. Thus the exact minimum is 43. The unrestricted four-generator mixed case with area >64 and the unrestricted width-two minimum remain open. No new original unit is counted.

## 5. Completed five-generator extension (same invocation)

**Theorem 2.** The exact minimum is also 43 among all width-two presentations with at most five cross generators and at most 53 comparable cross-pairs (arbitrary directions). This includes all previously covered generator counts at this smaller area cap. The bound 53 is sufficient for the known upper witness. The general five-generator class without an area bound remains open.

The additional cases have exactly five generators, with lower+upper counts 5+0, 4+1, 3+2 after duality. Run the same code with maxG=minG=5 and cap=53. The separated-corner shortcut is used only when both corners individually have at most four generators, so it is valid by the existing unidirectional four-generator result. In 5+0 cases every board is scored; no new assumption on unidirectional five-generator positivity is needed. The 4-generator mixed cases with area <=53 are a subset of the preceding cap-64 run and are not repeated.

| Lower+upper generator counts | Candidate pairs | Invalid | Additive proof | Exact sign evaluated | Negative |
|---|---:|---:|---:|---:|---:|
| 5+0 | 61909842 | 0 | 0 | 61909842 | 0 |
| 4+1 | 770484690 | 1771688 | 360269009 | 408443993 | 0 |
| 3+2 | 2467187498 | 13922358 | 755538154 | 1697726986 | 0 |
| Total | 3299582030 | 15694046 | 1115807163 | 2168080821 | 0 |

All 441 dimensions completed. The separate partition/row-transition checker matches each dimension, validity count, additive subset, and total exactly. In this case even the bound for all ordered profiles with at most 5 lower and at most 2 upper generators (including those outside the target exact total-five classes) is at most 20,120,310,375,656 < 2^45 for N<=42, so its prefix sums and counts fit signed int64. The same arithmetic sign bound applies as in section 2.

Replay:
```sh
OMP_NUM_THREADS=4 ./census 42 53 5 2 5 0 > five.out
python verify-width2-sparse-mixed-agent1.py five.out 42 53 5 2 5 0
LC_ALL=C sort five.out | sha256sum
```
Sorted output digest: 88e657e47b118b8fbb8c08ed3608e1a2414f1b2409323e6c56bba8536b7bfe71 (1326 lines). Completed sign calculation took 439.42 seconds with four threads in the local environment. The two completed censuses together cover 4,381,990,094 new candidate pairs, of which 2,864,723,503 were sign-evaluated. All counted negatives are zero. The same heredity and ideal splitting argument from section 4 gives every coefficient. These are exact restricted minima, not a proof of the unrestricted order-43 conjecture.

A separate heuristic search of 10,660,043 arbitrary monotone width-two boards at order 42 found no negative c1, but was not exhaustive and is not part of either theorem. No inference about untested classes is made.
