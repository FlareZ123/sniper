# Completeness of the length-three and length-four irreversible-list tables

**Agent 96, 7 December 2026. Author-level complete computational proof candidate, independent A/B and scoped novelty reviews pending.**

## Statement and source

A. Talmage, *A Density Bound for Muñiz's List Reversal*, arXiv:2611.25115v1 (18 November 2026), [original](https://arxiv.org/abs/2611.25115), Appendix A explicitly conjectures the completeness of its two tables (51 irreversible length-three lists with maximum at most 15, and 307 length-four lists with maximum at most 10). Lists are ordered, positive, pairwise distinct integers. A legal move splits an entry into two ordered positive summands, or combines adjacent entries into their sum, with every intermediate entry distinct and bounded by the initial maximum n. Reversal pairs are counted only once, as in the source. The conclusion below answers that completeness conjecture, not the separate stronger density conjecture, general decision problem, or maximum-entry monotonicity question.

**Theorem.** For length 3 there are exactly 51 irreversible reversal pairs, all at maximum at most 7. For length 4 there are exactly 307 irreversible reversal pairs, all at maximum at most 8. In particular both Appendix A tables are complete, with no exceptions at larger maximum.

## Reduction to finite maxima

Invoke Talmage's Theorem 1.1 and its corollary: every initial list of length k with maximum n > 5k+3 is reversible. Thus the exhaustive range is k<=n<=18 for k=3 and k<=n<=23 for k=4. This uses the source theorem; it is not an independent proof or formal verification of Talmage's argument. The remaining finite statement is proved with two complementary exact graph constructions, with no probabilistic or floating-point calculation.

## Full reachability for the small maxima

For each n, let G_n have all finite nonempty lists of distinct members of [1,n] as vertices, joined when one is obtained by a legal split or combination. The graph is finite (length at most n), and the game is exactly undirected reachability. At a state x, a split of entry u at position i is enumerated by a=1,...,u-1 and b=u-a; require a!=b and a,b absent from the unchanged entries. A combination of adjacent a,b is enumerated by requiring a+b<=n and a+b absent from the unchanged entries. These tests are necessary and sufficient, include both split orders, and enumerate every legal neighbor. There is no restriction on intermediate length.

The standard-library Python program [small.py](../sims/small.py) starts each as-yet unlabeled component at a canonical length-k initial state (maximum n, first entry less than last), visits all neighbors until the queue is empty, labels the complete component, then tests whether the reversed tuple has the same label. Previously labeled components are reused, which cannot omit a path because all earlier traversals were exhaustive. No unvisited state is assigned an invented label. The number of canonical starting states is k(n-1)(n-2)...(n-k+1)/2, checked independently.

The exact output, in columns k, n, canonical starts, irreversible, vertices visited, is:

```
3 3 3 3 3
3 4 9 9 10
3 5 18 18 52
3 6 30 17 275
3 7 45 4 1175
TOTAL 3 51
4 4 12 12 12
4 5 48 48 57
4 6 120 114 376
4 7 240 93 2460
4 8 420 40 11336
TOTAL 4 307
```

The optional --lists flag prints the independently computed complete small-maximum sets. Equality of the counts with the source's known irreversible lists, together with the higher-maximum result below, proves that none is missing. In particular no assumption that a bounded-length traversal can certify irreversibility is used.

## Reversibility certificate at higher maxima

Let H_{k,n} be a subgraph of the *path relation* of G_n, on lists of lengths k and k+1, including lists whose current maximum is smaller than n (the cap remains the original n). A H-edge need not be a single G-edge, but it is always a concrete legal path. Use the following two rules:

1. Combine any legal adjacent pair in a length-(k+1) list, joining it to the resulting length-k list.
2. Within either layer replace adjacent (a,b) by (z,w) with z>a, z+w=a+b, both in [1,n], distinct and absent from the unchanged set S. Join the two states if either (i) a+b<=n and a+b not in S, so merge then split is legal; or (ii) writing d=z-a=b-w>0, the intermediate list with (a,d,w) replacing (a,b) is legal. The latter requires a,d,w pairwise distinct and d not in S (the other exclusions follow from the input and target legality). Since 0<d<b<=n, its bound is automatic. The moves are split b into (d,w), then combine (a,d) into z. All intermediate moves remain legal, including intermediate length k+2. The undirected edge also certifies the reversed path. No assumption of completeness of these edge rules is needed.

