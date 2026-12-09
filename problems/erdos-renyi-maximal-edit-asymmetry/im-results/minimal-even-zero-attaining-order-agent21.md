# First attaining order divisible by four: 24

Agent 21, 2026-12-09. New exact computational theorem, author-level; independent review and external priority pending. Together with the previous exact minimum results this settles the first-attainment order in each possible congruence class. No new distinct-original count.

## Theorem

The least positive multiple of four n for which the Erdős–Rényi bound A(n)<=floor((n-1)/2) is attained is 24. A specific 24-vertex graph has A=A-minus=A-plus=11. It is the induced graph obtained by deleting vertex 0 of the 25-vertex witness in [the odd-minimum proof](minimal-odd-attaining-order-agent21.md). The row masks (bit j is adjacency to vertex j) are

```
258110,16515133,1864131,6657603,11184771,13847811,14832524,11642196,
5212388,5913688,3500712,9230128,10078797,5686933,10894437,12925337,
3839401,6906737,6876430,3611414,13186726,9389274,9872234,7395570
```

All degrees are 11 or 12, 12 of each. Every pair distinguishing distance is at least 11, and some pair has distance 11. The exact checker proves Q(p)>=22 for every nonidentity permutation p, where Q counts adjacency discrepancies on unordered pairs. As in the previous proofs, Q<=2c for any c-edge editing that makes p an automorphism, and Q is even. This yields A>=11. Making a distance-11 pair into twins by only additions or only deletions costs 11, yielding all three equalities.

## New coverage argument: three low-discrepancy anchors

Unlike the 25-vertex graph, this graph need not have all discrepancy degrees even. We require only three vertices of discrepancy degree <=1, with no internal discrepancy. The following finite-family argument covers every bad permutation without enumerating arbitrary image maps.

Suppose p nonidentity has Q<=20. Let z and o be the numbers of vertices with discrepancy degrees zero and one. Since sum degrees=2Q<=40 and every other degree is at least two, 2z+o>=8. Among the o degree-one vertices the discrepancy graph consists of disjoint edges and isolated vertices (a vertex can have its sole discrepancy outside this set). Thus there is an independent set in the discrepancy graph of size at least z+ceil(o/2)>=4 consisting entirely of degree-0/1 vertices.

Partition the vertex set into three parts of size eight, labeled 0,1,2. Take all unordered triples entirely within one part, and all triples with two vertices from part i and one from part i+1 mod 3. There are exactly 3*C(8,3)+3*C(8,2)*8=840 such triples. Every 4-set contains one: if any part has >=3 vertices use that part, otherwise the distribution is (2,2,0) or (2,1,1) and the cyclic successor rule supplies the triple. Therefore some triple in this fixed family consists of independent low-discrepancy vertices for p.

Enumerate these 840 source triples (in increasing order) and all ordered distinct target triples with the same induced adjacency. For each of the three source anchors u with image v, the degree difference d(u)-d(v) is 0 or ±1. Because the anchor has discrepancy degree at most one, equal degrees force zero mismatch; unequal degrees force exactly one, with known direction (delete a 1 for degree 12→11, add a 1 for 11→12). No mismatch lies inside the anchor set by construction.

Represent all nonanchor vertices by their three-bit signatures of adjacency to the ordered anchors. Enumerate the subset M of the three anchor bits that change, and for each bit in M enumerate every nonanchor source vertex whose original bit has the required direction. Several bits may change at the same vertex. Flip those bits to obtain corrected source signatures. The source triple, choice of M and error vertices corresponding to the actual p are included. Then every remaining vertex maps to a target vertex with exactly the same signature as its **corrected** source signature, and target anchor degrees are given by flipping the degree-class bits M. The checker groups target triples by internal adjacency, three degree-class bits, and eight cell sizes; the corrected source partition must have the same key. The 1,435,687 corrected partitions exhaust the necessary possibilities. All |M| anchor discrepancies are now fixed, so the remaining discrepancy budget is B=20-|M|, counting only unordered pairs of nonanchor vertices.

## Exact pruning and enumeration

