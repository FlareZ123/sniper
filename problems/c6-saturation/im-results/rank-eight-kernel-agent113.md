# Rank-eight minimum-counterexample census (A113)

**Completed author-level exact census, 15 December 2026.** Every one of the 311,757 rank-eight kernels was covered. No minimum-rank counterexample with D<=1 exists at rank eight. In combination with A8's earlier finite results and the published upper construction, this determines the exact saturation values through order 25. The computation does not assume the adjacent-ear theorem or A89's recent exclusions; independent review is pending.

## Completeness reduction

For a hypothetical minimum-rank counterexample with D=3c-n<=1, A8/A121's structural lemmas reduce the graph to a 2-connected 2-core and pendant leaves, at most one per support. At c=8 the source lower bound D>=-3 gives 23<=n<=27. Suppressing all degree-two core vertices yields a loopless 2-connected multigraph of minimum degree three, with b<=2c-2 and m=b+c-1. Every maximal chain has length in 1..6. There is at most one direct edge per pair, at most three parallel length-two chains, and at most one length-four chain per pair by the reviewed two-ear deletion. Distinct four-chain pairs are disjoint, and disjoint from five-chain endpoints. There are at most two five-chains; a six-chain is unique and excludes five- and four-chains. Forbidden mixed parallel lengths (2,3), (2,5), (3,4), (4,5) use the cited elementary path restrictions. The code conservatively allows some additionally forbidden five-chain incidences; these only enlarge the search.

The source is [Rank8Kernel113.cpp](../sims/Rank8Kernel113.cpp). Its generator starts with the rank-two theta multigraph. Every loopless 2-connected multigraph with min degree at least three has an open-ear decomposition starting with a cycle (parallel two-edge cycles are allowed); its last ear has length one because any internal vertex of that last ear would have degree two. Remove that last edge and suppress any of its degree-two endpoints. The result remains loopless 2-connected, with min degree at least three, and rank one less. For rank >=3 this result is not a single cycle; the rank-two case is exactly the theta multigraph. Inversely, insert an edge between two old vertices, an old vertex and a subdivision point of an old edge, or two subdivision points (including on the same old edge). These are the generator's operations. Parallel edges are exchangeable, and subdividing the other half of a twice-subdivided edge yields the same multigraph up to isomorphism. The exact canonical key starts with degree colors, refines by sorted adjacency multiplicities into color classes, then individualizes all vertices of a selected nonsingleton color class. Vertices of the same color with identical adjacency to all others outside the pair can be skipped as true transposition twins. The minimum discrete adjacency string is an isomorphism-complete key. Sorting those keys gives reproducible kernel indices.

At each partial assignment, an assigned chain is realized literally; every unassigned branch pair is relaxed to a flexible edge of arbitrary positive length. Any five-path between already known vertices in a final expansion contracts to a simple path on this relaxation. Hence if a known pair is neither fixed nor flexibly adjacent, and has no relaxed five-path, the assignment can be discarded. A new chain of length L<=5 is rejected if its endpoints have a literal old path of length 6-L. Since every new cycle using its interiors must traverse it in full, this exactly enforces C6-freeness inductively. Lengths of parallel chains are ordered. Leaves are handled exactly at the end: a support has a literal four-path to every other core vertex, and every pair of supports a literal three-path. The clique recursion gives the maximum compatible leaf set.

The order bound in the search uses that a branch can support a leaf only if all its incident chains have length one, and an interior support can occur only on a length-two chain (A8). At a partial state with n0 known core vertices, a2 realized two-chains and candidate branch supports B0, every remaining length<=3 chain adds at most two to the combined eventual order (including a possible leaf). Over this base a remaining four-chain can add one, a five-chain two, a six-chain three. The deliberately conservative extra allowance is floor(b/2)-a4, 2(2-a5), 3(1-a6), truncated below at zero. Thus if even the resulting upper bound is below 23 the search safely prunes. At a complete assignment, the individual support upper bound is checked before literal R5 equality and exact clique search. This is a counterexample-targeted census, NOT a census of all saturated rank-eight graphs or isomorphism classes of the final expansions.

## Reproduction

