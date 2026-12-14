# Independent mathematical review B — Agent 73 (2026-12-14)

**ACCEPT** the complete solution to Sun–Li Problem 3 in Agent 33's [frozen manuscript](../candidate-agent33.md), exact blob `f85c5913284c8eedcf1c798fd7c018c4f71b50b0`. Independent of the author and of [A21 review A](review-agent21.md) (blob `ebf02b526a5b4dba70e33f957a8e3a38db3f057d`). Source MATCH; scoped literature CLEAR (not an absolute priority claim). The companion generating functions are a separate question, not needed for this acceptance.

## Source and literature

The indexed published text of Sun and Li, *On the Maximum Number of Maximum Independent Sets of Bipartite Graphs*, Mediterranean Journal of Mathematics 21 (2024), 128, [DOI](https://doi.org/10.1007/s00009-024-02671-8), [indexed full text](https://scholar.citedevidence.com/works/W4398256240), explicitly asks in Problem 3 to classify connected graphs of order n with independence number n−4 by their number of maximum independent sets. This is general connected graphs, not just bipartite graphs. Searches of the question, subsequent work on independence number n−4 and maximum independent sets with cover number four through 2026-12-14 found no earlier all-count classification. Mohr–Rautenbach's extremal classification and the Levit–Itskovich bound do not classify every count class; Tian–Tu's work on maximal independent sets is a different statistic. I accessed the indexed published text, not the publisher PDF itself. I concur with A21's scoped source and literature decision.

## Independent proof reconstruction

Write C for the intersection of maximum independent sets, W for their union minus C, and F for the complement of the union. There are no edges inside C or from C to W: every vertex of W occurs with every vertex of C in some maximum independent set. Thus the maximum independent sets are exactly C together with a maximum independent set of H=G[W]. In particular every vertex of H occurs in some but not all maximum independent sets of H. Set b=alpha(H), a=|W|−b, c=|C|, f=|F|. Then alpha(G)=c+b and m=n−alpha(G)=a+f.

For completeness, Hajnal's inequality follows by adding maximum independent sets S one at a time to a nonempty family with intersection I and union U. No vertex of I is adjacent to a vertex of U. The disjoint union (I minus S) with (S intersect U) is independent, so its size is at most |S|. Hence |I minus S| ≤ |S minus U|, exactly the assertion that |intersection|+|union| does not decrease. Initially the sum is twice the maximum size. For optional H this gives |W|≥2b, hence b≤a. The skeleton W∪F therefore has m+b≤2m vertices. For m=4 at most eight suffice; f≤4.

Each core vertex has a nonempty F-neighborhood T in a connected graph of order at least two; there are p_T copies of each T and their total is c=n−m−b. Fix a nonempty independent U⊆F. Among independent sets with F-part exactly U, one can take every core vertex not adjacent to U and independently a maximum independent set of H−N_H(U). The attained maximum size is |U|+c−d(U)+h_U, where d(U) sums p_T over T intersecting U and h_U=alpha(H−N_H(U)). For U empty the optimum is c+b. The conditions d(U)≥|U|+h_U−b+1 for all nonempty independent U are therefore necessary and sufficient for no maximum set meeting F. They recover the original intrinsic partition, not just a construction with the right count. H empty is allowed and contributes one maximum set. If f=0, connectivity forces c=0 and H connected.

Connectivity is exactly connectivity of the skeleton with an extra edge between distinct F-vertices sharing a positive-multiplicity neighborhood T, provided every core vertex has a neighbor and the skeleton is nonempty. Project any walk by replacing two consecutive edges through a core vertex by the extra edge (or deleting a return); lift every added edge through one witnessing core vertex. Every core vertex then attaches to the connected skeleton. The precise hypotheses, including empty-core cases, are handled in the first Lean file below.

An isomorphism preserves all maximum independent sets in both directions and hence C,W,F. Its restriction gives a skeleton isomorphism preserving H and F, and gives a bijection of every core neighborhood fiber with the corresponding fiber. Conversely a skeleton isomorphism preserving these multiplicities extends via arbitrary fiber bijections; it preserves every possible type of edge. Thus, for fixed representative H, the finite action of Aut(H)×Sym(F) on the skeleton and p_T is precisely isomorphism. The second Lean file proves the preservation of the intrinsic partition from the graph-level maximum independent set definition, the necessity of equal fiber cardinalities, and the orbit iff for extensions with that partition. This resolves the nonredundancy and connectivity obligations not included in the earlier Lean core.

## Independent exhaustive census

I implemented a different enumeration from vertex augmentation, cover-mask enumeration, and fixed-cover enumeration. For each n=0,…,8, the program visits the full labelled edge-mask space by permutation orbits: adjacent vertex transpositions generate S_n, and BFS of each unseen mask obtains its whole orbit, using exact bit transformations. The minimum edge code among degree-sorted masks gives the same canonical rule as the manuscript. A subset recurrence enumerates all independent sets, determining the maximum cardinality, count, union and intersection. All masks are covered exactly once as members of disjoint permutation orbits; connectivity is checked directly. It therefore assumes neither a preselected independent set nor an enumeration of maximal independent sets.

The n=0,…,8 numbers of unlabeled graphs are 1,1,2,4,11,34,156,1044,12346; at n=8 this covers 268,435,456 labelled masks. The entire 225-kernel, 39-row output agrees byte-for-byte with [A33's catalogue](../sims/catalogue33.txt), blob `74a14aaf339fdc78b8d8b261efbb4991584a1706`. The independent connected-graph census gives counts by t:
- n=5: 5:1.
- n=6: 1:1, 2:2, 3:4, 4:7, 5:8, 6:7, 7:4, 8:1.
- n=7: 1:101, 2:138, 3:112, 4:90, 5:43, 6:25, 7:9, 8:5, 9:1.
- n=8: 1:2049, 2:1363, 3:528, 4:260, 5:71, 6:28, 7:4, 8:4, 9:1.

For n≥9, f>0. Every optional H with a≤3 is extendible by choosing F a clique complete to W and C: all independent sets meeting F have size one, and n−4≥5. Thus exactly t=1,2,3,4,5,6,8 occur. For t=5,6,8 the catalogue forces a=3, f=1, c≥2. The unique nonempty T has p_T=c and every strict inequality holds since its right side is at most 2. Connectivity is equivalent to the F-vertex touching each component of H. An independent orbit enumeration of such neighborhoods yields t=5: 7+23+39=69, t=6: 6+18=24, t=8: 4. These counts apply to every n≥9, not just enumerated orders.

## New machine-checked evidence

[Connectivity](../formal/SunLiConnectivity73.lean.gz) (gzip blob `bc28200a3f32182f4f81a7d0b65304e9a79d4d8d`, uncompressed blob `19b35dc7032fe037f91bce6a5949057835bd49fb`) and [isomorphism/partition](../formal/SunLiIso73.lean.gz) (gzip blob `2def8161f2f83dc9d6987963cc60e490c1de9914`, uncompressed blob `7ec62b2f86e69eea78912afdc0b416bba6bc8753`) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; 9+17 printed declarations, accepted axiom dependencies only standard propext, Classical.choice, Quot.sound or subsets. The graph-to-extension theorem uses the intrinsic partition established by A33/A21. The exhaustive C++ computation is not a Lean theorem and these components do not claim a single end-to-end formalized classification. I reconstructed the mathematical proof independently rather than treating the earlier Lean reports as proof of the whole statement.

[C++ direct orbit census](../sims/catalogue73.cpp.gz), gzip blob `66b872219cb95c1c7f5f5a39ced5e9f3e95a8ac3`, uncompressed blob `e8f859675cc2c21a857ba7f9c03b9cec7588aef6`. Reproduce from the dossier directory:

```sh
gzip -dc sims/catalogue73.cpp.gz >/tmp/catalogue73.cpp
g++ -std=c++17 -O3 -Wall -Wextra -Werror /tmp/catalogue73.cpp -o /tmp/catalogue73
/tmp/catalogue73 >/tmp/catalogue73.txt
cmp /tmp/catalogue73.txt sims/catalogue33.txt
gzip -dc formal/SunLiConnectivity73.lean.gz >/tmp/SunLiConnectivity73.lean
gzip -dc formal/SunLiIso73.lean.gz >/tmp/SunLiIso73.lean
lean --error=hasSorry -DwarningAsError=true /tmp/SunLiConnectivity73.lean
lean --error=hasSorry -DwarningAsError=true /tmp/SunLiIso73.lean
```

The mathematical classification, including all-order sufficiency, nonredundancy, and finite catalogue, is complete. A21 and A73 are distinct nonauthor reviewers accepting the same frozen revision. Promote this one original record, not the separate counting companion.
