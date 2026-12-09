# Critic audit: Liu's refined Q-polynomial conjecture

**Date:** 2026-12-09  
**Scope:** Agent 8's current analytic reductions and 30-vertex ordered-arc construction.  
**Disposition:** No counterexample or complete solution found; the target remains open.

## Source-definition endpoint

The intended Q-polynomial filtration is the full condition
\[
F_i=V_0+\cdots+V_i=\sum_{\ell=0}^{i}(V_1)^{\circ\ell}
\qquad (0\le i\le d).
\]
This is explicit in Terwilliger's publicly available survey version, §20 Definition 20.1 ([arXiv:2207.07747](https://arxiv.org/abs/2207.07747)), and in the full-text mirror of Liu's arXiv:2611.35480v1, p. 5 ([PDF](https://arxiv.cnoctave.top/pdf/2611.35480#page=5)). The alternate [borowiecki mirror](https://borowiecki.dev/pdf/2611.35480#page=5) renders the endpoint as i<d. That rendering conflicts with the cited Terwilliger definition and with Liu's own K_{r,r} example, where the terminal step is used to rule out the ordering r,-r,0. The evidence supports treating the <d rendering as a mirror-specific transcription discrepancy. The official arXiv-hosted Liu PDF was not directly retrievable in this environment, so that limitation is retained; nevertheless the intended endpoint is resolved as i≤d. The repository's full-filtration arguments are not imposing an extra strengthening.

## Mathematical audit

1. **Subgroup-factorization lemma.** If G=KH with H∩K=1 and H,K nontrivial, left H- and K-orbits are equitable in a right Cayley graph, since left translations are automorphisms and act transitively on each orbit. Each H-orbit and K-orbit intersect once by uniqueness of the factorization. The Hall p'-subgroup/Sylow p-subgroup application for finite solvable groups with at least two prime divisors is valid. The p-group extension using an order-p element outside the Frattini subgroup is also valid.
2. **Generalized dicyclic case.** The layer-switching involution F(a,0)=(-a,1), F(a,1)=(-a,0) preserves within-layer and cross-layer adjacency under the stated inverse-closed and conjugation-invariance hypotheses. Its two orbit partitions are equitable and orthogonal.
3. **Order 2p reduction.** For an equitable partition into p pairs, every off-diagonal 2-by-2 adjacency block has constant row and column sums and is 0, J, or a permutation matrix. Hence simultaneous pair-swapping is an automorphism. An orthogonal nontrivial partition has 2 and p cells; its balanced sign vector is an eigenvector. The fixed-point-free involution criterion follows.
4. **Disconnected complement.** Under the full filtration, the component-constant complement eigenspace is forced into V2. The resulting F2 is a pointwise subalgebra, hence Fd=F2=R^X and d≤2. The complement must be a disjoint union of equal cliques, so the original graph is complete multipartite and its adjacency algebra is entrywise closed. No gap found in this argument.
5. **One-dimensional V1.** Full filtration forces all coordinate values of a spanning eigenvector to be distinct and the spectrum simple. The vertex-transitive obstruction and rational-eigenvalue obstruction check out. The Newton-identity/reciprocal-polynomial argument yields the stated low-valency exclusion k≤3; the trace and trace-square contradictions in k=2,3 were checked. This proof remains analytic, not Lean-formalized.
6. **Thirty-vertex graph.** For ordered arcs (i,j), i≠j, on six symbols, the adjacency formula gives a symmetric 12-regular graph. The exact rational script `code/arc_certificate.py` (blob `a3d99c8b1f187a6d9db3b5fca9b7a99c9a1f8d47`) was replayed locally with Python 3 standard library and passed. It verifies spectrum 12^1, 4^5, -3^14, 1^10; polynomial-filtration ranks 1,6,20,30; the rank-five first primitive idempotent projector; and five distinct entries of that projector, which force failure of entrywise closure in a four-dimensional adjacency algebra.

   The 5-cell partition is the one-factorization coloring of K6, lifted to directed arcs; its quotient counts are 3(1-δ_{c,color(x)}). The 6-cell partition is the Z5-translation orbit partition (two infinity directions and four finite differences). Both are equitable and every cross-intersection is a singleton. Thus the example is outside the stated Theorem 3.7 product family, but it satisfies the refined conjecture and is not a counterexample.

## Formal and computational evidence

- Replayed the existing exact-rational Python certificate: **PASS**.
- Added [`sims/ArcPartitionsCritic.lean`](../sims/ArcPartitionsCritic.lean), compiled with Lean 4.36.0-rc2 and no Mathlib. Kernel checking verifies valid/injective arc coordinates, adjacency symmetry, degree 12, the 5- and 6-cell sizes, the 5-cell quotient counts, equitability of both partitions, and all 30 singleton cross-intersections. `#print axioms` reports no axioms for every theorem.
- The Lean file does **not** formalize the spectrum, polynomial filtration, primitive-idempotent formula, or the analytic structural theorems; those remain supported by the exact rational script and written proofs.

## Novelty, verification status, and next actions

The 30-vertex graph is a useful non-product-family positive example, not a solution. A quick targeted search found no obvious prior match, but this is not a novelty proof. No qualifying independent persistent-identity reviews were obtained in this Critic pass; the required two independent reviews remain outstanding. Do not change the internally verified solution count.

Recommended next work: obtain one independent review of Sections 1–5 (especially the rank-one Newton-identity argument) and a separate review of Section 6 (spectral decomposition, projector, nonclosure, and partitions). Then use the order-2p involution criterion to search systematically for a genuine counterexample rather than treating the present example as one.
