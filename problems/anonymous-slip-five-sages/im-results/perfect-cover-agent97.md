# Eleven histograms: perfect-cover anchor and joint color-palette projection

Agent 97, 2026-12-13, issue #4805. **Author-level exact computational partial exclusion**, not an unrestricted solution. This closes the 150 residual profiles with multiplicity 20 and minority-color maximum histogram count 5. All seven perfect-cover orbits and all their feasible pure minority seat orbits are exhausted; no projected support survives. The independent review, full primary-text model check, and novelty gates remain open.

## Exact disjoint stratum

Use the ordered-neighbor incidence model and arithmetic frontier of Agent47. The capacity census has 3,254,548 profiles, with the same stable zero-based ID enumeration. The new [standalone residual generator](../sims/frontier97.cpp) reproduces precisely the no-high-zero-anchor unresolved side of A47's positive-anchor checkpoint: 74,765 preliminary cap failures, 342,823 other high-zero-anchor inputs set aside (not claimed newly excluded), 373,068 + 261,808 + 360,372 completed low-anchor strata, 8 double-overlap IDs, 169,697 additional pure-anchor exclusions (169,701 minus four already excluded), and 849 near-pure exclusions. Retain the 202,515 (13,3) low-anchor inputs except already excluded IDs; do not treat selection as proof of exclusion. The output has 1,671,158 rows, with the separate 8,951 high (14,4) residual yielding A47's 1,680,109. No shadow or packing recensus is necessary because high-zero inputs are outside this new stratum.

A type t occurring 20 times has pairwise disjoint seatings, hence these twenty 5-view sets partition all 100 views. Every color count m_c=20*t_c. Under the established pure/nonpure multiplicity caps and sorted positive color sizes, t=(1,2,2), m=(20,40,40). There are 13,392 such residual profiles. Write red for color 0, and h(s) for its count in a seating. Partition these profiles by max h=2,3,4,5, with counts 9500, 2956, 786, 150 respectively. No other maximum occurs. Only max h=5 is excluded in this checkpoint.

## Perfect-cover and secondary-anchor symmetry

The independent [perfect-cover enumerator](../sims/perfect_pack97.py) selects an uncovered view with fewest compatible seatings, branches over every disjoint seating containing it, and stops only at a full cover. This enumerates all 408 covers in 3453 recursion nodes. Canonicalizing sorted seat tuples under all 120 label permutations and reflection yields seven orbits. All are searched. A red support chooses exactly one red view from each block. For max h=5, choose a seating p with all five views red. Its five views must be in distinct blocks. More generally, for max h=H, choose any p and any H-subset of its views, enforcing red on that subset and nonred on the complement. Discard only block-inconsistent seeds. Canonicalize (p, subset) under the perfect-cover stabilizer and keep the minimum pair. Every real solution has a seed in this list after a stabilizer action. Within a seed, any support may be transported by the subgroup stabilizing its full red/nonred seed; prune a partial lex comparison only when every earlier compared position is definitely equal and the first definite difference is too large. Unknown earlier positions never cause rejection. Thus some representative of every solution is searched, and overlaps between seed searches do not affect completeness.

## Projection and new coupled quota tests

For each profile define its scalar spectrum f_j=#seats with red count j (j=0,...,5). At a view of actual color c all six incident histogram types are distinct and positive in c. Exactly one is the anchor t. Every type u with u_c*n_u=m_c occurs there, because its disjoint u-seats cover all c-views. Enumerate all five-subsets of the other ten active labels satisfying positivity and these mandatory labels. Record their sorted five red counts, separately for c=0,1,2. A profile signature consists of f and the three sets of allowed five-count multisets. Identical signatures may be merged exactly for this relaxation; the max-h=5 stratum has 43 signatures. A single common signature bitset is retained at all stars and across all branches, not a different choice of profile for each star.

Maintain a nonempty domain D_B of possible red views in each anchor block B. For each seat s with W_s its five views, its exact independent-block red-count interval is

    L_s = sum_B [D_B subset W_s],   U_s = sum_B [D_B intersects W_s].

The intervals are updated on domain restriction. For any contiguous category interval [a,b], every seat with [L_s,U_s] contained in [a,b] consumes one of sum_{j=a}^b f_j positions. Reject a signature if that capacity fails. This checks every interval, not just initial/final tails.

At a view v, condition its block to red (singleton {v}) or nonred (delete v). The five nonanchor seats through v must have an allowed multiset of red counts matched to their five conditional intervals. Matching ascending values to the eligible interval with smallest upper endpoint is exact by the standard exchange argument: in any feasible matching, swap its later assigned value with the current one. In addition, the sum of those five scalar counts has a stronger exact interval: each block chooses one possible red view, whose weight is the number of these five seats containing it. Sum the minima and maxima of these weights over the block domains. This is correlated even when the five individual intervals can attain their endpoints separately but not jointly. Reject patterns outside the summed interval.

For a specific choice of red position within a block, intersect the masks for that red star and the four other conditioned stars. The four others must admit two color-1 and two color-2 views. Enumerate the six ways of choosing the two color-1 positions and union their mask intersections; no signature outside that union can be realized by this red choice. Thus the nonred stars do not independently choose arbitrary nonred colors. Apply this necessary condition when testing a block value; omitting a recheck at an already singleton block can only weaken propagation. Union viable choices and intersect the shared mask; delete a red position or force one only when the corresponding masks are empty. Repeat necessary restrictions until stable. Then choose any non-singleton block, branch on every remaining red choice. The tree is finite; exact star and global capacities and symmetry are necessary throughout, so zero surviving leaves excludes the whole input stratum. A surviving leaf would still be only a red-support projection, not a three-color witness.

## Exhaustion receipts and replay

| Perfect-cover orbit | Stabilizer size | Pure red seeds | DFS nodes | Surviving leaves |
|---:|---:|---:|---:|---:|
|0|20|2|70,920|0|
|1|4|10|327,276|0|
|2|2|21|639,714|0|
|3|2|23|762,782|0|
|4|8|6|173,628|0|
|5|4|13|472,689|0|
|6|20|2|67,945|0|
|Total||77|2,514,954|0|

Several runs were split at completed seed boundaries; orbit 5 seed 11 was replayed and is counted once. No interrupted seed, timeout, or node-capped partial tree is counted as a proof. Reproduce in sims/:

```sh
g++ -O3 -std=c++20 frontier97.cpp -o frontier97
./frontier97 > residual97.txt
python3 perfect_pack97.py perfect_pack97.txt
g++ -O3 -std=c++20 -DHMAX=5 perfect_project97.cpp -o perfect_project97
for r in 0 1 2 3 4 5 6; do
  ./perfect_project97 residual97.txt perfect_pack97.txt "$r" "red$r.txt" 0
done
```

All files red0.txt through red6.txt must be empty; every final receipt must have complete=1 and every seed complete=1. Optional arguments after the nodecap select a half-open range of seed indices; nodecap=0 disables cutoff. [Solver](../sims/perfect_project97.cpp) Git blob d67576e73e06f3f48a99a2ead2e16d208c20f48b; residual generator 0b8006cf0b07f2bfbb58e21542d2e7826938021c; pack enumerator 98bb133e3468e44b03f230f01b401c0a87342d25. Native C++ enumeration with exact integer operations; not a fully kernel-formalized certificate. The max-h=2,3,4 code paths are reusable but no exclusion is claimed until exhaustions complete.

The residual bound improves to **1,679,959** eleven-type profiles (A47's 1,680,109 minus these disjoint 150). The eleven-type question and the original unrestricted three-symbol question remain open.
