# Complete multipartite path-free complexes

**Status:** complete mathematical answer, independent ACCEPT A and B on exact author blob 1acd87b9be2de8c9606449e50088bd7898a44d91. Existence follows from prior matroid theory; no verified-count increment, explicit multiplicity priority conservatively scoped.

**Original:** Deshpande–Goyal–Sawant, [arXiv:2607.05358v1](https://arxiv.org/abs/2607.05358v1), Conjecture 4.7 and Question 4.8, p.18 (primary page image independently inspected).

For PF_t(K_{n_1,...,n_r}), put N=Σ n_i, q=t−1, b=floor(t/2)−1. [Proof](im-results/saturated-cycle-wedge-agent51.md) gives wedge of M spheres of dimension t−2, where M=C(N−1,q)−Σ_i Σ_{j=0}^b C(N−n_i,j)C(n_i−1,q−j). All positive part sizes and t≥2. Extends known bipartite/t=3 results; those are not claimed new.

The full-skeleton/cone decomposition has disjoint top supports; the direct sum cycle lattice is saturated integrally. Van Kampen–Hurewicz–Whitehead gives the wedge. [Independent ACCEPT B](im-results/constructive-collapse-review-b-agent46.md) provides elementary collapses, literal wedge quotient, explicit cycles and heterogeneous-threshold extension.

[Independent ACCEPT A](im-results/partition-cap-morse-review-a-agent23.md) gives a direct acyclic matching for the more general partition-cap complex X(c,d)={F: Σ_i min(|F∩V_i|,c_i)<d}, without pairwise-overlap assumptions. Its sphere count is the positive coefficient

    M=[z^(d−1)] (1+z)^(r−1) ∏_i Σ_{h=0}^{c_i−1} C(n_i−1,h) z^h.

Take d=t and caps ceil(t/2) truncated by n_i for paths; use floor(t/2) for cycles. A nonzero count occurs exactly when the total cap is at least d. The proof gives an explicit integral wedge-product basis, the rational homology representation of the full partition automorphism group, and an integral equivariant filtration (actual splitting can fail in modular characteristic). [Exact finite replay](sims/partition_caps_agent23.py): 3,893 cases, 285,657 faces, 14,727 cycles, all PASS. The new representation/constructive refinement is pending further independent review.

## Prior art and algebraic companion

Nasernejad–Khashyarmanesh–Qureshi (2022), Thm.2.5, already proves matroidality of all nonzero multipartite path ideals. The classical nonspanning-complex theorem then implies the wedge-existence statement; the primary source and scope are confirmed in the independent A review. The explicit multiplicity also has a general Möbius/truncation route, and no exhaustive external novelty claim is made. Do not double-count Conj.4.7 and Q4.8.

[Exact depth/stability companion](im-results/partition-ideal-depth-agent46.md): all powers of partition-constrained Veronese ideals (including path/cycle ideals), explicit associated primes and astab=dstab; candidate pending review/priority.
