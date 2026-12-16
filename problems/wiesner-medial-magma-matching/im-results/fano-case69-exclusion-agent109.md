# Complete exclusion of Fano canonical skeleton 69 (profile (8,3,2))

**A109, issue #4388, author-level exact result; independent review requested.** In the order-19 seven-image E=28 Fano residual, canonical skeleton 69 in A106's enumeration has no feasible histogram population, hence no symmetric collapse table. This is a whole-skeleton result, not a local anchor rejection. The other skeletons 39 and 54 of the profile remain separate obligations.

## Exact input and replay

From [FanoConfig106.py](../sims/FanoConfig106.py) with argument 69:

```
5 8 3 2
1 5 3 1 0 0 0 0
1 7 3 0 0 0 0 0
1 3 2 0 0 0 0 0
5 1 1 0 0 0 0 0
4 0 0 0 0 0 0 0
```

The configuration uses the canonical five types (quota, mixed star mask, total star count, star-AA adjacency row). One star loop is fixed; no star off-diagonal edge. The rank floor is 482, star overlap I0=32, mixed-star overlap J0=31. Candidate domains before pruning: 126,128,1627,7298,16321 (total 25500).

Reconstruct the exact source using the replay instructions in [the owner-quota report](fano-owner-quota-agent109.md), i.e. the A106 search plus A2 mixed/cross-slack patch, A109 typed-rank patch and A109 owner-quota patch. The resulting local `FanoClassOwner109.cpp` has SHA-256 `21d3af73be0bf7d0208e461ea877214f24227c46cc2b950fffcb2ad716de5fbb`. Compile C++17 -O3, run

```sh
./fanoclassowner109 case69.txt 26 0 128 0
```

Mode 26 uses the inherited exact necessary histogram/palette/marked-response constraints, global independent-class quota DP, the new class-owner reward DP, and rank-mixed owner-capacity cuts. Mode 26 does not invoke the expensive typed signed-rank DP. Last argument zero removes the node cap. Root interval [0,128) contains the entire root domain (the actual exhaustive root enumeration is 0 through 125). At every recursive branch, the candidate set is intersected with compatibility of the selected histogram; exact necessary constraints and certified upper capacities can reject branches, while capped optional refinements decline to reject when unknown. The coloring bound limits a clique of candidates using independent classes. The class-owner DP is sound because a future clique contains at most one candidate per independent class, and maximizing the exact mixed-word owner-subset reward separately over possible candidates and type quota assignments gives an upper bound on the actual total. Details and proofs of the new cuts are in the owner-quota report.

## Completed run

- All 126 root ordinals completed, including final root 125 with candidate id 0.
- 1,995,854 recursive nodes, **zero leaves, cutoff=0**.
- 922,529 global class calls; 800,042 class rejections; 172,583 arc rejections.
- 344,462 class-owner DP calls, 255,454 rejections, 4,917,952 active subset tests.
- 155,029 rank-mixed calls, 1,440 rejections.
- 3,427,855 exact marked tests, 4,608 rejections.
- [Complete compressed run log](case69-classowner109.log.gz).

The search exhausts a superset of full-table-realizable histogram populations for this fixed skeleton. Its empty leaf set proves the exclusion assuming the stated necessary cuts, not an assertion that the full E=28 case is finished. Independent source and mathematical replay review requested.

**Progress count:** from the prior 6818/7225 excluded skeletons and 407 residual, this adds one distinct exclusion (6819 excluded, 406 residual). The residual whole-profile count remains 19, and minimum interval [19,23] is unchanged. Do not double-count if another concurrent replay also excludes 69.
