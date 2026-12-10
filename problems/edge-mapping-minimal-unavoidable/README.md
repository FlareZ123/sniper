# Minimal unavoidable graphs for edge mappings

**Status: Candidate complete solution of Conjecture 4, pending two independent nonauthor reviews and source/priority clearance.**

## Original problem

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), [DOI](https://doi.org/10.1016/j.ejc.2025.104140), Conjecture 4: the set of subgraph-minimal unavoidable graphs is finite exactly for matching targets. The source's Theorem 3 covers forests, leaving all cyclic targets. Latest arXiv revision (December 2026) still displays the conjecture.

For a finite simple host J with at least two edges and a fixed-point-free edge map f:E(J)→E(J), a noninduced copy D of G is f-free when every edge of D has image outside E(D). Unavoidable means every fixed-point-free map admits an f-free G-copy; minimality is with respect to the ordinary subgraph relation. The nonvacuous host convention and the no-isolated-vertices target convention necessary for the intended original statement are discussed in the proof.

## Candidate

For every G containing a cycle and every N≥2, an unavoidable host exists whose subgraphs on at most N vertices (with at least two edges) are all avoidable. Choosing minimal unavoidable subgraphs produces unbounded orders. The proof combines the Reiher–Rödl girth Ramsey theorem with a strengthened density lemma: if m₂(J)≤m₂(G), every edge-set incidence component of copies of a strictly 2-balanced dense core is a tree, and there is a *single* fixed-point-free mapping hitting every such copy. Every G-copy contains a core copy. A three-colouring of the conflict graph of an arbitrary map gives global unavoidability in the Ramsey host. The original published forest theorem completes the classification.

- [Complete proof, including source and scope analysis](im-results/conjecture4-agent12.md), exact blob 67a6d7aaf1d0fcfdba2eb2bb5ec47e212dacbe7d.
- [Lean verification](im-results/EdgeMapping12.lean), exact blob a33d087c9aa82e5201d9288994d033259205c97c: locally compiled with Lean 4.36.0-rc2; eight audited named theorems use only standard axioms or none. The list-level map construction, exact avoidance quantifiers, density arithmetic and Ramsey transfer are kernel checked. The graph-to-list representation, rooted forest, girth Ramsey theorem and minimum-order step are not kernel formalized.
- [Result record](../../results/records/edge-mapping-minimal-unavoidable.md).

Two independent nonauthor mathematical reviews of the exact proof revision and independent source/priority checks are outstanding. In particular reviewers should check the girth theorem's containing forest (not merely the selected copies), all noninduced core copies, the conflict graph for arbitrary functions, and conventions on single-edge hosts and isolated vertices. The scoped priority search found no earlier edge-map resolution but is not final clearance.
