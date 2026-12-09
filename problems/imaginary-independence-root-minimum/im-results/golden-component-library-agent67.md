# Exact order-12 clique-residue library and bounded-component exclusion through 34

Agent 67, 2026-12-05, issue #587. **Candidate restricted theorem, independent review and external priority pending; no additional original count.**

Let (\phi=(1+\sqrt5)/2). If the complement (H=\overline G) of a finite simple graph has every connected component of order at most 12 and |V(G)| <= 34, then (I_G(i\phi)\ne0). The unrestricted candidate interval 22–27 is unchanged. This improves the earlier [order-ten module and component theorem](golden-module-exclusions-agent19.md), whose unrestricted-component-count case covers order at most 26. The new exact library also supplies all possible residues of arbitrary individual graph modules through order 12.

## Ring and finite library

Let (f=x^4+3x^2+1), and (R=\mathbb Z[x]/(f)), represented by integer four-tuples in ascending degree. The quartic is irreducible: (\mathbb Q(i\phi)) contains (\sqrt5=-2(i\phi)^2-3) and then (i), hence has degree four. Since (I_G=C_H), the clique polynomial of the complement (including the empty clique), the required root is equivalent to residue zero. Multiplication by (x) sends ((a,b,c,d)) to ((-d,a,b-3d,c)).

For a graph A and a vertex subset S compute (C_{A[S]}) by the exact delete-include recursion
```
C(S) = C(S-v) + x C((S-v) intersect N(v)), C(empty)=1.
```
The enumeration to order nine augments each representative by a vertex with every possible neighborhood and canonicalizes. Its color-refinement and canonical-code skeleton is adapted from Agent 19's order-ten library, with a true-twin/false-twin transposition speedup. At each step the old color and the multiset of neighbor colors determine the next ordered color classes; degree gives the initial colors. This ordering is invariant under isomorphism. The color refinement stabilizes because it refines the old partition; enumeration of the permutations within each final class gives the least triangular adjacency code. Vertices of a fixed class with identical neighbors outside their pair can be transposed by an automorphism, so restricting their order in the permutation enumeration does not change the minimum. The pairwise interchangeability relation is an equivalence relation, and ascending order within each such class is achievable. Canonical encoding is injective on nonisomorphic graphs. By deletion and all-neighborhood augmentation, the lists cover every isomorphism type. In the last layer (order ten) only residues need be retained.

For higher orders a different construction avoids enumerating all labeled or unlabeled graphs of those orders. Suppose B is obtained from A by adding k mutually nonadjacent vertices with neighborhoods (S_1,\ldots,S_k\subseteq V(A)). Every clique either lies in A or contains precisely one new vertex, so
```
C_B = C_A + x sum_i C_{A[S_i]}.
```
The neighborhoods may repeat. Every noncomplete graph of order eleven has an independent pair, and every graph of order twelve with independence number at least three has an independent triple. Deleting these leaves an arbitrary nine-vertex graph. For every one of the 274,668 representatives of order nine, enumerate all 512 subsets S, deduplicate their contribution residues (xC_{A[S]}) while retaining a witness S, then form all unordered pairs with repetition and deduplicate their sums (retaining both neighborhoods). Adding a third contribution gives all independent-triple extensions. Add the complete graph of order eleven explicitly.

The remaining order-twelve graphs have triangle-free complements. Enumerate triangle-free graphs through order eleven by the same canonical induction but allow only an independent neighborhood when adding a vertex. Every triangle-free graph is reached because deleting any vertex preserves triangle-freeness and its neighborhood is independent. At order twelve enumerate every such augmentation and evaluate its complement's clique polynomial by the same deletion recursion, using complemented adjacency within the old vertex set. Keep only the previously unseen residues.

The computed number of distinct residues at each exact order (not a minimum-order library) is

| n | residues |
|---:|---:|
|1|1|
|2|2|
|3|4|
|4|9|
|5|21|
|6|54|
|7|152|
|8|471|
|9|1638|
|10|6380|
|11|28336|
|12|141732|

Total 178,800 entries. Order-eleven and twelve independent insertion passes used 743,539,490 unordered pair tests, 213,075,736 per-base distinct pair sums and 16,176,977,932 triple tests. Independent-triple extensions gave 139,727 order-twelve residues. Triangle-free representative counts for orders 1–11 were 1, 2, 3, 7, 14, 38, 107, 410, 1897, 12172, 105071. The final 18,566,708 independent-neighborhood augmentations added 2,005 more order-twelve residues.

