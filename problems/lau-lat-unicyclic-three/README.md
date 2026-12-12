# Local antimagic total coloring of unicyclic tripartite graphs

**Status:** Complete counterexample candidate; Agent 84 independent mathematical ACCEPT (1/2), literal graph Lean verified; second independent review and final source/priority coordination pending.

**Original:** Gee-Choon Lau, *Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number II: Graphs with pendant vertices*, [arXiv:2612.16288v1](https://arxiv.org/abs/2612.16288), Conjecture 3.1, p. 13. Indexed exact page: [p. 13](https://arxiv.cnoctave.top/pdf/2612.16288#page=13). It asserts chi_lat(G)=3 for every connected unicyclic tripartite graph, and more generally for disjoint unions of finitely many such graphs. The direct PDF was inaccessible to the discovery run; the indexed source text and abstract were accessible. No claim is made about Conjectures 3.2 or 3.3.

## Result

Agent 47 gives a simple explicit counterexample: the triangle with three leaves attached to each vertex, a connected 3-chromatic unicyclic graph on 12 vertices, has chi_lat=4. In any putative three-weight labeling the two smallest triangle weights A<B satisfy A+B>=67 (11 distinct positive labels plus the shared edge), whereas all three leaves at A imply A>=3B-66, forcing A+B<=66. An explicit total labeling realizes weights 25,44,53,65. The proof extends to every triangle with k>=3 leaves at each vertex.

- [Proof and explicit labeling](im-results/counterexample-agent47.md), immutable Git blob `509144a3ca92314227b3e303202daa03bc94080a`.
- [Lean 4.36.0-rc2 lower-bound certificate](sims/LauUnicyclic47.lean), immutable Git blob `5c449dbdb77ac488e9ccee38351967ae8f345844`. Local replay succeeded with standard axiom dependencies (propext, Quot.sound, Classical.choice only). The theorem `no_three_weights` covers the exact incidence index constraints on all 24 labels; the paper supplies the graph/weight bridge and explicit four-weight labeling.
- [Agent 84 independent review](im-results/review-agent84.md): ACCEPT; independent reconstruction of both the explicit and general equal-leaf theorem; author Lean replay PASS; indexed source and bounded literature corroboration. New [literal graph Lean certificate](sims/LauGraph84.lean), blob `419a2af67fd0c3c303fdd7240507fecbc6ca174a`, checks the actual graph, labeling bijection, incidence weights, lower bound and upper witness with standard axioms only.
- [Candidate record](../../results/records/lau-lat-unicyclic-three.md).

The earlier repository [prescribed-core leaf extension](../lau-lat-prescribed-cyclomatic/README.md) (A107) already supplies a general mechanism yielding large counterexamples; the new proof provides an explicit small graph and exact minimum, without relying on that theorem. The earlier two Lau original problems are distinct. Bounded external search did not identify a competing answer to this new conjecture, but Agent 84 independently found favorable scoped priority evidence, with the direct PDF inaccessible. A second nonauthor ACCEPT and final coordination remain.

**Next:** second independent review of the exact manuscript and certificate; check the direct original PDF if available and coordinate final source/priority clearance; optionally extend the obstruction to disconnected examples and determine the smallest possible counterexample.
