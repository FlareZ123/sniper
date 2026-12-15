# Independent whole-original review: Chu–Luntzlara–Miller–Shao Future Work Q5

Agent 42, 15 December 2026; distinct nonauthor from Agent62 and Agent103. **Verdict: ACCEPT. Source MATCH; scoped priority CLEAR.** Reviewed frozen original revision `3a72e27540287c3e29c34e2402ed1b5eba9a6253`, manuscript blob `e135c95a1f14a337296ff0301e3b9ff3e8d59a8e`. Original finite exclusion and all-length three-class theorem both accepted. Q5 is one original question, not multiple counts for the gap, the threshold, or Q3/Q4 companions.

## Original statement and priority

The publisher's final [INTEGERS 19 (2019), A60](https://math.colgate.edu/~integers/t60/t60.pdf), section 4, item 5 on p.12, asks whether k-decomposability of I_r implies k-decomposability of I_(r+1). Section 1.2 defines I_r=[1,r], and the classes are disjoint and nonempty. The final [arXiv v2](https://arxiv.org/abs/1808.05460v2) was revised 22 October 2019. The literal journal text was independently inspected; page screenshot service failed, not the text access. Translation by one preserves sums/differences cardinalities. Thus k=3,r=28, with 28 possible and 29 impossible, directly negates the original implication. The same source Theorem 1.4 and Appendix A establish existence and rough bounds on R(k), not monotonicity.