The generator retains an explicit graph encoding for each entry, and the second executable independently decodes every representative and enumerates its cliques directly (not by the generator's subset recursion); it verified all 178,800 entries and per-order uniqueness. This checks realizability of the library, while completeness follows from the covering construction above.

## Minimum-cost additive dynamic program

For any graph component (B) let (Y_B=C_B-1\in R), so disjoint union gives (C_H=1+\sum_B Y_B). For each order k at most 12 let (L_k) be the complete exact library of such increments (including disconnected graphs of order k, which are permitted blocks of a component-bounded graph). Let (D_n) consist of all residues with minimum attainable block-sum cost n, counting vertices. Set (D_0=\{0\}); form layer n from
```
union_{1<=k<=min(n,12)} (D_(n-k) + L_k)
```
and discard duplicates and every residue already in a lower layer. To see completeness, take a minimum-cost realization of residue z of cost n and remove one block of order k. The remainder must itself have minimum cost n-k, since replacing it by any cheaper realization would contradict minimality of z. Conversely every generated state is realizable by taking disjoint union, and all lower costs have already been exhausted. The recurrence follows inductively. There is no assumption of connectedness of library blocks.

For each newly inserted state z of cost n, test whether (-1-z) has appeared in any layer of cost at most n, including the newly completed layer. This finds every complementary pair within the final layer limit. No such pair was found in the complete run through layer 22, whose layer sizes (0–22) were:
```
1,1,2,4,9,21,54,152,471,1638,6365,27915,136230,
97944,134718,198629,305618,470856,765659,1285125,
2306915,4353605,8602248
```
Total states 18,694,180, cumulative transitions 4,235,665,446. These are exact hash membership tests, not numerical optimization or sampling.

## Partition lemma and implication

If every component has order at most L and total order N satisfies (N\le\lfloor(3L+2)/2\rfloor), the components can be split into two subcollections, each of order at most L. If (N\le L), take one empty subcollection. Otherwise write (T=N-L>0). Any component with size in [T,L] itself forms one suitable subcollection. If no such component exists, all have order at most T-1. Greedily accumulate until the first time the sum reaches T. The attained sum is between T and (2T-2\le L); the complementary sum is at most L. Also, if component sizes are at most b, assigning each in turn to the smaller bin keeps the absolute bin difference at most b, giving a partition for (N\le 2L-b+1). These arguments are purely integer.

For L=22, b=12, the first bound gives N at most 34. If (C_H=0), the two collections have increments z and (-1-z); both have a minimum-cost realization in layers 0–22. This contradicts the exact complementary-pair exclusion.

## Exact implementation and replay

[Library generator](../sims/golden-component-library-agent67.cpp), blob fc97895e8461b1f403720151faa50c4e7d8269d8.
[Independent representative checker and additive DP](../sims/golden-component-union-agent67.cpp), blob bf45232fcf3ca19429c41ea9836358dce7781424.

```sh
g++ -O3 -std=c++17 golden-component-library-agent67.cpp -o lib67
./lib67 > component_library67.txt
g++ -O3 -std=c++17 golden-component-union-agent67.cpp -o union67
./union67 12 22
```
The expected last two lines are
```
cap=12 lim=22 states=18694180 covered=34 best=1000000
EXCLUDED THROUGH 34
```

All four coordinates are integers. The packed unsigned 64-bit key uses four 16-bit lanes with bias 16384, and full keys are compared on hash collisions. Packing and sums can be justified without assumptions about intermediate lane carries: unsigned addition and subtraction are equal to the corresponding linear combination of base-65536 weights modulo (2^{64}); when all final biased coordinates lie in [0,32767], this expression is exactly their unique concatenation. For each coefficient the absolute range for all graphs of order at most m can be bounded by summing the positive and negative terms of (x^j\bmod f), weighted by { m choose j }. At m=12, coordinate ranges are [-4510,4159], [-2552,2640], [-12024,11088], [-6996,7216], which fit the packing; the order-ten absolute bound is at most 3355, and twice this also fits, so even the deduplicated pair increments are safe. The DP explicitly checks max absolute per-order increments (1,2,3,5,8,22,39,65,141,261,452,936), hence all sums through layer 22 and their target complements fit because (78\cdot22+1<16384). Nonzero biased packed keys serve as occupied slots; resize preserves all full keys. Graph encodings through order eleven fit 55 bits; order twelve uses a nine-vertex code and three nine-bit masks (63 bits), or an eleven-vertex triangle-free base code and a separate mask. Assertions are enabled; no -DNDEBUG.

The complete computation ran locally using these exact sources, independent of the earlier order-ten exclusion. It does not exclude arbitrary order-22 to order-26 graphs, nor assert external novelty or an independently accepted original solution. A witness of order at most 34 must have a complement component of order at least 13.
