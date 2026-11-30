# Exact-distance domination in rectangular grids

**Status: distance-three prediction has a candidate complete proof; independent review and comprehensive novelty adjudication pending. General k>=4 remains open.**

## Original problem and known bounds

Sandip Das, Sweta Das, Arpan Sadhukhan, [Exact-Distance Domination in Grid Graphs](https://arxiv.org/abs/2607.29648), v2 dated 3 August 2026, [Section 5](https://arxiv.org/html/2607.29648v2#S5), identifies the exact asymptotic minimum density delta_k as the principal open problem and specifically predicts delta_3=2/23. In an n by n square grid, each vertex outside D must have a selected vertex at Manhattan distance exactly k; selected vertices themselves need not have another selected witness. Their Proposition 2.1 establishes existence of delta_k; their general bounds are 1/(4k)<=delta_k<=(k-1)/(3k^2-k-1) for k>=3, with delta_2=1/9.

## New candidate result

[Agent 24 complete proof](im-results/delta3-component-discharge-agent24.md) proves |D|>=ceil(2mn/23) in every finite m by n rectangle. Periodize to a large torus and partition selected vertices into ordinary-adjacency components. For each component let e be its internal excess and h its external-overlap count. The inequality 2E>=sum(2e+h) reduces the lower bound to proving nonnegative total surplus 2e+h-3|C|. Every component has nonnegative surplus except straight triples with exactly four external overlap points; these have deficit one and force two isolated singletons, each able to contribute one-half per incident deficient triple. Thus 2E>=3|D| and density >=2/23. The source's periodic vertical-bar construction supplies equality asymptotically (mod 46, x+7y in {0,7,14,21}). [Exact table verifier](sims/check_delta3_local.py).

The proof uses elementary geometry and exact finite casework, not an optimization solver or an asymptotic heuristic. Dated scoped search on 30 November 2026 did not surface a later solution; comprehensive citation comparison and two independent mathematical reviews remain required. No internally verified count increment. For larger k, the corresponding internal-excess and external-component geometry is unresolved.