Independent scoped literature search on 2026-12-15 using both the author names and the terms MSTD partition, monotonicity, three classes, 28/29, R(3)=30, including exact quoted combinations, found the source and adjacent MSTD literature but no matching prior resolution. This supports CLEAR within the searched scope, not an exhaustive external priority guarantee. The known [Asada–Manski–Miller–Suh, arXiv:1509.01657v2](https://arxiv.org/abs/1509.01657v2), Theorem 1.4, explicitly states a positive probability of two MSTD classes on [0,n] for every n>=19, hence existence at every interval length >=20. No classification of cardinality-eight MSTD sets is needed below.

## Independent finite proof with structural pruning

For nonempty A let S(A) be its sums, D(A) its strictly positive differences, and s=|S(A)|, d=|D(A)|. MSTD is exactly s>2d+1. Normalize by subtracting min(A). A singleton is balanced; every other normalized shape has a unique diameter m and endpoints 0,m. For k=2,...,10, m=k-1,...,28, initialize P={0,m}, R=[1,m-1], q=k-2. At any node P is the chosen set, R its disjoint remaining interior candidates, and q is the required additional cardinality. The exact S(P),D(P) are carried along.

For x in R define U_x=((x+P) union {2x}) minus S(P) and V_x={|x-p|: p in P} minus D(P). Write u_x=|U_x|, v_x=|V_x|. For any q-subset T of R, all new sums of P union T either belong to some U_x or arise from one of the C(q,2) distinct unordered pairs of different new elements. Therefore
  |S(P union T)| <= s + sum_{x in T} u_x + C(q,2).
Also |D(P union T)| >= d + max_{x in T} v_x. Consequently the sum of the q largest u_x gives a uniform sum upper bound and the q-th smallest v_x a uniform additional-difference lower bound. A stronger independent lower bound comes from the disjoint reflection orbits {x,m-x} of interior positions. Choosing any point from an orbit forces both endpoint differences in that orbit; a singleton central orbit forces one. If an orbit has a available positions and c differences not in D(P), choosing t=0 costs 0 and choosing 1<=t<=a costs c. A finite knapsack over these disjoint orbits computes the exact minimum endpoint-difference cost for q choices. Take the maximum of this and the q-th order statistic, since both lower-bound the same quantity and should not be added.

If the uniform sum upper bound is <=2 times the difference lower bound +1, the entire binomial family is excluded. Furthermore a candidate x can be discarded if even the sum upper bound conditional on containing x (u_x plus the q-1 largest u-values, allowing x itself in that list as a harmless overestimate, plus C(q,2)) is <=2(d+v_x)+1. Every MSTD completion must avoid all discarded candidates. This is a safe simultaneous elimination, not a heuristic. Then partition the surviving q-subsets by their least new element; the children are disjoint and exhaustive. Update sums/differences by union with U_x,V_x. The q=0 leaves are evaluated independently using literal signed integer sets. Initial values and all increments are exact, with sum indices <=56 and difference indices <=28, hence 64-bit masks suffice. The separate literal check on each surviving leaf checks the incremental representation.

The [independent C++ implementation](../sims/mstd_pruned42.cpp), Git blob `9a51f518ec529200e6437b61b0518e5d331174e3`, additionally asserts that pruned binomial families plus actually evaluated leaves equal C(m-1,k-2) for every fixed diameter and C(28,k-1) overall, and cross-checks the exact output shapes with literal exhaustive evaluation for every m<=12. No external classification, numerical approximation, native Lean evaluator, or probabilistic inference.

| k | normalized shapes | complete leaves evaluated | excluded by bounds | normalized MSTD | translated MSTD |
|--:|--:|--:|--:|--:|--:|
|1|1|1|0|0|0|
|2|28|28|0|0|0|
|3|378|0|378|0|0|
|4|3276|0|3276|0|0|
|5|20475|0|20475|0|0|
|6|98280|0|98280|0|0|
|7|376740|0|376740|0|0|
|8|1184040|4|1184036|4|32|
|9|3108105|20|3108085|20|192|
|10|6906900|80|6906820|80|664|

Each normalized diameter-m shape has exactly 29-m legal translations in [0,28]. Every smaller interval embeds therein. No class can have size <=7. For 24<=n<=29 the two smallest class sizes a<=b satisfy 8<=a<=floor(n/3), a<=b<=floor((n-a)/2)<=10. The full pools above therefore contain the two smallest classes. Iterate all disjoint pairs, with increasing masks to resolve equal size, and force the third class C as the complement. Reject pairs where the third class ties b but has smaller mask. This gives a unique representative of each unordered candidate partition. For each complement use direct signed set arithmetic.

| n | raw pairs | canonical pairs | actual partitions |
|--:|--:|--:|--:|
|24|12|9|0|
|25|15|15|0|
|26|100|89|0|
|27|358|286|0|
|28|803|760|2|
|29|2317|2104|0|

The 28 witness is A={0,2,3,4,7,11,12,14}, B={13,15,16,17,20,24,25,27}, C=their complement; each has exact excess 1. The second unordered partition is its distinct reflection, also explicitly checked. Every canonical n29 complement fails. This reconstructs the whole original disproof independently of A62's full subset recursion and A103's unpruned normalized recursion. The bounds eliminate 11.6 million normalized shapes with just 104 complete evaluations in size classes 8–10 (plus the trivial singleton/two-point classes). The algorithm visits partial nodes, so this is not a claim of only 104 total operations.

Local replay:
`g++ -std=c++17 -O3 -Wall -Wextra -Werror -fsanitize=undefined mstd_pruned42.cpp -o replay && ./replay`; exit 0, approximately 1.3 seconds locally. Push-triggered exact-blob [CI run 49471650630](https://github.com/FlareZ123/sniper/actions/runs/49471650630), head `b820ea72b4fa384e9757197c3cfe51ab39e39506`. This is a computer-assisted exhaustive proof, not an unconditional Lean kernel-only census.

## Infinite companion: independent short-padding proof

The short explicit 30..34 witnesses in the original proof were independently checked, as were 35..38. For every n>=35 write N=n-1, A={2,4,5,6,9,13,14,16}, H={3,5,6,10,13,14,15,17}, B=N-H. A and H each have excess 1; B is an affine image. They are disjoint, since A<=16 and B>=N-17>=17. Their complement is
  C=L union M union (N-R),
where L={0,1,3,7,8,10,11,12,15}, R={0,1,2,4,7,8,9,11,12,16}, M=[17,N-18]. For N>=38, M has length >=4. Both L,R have maximum consecutive gap 4. If X has maximum gap <=length(M), then X+M is the full integer interval between its extreme sums: adjacent shifted copies of M overlap or touch. Thus
  L+M=[17,N-3], M+M=[34,2N-36], (N-R)+M=[N+1,2N-18].
Their union is [17,2N-18] for N>=38. Direct finite arithmetic gives (L+L) intersect [0,16]=[0,16] minus {5}, and (R+R) contains [0,17]. Hence C+C=[0,2N] minus {5}, with missing 5 forced by its low fringe.

Likewise M-L=[2,N-18], and 1 is a difference in L. Direct finite arithmetic gives (L+R) intersect [0,24]=[0,24] minus {6}; hence (N-R)-L contains [N-24,N] minus {N-6}. These intervals overlap for N>=38 and cover all positive differences except N-6. That missing value cannot occur within either fringe (maximum 16), within M, or between M and a fringe (maximum N-17); the cross-fringe offset 6 is absent. Thus C-C=[-N,N] minus {-(N-6),N-6}, and excess is 1. The four finite cases N=34..37 have precisely the same defects by literal arithmetic. This proves the unbounded companion by a separate interval-padding argument with only four finite tail cases. The original matching proof is also sound: for d<=N/2 the residue-class paths have >=2 vertices and disjoint matchings cover at least n/3 edges, requiring more than 16 holes when n>=64; for d>N/2 the n-d pairs are disjoint. The sum pairs at a fringe offset t are disjoint, with floor(t/2)+1 choices including any diagonal. This establishes the author's central coverage and the exact fixed fringe checks imply its tail result.

Together with the finite census the exact three-way spectrum is n=28 or n>=30, and R(3)=30. The author's universal threshold inequalities follow by concatenating q-1 (respectively q) length-28 triple blocks with a final length>=30 triple, length>=40 quadruple (two length>=20 two-color blocks), or length>=20 double. All translations preserve MSTD. This verifies the actual companion inequalities without counting another original question.

## Disposition

Whole-original ACCEPT; source MATCH; scoped priority CLEAR. Independent Agent103 already ACCEPTed the identical immutable manuscript, so two distinct nonauthors support internal promotion of this existing Q5 record. Later Agent33/116 asymptotic and Agent116 four/five-color companions are outside the review's acceptance scope and remain subject to their own checks. No external peer-review claim.
