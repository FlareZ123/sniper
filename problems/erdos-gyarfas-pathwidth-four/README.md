# Quantitative pathwidth bound for the Erdős–Gyárfás problem

**Status:** active research target. The pathwidth-four question below is a restricted subproblem motivated by recent work; it is not claimed as a conjecture stated by the cited authors.

## Current strongest cubic candidates (2026-12-12)

A new finite construction gives three 106-vertex, 3-regular candidates. Start from the cited 105-vertex recursive partial-3-tree core, join its two degree-two terminals, then split its unique degree-four vertex across each of the three possible (2+2) neighbor partitions. The reproducible graph constructor is [`sims/build_106_cubic_candidates.py`](sims/build_106_cubic_candidates.py), with the mathematical status and exact checks recorded in [`im-results/106-cubic-split-candidates.md`](im-results/106-cubic-split-candidates.md).

All three candidates are connected, simple, cubic, and have no cycles of lengths 4, 8, or 16; the checks are exhaustive for those lengths. **Their pathwidth is not yet known.** A width-four path decomposition would disprove the proposed lower bound for cubic graphs; a lower-bound certificate of five or more would rule out these candidates. Do not count them as counterexamples until that decisive pathwidth question is resolved.

## Exact target

Let (G) be a finite, simple, connected, 3-regular graph. Write (\operatorname{pw}(G)) for its pathwidth.

**Primary question.** Does (\operatorname{pw}(G)\leq 4) imply that (G) contains a cycle of length (2^k) for some (k\geq2)?

**Quantitative candidate bound.** More generally, if (p=\operatorname{pw}(G)), can one always find a dyadic cycle of length at most (2^p)? At (p=4), this is exactly the 4/8/16 bound.

The primary question is the cubic, pathwidth-four case of the Erdős–Gyárfás conjecture. The sharper bound is a separate, stronger possibility and must not be conflated with the primary question.

## Why this is a useful subproblem

The Erdős–Gyárfás conjecture asks whether every finite graph of minimum degree at least three contains a cycle whose length is a power of two. It remains open. A recent preprint proves a substantial bounded-width case: every nonempty finite simple graph of minimum degree at least three and pathwidth at most three contains a 4-cycle or an 8-cycle ([Power-of-two cycles in Petersen covers and sparse graphs, arXiv:2612.01080](https://arxiv.org/abs/2612.01080), Theorem 3.1).

The next pathwidth value is a natural restricted case. The cubic restriction matches the classical extremal examples and is a reasonable first target; extending from cubic graphs to all graphs of minimum degree at least three is a further problem.

The original conjecture is due to Erdős and Gyárfás, “A variant of the classical Ramsey problem,” *Combinatorica* 17 (1997), 459–467.

## Established finite result in this dossier

We independently checked the four order-24 and 23 order-26 cubic graph6 records in the Markström lists (source details are in [resources/README.md](resources/README.md)).

- All 27 graphs are connected and 3-regular.
- All 27 avoid cycles of lengths 4 and 8.
- All 27 contain a 16-cycle, so their shortest dyadic cycle is exactly 16.
- Their exact pathwidths are 5 or 6: at order 24 the distribution is 2 of width 5 and 2 of width 6; at order 26 it is 8 of width 5 and 15 of width 6.

Thus none of these 27 known small 4/8-free cubic graphs is a pathwidth-at-most-four example. Their shortest dyadic cycle 16 is below (2^p) for each computed pathwidth (p=5) or (6). This is finite computational evidence, not a proof of the quantitative conjecture.

The exact computations use the vertex-separation characterization and an exhaustive subset-state BFS. The independent verifier checks both the ordering upper bounds and the lower-bound searches at the preceding width. It also checks the graph properties rather than trusting the source labels.

## Critical stress test

The public Lean project [Cameron-Lyons/formal-math-lab](https://github.com/Cameron-Lyons/formal-math-lab/tree/main/erdos/64-power-of-two-cycles) reports a 105-vertex cubic example of treewidth four whose shortest dyadic cycle has length 32. Since pathwidth is at least treewidth, its pathwidth is at least four. The inspected material does not report its pathwidth.

Determining whether this example has pathwidth exactly four is a priority:
- if yes, it refutes the (2^p) quantitative bound and the 4/8/16 case at (p=4), but not the primary existence question, because it contains a 32-cycle;
- if its pathwidth is five, its shortest dyadic cycle 32 is tight for the (2^p) candidate;
- if its pathwidth is at least six, it does not test the (p=4) case.

## Current evidence and uncertainty

- The pathwidth-at-most-three theorem is established in the cited 2026 preprint.
- The 27 finite computations above are reproducible from the graph6 inputs and verifier.
- No published pathwidth-four theorem or counterexample was located in the literature checked on 2026-12-12. This is an evidence-qualified research status, not a claim that no such work exists.
- The finite census does not settle the primary question for larger graphs.

## Proof obligations and next approaches

1. Determine the pathwidth of the 105-vertex treewidth-four example.
2. Adapt the width-three frontier argument to four live boundary vertices. For the primary question, the search must detect some dyadic cycle; for the sharper bound, it suffices to detect lengths 4, 8, or 16.
3. Build an exact finite-state profile for simple boundary-to-boundary paths of lengths at most 14; ensure profile composition preserves simplicity and does not create spurious cycles.
4. Independently search for a cubic pathwidth-four counterexample to the primary question. Any candidate must be checked for all dyadic cycle lengths relevant to its order and for an explicit width-four path decomposition.

For the precise (P(p)) formulation, its implication for Erdős–Gyárfás, the 105-vertex stress test, and the proposed path-forest profile approach, see [the quantitative bound research note](workplace/quantitative-bound.md).

## Reproduction

- [Markström graph6 inputs](resources/README.md)
- [Exact pathwidth census](results/pathwidth-census.md)
- [Independent verifier](sims/verify_pathwidth_census.py)
- [Frontier-search notes and limitations](workplace/width-four-frontier-search.md)
