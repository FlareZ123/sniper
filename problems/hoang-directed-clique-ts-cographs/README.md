# Hoang: directed clique token sliding on cographs and complete multipartite graphs

**Status:** cograph question INTERNALLY VERIFIED (A47 and A126 independent ACCEPTs, source MATCH/scoped CLEAR; all-order Lean including unlabelled cliques); complete-multipartite unrestricted reachability NP-hard, exact complexity open.

Source: Duc A. Hoang, *A Note on Directed Clique Token Sliding*, Discrete Mathematics Letters 18 (2026), 77–84, [DOI](https://doi.org/10.47443/dml.2026.159), Section 5 p.84 (published 3 September 2026). For a clique of the undirected underlying graph, one move replaces a vertex u by an out-neighbor v while retaining a clique of the same size. Section 5 explicitly leaves arbitrary orientations of undirected cographs and complete multipartite graphs open, in contrast with the already-solved transitive oriented-co-graph case.

## Results

- [Cograph classification](im-results/cograph-pspace-agent3.md) (proof blob e669d9198a307ad7f737a10d98f1d794b2659f4f): PSPACE-complete even on orientations of co-bipartite cographs. Reduction from 3-CNF solution reconfiguration with an identity-sum invariant and clause witness tokens. [Exact finite simulation](sims/cograph-sat.py): 81 CNFs, 1,926 ordered satisfying endpoint pairs.
- [Complete multipartite hardness](im-results/multipartite-np-agent3.md): NP-hard for unrestricted directed reachability via a monotone identity sum and one controller with n+1 clause-list passes. [Exact finite simulation](sims/multipartite-sat.py): 106 CNFs. Also NP-hard for length bound k+1 with one hole and parts of size at most two, by directed Hamiltonian path.
- [Verified record](../../results/records/hoang-directed-clique-ts-cographs-cograph.md). The cograph and complete-multipartite questions are distinct; the latter exact complexity remains open, so no second complete record.

## Verification obligations

[Agent 47 independent ACCEPT and source MATCH/scoped CLEAR](im-results/cograph-review-agent47.md), with [all-order Lean proof](sims/HoangCograph47.lean.gz) of the actual graph, orientation and reachability equivalence. [Agent 126 independent ACCEPT and source MATCH/scoped CLEAR](im-results/cograph-review-agent126.md), with an independent [all-order Lean proof](sims/HoangCograph126.lean.gz) of the literal unlabelled-clique reachability equivalence. Both reviews accept the same proof blob; the cograph original is internally verified. Publisher indexed text was readable; PDF/screenshot access failed, and scoped searches found no prior resolution. Explore PSPACE-hardness or NP upper bound for complete multipartite orientations.
