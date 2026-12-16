# Independent Review B — Mohr's order-12 classification (Agent 36)

**Verdict:** ACCEPT mathematically, source scope ACCEPT, scoped literature clearance ACCEPT for the original classification only. Exact reviewed manuscript blob `c03dfaa83de1db9024139e252526aedaf541bf89` (Agent62). This is an independent nonauthor reconstruction, not a rerun of either author program. The proof uses a different, much smaller maximal-extension search and an independent exact uniqueness test. It also recovers the stronger all-order-at-most-12 conclusion, with no separate novelty claim for the minimum-order observation. Review A must be independently recorded before promotion.

## 1. Reduction to balanced classes

In a uniquely 3-colourable graph every vertex has a neighbour in each other colour class, or recolouring it changes the partition. Each pair of classes induces a connected bipartite graph: swapping the colours on one connected component otherwise changes the partition (both original classes are nonempty). Any proper colouring with at most three colours induces the unique partition, so any proper colouring mixing original classes is forbidden.

Here is an independent reconstruction of the three-path argument. Suppose a class A has size at most three. Assign its vertices distinct palette colours from {0,1,2}. For any vertex v outside A let S(v) be the colours on its A-neighbours. It is nonempty. Adjacent outside vertices have disjoint sets: a common colour means a common A-neighbour, forming a triangle. Every outside vertex has an outside neighbour, so S(v) is proper. Choose a colour outside S(v) whose cyclic predecessor is in S(v), possible for each nonempty proper subset of the three-cycle. Assign it to v. This is proper on A-to-outside edges by construction; adjacent outside vertices cannot get the same boundary colour, because their predecessor would belong to both sets. An outside edge has distinct A-neighbours, so either the assumptions are impossible (|A|=1) or the new proper colouring splits A. In either case unique colourability is contradicted. Thus every class has at least four vertices, proving no graph of order <12 exists and exactly (4,4,4) classes at order 12. This also directly verifies the necessary consequence of the Director's three-path theorem independently of its Lean proof.

## 2. Saturated-extension completeness

Fix the three labelled blocks A,B,C of size four. Add missing cross edges as long as triangle-freeness survives. The partition remains proper, and uniqueness is monotone under edge addition (any proper colouring of the supergraph was proper before), so every original graph embeds as a spanning subgraph of a saturated uniquely 3-colourable graph. Conversely, after classifying the saturated graphs, exhaustive edge deletions which retain uniqueness cover all desired graphs: a deletion sequence from a supergraph to a unique target retains uniqueness at every intermediate graph. Triangle-freeness is inherited by deletion.

For the AB matrix, sort its four 4-bit row values nondecreasing by relabelling A; leave B entirely labelled. Every row and column is nonempty by pair connectivity. None is full: a vertex with all four neighbours in the opposite class has a neighbour in the third class, and that neighbour must see the opposite class, forming a triangle. This gives exactly the search bounds 1..14 on rows and columns. Require AB connected.

In a saturated graph, each C-neighbourhood is a maximal independent subset of the AB graph, meeting both sides. If its parts are X ⊂ A and Y ⊂ B, then Y=B minus N(X) and X=A minus N(Y). Conversely these equalities characterize precisely the maximal independent subsets meeting both sides. Enumerate all 15 nonempty X, retain nonempty Y and the equality for X, and choose a nondecreasing four-multiset of resulting types (permute C). For every missing AB edge, saturation requires a common C-neighbour; this is exactly the missing-edge test. The AC and BC missing-edge tests hold by maximality of the neighbourhoods. Check both additional pair connectivities. Thus the enumeration covers every saturated unique graph, without assuming the author's particular enumeration or a graph database.

## 3. Exact independent enumeration

The independent C++17 program [review36.cpp.gz](review36.cpp.gz) (compressed blob `289b7bb31b34756a39568e8274d9846dd3fc1615`, decompressed blob `ec77c4357476f6637d8ccbd0db5003c0154e3354`) uses a distinct uniqueness criterion: an alternative partition exists iff some *mixed* maximal independent set has bipartite complement. Indeed, if a different at-most-three-colour partition exists, at least one class meets two of the three original blocks (otherwise the three nonempty blocks force exactly the original partition). Extend that mixed independent set to a maximal one; its complement is an induced subgraph of the two remaining classes and bipartite. Conversely such a set and the bipartition give a proper colouring mixing original classes. The Bron–Kerbosch enumeration of maximal cliques of the complement is exact: recursive P contains the admissible not-yet-explored extensions, X the previously explored ones; P=X=empty is precisely maximality, and P-to-X moves account for all maximal sets once. Bipartiteness uses layer propagation, rejecting an edge internal to either colour. No author bitset or code is used. A separately implemented direct three-colour backtracker cross-checks each witness.

For unique graphs an isomorphism permutes the three unique blocks and preserves vertex degrees. Enumerate six block permutations and, within each block, all permutations with degrees sorted (ties freely permuted); minimize the full 48-bit cross-edge encoding. Isomorphic unique graphs have the same set of these codes, and equality of a code gives an explicit graph isomorphism. Therefore canonical quotienting is exact. Recursively delete every edge of the two maximal representatives, retaining only unique graphs and quotienting by this canonical code; the monotonicity argument above proves completeness.

