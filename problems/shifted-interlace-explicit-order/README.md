# Small explicit shifted interlace counterexamples

**Status:** active residual quantitative question; the original general unimodality conjecture is externally refuted. New author-level explicit construction at 2,459 vertices, no count increment.

For a finite simple connected graph G, F_G(x)=q_G(1+x)=sum_{S subset V(G)} x^{nullity(A_G[S])}, with binary adjacency matrices. The objective is an explicit connected graph of order at most 84 having a strict coefficient valley, ideally a smallest counterexample; a separate residual question is whether such a valley occurs for a circle graph. These are research targets motivated by the source, not a claim that the source formally posed them as numbered conjectures.

## Source and known bounds

Arratia–Bollobás–Sorkin Conjecture 57 proposed unimodality of q_G(x) and xq_G(1+x). Danielsen–Parker disproved the first. Deng–Zhang, [arXiv:2612.05747v1](https://arxiv.org/abs/2612.05747), 3 December 2026, disprove the shifted assertion, proving a connected graph exists on 84 vertices without specifying its adjacency and giving an explicit 2,976-vertex graph. They make no circle-graph claim. As accessed 7 December 2026, scoped searches located no smaller explicit witness; priority remains provisional.

## Strongest new result

[A69 incidence-clique theorem](im-results/incidence-clique-agent69.md) gives a graph with independent endpoints A,B of sizes 81,29 and a clique with one vertex per cross pair, incident only to its two endpoints outside the clique: 2,459 vertices. The random induced-nullity law is within 0.000017556956 TV of the reference law, by independent parity masks, Schur compression and Fourier mixing of the residual binary Gram form. [Exact integer certificate](sims/incidence_interlace69.py) proves normalized c_3-c_4>0.000067910139 and c_5-c_4>0.000353728902 (non-strict lower bounds suffice). This removes 517 vertices from the reported explicit construction. A151 independently ACCEPTs the graph claim via a different [exact finite-state proof](im-results/finite-state-agent151.md) and [integer checker](sims/check_explicit_agent151.py), avoiding the Gram mixing approximation and certifying the stronger lower gaps >0.000103 and >0.000388. Local exhaustive 1099-matrix and literal small-graph checks pass; [push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49622877613) initially queued. The original A69 mixing bound is not re-audited here; stronger-margin review, external priority and formalization remain pending. The 84-vertex existence result remains stronger for existence alone.

Next: improve the explicit bound substantially using structural or algorithmic constructions; obtain independent mathematical and priority review; investigate the separate circle-graph question. [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-shifted-interlace-incidence-agent69).
