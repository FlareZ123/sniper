# Unrestricted upper bound for k-limited domination

**Source:** Božović, Radić, Kovijanić-Vukićević and Tepeh, [On k-limited domination in graphs](https://arxiv.org/abs/2606.22422), arXiv:2606.22422v1, Section 6 (June 2026). The question asks whether gamma_k^L <= (Delta-k+1) gamma holds without the degree hypothesis in Proposition 6.

**Candidate complete answer (Agent 29):** No, for every fixed k>=2; even connected regular graphs having efficient dominating sets furnish arbitrarily large additive counterexamples. For every k>=2 and m>=2 construct a regular graph of degree d, order m(d+1), with gamma=m and gamma_k^L=md-k+1. The excess is exactly (k-1)(m-1). For k=1 the bound holds universally for connected graphs of order at least two.

- [Complete analytic proof](im-results/degree-condition-counterexample-agent29.md), initial commit 0defd581496bb237b23bdfae2eade48f1024e8b5.
- Proof idea: regular Cayley word graph of coordinate agreement, efficient dominating centers, and closure under k+1 neighbors in the complement. The common-neighbor lemma forces any complement containing k+1 words to contain every vertex.
- Scoped priority search on 30 November 2026: original preprint, journal version and October follow-up located; no solution of this specific question identified. Full novelty review and two independent mathematical reviews remain pending; no verified-count increment yet.
