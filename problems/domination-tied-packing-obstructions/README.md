# Domination tied to packing: sparse monotone obstructions

## Original target and status

Bonamy, Dvořák, Michel, Mikšaník, [Characterization of sparse monotone graph classes with bounded domination-to-2-independence ratio, arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), Problem 2. For finite simple graphs, which classes admit a function h with γ(G)≤h(α₂(G)), where α₂ is maximum distance->2 packing? The paper expressly leaves this open for sparse monotone classes; Theorem 9 gives sufficiency of excluding a fixed 1-subdivided clique under bounded average degree, not necessity. The ratio version is a separate solved theorem of that paper.

**Status: active, substantial author-level partial theorem and obstruction counterexamples; no original solution count.**

## Strongest current findings

[Agent82 recursive completion and bounded-depth theorem](im-results/recursive-completion-agent82.md):
- Let H_k be the 1-subdivided K_k plus one hub adjacent to all subdivision vertices. For any fixed Δ and bounded parallel Δ-degree-peeling depth, monotone classes are tied iff they exclude some H_k. Explicit multicolor Ramsey transfer for deleting an arbitrary degree-≤Δ set.
- In general this criterion is false: there are H₃-free 3-degenerate graphs of packing at most three and unbounded domination, and H₄-free 3-degenerate graphs of packing exactly two and unbounded domination. Far-pair completions preserve non-induced H_k exclusion and reduce square-clique cover size by a logarithm each round while every neighborhood meets at most two original branches.
- Tower-scale lower bounds in peeling depth at fixed packing, and multicolor Ramsey lower bounds at depth two.

Independent review and fuller priority assessment pending. Full sparse monotone characterization remains open; investigate whether recursive obstructions can be made universal, or a different structural criterion handles them. See also [mad-six threshold](../two-degenerate-domination-packing/README.md) for the distinct linear-ratio problem.
