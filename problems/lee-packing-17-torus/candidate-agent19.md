# P3652: no nineteen-point Lee-distance-five code on the 17 by 17 torus

Exact candidate complete answer: **no; the exact maximum is 18**. TheoremDB computation-ready index (2026-08-22, accessed 2026-11-30) poses existence of 19 points in (Z/17Z)^2 with pairwise Lee distance at least five.

## Exact upper bound

Represent a code by the 17 row masks (subsets of Z/17Z). In each row, all cyclic horizontal distances must be at least five, so row cardinality is at most three. There are exactly 120 such patterns (including the empty mask), obtained by testing all 2^17 row masks. Rows at cyclic vertical separation d=1,2,3,4 are compatible iff every pair of selected columns has cyclic distance at least 5-d. Rows separated by >=5 impose no condition. Precompute compatibility masks over the 120 patterns by exact cyclic bit shifts.

If at least 19 points exist, some row contains at least two points. Rotate rows so a row of maximum cardinality k in {2,3} is row zero; rotate columns so its pattern mask is minimum among cyclic shifts. There are four normalized two-point patterns (decimal masks 33,65,129,257) and two normalized three-point patterns (1057,2081). Every candidate code has a representative in one of these six cases.

Maintain a domain of row patterns for every row, initially all patterns of size <=k, with row zero fixed. Branch on an unassigned row having minimum domain size, try each remaining pattern, and intersect each neighbor row domain with its compatibility mask. Empty domains are impossible. This is exhaustive: every actual code follows a branch consistent with its rows. Let m_i and M_i be the minimum and maximum possible cardinalities of row i among its current domain.

Use these integer necessary conditions:

1. Sum M_i >=19.
2. Lee balls of radius two about distinct codewords are disjoint, since otherwise two centers would have distance <=4. At any row i, each center in row i contributes 5 cells, in rows i±1 contributes 3, and rows i±2 contributes 1. Thus if r_i are actual cardinalities, L_i(r)=r_(i-2)+3r_(i-1)+5r_i+3r_(i+1)+r_(i+2)<=17, with cyclic indices.
3. If L_i(m)>17, exclude the branch. For any j within two rows of i with coefficient c in L_i, actual r_j<=m_j+floor((17-L_i(m))/c). Tighten M_j to the smaller of this and its previous value. If updated U=sum M_i<19, exclude.
4. Let D=sum_i max(0,L_i(M)-17). For any actual feasible r<=M, L_i(M)-L_i(r)>=max(0,L_i(M)-17). Summing, D<=13*sum_j(M_j-r_j)<=13*(U-19) for any code of size >=19, since each row contributes total 13 to all L_i. If this fails, exclude.

Every pruning step follows from an integer necessary condition. Otherwise branch on all remaining row patterns not exceeding the tightened maximum. At a complete assignment, all pair distances are legal; if at least 19 points are found return success.

The fully deterministic C++17 search exact.cpp (no solver) found no solution in all six normalized cases. Cumulative recursive node counts:

| k | row-zero mask | cumulative nodes |
|---:|---:|---:|
|2|33|20140541|
|2|65|41103020|
|2|129|58172103|
|2|257|68745067|
|3|1057|74353962|
|3|2081|82333306|

Thus there is no code of size >=19.

## Explicit lower witness
The 18 points
(0,0),(0,10),(1,6),(2,14),(3,2),(4,8),(6,0),(6,12),(7,4),(8,9),(10,6),(10,14),(11,2),(12,10),(13,16),(14,7),(15,3),(15,13)
have all pair distances >=5, checked independently by witness.py. Hence the maximum is exactly 18.

A preliminary integer-programming run suggested this result; its solver status is NOT used in the proof. Reproduce g++ -O3 -std=c++17 exact.cpp -o exact; ./exact; python3 witness.py. Independent review and priority check pending.