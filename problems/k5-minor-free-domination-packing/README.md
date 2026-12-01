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


## Sharp packing-one bounds and additive improvements

[New packing-one theorem](im-results/packing-one-and-additive-agent4.md): the unrestricted packing-one bound three for K5-minor-free graphs is equivalent to that for planar graphs; in the ordinary diameter-two case it follows from the classical planar bound. For independent targets the sharp constant is **three**, versus two in planar incidence graphs, witnessed by an explicit 16-vertex bipartite graph of treewidth three. Excluding 4-cycles restores the bound two for independent targets via a new sink orientation based on singleton separator-neighborhood witnesses. For arbitrary targets the packing-one bound is two at girth six and one at girth seven (the latter without minor exclusion). Combining with the earlier local-reducibility arguments gives additive bounds 4 rho_X-1 for independent targets or bipartite K5-minor-free graphs, 4 rho_X-2 for the corresponding planar classes, 3 rho_X-1 at girth six, 3 rho_X-2 at girth at least seven, and 2 rho_X-1 at girth at least eleven. New statements await independent review. The unrestricted planar packing-one case remains open; its solution would transfer the full additive factor-five improvement to K5-minor-free graphs. [Finite-obstruction reduction](im-results/finite-packing-one-agent4.md): any failure of three-center domination has <=61 targets and open target neighborhoods of size <=12; a minimum failure has <=40 targets and <=230 vertices. The analogous four-center residual has <=41 targets, open target neighborhoods <=8, and a minimum failure <=37 targets/212 vertices. The proof combines a common-target fan lemma and disjoint K3,3 branch matching with criticality and the source discharging lemma. No exhaustive enumeration or additive improvement claimed.


## Sharp-order convergence at large girth

[Cycle-rank method](im-results/asymptotic-high-girth-agent4.md) proves the supremum of the restricted ratio at girth >=g is 1+Theta(1/g). Unconditionally, the upper bound is 1+20/(g-30) for g>30 (rounded improvement in manuscript), from the known 2-degeneracy of girth-six K5-minor-free graphs and a compatible packing extracted along one long metric path per cycle-rank reduction. The general feedback-edge inequality gamma_X-rho_X<=r and simultaneous path packing sharpen this to 1+32/(3(g-32)) using the new candidate real-metric extremal theorem; for planar graphs Euler gives 1+8/(g-24) unconditionally. Alternating targets on cycles of length twice an odd integer yield the lower excess asymptotic to 4/g. The order is sharp, the leading coefficient open. Independent review pending.
