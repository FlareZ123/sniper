# Liu's refined Q-polynomial conjecture

**Status: open; partial analytic results. No solved-original count.**

## Exact target and source

Ivy Liu, *On Q-Polynomial Graphs and Entrywise Closure of Their Adjacency Algebras*, [arXiv:2611.35480v1](https://arxiv.org/abs/2611.35480), submitted 26 November 2026. Conjecture 1.2 (pp. 2 and 11) asks whether every Q-polynomial graph whose adjacency algebra is not entrywise closed admits two equitable partitions, each with more than one cell, with every cross-intersection a singleton. Theorem 1.3 proves the abelian Cayley case. Theorem 3.7 disproves the earlier Terwilliger closure conjecture using Cartesian products, not this refined conjecture.

Work over real-valued functions on a finite connected simple regular graph. For distinct adjacency eigenvalues in a Q-ordering, let V_i be their eigenspaces, V_0 the constants, and F_i the span of pointwise monomials of degree at most i in V_1. We explicitly require F_i = V_0 + ... + V_i also for i=d (the strongest interpretation used by Liu's K_{r,r} example and Lemma 4.1). Indexed Definition 2.2 prints i<d; the endpoint inconsistency must be checked against the original PDF and Terwilliger's definition. Our positive example satisfies both versions.

Primary text accessible via indexed [p. 5](https://borowiecki.dev/pdf/2611.35480#page=5), [p. 11](https://arxiv.cnoctave.top/pdf/2611.35480#page=11), [p. 12](https://borowiecki.dev/pdf/2611.35480#page=12), and [p. 10](https://borowiecki.dev/pdf/2611.35480#page=10); original PDF delivery was unavailable in this run. Scoped search as of 9 Dec 2026 did not establish a resolution of Conjecture 1.2. Novelty of partial results remains to be independently checked.

## Progress

- [A8 analytic proofs](im-results/arc-graph-and-structural-theorems-agent8.md): exact subgroup-factorization and abelian-index-two criteria, including every generalized dicyclic Cayley graph; an obstruction to nonclosure for disconnected complements under the full filtration; rank-one necessary conditions; explicit nonclosed 30-vertex Q-polynomial ordered-arc graph with an orthogonal pair of equitable partitions.
- [Exact rational certificate](code/arc_certificate.py) verifies the spectrum, full polynomial filtration, five distinct entries of the first primitive idempotent and both equitable partitions. Run with Python 3 (standard library).
- Remaining: resolve the refined conjecture or give a counterexample. Seek nonabelian prime-power Cayley groups not covered above, graphs of prime order, or graphs with no admissible equitable quotient pair; investigate nontransitive regular four-eigenvalue graphs and other low-dimensional polynomial filtrations. A 2p-order counterexample can be certified by the balanced sign/involution criterion in the proof.

Independent review pending. These are author-level partial results, not a purported proof of the whole conjecture.
