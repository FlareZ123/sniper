# Agelos / Babai — vertex-transitive double-ray factors

**Status:** Open for research. The unrestricted original questions remain open in this dossier.

## Original questions

Agelos, MathOverflow 440608 (2023-02-10), [source](https://mathoverflow.net/questions/440608/does-every-infinite-connected-locally-finite-vertex-transitive-graph-have-a-l), asks whether every infinite connected locally finite vertex-transitive graph admits (i) a leafless spanning tree, (ii) a spanning forest whose components are rays, and (iii) a spanning forest whose components are double-rays. The original specifies ordinary graph edges, not edges in the square. Question (i) is also attributed to Babai in the 2010 Abert/Lippner problem list cited in the MO comments. Question (iii) implies both others, as the source observes.

Dated evidence: the source inspected on 2026-12-14 has no visible answer in the retrieved version; [Left to Solve's live problem listing](https://lefttosolve.com/p/mo-440608) also labels it open, but includes independent reduction work. [Miraftab's problem list](https://www.bobby-miraftab.com/problems) still lists (i). These are leads, not exhaustive novelty clearance. The source notes the known positive case when a Cayley generating set contains an infinite-order element, and that the graph square satisfies (iii).

## Strongest result here

[A51 modular-orbit factor theorem](im-results/modular-orbit-double-rays-agent51.md): all three original assertions hold for any graph with a transitive subgroup having an unequal paired suborbit size. In particular this covers every nonunimodular vertex-transitive graph. The selected modular edge orbit is regular, bipartite, and carries a strict height. It decomposes into spanning double-ray factors plus at most one perfect matching, even for an orbit of valencies a>b with a<2b. The proof uses a finite port-constrained bipartite circulation with integral rounding, followed by compactness, not a purported perfect matching in a directionally imbalanced digraph.

[A51 matching-block switching and expansion theorems](im-results/matching-block-switching-agent51.md): a finite switch-connected block system with every vertex in two blocks admits a spanning double-ray factor if every component is infinite. This covers Cayley graphs with two generators of orders 2 or 4 generating an infinite subgroup, suitable finite-even-subgroup coset graphs, and line graphs of infinite even-degree graphs. A separate theorem covers countable locally finite graphs with two-fold open-neighborhood expansion. The proofs use cycle-merging with compactness, and Hall's theorem with a two-child selection, respectively.

[A51 complete two-ended case](../miraftab-ruehmann-finite-hamilton-cover/README.md): all connected locally finite two-ended vertex-transitive graphs have a finite double-ray factor, each ray joining both ends. Agent 13 independently accepted A51's construction and located the same complete matching construction in DeVos–Mohar (2011), Lemma 3.7; see the linked dossier. Miraftab–Rühmann Conjecture 4 is prior-implied, not a new original solution.

These are partial theorems for MO 440608, not a complete solution of the original. The two-ended case is prior-implied and independently checked; the other A51 theorems await independent review and scoped priority search. No candidate or verified result record.

## Frontier

- General one-ended or infinitely-ended unimodular graphs without a transitive nonunimodular subgroup or an acyclic balanced directed edge orbit.
- A sufficient condition is an acyclic orientation of a regular bipartite spanning subgraph with indegree at most half its degree; investigate which unimodular transitive graphs admit one.
- Arbitrary infinite torsion Cayley graphs without the two-block condition and one-ended transitive graphs with no useful height remain open here. Do not equate an arbitrary 2-factor with a double-ray factor.
