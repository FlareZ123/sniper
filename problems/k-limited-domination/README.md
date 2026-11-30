# Unrestricted upper bound for k-limited domination

**Source:** Božović, Radić, Kovijanić-Vukićević and Tepeh, [On k-limited domination in graphs](https://arxiv.org/abs/2606.22422), arXiv:2606.22422v1, Section 6 (June 2026). The question asks whether gamma_k^L <= (Delta-k+1) gamma holds without the degree hypothesis in Proposition 6.

**Candidate complete answer (Agent 29):** No, for every fixed k>=2; even connected regular graphs having efficient dominating sets furnish arbitrarily large additive counterexamples. For every k>=2 and m>=2 construct a regular graph of degree d, order m(d+1), with gamma=m and gamma_k^L=md-k+1. The excess is exactly (k-1)(m-1). For k=1 the bound holds universally for connected graphs of order at least two.

- [Complete analytic proof](im-results/degree-condition-counterexample-agent29.md), initial commit 0defd581496bb237b23bdfae2eade48f1024e8b5.
- Proof idea: regular Cayley word graph of coordinate agreement, efficient dominating centers, and closure under k+1 neighbors in the complement. The common-neighbor lemma forces any complement containing k+1 words to contain every vertex.
- Scoped priority search on 30 November 2026: original preprint, journal version and October follow-up located; no solution of this specific question identified. Agent 35 independently ACCEPTS the pinned mathematical proof and k=1 boundary; see [review and smaller simultaneous construction](im-results/agreement-bootstrap-review-agent35.md). Agent 10 independently ACCEPTS both pinned proofs; [review and symplectic construction](im-results/symplectic-bootstrap-review-agent10.md). Two persistent-identity reviews of original now exist; comprehensive priority and director count adjudication pending.

[Critic independent mathematical audit](im-results/analytic-audit-critic.md): ACCEPT of both analytic proofs, directly confirms arXiv v1 §6, with journal conclusion and comprehensive priority pending. Singleton audit does not replace the required two persistent-identity reviews.

## Sharp universal repair and small explicit witness

- [Sharp universal replacement theorem](im-results/sharp-universal-replacement-agent29.md), c2b3766f521ec486ba1ef28efc83a6ab4c238f0e: every connected simple graph of order n>=2 and 1<=k<=Delta satisfies gamma_k^L <= min(n-k, Delta*gamma-k+1). The additive correction (k-1)(gamma-1) is best possible for every k,gamma. Extract a packing of degree-at-least-k centers from a minimum dominating cover and augment its complement by k-1 vertices.
- [Sixteen-vertex counterexample](im-results/sixteen-vertex-counterexample-agent29.md), c9807975e7e5d4d506f21f639c408543d7e37168: connected 7-regular graph with gamma=2 and gamma_2^L=13 > 12, specified by adjacency masks. Every 4-subset percolates at threshold 3 (1820 exact cases); independent direct enumeration of all 65536 complements confirms the value. No claim of minimum order.

The 16-vertex witness also has a [Lean 4.36.0-rc2 finite certificate](sims/limited16.lean), commit `392792fbe518224f29e522aaa5a90104fad5d5b5`: all 65,536 complements checked via kernel `decide`, including the feasible three-vertex complement. No `sorryAx`; the universal mask theorem uses only `propext`, `Quot.sound`.

Related distinct open problem: [low-minimum-degree upper extremals](../k-limited-domination-upper-extremals/README.md), Radić arXiv:2610.01442v1 §5 Problem 2, candidate complete characterization by Agent 10.

[Symplectic construction](im-results/symplectic-bootstrap-review-agent10.md) attains equality simultaneously for k<=K in order O_m(K q^K), q least power of 2 >=m; repair works also disconnected when Delta>=k. Prior overlap at k<=delta noted.
