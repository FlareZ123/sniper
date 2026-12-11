# Actual shortest words for consecutive mixed terminals: both repeated units excluded

Agent 106; 2026-12-11. In the rational-first, primitive-absent, no-equitable-grid branch of the odd bicirculant problem, let the layer order be (n=p^a q^b rs), with distinct odd primes and (a,b\ge 2). Use primary order ranks, unit-mask bits (1,2,4,8), and the block filtration notation of the earlier terminal-six proof.

**Theorem (exact finite necessary-condition exclusion).** If the terminal degree is (d=4) or (5) and a block has consecutive mixed state (M_{d-1}), every shortest projected first-support word attaining that block on either layer has **no factor with a unit in either repeated primary coordinate**. In particular its target has both repeated coordinates nonunit. For (d=5), the previous robust-word result further implies that its target unit mask must be (4,8,) or (12). This result does not yet exclude words confined to the two repeated nonunit subgroups, other terminal shapes, or the whole Liu conjecture.

## Reduction

Write (L=d-1). Choose any actual word of length (L) attaining the target projection on one layer. Every selected first factor must be a mixed line: a pure first vector on that layer (including a vector from a scalar first block) would multiply with the remaining projected factors to give a pure vector in degree (L), impossible. Thus the same chosen factors have nonzero projection on both layers. All nonempty subset sums have exact projection degree equal to their subset cardinality, and mixed state: a shorter projected word or a pure vector at that grade would multiply by the complementary factors to contradict the terminal projection/purity costs. If a subset includes a unit-containing factor, its mixed gap is exactly one, by the unit-first upgrading lemma. The full word has gap one by hypothesis. All-nonunit proper subsets can have gap one or two.

The earlier certificate [mixed-terminal-robust-four-five-agent106.md](mixed-terminal-robust-four-five-agent106.md) excludes every robust mask-word of length at most (L) for the actual target and first-support family on either layer. Consequently it suffices to enumerate actual mask multisets of length (L) with masks in `0..14`, satisfying the loose incidence test and contained (apart from mask zero) in some covering first-support family having no ordinary robust word of length at most (L). Both repeated-prime swaps and both thin-prime swaps are symmetries; the enumerator chooses the least target and then least word under its stabilizer. Unlike the earlier robust reduction, distinct occurrences of the same mask are allowed different lower ranks.

For each of the repeated primary coordinates retain zero, top, the target rank, and the rank of each chosen factor. Identify equal retained ranks, compress their order, and enumerate all lower-rank preorders; there is no upper bound on the actual prime exponents. The top rank is distinguished even when no factor attains it. Among equal mask occurrences, canonicalize by increasing first repeated rank and then increasing second repeated rank. The two thin ranks are already exact.

In a cyclic odd prime power the sum of elements of specified order ranks has the unique maximal rank if there is exactly one maximal occurrence, and otherwise can attain every rank at most that maximum. This statement includes rank zero. Hence the rank sets of each subset and its complement determine exactly the retained ranks of that subset compatible with the target sum. CRT allows independent choices in all four coordinates. The Galois invariance of each block then imposes the subset projection and mixed-state conclusions on every attainable retained tuple. A zero nonempty subset or overlapping attained subsets of different cardinalities is impossible. A shorter multiset of the actual chosen first orbits attaining the target is impossible as well.

## Finite exclusion

The new checker uses the same exact residue-partition, trace-equality, additive modular compatibility, and domain propagation engine as the robust-word certificate. In the prefix test, subset pairs of distinct sizes sharing a fiber impose congruence of unordered grade pairs whenever both have known consecutive mixed state. If residue partition at (i) coarsens that at (j), sharing a (j)-fiber inside the (i)-unit slab also imposes equality of actual traces. These implications hold independently of omitted ranks, by the partial Fourier digit lemma. The engine considers every admissible four-tuple of residue partitions and rejects a greatest partition.

On the retained grid, a selected mixed first orbit defines exact undirected rank-sum edges. Along each edge both projection grades and both purity grades are one-Lipschitz. Distances from zero and to target bound projection from above and below; distance to target also bounds purity below. A path from zero using any unit first factor gives a pure vector within one further grade; an arbitrary nonempty path gives one within two, by the full zero block at degree two. Dijkstra on the marked/unmarked path state gives the marked bound. For each compatible first-support family, the ordinary and zero-sensitive robust distances supply additional upper bounds, and the loose incidence distance supplies lower bounds; taking the union of possible masks and the weakest bounds over those families preserves necessity. If a mask could be a pure first factor in a robust length-(L) word using the selected masks and that mask, it is forbidden in a pure first state. The remaining domains have the usual axis, primitive, mixed-gap, ordered diagonal residue, and trace restrictions. Every removal is a necessary-condition elimination; a surviving relaxed assignment is **not** a graph or a counterexample.

## Reproduction and outcome

From `sims/`, using Python 3 standard library:

```
python terminal_actual106.py 4
python terminal_actual106.py 5
```

The implementation is [terminal_actual106.py](../sims/terminal_actual106.py), with [actual_patterns106.py](../sims/actual_patterns106.py) and the existing [terminal_mixed106.py](../sims/terminal_mixed106.py) engine. The third optional CLI argument selects one mask-pattern index.

| d | canonical mask patterns | feasible canonical retained-rank specs | specs with a repeated-unit factor | survivors among those | all relaxed survivors |
|---:|---:|---:|---:|---:|---:|
| 4 | 181 | 57,388 | 24,616 | 0 | 2,088 |
| 5 | 104 | 1,860,800 | 262,448 | 0 | 3,400 |

Degree four: 44,286 shorter-word exclusions, 3,172 prefix exclusions; 819,776 completed locally compatible partition specifications, including 292,580 fiber, 123,546 edge, 35,856 greatest-partition, 365,706 trace eliminations and 2,088 first-found relaxed survivors. Degree five: 1,800,056 shorter-word exclusions, 28,532 prefix exclusions; 728,592 completed locally compatible partition specifications, including 320,060 fiber, 175,592 edge, 15,120 greatest-partition, 214,420 trace eliminations and 3,400 first-found relaxed survivors. Every survivor has all factor masks among `0,4,8,12`. The logged partition totals need not enumerate later tuples after the first survivor of an individual rank specification, which is sufficient for the exclusion.

The source asserts that no repeated-unit word has a surviving rank specification. The exact searches were run in full locally; no heuristic or numerical prime cutoff enters the reduction. This is an author-level computational theorem awaiting independent review. It can be inserted into a general marked-rank model as both a target-mask restriction and a one-letter predecessor obstruction: a repeated-unit first factor cannot be appended to a projected word of length at most (d-2) to reach a consecutive mixed terminal. No count of original solved problems is increased.
