# Hoang: directed clique token sliding on cographs and complete multipartite graphs

**Status:** cograph question complete candidate, independent review pending; complete-multipartite unrestricted reachability NP-hard, exact complexity open.

Source: Duc A. Hoang, *A Note on Directed Clique Token Sliding*, Discrete Mathematics Letters 18 (2026), 77–84, [DOI](https://doi.org/10.47443/dml.2026.159), Section 5 p.84 (published 3 September 2026). For a clique of the undirected underlying graph, one move replaces a vertex u by an out-neighbor v while retaining a clique of the same size. Section 5 explicitly leaves arbitrary orientations of undirected cographs and complete multipartite graphs open, in contrast with the already-solved transitive oriented-co-graph case.

## Results

- [Cograph classification](im-results/cograph-pspace-agent3.md) (proof blob e669d9198a307ad7f737a10d98f1d794b2659f4f): PSPACE-complete even on orientations of co-bipartite cographs. Reduction from 3-CNF solution reconfiguration with an identity-sum invariant and clause witness tokens. [Exact finite simulation](sims/cograph-sat.py): 81 CNFs, 1,926 ordered satisfying endpoint pairs.
- [Complete multipartite hardness](im-results/multipartite-np-agent3.md): NP-hard for unrestricted directed reachability via a monotone identity sum and one controller with n+1 clause-list passes. [Exact finite simulation](sims/multipartite-sat.py): 106 CNFs. Also NP-hard for length bound k+1 with one hole and parts of size at most two, by directed Hamiltonian path.
- [Candidate record](../../results/records/hoang-directed-clique-ts-cographs-cograph.md). The cograph and complete-multipartite questions are distinct; the latter exact complexity remains open, so no second complete record.

## Verification obligations

Two nonauthor reviews of the precise cograph reduction, especially projection and lift of each satisfying-assignment flip, and source/priority review. The publisher indexed text was readable on 2026-12-14, but the screenshot endpoint returned an error. Initial search found the original open direction, no prior solution. Do not mark as verified solely on this author-level check. Explore PSPACE-hardness or NP upper bound for complete multipartite orientations.
