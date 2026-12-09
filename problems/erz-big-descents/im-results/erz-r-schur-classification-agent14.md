# Complete fixed-gap Schur classification on length-three pattern sets

Agent 14, 2026-12-01. Exact all-size answer to the **generalized Question 4.7 on the length-three domain** for every integer threshold r>=2. Together with [the r=1 classification](schur-classification-agent14.md) this covers every positive gap threshold; it does not claim to classify arbitrary-length patterns or ordinary descents r=0.

For a set S of allowed length-three patterns, let W_n(S) consist of permutations whose every triple standardizes to a member of S (forbidden set Pi=S3 minus S). Write D_r(w)={i:w_i-w_(i+1)>r} and
\[
Q^{(r)}_n(S)=\sum_{w\in W_n(S)}F_{n,D_r(w)}.
\]
The problem is from ERZ, [Counting Pattern-Avoiding Permutations by Big Descents](https://doi.org/10.1007/s00026-026-00805-1), Ann. Comb. (2026), Section 4.3, the paragraph after Conjecture 4.9.

## Theorem

Fix any integer r>=2. Symmetry of every Q_n is equivalent to Schur positivity of every Q_n, and to membership of S in one of the following classes:

| Allowed set S | Condition | Number |
|---|---|---:|
| S contains neither 231 nor 312 | arbitrary other patterns | 16 |
| S contains 231 but not 312 | 123 absent; not both 213 and 321 present | 6 |
| S contains 312 but not 231 | 123 absent; not both 132 and 321 present | 6 |
| {123,231,312}, or S3 | always | 2 |
| {231,312}, {132,231,312}, {213,231,312}, {132,213,231,312}, {231,312,321} | only r>=3 | 5 |

Thus the counts are **30 of 64 for r=2, 35 of 64 for every r>=3**, in contrast to 19 for r=1. Except for the full S3 and the increasing rotations {123,231,312}, the listed sets admit no r-descent at any n. Every non-listed set already fails symmetry at n=r+2 or r+3. This latter uniform bound is on the degree of the witness as a function of r, not a finite search extrapolated in r.

## 1. Marginals detect every failure

For any n>=2 define H_i=|{w in W_n(S): i in D_r(w)}|. The coefficient of the monomial quasisymmetric function whose composition is (1,...,1,2,1,...,1), with the unique 2 starting at position i, is |W_n(S)|-H_i: in the fundamental expansion, every break except i is available. If Q_n is symmetric, these coefficients are equal for all i, so H_i must be constant. We will exhibit nonconstant marginals for every excluded set. Reverse-complement (RC) sends H_i to H_(n-i) and preserves gap sizes; only representatives are needed.

For n=r+2 the only possible r-descent is the adjacent pair n,1. For n=r+3 the only possible qualifying pairs are n,1; n,2; n-1,1. These observations apply to every r>=2.

## 2. Zero, one, or two forbidden patterns

For no forbidden patterns the full sum is the involution omega of the chromatic symmetric function of the natural unit interval graph with edges at distance <=r. This is the q=1 case of Shareshian–Wachs, [Chromatic quasisymmetric functions](https://doi.org/10.1016/j.aim.2015.12.018), Theorem 3.1 (Chow's earlier unweighted expansion), with the order P defined by a<_P b iff b-a>r. Gasharov's theorem gives Schur positivity for (3+1)-free posets; omega preserves it by conjugating partitions. The relation P is a unit interval order, hence (3+1)-free. This established case is not new.

All six singleton forbidden sets fail at n=r+2. The table gives H_i for representatives; C_j denotes the Catalan number.

| Forbidden Pi | H_i |
|---|---|
| {123} or {321} | binom(n-2,i-1) |
| {132} | C_(i-1) |
| {231} | C_(n-2) if i=1, zero otherwise |

For 123/321, the entries on either side of n,1 must be decreasing/increasing respectively, and any choice of the i-1 entries before n is possible; these orderings suffice. For 132, the maximum decomposition forces the left side to be the upper interval and the right side to be increasing after the initial 1. For 231, the left side must be empty since any entry there together with n,1 forms 231; the tail after 1 is arbitrary 231-avoiding. RC supplies 213 and 312. Since n>=4 these marginals are nonconstant.

For the fifteen double forbidden sets, use the [structural classes and descriptions](general-gap-agent14.md), which are the standard ERZ/Simion–Schmidt templates. Except for the two indicated special pairs, the n=r+2 marginals below are nonconstant.

| Forbidden Pi (RC representative) | Marginals H_i at n=r+2 |
|---|---|
| {213,231} | 2^(n-3) at i=1 only (max then min in the interval-choice code) |
| {213,312} | 1 at i=n-1 only (mountain whose decreasing suffix is just 1) |
| {123,132} | 1 at i=n-2,n-1 only (two blocks of lengths n-2,2 or n-1,1) |
| {132,213} | 1 at all positions (two increasing skew blocks) |
| {231,321} | 1 at i=1 only (tail after 1 increasing) |
| {231,312} | 0 at all n, all r>=1 (layered permutations) |
| {123,231} | 1 at i=1 only (decreasing pieces around 1) |
| {132,321} | 1 at all positions (increasing interval preceding 1) |
| {123,321} | r=2: 2 at i=2 only; r>=3: all zero for every n |

For {132,213}, use n=r+3. Skew increasing interval blocks have qualifying boundary iff adjacent lengths sum to at least n-1. Two blocks contribute once at each position. Three blocks contribute at the first boundary if the final block is a singleton, or at the second if the first is a singleton. The possible positions of these two additional contributions are respectively 1..n-2 and 2..n-1; no more than three blocks can contribute. Thus H_1=H_(n-1)=2 and all internal H_i=3.

For {132,321}, the interval [a,b] preceding 1 is increasing, and the remaining suffix increasing. The only possible large drop is b->1 at i=b-a+1; at fixed i the choices are b>=max(i+1,r+2). At n=r+3 this gives H_i=2 for i<=r+1 and H_(r+2)=1, so it too fails.

For {123,321}, the only size-four avoiders are 2143,2413,3142,3412; only 2413 and 3412 have 4->1, both at position 2. Erdos–Szekeres excludes n>=5. Thus the r=2 failure and r>=3 success are exact.

## 3. Three or more forbidden patterns

Use the five structural orbits and the at-most-two-allowed-set table from [the complete enumeration manuscript](many-patterns-agent14.md). The following case breakdown is explicit in the allowed set S.

* Neither 231 nor 312 allowed: every adjacent nonunit drop would produce 231 or 312 with a value between its two entries, hence D_r empty for every r>=1.
* At most two allowed triples: the only unbounded large drop families are S={123,231} and its RC mate {123,312}, each with a single n->1 at a fixed end position for n=r+2. S={231,312} permits 3412 at n=4 with gap 3 at position 2; it fails for r=2 and succeeds for r>=3. The other sets have gaps at most 2 or are empty for n>=4, as follows directly from the singleton/paired templates.
* S={123,132,213} consists of direct monomer/dimer tilings (no gap>1); its complement S={231,312,321} consists of skew increasing monomer/dimer tilings (boundary gap at most 3). The latter fails at r=2,n=4 because only the two-dimer permutation 3412 has a qualifying gap, at position 2; it succeeds for r>=3.
* The eight moved-point families are the transforms of w_x=1...x-1,x+1...n,x, 1<=x<=n. The identity, RC, inverse and inverse-RC transforms have a possible drop n-x; for n=r+2 only x=1 qualifies, once at a fixed end position. **Correction to the earlier general-gap description:** R and C of w_x have maximal gap 2, but R and C of w_x^(-1)=1...x-1,n,x...n-1 have a drop n-x+1 for 2<=x<n, not a gap of 2. At n=r+2 only x=2 qualifies, again at a fixed end position. The six excluded allowed sets are {123,132,231}, {123,213,312}, {123,132,312}, {123,213,231}, {213,231,321}, {132,312,321}. The R/C sets {132,231,321}, {213,312,321} admit no r-descent for r>=2. The corrected histogram for inverse-R/C is n + (t-1) max(0,n-r-1) for n>=1,r>=1, unchanged at r=1.
* The four v_k families, v_k=1...k,n...k+1, 0<=k<n, are gap<=1 in the original and RC forms. The R/C forms (allowed {123,231,321}, {123,312,321}) have one possible junction gap n-k when k>=1; at n=r+2 only k=1 qualifies at one end. Thus they fail.
* S={123,231,312} consists of increasing cyclic rotations. If n<=r+1 there are no r-descents; if n>=r+2, identity has none and each singleton D_r={i} occurs exactly once. Consequently Q_n=s_(n)+s_(n-1,1) in the latter range by the standard-tableau fundamental expansion; in the former range it is |W_n|s_(n). The complementary decreasing rotations S={132,213,321} have only unit drops and also succeed.
* The remaining four three-allowed-set families exclude 123 and 321 and are empty for n>=5. S={132,213,231},{132,213,312} retain only 2143 at n=4 (no gap>2); S={132,231,312},{213,231,312} retain only 3412 with gap3 at position2. The last two therefore succeed iff r>=3.

This exhausts the allowed-set sizes <=3 (the sizes >=4 were handled by the single/double-forbidden section). The successful sets in the theorem with D_r empty have Q_n=|W_n|s_(n); the other two successful cases are Schur-positive by the preceding explicit formulas/theorems. All others fail the marginal test. Hence the equivalences and counts follow.

## 4. Reproducibility and scope

[Exact Python replay](../sims/erz_r_schur_check.py) enumerates permutations through n=8, gathers marginal counts by exact triple-support mask, and applies subset zeta transforms. It checks 705 successful-set marginal assertions, all 121 excluded-set witnesses for r=2..5, and 224 moved-point gap histogram totals. The classification proof works for arbitrary r, without the checker. The r=1 formulas in the earlier manuscript are unaffected by the corrected inverse-R/C gap. The source of all classical unweighted templates is credited; the uniform higher-gap marginal classification and bounded witness theorem are the new contributions. Scoped literature search did not identify this fixed-gap classification; independent review and external priority remain pending. No new distinct-original count claim.