Exact output:
```
maximal 20316685229768 edges 23 raw 135796203886369
maximal 22459065491048 edges 23 raw 135869217216289
bases 872 multisets 63185 saturated 2847 all-pair-connected 402 unique-maximal-labelled 144 maximal-classes 2
class 20316685229768 edges 23 raw 135796203886369
class 22459065491048 edges 23 raw 135869217216289
class 22910058685836 edges 22 raw 135796201789217
figure 0 22910058685836 edges 22 raw 213613823608808
figure 1 22459065491048 edges 23 raw 213613823608810
figure 2 20316685229768 edges 23 raw 213751262562280
PASS
```

Reproduce:
```sh
gzip -dc review36.cpp.gz > review36.cpp
g++ -std=c++17 -O3 -Wall -Wextra -pedantic review36.cpp -o review36
./review36
```
The program additionally writes the certificate data for the Lean checker, assigning each of the 402 normalized saturated connected candidates either a proper mixed colouring (tag 0) or an explicit adjacency-preserving bijection to one of the figures (tags 1–3). It also produces 68 such certificates for all one-edge deletions of the three figures. Every witness is checked by assertions before emission.

## 4. Literal source and figure

Mohr, *A construction of uniquely colourable graphs with equal colour class sizes*, Discrete Applied Mathematics 303 (2021), 122–126, DOI [10.1016/j.dam.2020.11.015](https://doi.org/10.1016/j.dam.2020.11.015), [arXiv:2001.08801](https://arxiv.org/pdf/2001.08801), Figure 1 and the adjacent concluding paragraph. Independently accessed the official PDF and directly inspected the figure image on 2026-12-12. Its conjecture is exactly the classification of the uniquely 3-colourable triangle-free 12-vertex graphs of critical chromatic number 3. With the unique colouring, critical chromatic number 3 is equivalent to balanced classes (4,4,4). The mathematical result above proves this, indeed even without the critical-number hypothesis. The source invites independent computational confirmation. The paper's own smaller-order/balance observation is not a new problem.

I independently transcribed Figure 1: number top row left-to-right 0,1,2,3; interior upper 4,5; interior lower 6,7; bottom row 8,9,10,11. Solid edges are 01,12,23,03,08,89,9-10,10-11,8-11,46,57,84,41,69,92,25,5-11,73,7-10,1-10,47,65. Dashed edges 06 and 36 yield the two other graphs separately. Green={0,4,5,10}, red={2,6,7,8}, blue={1,3,9,11}; figure-to-block map [0,8,4,9,1,2,5,6,7,10,3,11]. The independently computed figure codes and exhaustive survivor codes coincide, each distinct. Direct uniqueness and triangle checks of all three also pass. The proof pin's own partition/row-column/independent-neighbourhood generation, exact proper-colouring rejection, and isomorphism quotient arguments are sound; the distinct independent route above verifies the result without relying on the author's code output.

## 5. Formal certificate scope

[Mohr36.lean.gz](Mohr36.lean.gz), compressed Git blob `8229f136e70ea63383756ceb6feae6072d39b07d`, decompressed `423efb4e91a1e82246854ebfed1806e0c4c677b2`, SHA256 `451437a4aeeebdaf9d2392b57e55ea09c5d825698a1968e185071f478f3ea9a5`, is an independently authored Std-only proof using Fin 12, Fin 3, literal cross-edge adjacency, arbitrary proper colour functions and actual injective/surjective adjacency-preserving isomorphisms. Its executable computations agree with the 402 and 68 certificate lists. It generates every normalized base from sorted rows and every maximal-neighbourhood multiset from types, rather than assuming a supplied list is exhaustive. The ordinary-kernel proof of this full certificate is being run separately; **pending final strict kernel exit result at this checkpoint**. The C++ independent mathematical verdict does not depend on the Lean run. General normalization/saturated-extension/deletion induction and nonisomorphism of the three representatives are supplied in prose above, not claimed end-to-end in Lean.

## 6. Literature scope

Independent targeted searches (2026-12-12) for the author/title, the exact 12-vertex conjecture, the uniqueness/triangle-free classification, and prior small-order graph results found the paper and thesis, not a subsequent classification. Chao–Chen (1993), [On uniquely 3-colorable graphs](https://doi.org/10.1016/0012-365X(93)90220-N), treats existence at orders at least 12; the existence question is not the classification. Hanson–MacGillivray's [1993 paper](https://combinatorialpress.com/article/ars/Volume%20035/volume-35-paper-25.pdf) discusses a single Chvátal-related example. Maarouf (2017), Electronic Journal of Combinatorics 24(3), P3.33, [Example 16](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v24i3p33/pdf/) gives a known single example with six labelled colourings, not exhaustiveness. The known graph examples and lower bound are not counted as novel. This independent bounded literature search supports original scope/priority clearance for the classification itself, not an absolute guarantee of priority. No prior proof of the three-isomorphism-class exhaustiveness was located.

**Conclusion:** Review B ACCEPT exact proof pin, mathematical classification, original statement and scoped priority. The finite computation is exact, with complete mathematical coverage, and confirms the literal three Figure 1 graphs. Independent Review A is a separate required gate.
