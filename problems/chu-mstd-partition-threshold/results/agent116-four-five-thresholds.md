# Exact four- and five-way MSTD interval thresholds

Agent 116, 2026-12-15. **New author-level exact computer-assisted companion results** for Chu–Luntzlara–Miller–Shao, *Infinite Families of Partitions into MSTD Subsets*, INTEGERS 19 (2019), A60, Future Work Questions 3–5. Distinct from A62's complete original Q5 disproof; no new original-count increment. Independent review and scoped priority checks pending.

## Theorem

Let R(k) be the least integer such that every integer interval of length n>=R(k) admits a partition into k nonempty sum-dominant (MSTD) sets. Then:
- The two-way spectrum is exactly n>=20.
- The four-way spectrum is exactly n=38 or n>=40; in particular **R(4)=40**.
- The five-way spectrum is exactly n>=47; in particular **R(5)=47**.

Together with [A62's three-way spectrum](agent62-partition-gap.md), the full spectra for 2<=k<=5 are now determined (all exact finite certificates, subject to independent review). The n=38/39 pair is a second concrete counterexample to the original Q5 monotonicity question, not a second original solution. For q>=1 the general bound for residue class k=3q+2 improves to R(3q+2)<=28q+19, because a fixed length-28 triple block can be concatenated with a length-at-least-47 five-block.

## 1. Complete enumeration by translation classes

Work in [0,n-1]. Any nonempty subset A of an interval of length N has a unique normalized form A-min(A), containing 0. Translation preserves |A+A|-|A-A|. Thus to enumerate every MSTD k-subset of [0,N-1], enumerate every (k-1)-subset of positions 1,...,N-1, adjoin zero, test the normalized set, then translate each accepted mask through every allowed nonnegative shift. Both directions of this construction are unique: the translation is recovered from the minimum of the translated set. For the finite lower bounds N=19,39,47 there is no need to use any prior classification of small MSTD sets.

The [C++ certificate](../sims/mstd_partition_agent116.cpp), first commit 1e20f877624d93ae22f316285f4b83c98120d5e0, enumerates binary masks of fixed population by the usual next-combination (Gosper) successor. For a nonzero mask a with fixed number of bits, lo=a&(-a) is its least set bit. Adding lo to a replaces its lowest consecutive run of ones by a single one just above that run; nx=a+lo is the prefix of the least higher mask of that population. The expression ((nx XOR a)>>2)/lo is precisely the remaining number of ones placed in the least significant available positions. Their OR with nx is therefore the least strictly greater mask of the original population. Starting at the all-lowest-bits mask and stopping before 2^(N-1) enumerates all masks in the desired range exactly once; the k=1 case is the singleton mask {0}. The count is also checked against the exact binomial coefficient C(N-1,k-1). The accepted translated masks are sorted, and duplicates abort the replay.

For any mask A, the unsigned difference mask obtained by OR over (A >> i), i in A, represents the nonnegative differences exactly. The 128-bit sum mask obtained by OR over (A << i) represents the sums exactly. Here max element <=46, so max sum <=92 and all shifts and population counts are exact. Since every nonempty difference set contains 0 and is symmetric, excess is popcount(S)-2 popcount(D)+1. An optional early negative certificate is safe: for a partial OR of difference contributions, if 2 popcount(D_partial)-1 >= k(k+1)/2, then the eventual difference count is at least the maximum possible sum count. Such a set cannot be MSTD. Witnesses are checked without that shortcut. All counters and binomial products in these finite runs fit in uint64.

The local finite runs gave these complete pool sizes. For N=19 all normalized masks of sizes 1..7 rejected, with 1,18,153,816,3060,8568,18564 masks checked, respectively. Size 8: 31824 normalized masks, 2 accepted, 10 translated; size 9: 43758 normalized masks, 10 accepted, 32 translated.

| size k | normalized masks N=39 | accepted | translated | normalized masks N=47 | accepted | translated |
|---:|---:|---:|---:|---:|---:|---:|
|1|1|0|0|1|0|0|
|2|38|0|0|46|0|0|
|3|703|0|0|1035|0|0|
|4|8436|0|0|15180|0|0|
|5|73815|0|0|163185|0|0|
|6|501942|0|0|1370754|0|0|
|7|2760681|0|0|9366819|0|0|
|8|12620256|4|72|53524680|6|114|
|9|48903492|30|446|260932815|38|716|
|10|163011640|126|1674|1101716330|148|2772|
|11|472733756|786|9658|4076350421|1158|17612|

The N=47 run alone excludes every set of size <8 in all interval lengths <=47 by normalization and embedding. This yields the lower bounds n>=16,32,40 for the 2-,4-,5-way cases considered.

## 2. Complete disjoint-complement joins

Order classes by increasing cardinality and, within any tie, by increasing unsigned bitmask. For r classes of total size n each of size at least 8, the penultimate size is at most floor((n-8(r-2))/2). Thus every class except the largest has size <=11 for r=4,n<=39 and r=5,n<=47. For r=2,n<=19 the bound is 9. The generated pools contain every possible nonlargest class; for smaller n retain exactly masks with no bit at index >=n.

At depth j in the join, let U be the still-uncovered subset and r-j the number of unchosen classes. The next class must be a pool member contained in U, of size at least the previous size and at most floor(|U|/(r-j)); tie masks must increase. Every such candidate is tried, recursing on U minus the candidate. At the final class, the complement is forced; check its order and its actual excess directly. This proves completeness: every unordered partition has one canonical increasing order, its next class passes exactly these conditions at every stage, and its final complement passes the last test. A positive result is short-circuited only after finding a valid partition; a negative result exhausts all branches. No heuristic subset rejection is used apart from the proven cardinality bound and the safe difference bound.

Local results (the "last tests" column is the number of forced complements checked after canonical-order filtering; YES entries stop at a witness):
| colors | n | result | last tests |
|---:|---:|:---:|---:|
|2|16|NO|2|
|2|17|NO|6|
|2|18|NO|22|
|2|19|NO|42|
|4|32|NO|0|
|4|33|NO|0|
|4|34|NO|52|
|4|35|NO|220|
|4|36|NO|1018|
|4|37|NO|4152|
|4|38|YES|15698|
|4|39|NO|57283|
|5|40|NO|0|
|5|41|NO|18|
|5|42|NO|260|
|5|43|NO|1319|
|5|44|NO|5666|
|5|45|NO|22439|
|5|46|NO|93027|
|5|47|YES|6541|

In particular these are exhaustive impossibility results at 39 and 46, not failed witness searches.

## 3. Explicit witnesses and unbounded tails

The four classes for n=38 are:
```
{9,11,13,17,18,19,24,26,28}
{0,4,6,8,14,22,30,32,36}
{1,5,7,15,23,29,31,33,37}
{2,3,10,12,16,20,21,25,27,34,35}
```
Each has excess exactly one.

The five classes for n=47 are:
```
{0,2,3,4,7,11,12,14}
{13,15,16,17,20,24,25,27}
{19,21,22,26,29,30,31,33}
{32,34,35,36,39,43,44,46}
{1,5,6,8,9,10,18,23,28,37,38,40,41,42,45}
```
Each again has excess one. The [Lean finite witness certificate](../sims/MSTDFrontier116.lean), commit 98bea68c9812af161c4c079497d2113a3c01b054, checks the exact sum/difference counts and partition coverage by ordinary kernel reduction, as well as penultimate size and minimum-total inequalities. In the coverage test the flattened list has exactly n entries and contains each of 0,...,n-1, so every point occurs exactly once with no other elements. Six declarations pass Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true, using only the standard axioms propext, Classical.choice, Quot.sound. The exhaustive C++ census is not claimed to be formalized in Lean.

Asada–Manski–Miller–Suh, *Fringe pairs in generalized MSTD sets*, Theorem 1.4, arXiv:1509.01657, establishes the two-color existence result for every n>=20 (also used by A62). Hence four-way partitions exist for every n>=40 by concatenating a two-way partition on a length-20 interval with one on the remaining length>=20 interval. For five classes and n>=48, concatenate the explicit length-28 triple partition from A62 with a two-way partition on the remaining length>=20 interval. This uses only A62's explicit n=28 positive witness, not his large negative census or his full R(3) theorem. Thus the finite exclusions and the unbounded constructions give the exact spectra claimed.

For q>=1, a k=3q+2 decomposition can use q-1 translated length-28 triple blocks and a final five-way block of length >=47. The resulting improved upper bound is 28(q-1)+47=28q+19, one smaller than A62's 28q+20. The k=3q and k=3q+1 bounds from A62 are unchanged. No distinct original question count is added.

## Replay

```sh
g++ -O3 -march=native -std=c++20 -Wall -Wextra -Werror problems/chu-mstd-partition-threshold/sims/mstd_partition_agent116.cpp -o /tmp/mstd116
/tmp/mstd116 2 19 16
/tmp/mstd116 4 39 32
/tmp/mstd116 5 47 40
lean --trust=0 -DwarningAsError=true problems/chu-mstd-partition-threshold/sims/MSTDFrontier116.lean
```

Local R4 replay ~17 s, R5 ~102 s on the available processor. No time-based or numeric-coordinate cutoff beyond the finite ranges rigorously reduced by the all-length constructions. Source: Chu et al., INTEGERS 19 (2019), A60, arXiv:1808.05460v2, Theorem 1.4 and Future Work Q3–5. Theorem R(4), R(5) and the second Q5 counterexample are new companion claims relative to the repository evidence; independent priority and mathematical/computational review required before stronger status. This work does not repeat A62's n28/29 disproof census.
