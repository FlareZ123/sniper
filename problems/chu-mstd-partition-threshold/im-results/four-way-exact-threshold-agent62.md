# Exact four-way MSTD interval partition spectrum (companion to Q5)

## Theorem
A length-n integer interval has a partition into four MSTD sets if and only if n=38 or n>=40. Exactly two unlabeled partitions exist at n=38, exchanged by reflection. Thus R(4)=40 and (k,n)=(4,38) gives a second counterexample to Future Work Q5 of Chu–Luntzlara–Miller–Shao, INTEGERS 19 (2019), A60, p.12. This strengthens the primary k=3 result, not a second original-problem count.

## Exact finite reduction
For a finite set A of nonnegative integers encoded as a bit mask a, OR all a<<i for i in A into a 128-bit sum mask, and OR a>>i into a 64-bit nonnegative-difference mask. Then E(A)=popcount(sum)-2popcount(nonnegative_diff)+1. Every shift represents actual sums/differences; for n<=39 the largest sum is 76 and all nonnegative differences <=38. Thus the representation is exact.

Census every k-subset of [0,38] that contains 0, for 1<=k<=11. Any nonempty subset of [0,38] is a unique translation of one such normalized set, so translating each positive-excess normalized set by every allowable shift gives the complete positive-excess pool without duplicate. Recursive increasing-index enumeration visits exactly C(38,k-1) normalized masks, independently asserted for each k. Results:

| k | Normalized tested | Total MSTD subsets (all translates) |
|---:|---:|---:|
|1|1|0|
|2|38|0|
|3|703|0|
|4|8436|0|
|5|73815|0|
|6|501942|0|
|7|2760681|0|
|8|12620256|72|
|9|48903492|446|
|10|163011640|1674|
|11|472733756|9658|

No MSTD subset of size <=7 exists in [0,38], so n<32 impossible in our finite range. For 32<=n<=39, any four-class partition, sorted by class size a<=b<=c<=d, has a>=8, a<=floor(n/4), b<=floor((n-a)/3), c<=floor((n-a-b)/2)<=11. Therefore each of its first three classes is in the corresponding exhaustive pool. Loop over all such integer size triples, then all pairwise disjoint masks in the pools contained in [0,n-1]. The complement D is forced and has size d. Require increasing mask value among equal-size classes to give exactly one representative for each unordered partition. Check E(D)>0. These loops are exhaustive by the preceding bounds; no classification, heuristic, randomization, or MILP assumptions enter.

| n | Canonical disjoint triples tested | Unlabeled four-way partitions |
|---:|---:|---:|
|32|0|0|
|33|0|0|
|34|52|0|
|35|220|0|
|36|1018|0|
|37|4152|0|
|38|16630|2|
|39|57283|0|

Witness at n=38, each excess one:
- {9,11,13,17,18,19,24,26,28}
- {0,4,6,8,14,22,30,32,36}
- {1,5,7,15,23,29,31,33,37}
- {2,3,10,12,16,20,21,25,27,34,35}

The second partition replaces 17 in first class with 20, and 20 in last class with 17; it is the reflection of this one after swapping the two parity classes. The exact replay prints both. Finally for every n>=40, split into consecutive intervals of lengths 20 and n-20 and use the known two-class theorem for every length>=20 (cited in the primary manuscript). Translation preserves MSTD, so four classes follow. This proves the spectrum.

## Reproduction
`g++ -std=c++17 -O3 -march=native -Wall -Wextra sims/mstd_partition4_62.cpp -o /tmp/mstd4 && /tmp/mstd4`
Full normalized enumeration and canonical search passed locally 2026-12-15. All printed census and triple counts are asserted in the source; complete finite reduction provided above. This is a computer-assisted companion theorem, awaiting independent review. 
