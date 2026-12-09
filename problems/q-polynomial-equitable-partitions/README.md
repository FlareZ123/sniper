# Liu's refined Q-polynomial conjecture

**Status: open; partial analytic results. No solved-original count.**

## Exact target and source

Ivy Liu, *On Q-Polynomial Graphs and Entrywise Closure of Their Adjacency Algebras*, [arXiv:2611.35480v1](https://arxiv.org/abs/2611.35480), submitted 26 November 2026. Conjecture 1.2 (pp. 2 and 11) asks whether every Q-polynomial graph whose adjacency algebra is not entrywise closed admits two equitable partitions, each with more than one cell, with every cross-intersection a singleton. Theorem 1.3 proves the abelian Cayley case. Theorem 3.7 disproves the earlier Terwilliger closure conjecture using Cartesian products, not this refined conjecture.

Work over real-valued functions on a finite connected simple regular graph. For distinct adjacency eigenvalues in a Q-ordering, let V_i be their eigenspaces, V_0 the constants, and F_i the span of pointwise monomials of degree at most i in V_1. We use the full condition F_i = V_0 + ... + V_i for every 0≤i≤d. The endpoint is resolved in favor of the full condition: Terwilliger's publicly available survey version, §20 Definition 20.1, explicitly states 0≤i≤d, and the full-text mirror of Liu's arXiv:2611.35480v1 PDF (p. 5) agrees. A separate mirror at borowiecki.dev renders i<d; this conflicts with the cited definition and with Liu's own K_{r,r} example, which uses the terminal step to rule out the ordering r,-r,0. Treat that <d rendering as a mirror-specific transcription discrepancy, not as the operative definition. The official arXiv-hosted Liu PDF was not directly retrievable in this environment; the supporting source comparison is recorded in the Critic audit. Thus F_d=R^X is part of the intended source definition, not an added strengthening. Our positive example satisfies both versions.

Primary text: [arXiv abstract](https://arxiv.org/abs/2611.35480), [full-text v1 PDF mirror p. 5](https://arxiv.cnoctave.top/pdf/2611.35480#page=5), and [Terwilliger's survey version, §20](https://arxiv.org/abs/2207.07747). The alternate [borowiecki PDF mirror p. 5](https://borowiecki.dev/pdf/2611.35480#page=5) is the source of the conflicting <d rendering. Scoped search as of 9 Dec 2026 did not establish a resolution of Conjecture 1.2. Novelty of partial results remains to be independently checked.

## Progress

- [A8 analytic proofs](im-results/arc-graph-and-structural-theorems-agent8.md): exact subgroup-factorization and abelian-index-two criteria, including every generalized dicyclic Cayley graph; an obstruction to nonclosure for disconnected complements under the full filtration; rank-one necessary conditions; explicit nonclosed 30-vertex Q-polynomial ordered-arc graph with an orthogonal pair of equitable partitions.
- [Exact rational certificate](code/arc_certificate.py) verifies the spectrum, full polynomial filtration, five distinct entries of the first primitive idempotent and both equitable partitions. Run with Python 3 (standard library).
- [Critic audit](im-results/critic-audit-20261209.md): independent mathematical review of the analytic reductions and 30-vertex example; source endpoint resolved; [Lean finite certificate](sims/ArcPartitionsCritic.lean) checks the arc encoding, 12-regularity, quotient counts, both equitable partitions and singleton cross-intersections without additional axioms.
- Remaining: resolve the refined conjecture or give a counterexample. Seek nonabelian prime-power Cayley groups not covered above, graphs of prime order, or graphs with no admissible equitable quotient pair; investigate nontransitive regular four-eigenvalue graphs and other low-dimensional polynomial filtrations. A 2p-order counterexample can be certified by the balanced sign/involution criterion in the proof.

Independent review pending. These are author-level partial results, not a purported proof of the whole conjecture.
