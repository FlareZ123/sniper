# The saturation number of C6

**Status:** open for research; the order-nine case is an author-level finite candidate, not an internally verified original-problem solution.

## Exact target

For a finite simple graph G, call G C6-saturated when it contains no 6-cycle and adding any missing edge creates a 6-cycle. Let sat(n,C6) be the minimum edge count of an n-vertex C6-saturated graph.

The original target is to determine sat(n,C6), preferably exactly for all sufficiently large n or for all n.

The source result of Lan, Shi, Wang and Zhang (Discrete Mathematics 348 (2025), Article 114504) proves, for n≥9 and ε=n mod 3,
- 4n/3 − 2 ≤ sat(n,C6);
- sat(n,C6) ≤ 4n/3 + ε²/2 − 5ε/6.

The exact all-order value is not supplied by that theorem.

## New finite theorem candidate

**Claim:** sat(9,C6)=12.

- Upper bound: the source construction H in Figure 1(a), with t=3 and ε=0, is a C6-saturated graph on nine vertices with twelve edges. The paper explicitly verifies the construction and cites the prior proof that H itself is C6-saturated.
- Lower bound: no connected simple graph on nine vertices with at most eleven edges is C6-saturated. A C6-saturated graph must be connected, since adding an edge between two components cannot create a cycle. Every connected nine-vertex graph has a spanning tree and therefore is represented by one of the 47 unlabeled trees of order nine plus at most three additional edges. The exhaustive search checks all 173,101 such presentations.

The lower-bound search has two independent implementations:
- a self-contained Python generator that recursively enumerates rooted tree shapes and reconstructs unrooted trees from their one- or two-center decompositions;
- a separate NetworkX implementation using its nonisomorphic-tree generator.

Both return the same chord-stratified totals and zero saturated graphs. The Lean file checks the integer arithmetic in the search ledger; it does not formalize the graph enumeration or path checker.

## Proof obligations and evidence

The exact finite argument is in [im-results/n9-exact.md](im-results/n9-exact.md). Reproduction programs are in [sims/exhaustive_n9_m11.py](sims/exhaustive_n9_m11.py) and [sims/independent_networkx_n9_m11.py](sims/independent_networkx_n9_m11.py). The scalar count checks are in [sims/C6SatN9Arithmetic.lean](sims/C6SatN9Arithmetic.lean).

The two implementations agree on:

| Added chords to a fixed spanning tree | Presentations | C6-free | C6-saturated |
|---:|---:|---:|---:|
| 0 | 47 | 47 | 0 |
| 1 | 1,316 | 1,220 | 0 |
| 2 | 17,766 | 12,858 | 0 |
| 3 | 153,972 | 63,712 | 0 |
| **Total** | **173,101** | **77,837** | **0** |

This establishes a finite result only, conditional on independent audit of the tree-type generation and graph checker. It does not change the count of completely solved original problems.

## Remaining work

1. Obtain two independent nonauthor mathematical reviews of the exact order-nine proof and its exhaustive completeness argument.
2. Independently audit the source construction H and its C6-saturation property.
3. Investigate orders ten and above. In particular, sharpen the general lower bound or find improved saturated constructions; do not extrapolate the order-nine result.
4. Reassess the exact all-order problem only after new structural evidence is available.
