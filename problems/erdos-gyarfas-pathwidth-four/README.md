# Pathwidth-four case of the Erdős–Gyárfás problem

**Status:** proposed research target. The pathwidth-four statement below is a new subproblem suggested by recent work; it is not claimed as a conjecture stated by the cited authors.

## Exact target

Let (G) be a finite, simple, connected, 3-regular graph. Write (operatorname{pw}(G)) for its pathwidth.

**Working conjecture.** If (operatorname{pw}(G)\leq 4), then (G) contains a cycle of length (4), (8), or (16).

A weaker question asks only for some cycle of length (2^k), (k\geq2). The three-length version is the sharper target suggested by the known pathwidth-three theorem. A further extension would replace 3-regularity by minimum degree at least three.

## Why this is a useful subproblem

The Erdős–Gyárfás conjecture asks whether every finite graph of minimum degree at least three contains a cycle whose length is a power of two. It remains open. A recent preprint proves a substantial bounded-width case: every nonempty finite simple graph of minimum degree at least three and pathwidth at most three contains a 4-cycle or an 8-cycle ([Power-of-two cycles in Petersen covers and sparse graphs, arXiv:2612.01080](https://arxiv.org/abs/2612.01080), Theorem 3.1).

The next pathwidth value is a natural, sharply bounded research target. The working conjecture is stronger than merely asking for an arbitrary dyadic cycle, but it is consistent with the currently known smallest cubic graphs avoiding 4- and 8-cycles.

The original conjecture is due to Erdős and Gyárfás, “A variant of the classical Ramsey problem,” *Combinatorica* 17 (1997), 459–467.

## Established finite result in this dossier

We independently checked the four order-24 and 23 order-26 cubic graph6 records in the Markström lists (source details are in [resources/README.md](resources/README.md)).

- All 27 graphs are connected and 3-regular.
- All 27 avoid cycles of lengths 4 and 8.
- All 27 contain a 16-cycle.
- Their exact pathwidths are 5 or 6: at order 24 the distribution is 2 of width 5 and 2 of width 6; at order 26 it is 8 of width 5 and 15 of width 6.

Thus none of these 27 known small 4/8-free cubic graphs is a pathwidth-at-most-four example. This is a finite computational result, not a proof of the working conjecture.

The exact computations use the vertex-separation characterization
[
\operatorname{pw}(G)=\min_{(v_1,\ldots,v_n)}\max_{0\leq i\leq n}
\left|\{v_j:j\leq i,\;N(v_j)\not\subseteq\{v_1,\ldots,v_i\}\}\right|.
]
For a threshold (k), a breadth-first search on vertex subsets explores precisely those prefixes whose boundary has size at most (k). An explicit ordering proves the upper bound; failure to reach the full vertex set at threshold (k-1) proves the lower bound. The graph6 data, exact orderings, and independent verifier are stored alongside this dossier.

## Current evidence and uncertainty

- The pathwidth-at-most-three theorem is established in the cited 2026 preprint.
- The 27 finite computations above are reproducible from the graph6 inputs and the verifier.
- No published pathwidth-four theorem or counterexample was located in the literature checked on 2026-12-12. This is an evidence-qualified research status, not a claim that no such work exists.
- The finite census does not settle the conjecture for larger graphs.

## Proof obligations and next approaches

1. Adapt the width-three frontier argument to four live boundary vertices, with forbidden cycle lengths 4, 8, and 16.
2. Build an exact finite-state profile for simple boundary-to-boundary paths of lengths at most 14; ensure profile composition preserves simplicity and does not create spurious cycles.
3. Independently search for a cubic pathwidth-four counterexample. Any candidate must be checked for all three forbidden cycle lengths and for an explicit width-four path decomposition.
4. Extend the result from cubic graphs to graphs of minimum degree at least three only after the cubic case is understood.

## Reproduction

- [Markström graph6 inputs](resources/README.md)
- [Exact pathwidth witnesses](im-results/pathwidth-census.json)
- [Independent verifier](sims/verify_pathwidth_census.py)
- [Frontier-search notes and limitations](workplace/width-four-frontier-search.md)
