# Sharp mixed-collision bounds at order 21 (A109)

## Statement and scope

In an order-21 constant image-square collapse, write A for the outer elements and B for the m image elements. The mixed histogram matrix G has m rows (indexed by B), m output columns, each row sum a=21-m. For a hypothetical counterexample, full row overlap is at most 10, and the common constant BB block contributes m to every B/B comparison. Thus mixed pair overlap is at most k=10-m.

The **all-heavy** branch has one distinct heavy owner per color, normalized to G_ii>=k+1. Consequently G_ij<=k for i!=j. The statements below concern this mixed-array relaxation, not the simultaneous symmetric AA realization. Let E=sum_{i!=j}G_ij, J=sum_{ij}binom(G_ij,2), and H=sum_i binom(G_ii,2).

**Theorem.** Under these hypotheses:
- m=7: E<=42 and J>=238, with equality in either bound forcing the weighted Fano design (one 8 and two 3s per row and per column, supports forming a symmetric (7,3,1) design).
- m=8: E<=34 and J>=288. The equality array J=288 has exactly one class under simultaneous permutations of owner rows and output columns (the star label has not been fixed).
- m=9: E<=20 and J>=387.
All these numerical bounds are attained by explicit mixed arrays. None asserts existence of a full order-21 counterexample.

## Layer budget

For each column z let n_{z,l} be the number of off-owner entries at least l, for l=1,...,k. The owner is present in all these layers; any higher layer contains only the owner. Hence the exact sum of mixed pair overlaps is P=sum_{z,l} binom(n_{z,l}+1,2), and P<=k binom(m,2). Also E=sum n_{z,l} and J=H+D where D=sum (l-1)n_{z,l}.

For all nonnegative integers t, binom(t+1,2)>=3t-3. The excess is (t-2)(t-3)/2, and it is also at least max(0,2-t).

## Seven owners: analytic proof

Here k=3 and P<=63. There are 21 layers, so P>=3E-63 and E<=42. Write q=42-E>=0. The total excess over the tangent is <=3q, whence sum max(0,2-n_{z,l})<=3q. Since layer weights l-1 are at most 2, D>=42-6q. The sum of heavy multiplicities is 98-E=56+q; the tangent binom(h,2)>=8h-36 gives H>=196+8q. Thus J>=238+2q, strictly above 238 unless q=0.

If q=0 all 21 layers have t=2 or 3 (zero tangent excess); their sum 42 forces every t=2. Every column has its owner and two off-owner entries of value 3, no other entries. Distinct columns cannot share two rows because that would contribute at least 6 to a B/B overlap. All 21 row pairs are covered exactly once by the seven triples. Each row therefore occurs in exactly three columns and has exactly two off-owner 3s, with owner multiplicity 8. This is the Fano design; for existence index modulo 7 and put G_{i,i}=8, G_{i,i+1}=G_{i,i+3}=3 (all other entries zero). The differences of {0,1,3} modulo 7 are exactly the six nonzero residues.

## Eight owners: analytic profile reduction

Here k=2, P<=56. Put d_z=n_{z,1}, e_z=n_{z,2}; D=sum e_z is the number of off-owner doubles. The preceding tangent gives P>=3E-48, hence E<=34. Applying the slope-3 tangent to d_z and the slope-2 tangent binom(e_z+1,2)>=2e_z-1 to e_z gives P>=3E-D-32, hence D>=3E-88.

For E<=31, the tangent binom(h,2)>=9h-45 gives H>=297. At E=32 it gives H>=288, D>=8. At E=33 the tangent binom(h,2)>=8h-36 gives H>=280, D>=11. Thus J<=288 implies E=34. At E=34, H>=272 and D>=14, so H<=274.

The heavy sum is 70. The excess above the slope-8 tangent is sum (h-8)(h-9)/2 <=2. In particular every heavy multiplicity is 7,8,9 or 10, and at most two of them are outside {8,9}. Write r_i=13-G_ii. Sort the r_i using simultaneous row/column permutations. Summing r_i=34 and enumerating the possible 0,1,2 exceptional entries leaves exactly the five profiles in the table (profile indices agree with the program). The bound on D is 288-H.

| Profile | Sorted off-owner row sums r | H | D cap |
|---|---|---:|---:|
| 0 | 4,4,4,4,4,4,5,5 |272|16|
| 1 | 3,4,4,4,4,5,5,5 |273|15|
| 2 | 4,4,4,4,4,4,4,6 |273|15|
| 3 | 3,3,4,4,5,5,5,5 |274|14|
| 4 | 3,4,4,4,4,4,5,6 |274|14|

## Eight owners: exhaustive classification

The independent C++17 checker [MixedRank21Class109.cpp](../sims/MixedRank21Class109.cpp) enumerates all possible assignments, with no SAT solver, floating arithmetic, search cutoffs or random choices. Its completeness argument:

