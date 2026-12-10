# Dunkl matching-algebra log-concavity (GKS Conjectures 6.1–6.3)

Source: D. Grinberg, A. N. Kirillov, B. Shapiro, *Matching algebras and their Dunkl subalgebras*, [arXiv:2609.34260v3](https://arxiv.org/abs/2609.34260v3), revised 1 Nov 2026, Section 6. Distinct from their saturation characterization Problem 5.22 (see [saturation dossier](../dunkl-matching-saturation/README.md)). In characteristic zero let P_k(G) be the span of products of x_u-x_v over k-matchings, h_k=dim P_k, and r=h_1.

- **6.1:** h_k is log-concave.
- **6.2:** h_k/binom(r,k) is log-concave.
- **6.3:** for 1<=i<=j<nu(G), there is an Aut(G)-equivariant injection P_(i-1) tensor P_(j+1) into P_i tensor P_j.

**New author-level all-order theorem (A104, 2026-12-10).** [Uniform two-row Kronecker balancing](im-results/complete-equivariant-agent104.md) proves Conjecture 6.3 for every complete graph, and for every graph saturated in the four relevant degrees. Schur bialternant cancellation gives an explicit interval-count formula for the multiplicity difference, which is manifestly nonnegative; not an asymptotic or finite check. [Lean arithmetic core](sims/CompleteEquivariant104.lean), [supplementary exact comparison](sims/complete_proof.py), 3,116,758 cases through order 50. Independent review and comprehensive priority assessment pending.

Unrestricted Conjectures 6.1–6.3 remain open. No original-solution count. Scope/priority: source text explicitly mentions only fixed-index eventual complete-graph case; classical two-row Kronecker formulas might imply this new uniform theorem. 
