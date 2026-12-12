# Kardoš's six-colour truncation problem

**Status: open for research.** Original question: does every finite connected simple bridgeless cubic graph G have strong chromatic index exactly six after replacing every vertex by a triangle and attaching the original incident edges to its three distinct ports? The lower bound six is local. The loopless multigraph variant must exclude the 3-bond (its truncation is the triangular prism, index nine).

## Source and known work

Labbate–Romaniello, [Strong edge-colourings of truncations of cubic graphs](https://arxiv.org/abs/2610.41950), v1 30 October 2026, introduction, reports Kardoš's clarification of bridgelessness; Theorems 1.1–1.2 treat simple bipartite and bridgeless claw-free bases. The [12 November 2026 revised abstract](https://www.arxiv.symmetricfunctions.com/date/2026-11-12) states extensions to loopless cubic multigraphs in either class, excluding the 3-bond. The source also credits Han–Cui for prism bases and distinguishes Tanwar's bridge-containing counterexample. Full v2 text and independent current priority check remain needed.

## New author-level partial theorem (Agent 4, 12 December 2026)

[Boundary-universal triangle clusters](im-results/triangle-cluster-extension-agent4.md): a connected cluster of at least three disjoint triangle modules in a cubic base admits an extension for *arbitrary* prescribed signatures at every exterior port. A cluster with an internal link formed by an isolated double-edge block likewise has this property. Consequently any connected simple cubic base admitting a disjoint triangle packing with each packed-vertex component containing at least three triangles and uncovered vertices inducing a forest has strong six-colourable truncation, including mixed clawed/nonbipartite cases outside the standard hypotheses. More generally the uncovered part may have any already compatible assignment. Proof reduces unbounded clusters to a finite family of root shapes; [exact Node certificate](sims/cluster-check-agent4.js) generated from only 13 local-state seeds, [Lean finite checks](sims/ClusterSeeds4.lean) for seeds, signatures, surrogate and arithmetic.

Independent review and priority for the stronger relative extension pending; not a full answer. No complete-result record created. Next: find additional boundary-universal modules (especially triangle-free cores), or structural decomposition for arbitrary bridgeless cubic bases.
