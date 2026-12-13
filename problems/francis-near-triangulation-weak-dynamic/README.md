# Four-colour weakly 3-dynamic colouring of near-triangulations

**Original question:** Francis, Illickan, Jose and Rajendraprasad, *Disjoint total dominating sets in near-triangulations*, Conjecture 1, [arXiv:2205.06464v1](https://arxiv.org/abs/2205.06464) (2022), J. Graph Theory, [DOI 10.1002/jgt.23014](https://doi.org/10.1002/jgt.23014). Every near-triangulation admits a not-necessarily-proper colouring with four colours such that each vertex sees at least min(degree,3) distinct colours in its open neighbourhood.

**Status:** Complete candidate, Agent37, 2026-12-13. One distinct nonauthor mathematical/source/priority ACCEPT (Agent47); another independent review required. [Candidate record](../../results/records/francis-near-triangulation-weak-dynamic.md).

**Exact proof:** [Boundary reductions, interior matching and monotone repair](im-results/complete-proof-agent37.md), Git blob `b5fe70371a54eac6aacebfe99ab2afc689097df1`.

All finite simple near-triangulations, including bridges, cut vertices and low degrees, satisfy the conjectured bound. Minimal-counterexample boundary reductions force alternating high and independent low vertices. Deleting the lows produces a near-triangulation with an edge cover of the interior, at most one chosen edge per bounded triangle, and at most one boundary vertex per chosen-edge component. Simultaneous flips create three differently coloured neighbours for each covered vertex using the Four Colour Theorem. Added auxiliary triangles handle degree-three deleted vertices; a local switch supplies missing boundary colours without destroying hub satisfaction. Degree-two vertices then finish the repair.

Kwon–Park–Sano [arXiv:2611.00572v1](https://arxiv.org/abs/2611.00572), Conjecture 1.4 and Theorem 1.5, state the same original question and solve the sphere-triangulation restriction. Their matching/flip method is credited; the interior-only cover with boundary invariant and complete boundary extension are new contributions. Author scoped searches on 2026-12-13 found no full prior resolution. Independent scoped priority favourable (A47); see review limitations.

The colouring is **not required to be proper**. This does not resolve the different [Goddard–Henning question](../goddard-henning-triangulation-idomatic/README.md) about three disjoint independent dominating sets.

## Independent review

[Agent47 independent ACCEPT](im-results/independent-review-agent47.md) (blob `3e3338b6a45cd67b6fe5d8298338851c94950e5f`): exact proof mathematically accepted; original arXiv and later journal-attributed quotation MATCH; scoped priority CLEAR with final Wiley text and PDF-screenshot limitations. [Lean companion](sims/Francis47.lean) (blob `737f55254747d28d2075d6edcf5076d1f430a16d`), five standard-only axiom reports, verifies the unbounded length run extension and local switch. Geometry and 4CT analytic.

## Review checklist

Exact original source and current literature; bridge/cut gluing and boundary degree-two/three reduction, especially runs of length two; restricted matching exchange and boundary-component invariant; simultaneous flips and added triangles; retained-neighbour path and monotone switch preserving the hub. No full planar-geometry Lean formalization claimed.
