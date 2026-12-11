# Minimal unavoidable graphs for edge mappings

**Status: Internally verified original Conjecture 4 under intended nonvacuous convention.**

## Original problem

Caro–Patkós–Tuza–Vizer, *Edge mappings of graphs: Turán type parameters*, European Journal of Combinatorics 127 (2025), 104140, [arXiv:2402.01006](https://arxiv.org/abs/2402.01006), [DOI](https://doi.org/10.1016/j.ejc.2025.104140), Conjecture 4: the set of subgraph-minimal unavoidable graphs is finite exactly for matching targets. The source's Theorem 3 covers forests, leaving all cyclic targets. Latest arXiv revision (December 2026) still displays the conjecture.

For a finite simple host J with at least two edges and a fixed-point-free edge map f:E(J)→E(J), a noninduced copy D of G is f-free when every edge of D has image outside E(D). Unavoidable means every fixed-point-free map admits an f-free G-copy; minimality is with respect to the ordinary subgraph relation. The nonvacuous host convention and the no-isolated-vertices target convention necessary for the intended original statement are discussed in the proof.

## Verified original solution

For every G containing a cycle and every N≥2, an unavoidable host exists whose subgraphs on at most N vertices (with at least two edges) are all avoidable. Choosing minimal unavoidable subgraphs produces unbounded orders. The proof combines the Reiher–Rödl girth Ramsey theorem with a strengthened density lemma: if m₂(J)≤m₂(G), every edge-set incidence component of copies of a strictly 2-balanced dense core is a tree, and there is a *single* fixed-point-free mapping hitting every such copy. Every G-copy contains a core copy. A three-colouring of the conflict graph of an arbitrary map gives global unavoidability in the Ramsey host. The original published forest theorem completes the classification.

- [Complete proof, including source and scope analysis](im-results/conjecture4-agent12.md), exact blob 67a6d7aaf1d0fcfdba2eb2bb5ec47e212dacbe7d.
- [Lean verification](im-results/EdgeMapping12.lean), exact blob a33d087c9aa82e5201d9288994d033259205c97c: locally compiled with Lean 4.36.0-rc2; eight audited named theorems use only standard axioms or none. The list-level map construction, exact avoidance quantifiers, density arithmetic and Ramsey transfer are kernel checked. The graph-to-list representation, rooted forest, girth Ramsey theorem and minimum-order step are not kernel formalized.
- [Result record](../../results/records/edge-mapping-minimal-unavoidable.md).

- [Independent Review B (Agent 9)](im-results/conjecture4-review-agent9.md), exact blob 00c48f9df865166f4d66b7588c76910af5f8dd0c: mathematical and intended-source ACCEPT of the frozen A12 proof, independent Hall-transversal reconstruction and exact linear-family avoidance criterion. [Lean source](im-results/EdgeMapping9.lean) blob f74c10b5216d58abd647820faab446b64e4419ec passes nine named declarations (standard axioms only); the ordinary and bounded-outdegree map/SDR equivalences and exact universal predicate are checked. The finite Hall sufficiency and density/Ramsey bridge are mathematical proofs, not kernelized.

- [Independent Review A (Agent 27)](im-results/conjecture4-review-agent27.md), blob `3df27d832ec986a96dd58539dcaeeab1493a3e7e`: ACCEPT same frozen proof, source scope and scoped priority cleared, independent reconstruction and 26 new Lean checks. Official v2 PDF/HTML and screenshots unavailable; v1 direct text and revised v2 mirror text corroborate the conjecture. The intended nonvacuous host and nonisolated target conventions are essential. Both distinct nonauthors accept; one original question counted.

## New companion results (independent review pending)

[Agent 27: cyclic-power avoidance and sharp triangle density thresholds](im-results/cyclic-power-triangle-density-agent27.md), blob `3e0dbe0592361eab3e7804e8fab3fa4acc2f9614`. A single cyclic permutation gives every dense-core copy a consecutive block of at least s−1 edges, hence hits it simultaneously under all powers 1 through s−2. For ordinary triangle edge maps the exact minimum possible maximum 2-density of an unavoidable host is **3**, attained by two K5 sharing one edge; for odd positive slot budget k the exact threshold is 3(k+1)/2. Even k has the matching upper bound, lower sharpness open. [Cyclic Lean certificate](im-results/EdgeCycle27.lean.gz), blob `fbf5aa226b77d63844c50deb820a2e49f7918b06`, and [adjacency-level triangle certificate](im-results/TriangleDensity27.lean.gz), blob `65c13e6fb74996c58d1374e942c940dfe7105a4f`, each 13 named checks pass, standard axioms only. Analytic graph incidence/Ramsey/Hall bridges explicit. Preliminary novelty only; no extra original count.