1. Each column type (d,e), 0<=e<=d<=7, contributes d+e to E, binom(d+1,2)+binom(e+1,2) to P and e to D. Enumerate all multisets of eight types satisfying E=34, P<=56, D<=288-H. Assign the multiset to labels, modulo sorting within equal r_i groups; any feasible array can be put in this form by simultaneous permutations.
2. For column z, its positive support S and double-threshold support T satisfy z in T subset S, |S|=d+1, |T|=e+1. Enumerate every such pair; for i!=z its entry is 1_{i in S}+1_{i in T}. This fully determines off-owner entries; the owner is 13-r_z. Encode all pairs in S and T by 28-bit masks s,t.
3. At a search state with processed-column pair overlap >=1 mask u and >=2 mask v, a new column is legal iff (s & v)=0 and (t & u)=0. Update u'=u|s, v'=v|t|(u&s). This is precisely the overlap cap of 2. Maintain remaining row off-owner quotas, reject patterns exceeding them, and reject a state if a column has no legal pattern or a row quota is outside the sum of per-column minima/maxima. These are necessary tests only. Choose a remaining column of minimum legal pattern count, branch over all its patterns.
4. Only at the root, sort the selected column's off-owner entries within equal-(r_i,column-type_i) groups excluding its owner. The permutations of such a group fixing the selected column preserve all constraints and assigned column types, hence each solution orbit has a retained representative. No later symmetry restriction. For each completed array, take the lexicographically least flattened array over all simultaneous permutations preserving sorted r. The set of these codes is the exact orbit set.

Build and run:
```sh
g++ -O3 -std=c++17 MixedRank21Class109.cpp -o rank21class
./rank21class
```

Completed local replay:

| Profile | Column multisets | Assignments | Root patterns | DFS nodes | Complete leaves | Canonical classes |
|---|---:|---:|---:|---:|---:|---:|
|0|19|109|936|650059|0|0|
|1|12|262|3022|1340971|0|0|
|2|12|41|320|275991|48|1|
|3|3|97|1175|603767|0|0|
|4|3|94|1176|986840|0|0|
|Total|49|603|6629|3857628|48|1|

The sole canonical array is
```
9 0 0 0 0 0 2 2
0 9 0 0 0 2 0 2
0 2 9 0 0 0 2 0
1 1 0 9 0 1 1 0
2 2 0 0 9 0 0 0
2 0 2 0 0 9 0 0
0 0 0 0 2 2 9 0
0 0 2 2 2 0 0 7
```
Each row sums to 13, every distinct row pair overlaps at most 2, E=34, H=273, D=15 and J=288. These properties are checked directly by the final assertions. Hence J<288 is impossible, J=288 attainable, and its orbit unique. A separate below-288 search with the three stricter profiles exhausted 161 assignments, 1,408,478 nodes and no leaves. The five-profile classification supersedes that decision-only calculation.

[Lean scalar checks](../sims/MixedRank21Scalar109.lean) cover seven finite arithmetic ingredients with only propext and Quot.sound; the C++ combinatorial enumeration is not kernel-checked. Independent mathematical and replay review requested.

## Nine owners: analytic proof and construction

Here k=1, P<=36, and D=0. Nine supports S_z include their owners; distinct supports meet in at most one row, since two common rows would overlap twice. The tangent gives E<=21. If E=21 then P>=36 forces equality, all layer counts are 2 or 3; exactly three supports have size 4, six have size 3. Every pair of rows belongs to exactly one support. At row i let x_i,y_i count its size-4 and size-3 support incidences. Then 3x_i+2y_i=8; the only possibilities are (0,4),(2,1). Since sum x_i=12, six vertices belong to two size-4 supports. These give six incidences of intersections among the three size-4 supports, impossible since they can intersect pairwise in at most one row (at most three incidences). Thus E<=20. The heavy sum is at least 108-20=88. Discrete convexity yields H>=7 binom(10,2)+2 binom(9,2)=387.

A construction on rows 0,...,8 is given by the following owner-indexed column supports. Set each non-owner support entry to 1, and set each diagonal to 12 minus its row's off-owner count.
```
0: 0 7 8
1: 0 1 2 3
2: 2 5 7
3: 3 6 7
4: 0 4 5 6
5: 1 5 8
6: 2 6 8
7: 1 4 7
8: 3 4 8
```
Every support contains its owner. No row pair repeats (two quads intersect at 0; the six cross triples are two different perfect matchings of {1,2,3} with {4,5,6}, one for 7 and one for 8). Rows 0,...,6 occur three times, 7,8 four times. Thus the off-owner row sums are seven 2s and two 3s, E=20, J=387.

## Consequence for the minimum-order search

The extremal mixed projections at m=7 and m=8 can now be searched using one Fano support type and one explicit optimal owner matrix, respectively, instead of an unclassified mixed-array family. Distinguished-star placements, larger collision costs, nonheavy mixed arrays, and the simultaneous symmetric AA completion remain separate obligations. No full order-21 example or exclusion, no improvement to [19,23], and no new original-problem count is asserted.
