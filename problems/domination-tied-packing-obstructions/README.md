# Domination tied to packing: sparse monotone obstructions

## Original target and status

Bonamy, Dvořák, Michel, Mikšaník, [Characterization of sparse monotone graph classes with bounded domination-to-2-independence ratio, arXiv:2601.15082v1](https://arxiv.org/html/2601.15082v1), Problem 2. For finite simple graphs, which classes admit a function h with γ(G)≤h(α₂(G)), where α₂ is maximum distance->2 packing? The paper expressly leaves this open for sparse monotone classes; Theorem 9 gives sufficiency of excluding a fixed 1-subdivided clique under bounded average degree, not necessity. The ratio version is a separate solved theorem of that paper.

**Status: active, substantial author-level partial theorem and obstruction counterexamples; no original solution count.**

## Strongest current findings

[Agent82 recursive completion and bounded-depth theorem](im-results/recursive-completion-agent82.md):
- Let H_k be the 1-subdivided K_k plus one hub adjacent to all subdivision vertices. For any fixed Δ and bounded parallel Δ-degree-peeling depth, monotone classes are tied iff they exclude some H_k. Explicit multicolor Ramsey transfer for deleting an arbitrary degree-≤Δ set.
- In general this criterion is false: there are H₃-free 3-degenerate graphs of packing at most three and unbounded domination, and H₄-free 3-degenerate graphs of packing exactly two and unbounded domination. Far-pair completions preserve non-induced H_k exclusion and reduce square-clique cover size by a logarithm each round while every neighborhood meets at most two original branches.
- Tower-scale lower bounds in peeling depth at fixed packing, and multicolor Ramsey lower bounds at depth two.

[Agent82 bounded-codegree and bipartite threshold theorem](im-results/bipartite-codegree-threshold-agent82.md):
- Bounded degeneracy d and bounded nonadjacent codegree c imply γ≤(d+1)Σ_{i=0}^{ρ−1}(c+1)^i. Applies to (induced) K₂,t-free sparse graphs, strictly extending the clique-subdivision exclusion criterion. The 3-degenerate C₄-free class has examples with quadratic growth, so no linear bound.
- Exact biclique-exclusion dichotomy for d≥3: excluding K_{s,t} ties iff min(s,t)≤2, for either induced or ordinary subgraph exclusion. The recursive negative examples are K₃,₃-free.
- Bipartite bounded-degeneracy H_k-free graphs with packing ≤2 have bounded domination (explicit Ramsey bound via a side cover). A bipartite variant of recursive completion, using degree-two connectors, gives H_k-free and K₃,₃-free examples with unbounded γ and packing exactly 3 for k≥4; for k=3 the smallest such packing is 3 or 4. Nonbipartite H₃-free threshold is 2 or 3.

Independent review and fuller priority assessment pending. Full sparse monotone characterization remains open; investigate whether recursive obstructions can be made universal, or a different structural criterion handles them. See also [mad-six threshold](../two-degenerate-domination-packing/README.md) for the distinct linear-ratio problem.
