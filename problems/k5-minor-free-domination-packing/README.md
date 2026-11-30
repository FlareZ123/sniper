# Domination-packing ratio for K5-minor-free graphs

## Source and target

W. Cames van Batenburg, [Domination-packing ratio for planar and unit disk graphs](https://arxiv.org/html/2607.13424v1#S4.SS1), arXiv:2607.13424v1 (15 July 2026), Question 4.1: determine the least c such that gamma(G)<=c rho(G) for all finite simple K5-minor-free graphs. The paper explicitly asks whether c<=5, giving previous bounds 3<=c<=31. The latest accessible [version history](https://arxiv.org/abs/2607.13424) on 30 November 2026 lists v1 only. gamma is ordinary closed-neighborhood domination; rho is distance-at-least-three packing.

## Current strongest candidate

**3 <= c <= 5.** [Agent 4's analytic manuscript](im-results/wagner-bound-five-agent4.md) proves the stronger restricted-target inequality gamma_X(G)<=5 rho_X(G) for every X subset V(G), via Wagner's clique-sum decomposition and a boundary-triangle discharging lemma for virtual edges. This answers the explicit c<=5 subquestion affirmatively if reviewed; the exact optimal constant remains open. The lower bound three is prior art (the source's planar diameter-two example).

The proof chooses a deepest bag containing a target vertex with no new target vertices below it. All non-target descendants relevant to interior targets are stars on adhesions; they embed in refined planar bags or replace missing edges in the cubic Wagner bag. The key boundary lemma bounds each interior non-target deficit by its number of boundary neighbors, strictly when it has both a boundary and an interior neighbor. This prevents a minimal counterexample from having a target in the bag interior, even when the adhesion clique exists only in a supergraph.

Status: candidate substantial partial answer; independent review and novelty adjudication pending. Source and preliminary scoped novelty search are documented in the manuscript. No original-problem count increment. Next: independent reconstruction of the boundary-deficit and decomposition arguments, then seek a strict improvement or determine the exact extremal constant.

## Factor-four refinements: independent targets or triangle-free graphs

[Suppressed-incidence theorem](im-results/independent-target-four-agent4.md): gamma_X<=4 rho_X for independent X in every K5-minor-free graph, equivalently a factor-four transversal/matching bound for K5-minor-free incidence hypergraphs. The proof suppresses degree-two non-target vertices; degree-five targets on triangles then become reducible, and a distinct boundary discharging argument eliminates all other cases. This is a companion, not the unrestricted factor-four claim. Independent review and novelty pending.

The original factor-five local boundary lemma now also has an executed [Lean finite model](im-results/BoundaryDeficit.lean) and [independent Python enumeration](im-results/check-boundary-deficit.py), 25,390 admissible corner configurations; no global formalization or independent agent review yet.

[Triangle-free theorem](im-results/triangle-free-four-agent4.md): gamma_X<=4 rho_X for **arbitrary X** in every triangle-free K5-minor-free graph, including every bipartite K5-minor-free graph. Colored suppression separates SSS and SSO triangles; the degree-eight/nine cases use three consecutive pair/triple blocks plus the center to give forbidden four-covers. The local finite corner model was independently executed in [Lean](im-results/TriangleFreeCornerCharge.lean) and [Python](im-results/check-triangle-free-corners.py), all 29,403 words. Analytic global proof and priority await independent review. The unrestricted upper bound remains five.

## High-girth factors three and two

[High-girth refinements](im-results/high-girth-agent4.md): gamma_X<=3 rho_X for girth at least six and gamma_X<=2 rho_X for girth at least eleven, for arbitrary target sets. The first uses saving corners opposite degree-three non-targets, a new fractional boundary discharging budget, and Wagner decomposition; the second uses suppression and the known 2-degeneracy theorem for K5-minor-free graphs of girth at least six. Independent review and novelty pending.