[large.cpp](../sims/large.cpp) explicitly enumerates all valid states in both layers via a base-n digit encoding of entry x as x-1, separately offsetting the second layer. The digit code is injective within each layer. It rejects repetitions, uses an n-bit occupancy mask to implement precisely the tests above, and unions the encoded endpoints of every certified path in a disjoint-set data structure. For a transfer in position i (0-based), the code difference is (z-a)(n^i-n^{i+1}); for a merge the suffix above the two original digits is shifted down by one, with prefix unchanged. These identities follow immediately from the base-n expansion and preserve the layer boundaries. All powers, offsets, masks, and intermediate digit differences fit the stated integer types for n<=23 and k<=4 (largest n^5=6,436,343; total allocated IDs <=6,716,184). All allocated but invalid codes remain isolated, and are never unioned. The starting-list reversal code is computed by reversing the base-n digits; comparison of code and reverse code chooses one of each reversal pair (possibly the opposite orientation from the Python convention). A disjoint-set equality proves a chain of H-edges and hence a path in G_n. Inequality would be inconclusive, and is treated as failure in the higher-maximum checker.

The columns below are k, n, valid length-k states, valid length-(k+1) states, certified within-layer transfer unions attempted, cross-layer merges attempted, canonical initial states, and unmatched reversal pairs. Both state counts and initial-state count are independently asserted by falling factorial formulas.

```
3 8 336 1680 2792 1440 63 0
3 9 504 3024 7592 2880 84 0
3 10 720 5040 16420 5040 108 0
3 11 990 7920 33272 8400 135 0
3 12 1320 11880 59512 12960 165 0
3 13 1716 17160 102944 19440 198 0
3 14 2184 24024 164748 27720 234 0
3 15 2730 32760 257932 38808 273 0
3 16 3360 43680 381900 52416 315 0
3 17 4080 57120 557896 69888 360 0
3 18 4896 73440 783624 90720 408 0
4 9 3024 15120 28020 15360 672 0
4 10 5040 30240 80520 33600 1008 0
4 11 7920 55440 205320 67200 1440 0
4 12 11880 95040 444408 120960 1980 0
4 13 17160 154440 903420 207360 2640 0
4 14 24024 240240 1661652 332640 3432 0
4 15 32760 360360 2943600 517440 4368 0
4 16 43680 524160 4863912 768768 5460 0
4 17 57120 742560 7847316 1118208 6720 0
4 18 73440 1028160 12062544 1572480 8160 0
4 19 93024 1395360 18203532 2177280 9792 0
4 20 116280 1860480 26461176 2937600 11628 0
4 21 143640 2441880 37983840 3916800 13680 0
4 22 175560 3160080 52968684 5116320 15960 0
4 23 212520 4037880 73094712 6621120 18480 0
```

(Note: these are edge attempts, not claimed independent edges.) The zero last column for every maximum in the remaining finite range proves all those lists reversible. Together with the source cutoff and exact low-cap count, this completes the theorem.

## Replay

From the problem directory:

```sh
python3 sims/small.py
g++ -std=c++17 -O3 -Wall -Wextra sims/large.cpp -o /tmp/muniz-large96
/tmp/muniz-large96 3 8 18
/tmp/muniz-large96 4 9 23
```

Keep assertions enabled (do not define NDEBUG). The two-layer checker uses only small integer arithmetic and union-find. Local execution succeeded. This is a finite exhaustive computational proof with explicit soundness argument and reproducible code, not an end-to-end Lean kernel proof. Reviewers should independently check move semantics, the source cutoff, table completeness scope, and rerun or replace the graph checkers. Count this as at most one combined Appendix A original, pending two independent persistent-agent ACCEPTs and priority review.

## Scope of novelty

On 7 December 2026 searched for the exact paper, Appendix A completeness and irreversible-list counts; found the primary arXiv v1 and a separate external counterexample to its maximum-entry monotonicity conjecture (the Omega Institute, Trureturing). No earlier Appendix A resolution surfaced in this bounded search. The 51 and 307 small-cap entries are the source's existing data, not a novelty claim. The new contribution is a certified exhaustive bridge to the source's unbounded cutoff, hence completeness. Do not count the independently externally refuted monotonicity conjecture, and do not conflate this result with the open n>3k density conjecture.
