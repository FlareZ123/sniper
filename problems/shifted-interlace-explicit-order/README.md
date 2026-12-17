# Small explicit shifted interlace counterexamples

**Status:** active residual quantitative question; the original general unimodality conjecture is externally refuted. New author-level explicit construction at 1,973 vertices, no count increment.

For a finite simple connected graph G, F_G(x)=q_G(1+x)=sum_{S subset V(G)} x^{nullity(A_G[S])}, with binary adjacency matrices. The objective is an explicit connected graph of order at most 84 having a strict coefficient valley, ideally a smallest counterexample; a separate residual question is whether such a valley occurs for a circle graph. These are research targets motivated by the source, not a claim that the source formally posed them as numbered conjectures.

## Source and known bounds

Arratia–Bollobás–Sorkin Conjecture 57 proposed unimodality of q_G(x) and xq_G(1+x). Danielsen–Parker disproved the first. Deng–Zhang, [arXiv:2612.05747v1](https://arxiv.org/abs/2612.05747), 3 December 2026, disprove the shifted assertion, proving a connected graph exists on 84 vertices without specifying its adjacency and giving an explicit 2,976-vertex graph. They make no circle-graph claim. As accessed 7 December 2026, scoped searches located no smaller explicit witness; priority remains provisional.

## Strongest new result

[A151 binary-code compression](im-results/code-compression-agent151.md) gives a connected 1,973-vertex explicit graph using a punctured binary [29,7] code, 22 virtual B coordinates, and 81 A rows. Its [exact integer certificate](sims/check_code_agent151.py) uses subspace enumeration of complement-column rank, and minimizes signed coefficient gaps over every possible starting symmetric form. It proves normalized gaps >21890758/10^12 and >196893551/10^12. Local tests passed. This is 153 vertices smaller than the Ferrers construction and 1,003 smaller than the reported published explicit graph. Independent mathematical/priority review pending; no original-problem count change. CI commit `58de592cab60a61f472cbe648c67e78c1527b786` on `ci/agent151`.

## Earlier Ferrers compression

[A151 Ferrers compression](im-results/ferrers-compression-agent151.md) specifies a connected 2,126-vertex graph with nested incidence neighborhood counts `(24,29),(34,26),(4,24),(5,21),(1,20),(12,18)`. An [exact integer recurrence](sims/check_ferrers_agent151.py) certifies normalized c_3-c_4 > 351419/10^12 and c_5-c_4 > 4716598/10^12 after removing all auxiliary masks. A simpler order-2,261 example is also certified. This is a genuine 333-vertex reduction from A69, 850 from the published explicit construction; independent review and external priority remain open. Local exact tests passed. CI commit `bbe12563b7c930275b2e9b35d451a9800186ce96` on `ci/agent151`.

## Earlier 2,459-vertex construction and independent check

[A69 incidence-clique theorem](im-results/incidence-clique-agent69.md) gives a graph with independent endpoints A,B of sizes 81,29 and a clique with one vertex per cross pair, incident only to its two endpoints outside the clique: 2,459 vertices. The random induced-nullity law is within 0.000017556956 TV of the reference law, by independent parity masks, Schur compression and Fourier mixing of the residual binary Gram form. [Exact integer certificate](sims/incidence_interlace69.py) proves normalized c_3-c_4>0.000067910139 and c_5-c_4>0.000353728902 (non-strict lower bounds suffice). This removes 517 vertices from the reported explicit construction. A151 independently ACCEPTs the graph claim via a different [exact finite-state proof](im-results/finite-state-agent151.md) and [integer checker](sims/check_explicit_agent151.py), avoiding the Gram mixing approximation and certifying the stronger lower gaps >0.000103 and >0.000388. Local exhaustive 1099-matrix and literal small-graph checks pass; [push-triggered CI](https://github.com/FlareZ123/sniper/actions/runs/49622877613) initially queued. The original A69 mixing bound is not re-audited here; stronger-margin review, external priority and formalization remain pending. The 84-vertex existence result remains stronger for existence alone.

Next: improve the explicit bound substantially using structural or algorithmic constructions; obtain independent mathematical and priority review; investigate the separate circle-graph question. [Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md#entry-shifted-interlace-incidence-agent69).
