# Quantitative Erdős–Gyárfás bound by pathwidth

## Precise conjecture

For a finite simple graph (G) with minimum degree (delta(G)\geq3), let (p=\operatorname{pw}(G)). The proposed quantitative bound is:

[
\exists k\in\mathbb{Z},\quad 2\leq k\leq p,\quad G\text{ contains a cycle of length }2^k.
]

Write (P(p)) for the assertion restricted to graphs of pathwidth at most (p). If (P(p)) holds for every (p), then the full Erdős–Gyárfás conjecture follows, because every finite graph has finite pathwidth.

## Known base and first open case

The recent preprint [arXiv:2612.01080](https://arxiv.org/abs/2612.01080), Theorem 3.1, proves that every nonempty finite simple graph with minimum degree at least three and pathwidth at most three contains a 4-cycle or an 8-cycle. This establishes (P(3)), with a stronger conclusion than the bound requires. Pathwidth at most two is impossible for a graph of minimum degree at least three, since treewidth is at most pathwidth and graphs of treewidth at most two are 2-degenerate.

The first substantive unresolved case is (P(4)): a 4-, 8-, or 16-cycle must exist. The cubic case is a tractable subproblem, but it is not automatically equivalent to the general minimum-degree-three case; a general graph need not have a 3-factor.

## Critical stress test

The public Lean project [Cameron-Lyons/formal-math-lab](https://github.com/Cameron-Lyons/formal-math-lab/tree/main/erdos/64-power-of-two-cycles) reports a 105-vertex cubic graph of treewidth four whose shortest dyadic cycle has length 32. Its pathwidth was not reported in the inspected source.

- If its pathwidth is four, it is a counterexample to (P(4)) and to the proposed (2^p) bound, while still satisfying the original Erdős–Gyárfás conclusion.
- If its pathwidth is five, its first dyadic cycle 32 is tight for the proposed bound at (p=5).
- If its pathwidth is at least six, it does not test the first open case.

Determining this graph's pathwidth is therefore a high-value finite decision problem.

## Finite evidence already established

The 27 order-24 and order-26 Markström cubic graphs avoiding (C_4) and (C_8) all contain (C_{16}). Their exact pathwidths are 5 or 6 (10 have width 5; 17 have width 6). They are consistent with the quantitative bound but do not test (P(4)). Reproduction is in `../results/pathwidth-census.md`.

## Structural proof route

A path decomposition of width (p) has at most (p) live vertices at each cut. The width-three proof can be viewed as a finite frontier argument. To move to width four, the state must preserve enough information to detect a simple dyadic cycle when a new vertex is introduced or a boundary vertex is forgotten.

A profile containing only shortest distances or the set of possible path lengths between boundary pairs is not obviously sound: two paths used in a concatenation may share internal vertices. A plausible exact state records bounded path-forest/linkage signatures:
- the subset of boundary vertices used as endpoints;
- the pairing or junction pattern of those endpoints;
- each component's length, up to the relevant cutoff;
- the disjointness pattern of internal vertices.

For the (P(4)) case, cycle lengths up to 16 require path information through length 14. The state transition must preserve the existence of genuinely simple paths and cycles, not merely walk-lengths.

## Formalization target

In Lean, first formalize:
1. the equivalence between reachability in the subset graph under a boundary threshold and existence of a vertex ordering whose every prefix boundary meets that threshold;
2. the incremental boundary-size update when one vertex is added;
3. a certificate checker for the finite pathwidth census.

Only after these foundations are kernel-checked should a finite-state width-four closure be promoted to a theorem.