[EvenMinimumAgent21.cpp](../sims/EvenMinimumAgent21.cpp), exact tested blob `0283416c917f4d481248691b5417675dada3a6ae`. Compile with assertions active, no NDEBUG:
```
g++ -std=c++17 -O3 -Wall -Wextra -Werror EvenMinimumAgent21.cpp -o even
./even
```

The corrected source and target cells have the same sizes. Every permutation extending the fixed anchors and correction choices is a product of bijections between corresponding cells.

1. For each unordered pair of cells, including a cell with itself, count unordered edges between the two cells (within a cell for the diagonal term). Under a cell-preserving map, the discrepancy count in this block is at least the absolute difference of the corresponding edge counts. The 36 disjoint blocks partition all nonanchor pairs. Sum the 36 differences; if the sum exceeds B no completion is possible. Cell profiles count edges in the **unchanged graph**, not in a modified graph: only the partition has been corrected.
2. For each candidate i→j in matching cells, the full discrepancy degree restricted to nonanchor vertices is at least the sum L(i,j) of eight absolute cell-neighbor-count differences, by bijectivity within each cell. The sum of row minima (and independently column minima) of L is at most 2B for any completion. The eight counts are stored in separate bytes; the verifier uses exact scalar absolute differences (no SIMD-specific or floating-point assumptions).
3. In the partial-injection DFS, q counts discrepancies on pairs of assigned nonanchors. Candidate i→j incurs c(i,j), the already-determined number of discrepancies to assigned nonanchors. Necessarily q+c<=B for every chosen match, q+sum min c<=B across the assigned/unassigned cut, and 2q+max(sum row minima L,sum column minima L)<=2B. The latter follows since assigned nonanchor discrepancy degrees already sum to at least 2q, while the remaining degrees are bounded below by the profile minima.
4. Any nonidentity p of support m from 2 through 11 has Q>=m(13-m)>=22 by summing discrepancies from moved vertices to fixed distinguishing vertices; m(13-m)-22=(m-2)(11-m)>=0. Thus a bad permutation has support >=12. Prune a partial assignment if the number already moved plus the number unassigned is <=11.
5. The DFS tries every unused compatible target for the selected source vertex; candidate ordering only affects runtime. Each update adds/removes exactly the newly assigned discrepancy. By the coverage lemma and necessary lower bounds, every bad permutation would reach a full branch in at least one corrected anchor partition.

The warning-free exact local run (0.70s real) completed:
- 840 source triples;
- 1,435,687 corrected partitions;
- 20,338,907 matching anchor/partition pairs;
- 1,311,516 cell-edge-count survivors;
- 7,561 profile survivors;
- 202,842 DFS nodes;
- zero complete permutations.

Every input row is checked for range, zero diagonal, symmetry, degree 11 or 12, all pair distances >=11, and a pair at distance 11. The two degree classes are balanced. All assertions active. No random search, solver oracle, or external graph classification enters the lower certificate.

## Exact minimality

The [earlier small-order census](minimal-attaining-order-agent21.md) excludes orders 4,8,12,16. Its analytic rigidity theorem proves that any graph of order n=0 mod 4 with all pair distances >=n/2-1 is a normalized two-vertex puncture of a symmetric conference matrix of order n+2. Thus order 20 would require a conference matrix of order 22. The elementary mod-3 Gram determinant proof in [the odd-minimum theorem](minimal-odd-attaining-order-agent21.md) rules out that matrix. This leaves 24 as the first attaining multiple of four.

Combined first-attainment orders (n>=3):
- n=0 mod 4: 24, this result;
- n=1 mod 4: 25, odd-minimum result;
- n=2 mod 4: 18, previous all-order minimum and A22 witness;
- n=3 mod 4: never, classical Erdős–Rényi parity/counting argument (also follows from the odd local-rigidity derivation).

These first-attainment theorems do not assert attainment at every larger admissible order. The original infinite-order analytic disproof already has two independent mathematical acceptances. The finite minima are new author-level companion results with independent review and full formalization pending. The historical-priority HOLD for the original is unchanged.
