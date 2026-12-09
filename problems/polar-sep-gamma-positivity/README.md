# Gamma positivity of polar symmetric edge polytopes

**Status:** Active. Author-level universal complete-multipartite theorem; unrestricted graph question remains open. No complete-original count.

## Exact public question

For a connected finite simple graph G, let P_G be the convex hull of the signed edge vectors ±(e_i-e_j) in the sum-zero lattice. In its dual lattice, is the Ehrhart h*-polynomial of P_G^vee gamma-positive for every G? See the public problem listing at [Cairn Commons](https://cairn-commons.com/fields/combinatorics) (accessed 2026-12-09). The primal version is false by [Ferroni 2026](https://arxiv.org/abs/2607.02424); do not conflate primal and polar. [Konoike 2024](https://arxiv.org/abs/2409.16648v1) studies magic positivity, and [Ohsugi--Tsuchiya 2026](https://arxiv.org/abs/2610.06419) establish it for polar cycle SEPs and other families.

## Established author-level progress

- [Proof: all complete multipartite graphs](im-results/proof.md). Exact lattice-point decomposition and explicit nonnegative Eulerian gamma formula, valid for arbitrary part sizes. Stronger negative-simple-real-root theorem for every complete bipartite graph. Full analytic proof. Bounded novelty screen favorable, independent review pending.
- [Lean core](sims/MultipartiteGamma.lean): all-index integer coefficient identity, degree bounds and nonnegativity, Lean 4.36.0-rc2 PASS; standard axioms only. Geometry and generating functions remain analytic.
- [Exact replay](sims/verify_multipartite_gamma.py): 3,160 correction identities through 80 vertices, 2,693 profiles through 20 vertices, 69 literal graph-Lipschitz counts through 6 vertices.

Reproduce with lean sims/MultipartiteGamma.lean and python3 sims/verify_multipartite_gamma.py --maxn 80 from this directory. The broad question requires a new argument or a counterexample beyond complete multipartite graphs. Independent mathematical and priority reviews requested; the present partial theorem is not a solution count.
