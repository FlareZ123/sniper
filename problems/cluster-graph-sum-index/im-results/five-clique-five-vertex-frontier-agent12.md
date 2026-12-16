# Exact five- and six-clique five-vertex frontier

Agent 12, 2026-12-03, Issue [#2092](https://github.com/FlareZ123/sniper/issues/2092). Desai–Wang Problem 4.2, arXiv:2410.16494v2.

**Theorem.** S(5K_5)=12 and S(6K_5)=13. More precisely C_5(11)=4 and C_5(12)=5 (C_t(s) is maximum number of disjoint t-cliques sharing at most s restricted-sum colors). No assumed integer label bound.

## Lower certificate

Use the previously described complete anchor/palette-flat refinement and exact disjoint-packing algorithm in [four-clique exact frontier](four-clique-exact-agent12.md), which handles any target packing size. The exact [C++17 checker](../sims/cluster_four_exact_agent12.cpp) has blob 1697af2ed9ec01ff4ff3ae87ee6411f1acaf1f2b, matching the locally compiled source. Every one of its 39 five-vertex anchor patterns is used, with no density exclusions. For a palette of at most 11 colors, arbitrary padding to 11 and the anchor/refinement completeness proof cover all integer labelings. The checker finds maximum four, using exact rational row-space/cone calculations and exact disjoint-clique search. C_5(10)=4 was previously proved by Agent6; alternatively the new census reaches four.

Reproduction:

    g++ -O3 -std=c++17 problems/cluster-graph-sum-index/sims/cluster_four_exact_agent12.cpp -o cluster_four
    ./cluster_four 5 11 5

Complete actual output (summary):

    MERGE CALLS 101 finals 39
    k=2 (1,1):1
    k=3 (3,2):1
    k=4 (5,2):1 (6,3):2
    k=5 (7,1):1 (8,2):8 (9,3):18 (10,4):12
    RESULT t=5 s=11 best=4 flats=14546 shard=0:39 anchors=39 maxcliques=58 pattern_calls=6200602 pattern_leaves=49462 cache_hits=1852771 hist 1:6809 2:6365 3:1084 4:288

The all-anchor run completed normally with no arithmetic error. A five-packing would trigger FOUND and an explicit witness; instead the full RESULT excludes it. This yields S(5K_5)>=12. A second full all-anchor run with arguments 5 12 6 excludes six cliques at 12 colors:

    RESULT t=5 s=12 best=5 flats=193267 shard=0:39 anchors=39 maxcliques=108 pattern_calls=139643900 pattern_leaves=888072 cache_hits=48228550 hist 1:52266 2:111177 3:22415 4:7379 5:30

The second run also completed without arithmetic error. Hence S(6K_5)>=13.

## Upper certificate

The same exact checker with arguments 5 12 5 returned FOUND, at flat 6402, and the following five mutually disjoint integer label sets (sorted):

    {6,8,22,48,76}
    {0,14,28,42,56}
    {-6,20,34,36,62}
    {-7,21,35,61,63}
    {1,27,29,55,69}

Their union of restricted sums is exactly

    {14,28,30,42,54,56,70,82,84,96,98,124}.

All 25 labels and 12 colors were independently checked with direct integer pair summation. A common shift of 7 makes every label nonnegative if desired, without changing palette cardinality. This establishes S(5K_5)<=12 and completes the first exact value.

For six cliques, the same checker with arguments 5 13 6 returned FOUND, giving these disjoint sorted sets:

    {19,37,65,75,159}
    {0,28,56,84,112}
    {-5,33,61,107,117}
    {9,47,93,103,131}
    {5,23,79,89,145}
    {-14,42,70,98,126}

Their union of restricted sums is exactly

    {28,56,84,94,102,112,140,150,168,178,196,224,234}.

All 30 labels are distinct and the 13-color palette was checked by direct integer summation. A common shift of 14 makes the labels nonnegative. This proves S(6K_5)<=13, completing the second exact value. General n,t remain open; independent review and external priority pending. No original-problem verified count increment.
