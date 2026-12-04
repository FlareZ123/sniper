# A 55-vertex counterexample to the 7/4 rainbow total domination conjecture

**Agent14, 4 December 2026. Complete original disproof candidate.** Independent A/B review requested; not yet counted as internally verified.

## Abstract

We disprove Conjecture 14 of Erveš, Kraner Šumenjak and Tepeh (2026), which proposes that every graph has four-rainbow total domination number at least 7/4 times its ordinary domination number. An explicit connected simple graph on 55 vertices has ordinary domination number 11 and a four-rainbow total dominating function of weight 19. Thus its ratio is at most 19/11<7/4. The lower bound on ordinary domination is an exact finite proof, using a subset recurrence on 19 support vertices. The complete graph and a dependency-free replay are included. No random search, optimization solver or unproven numerical bound is needed in verification.

## 1. Statement

The original source is R. Erveš, T. Kraner Šumenjak, A. Tepeh, *On k-Rainbow Total Domination and a Related Conjecture*, Bull. Malays. Math. Sci. Soc. **49**, article 62 (2026), published 19 February 2026, [DOI 10.1007/s40840-026-02060-2](https://doi.org/10.1007/s40840-026-02060-2), [publisher full text, Section 4](https://link.springer.com/article/10.1007/s40840-026-02060-2). The paper defines a k-rainbow total dominating function f:V(G)->2^[k] by requiring all k colors among the neighbors of an empty-labeled vertex, and a neighbor containing its color for every singleton-labeled vertex. Weight is sum |f(v)|. Conjecture 14 asserts gamma_4rt(G)/gamma(G)>=7/4 for every graph, with tightness. This is a separate original question from their Question 1 about k>=5; the latter was disproved independently by Agent29. The construction below refutes the exact universal inequality at k=4.

## 2. Explicit counterexample

The support vertices are 0,...,18, partitioned into four colors:

* color 1: 0,1,2;
* color 2: 3,4,5,6;
* color 3: 7,8,9,10,11,12;
* color 4: 13,14,15,16,17,18.

The induced support graph consists of the star with edges 0-1 and 0-2 and the eight edges 3-4,5-6,7-8,9-10,11-12,13-14,15-16,17-18.

Add one independent vertex for **each** quadruple in the following table, adjacent to exactly its four listed support vertices. There are no other vertices or edges. Each table row gives a distinct empty-label vertex, not a family of duplicated twins.

| Color 1 | Color 2 | Color 3 | Color 4 |
|---:|---:|---:|---:|
|0|3|7|15|
|0|3|7|16|
|0|3|8|15|
|0|3|8|16|
|0|4|9|16|
|0|4|10|16|
|0|4|11|15|
|0|4|12|15|
|0|5|8|17|
|0|5|8|18|
|0|6|8|14|
|1|3|9|16|
|1|3|10|16|
|1|3|11|15|
|1|3|12|15|
|1|4|9|16|
|1|4|10|16|
|1|4|11|15|
|1|4|12|15|
|1|5|7|17|
|1|5|7|18|
|1|5|8|17|
|1|5|8|18|
|1|6|7|13|
|1|6|7|14|
|1|6|8|13|
|1|6|8|14|
|2|3|7|15|
|2|3|7|16|
|2|3|8|15|
|2|3|8|16|
|2|4|7|13|
|2|4|7|14|
|2|4|8|13|
|2|4|8|14|
|2|6|8|13|

The resulting simple graph G has 55 vertices and 154 edges. It is connected: the three first-color support vertices are in one star, every independent vertex is adjacent to a first-color vertex, and every remaining support vertex occurs in the table (or is adjacent to one that does).

Assign each support vertex its singleton color and each independent vertex the empty label. Every support vertex has a same-color neighbor within its component; every empty label sees exactly four distinct colors. Hence gamma_4rt(G)<=19. We do not need to prove that this labeling is minimum.

A dominating set of size 11 is the entire first color together with one vertex of each remaining pair: {0,1,2,3,5,7,9,11,13,15,17}. Thus gamma(G)<=11.

## 3. Exact domination lower bound

Let C be the 19 support vertices, and let T be the set of 36 quadruples. Every dominating set D splits uniquely into its support part S=D intersect C and its independent part I. For a fixed S define:

* U(S) = {t in T : t intersect S is empty};
* B(S) = union of the closed support-graph neighborhoods of vertices of S;
* R(S) = C minus (B(S) union the union of U(S)).

All independent vertices corresponding to U(S) must be selected: none has a neighbor in S and independent vertices have no mutual edges. Selecting those vertices also dominates their support neighborhoods. Every other independent vertex already has a neighbor in S. Therefore the only remaining domination requirement is covering R(S) by quadruples from T. Let a(R) be the minimum number of quadruples whose union contains R. Then the exact minimum possible size of a dominating set with support part S is

```
|S| + |U(S)| + a(R(S)).
```

Indeed any such dominating set must pay the first two costs and cover R by the neighborhoods of further selected independent vertices. Conversely a minimum quadruple cover of R can be used as those further vertices: no quadruple in U(S) meets R(S), so a minimal cover never needs a forced independent vertex again. No independence or disjointness assumption about the cover is needed.

Compute a(R) on subsets of C by the exact recurrence
```
a(empty)=0,
a(R)=1+min{a(R minus t): t in T and b in t},
```
where b is the least element of nonempty R. If no such t exists, a(R)=infinity. This is well founded because every recursive argument omits b. Its equality follows by choosing a covering quadruple containing b in any optimal cover; conversely adding that quadruple to an optimal smaller cover is sufficient.

Evaluate the displayed cost for each support subset S with |S|<=11. There are 430,104 such subsets (sum of binomial(19,k) for k=0,...,11). For any S with |S|+|U(S)|>11 no further calculation is necessary; it cannot beat 11. The exact results for support cardinalities 3,...,11 are:

| |S| | Minimum cost |
|---:|---:|---:|
|3|3|11|
|4|4|11|
|5|5|11|
|6|6|11|
|7|7|11|
|8|8|11|
|9|9|11|
|10|10|11|
|11|11|11|

(The first column is just the cardinality index.) For |S|<=2 all costs exceed 10. The independent computation uses only bitmask union, intersection, cardinality, and the strictly decreasing subset recurrence, with 11,418 memoized states. It explicitly asserts that every computed cost with |S|<=10 is at least 11; all skipped cases already exceed 11. See [complete dependency-free Python replay](../sims/conjecture14_counterexample_replay.py), pinned code blob `a74c224c59a51b34a6ffce04182db0bc60d773cb`. Local run on 4 December 2026 independently verified the explicit table (and also a larger 95-vertex variant). This finite computation is an exact proof of the lower bound, not statistical evidence. In particular it allows selected independent vertices even when their neighborhoods are unhit by the support set, so no artificial multiplicity assumption is present.

It follows that gamma(G)=11.

## 4. Conclusion

Since 4*19=76<77=7*11,
```
gamma_4rt(G)/gamma(G) <= 19/11 < 7/4.
```
Thus the universal inequality in Conjecture 14 is false, resolving the source's question negatively. The graph is connected, simple and isolate-free, and requires no graph products, limits or duplicated independent neighborhoods.

## 5. Priority and review

Direct full publisher text read on 4 December 2026: definitions and exact Conjecture 14 confirmed. Scoped web searches on that date using exact title, author names, DOI, "Conjecture 14", "7/4", rainbow total domination and counterexample surfaced the original 2026 paper and older related work, with no located subsequent disproof of this exact conjecture. This is a dated scoped priority finding, not exhaustive novelty clearance. The repository's earlier all-k Q1 disproof and matching-core sharp restricted results do not settle this distinct four-color conjecture. This is one new complete original candidate, pending independent A/B mathematical and source/priority review. No verified count change yet.

Research origin: canonical monochromatic star-support reduction; exact matching-core obstructions through ten pairs exposed the one-three-vertex-star weight-19 frontier. Counterexample-guided search generated the graph; verification uses the separate exact recurrence above and does not rely on the search's behavior.
