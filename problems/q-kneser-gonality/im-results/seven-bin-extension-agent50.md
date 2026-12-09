# Seven occupied bins: further 17-space occupancy exclusions

Candidate computational lemma, independent review pending. This strengthens Section 2 of [the 22-space proof](mu5-lower-agent50.md) without changing the present numerical lower bounds.

Use its normalization L(d,M), where d is a three-bit bin label and M is a packed 4-by-3 binary matrix. Assume seven occupied bins, 17 spaces in total, cross-disjointness of different bins, and at least one high pair (rank-one difference) within a bin. The unchanged exhaustive solver [occ7.cpp](../sims/mu5-lower-agent50/occ7.cpp) applies to all occupancies, not just sizes at most three.

Among sorted positive profiles with maximum four, the following are impossible:

| Profile | Exhaustive cases | Nodes | Branches |
|---|---:|---:|---:|
| 1222244 | 8820 | 10138156 | 75092145 |
| 2222234 | 4116 | 3106616 | 42894044 |

For each profile search modes 0 and 1 over orbit range [0,10), and mode 2 over [0,78). The runs in mode 2 were split into ranges of ten (final range [70,78)). All ten runs per profile returned UNSAT, without a cutoff. Each case tests a size permutation and a normalized slot-assignment orbit; the argument for complete orbit coverage is the same as in the 22-space proof. To reproduce, compile the existing solver with g++ -O3 -std=c++20, then run e.g. `./occ7 2 0 78 1 2 2 2 2 4 4` and the corresponding mode 0 and 1 commands.

Two other profiles are **feasible**, including a high pair. In bin order 0,...,7 explicit packed matrices are:

```
1112444:
0: 0 1
1: 603 605 842 845
2:
3: 3606
4: 386
5: 1192
6: 2750 2751 3289 3294
7: 2275 2277 2547 2548

1113344:
0: 0 1 1632
1: 603 605 842
2:
3: 3606
4: 386
5: 1192
6: 2750 2751 3289 3294
7: 2275 2277 2547 2548
```

These witnesses were independently checked by evaluating every nonzero z in F_2^3, every pair of distinct bins d,e, and all matrix pairs x,y from those bins: image(x XOR y,z) is neither 0 nor d XOR e. The rank-one difference 0 XOR 1 in bin 0 is explicit. They refute a blanket extension of the earlier size-at-most-three obstruction to maximum four.

The three remaining maximum-four profiles 1122344, 1123334 and 1222334 are **unresolved**. Incomplete searches were not used as exclusions.

The two new forbidden profiles may safely be added to BAD7 in the graph filter, especially when testing degree-three graphs for the remaining 22-space problem. No claim is made here about their sufficiency for that exclusion.