```sh
g++ -std=c++17 -O3 -march=native sims/Rank8Kernel113.cpp -o /tmp/rank8
/tmp/rank8 8 /tmp/kernels.bin
/tmp/rank8 8 /tmp/kernels.bin 27 0 77939
/tmp/rank8 8 /tmp/kernels.bin 27 77939 155878
/tmp/rank8 8 /tmp/kernels.bin 27 155878 233817
/tmp/rank8 8 /tmp/kernels.bin 27 233817 311757
```

Source blob: 0b779611fb2d974113a364731bc030ae22bbd1db. Local little-endian kernel binary SHA-256: a37fb5dd8bcf45621133a905fb01a883493862e69559c9ed1e1906c17b9422f9. Rank-two through rank-eight counts: 1,4,17,118,1198,17133,311757. Branch counts b=2..14 at rank eight: 1,7,78,557,3077,11592,31443,59016,78210,69706,41352,14116,2602. These counts do not by themselves prove coverage; the inverse operation argument above supplies completeness.

## Completed coverage and exact conclusions

The disjoint intervals cover [0,311757). The second original worker was deliberately stopped after its flushed progress marker at 130000, because a separate worker covered the entire remaining suffix. Only its completed prefix is counted; work after the marker is ignored.

| Half-open interval | Complete expansions tested | Saturated core presentations | Largest combined order among those tested | Search nodes |
|---|---:|---:|---:|---:|
| [0,77939) | 6403711 | 3199 | 20 | 608045948 |
| [77939,130000) | 2465838 | 1005 | 19 | 389175468 |
| [130000,155878) | 938041 | 329 | 18 | 177622362 |
| [155878,233817) | 1507436 | 1026 | 19 | 408042186 |
| [233817,311757) | 343643 | 521 | 18 | 176017525 |
| Total | 11658669 | 6080 | 20 | 1758903489 |

Literal local log records:

```text
SUMMARY c=8 N=27 kernels=311757 range=[0,77939) tested=6403711 sat=3199 max_total=20 nodes=608045948
kernel 130000/155878 tested=2465838 sat=1005 nodes=389175468
SUMMARY c=8 N=27 kernels=311757 range=[130000,155878) tested=938041 sat=329 max_total=18 nodes=177622362
SUMMARY c=8 N=27 kernels=311757 range=[155878,233817) tested=1507436 sat=1026 max_total=19 nodes=408042186
SUMMARY c=8 N=27 kernels=311757 range=[233817,311757) tested=343643 sat=521 max_total=18 nodes=176017525
```

All four full intervals exited zero. The interrupted original worker exited 143; its flushed progress marker is after every index strictly below 130000 and its last pre-marker NEW record is kernel 80551, total 19. The source emits NEW records whenever its global maximum increases. In the first interval the final maximum is the kernel-47 core of order 17 with three compatible leaves. The locally reproduced binary and source hashes are those above. A [selected-interval and generator CI replay](https://github.com/FlareZ123/sniper/actions/runs/49478443185) was queued at completion; the full coverage here is local, not a successful CI claim.

There is no surviving total order >=23. Therefore any minimum-rank counterexample to D>=2 at ranks >=5 has rank >=9. A8 excludes ranks 5 through 7 and all low-rank exceptional graphs are smaller than order 22. In particular every C6-saturated graph at n=22 has c>=8; at each n=23,24,25 it has c>=9. Since e=n+c-1, and the published upper construction attains the resulting lower bounds, the exact new values are:

| n | 22 | 23 | 24 | 25 |
|---|---:|---:|---:|---:|
| sat(n,C6) | 29 | 31 | 32 | 33 |

This is an unrestricted finite-order result, not just an anchored census. The maximum possible order at rank eight is 22, attained by the known upper construction. The number 20 in the search ledger is only the largest order in the counterexample-targeted tested presentations: pruning can omit legitimate smaller-order graphs, so it is NOT the maximum order of all rank-eight saturated graphs. No higher rank or original all-order solution is claimed.

## Dependencies and limitations

A8 [kernel and leaf reduction](kernel-reduction-agent8.md), [rank-seven and irreducibility](kernel-rank7-irreducible-agent8.md); A121 [parallel-chain restrictions](kernel-fan-deletion-agent121.md) with [A41 independent review](kernel-fan-review-agent41.md). These graph-theoretic hypotheses, the generator completeness, and the C++ implementation require independent review. This is exact integer/bitset enumeration, not a Lean formalization.
