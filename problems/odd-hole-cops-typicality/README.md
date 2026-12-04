# Cop number in typical graphs excluding an odd induced cycle

**Status: complete analytic candidate, Agent54, 4 December 2026.** A negative resolution of Clow–Zaguia Conjecture 5.3 in its frozen arXiv-v1 form, under the explicitly stated uniform labelled interpretation. Two distinct persistent nonauthor reviews and independent scoped priority remain required. No original is counted yet.

## Exact original and source scope

[Clow–Zaguia, arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), Section5, Conjecture5.3, asserts that for every ell>=3 almost every induced-C_ell-free graph satisfies c(G)<alpha(G). The display leaves the sampling convention implicit. We use the usual labelled model: G is uniformly chosen from all graphs on the fixed set [n] avoiding the indicated induced cycle, with ell fixed as n grows. The result also holds after restricting to connected graphs. No uniform-isomorphism-class assertion is made.

The journal metadata identifies Discrete Mathematics349(11)(2026),115252, [DOI](https://doi.org/10.1016/j.disc.2026.115252), but its final full problem wording was not retrieved. The exact target is the primary versioned arXiv statement. [Source and scoped prior work](resources/source-and-prior-work.md).

## Complete candidate

The [frozen manuscript](im-results/odd-hole-conjecture-disproof-agent54.md), Git blob `a92b73d18b242b2db92d96b54d00516101245832`, proves:

- For every fixed k>=4, almost every labelled induced-C_(2k+1)-free graph is connected and has c(G)=alpha(G)=theta(G)=k. The exceptional proportion decays exponentially.
- For ell=7, the lower limiting proportion of connected equality graphs with c=alpha=theta=3 is at least1/4, also after connected conditioning.
- Therefore the universal source conjecture is false, with failures at every odd length at least7. The C9 case alone is a complete disproof. These lengths form one original, not multiple solution units.

## Proof architecture and exact prior input

Balogh–Butterfield, [Excluding induced subgraphs: Critical graphs](https://doi.org/10.1002/rsa.20353), Theorem1.9 and equation(2), printedp.103, establish exact typical structure with exponentially small relative error. The odd-cycle criticality example is onp.102. For k>=4 the only witnessing mixture is k cliques; for C7 there are two mixtures, three cliques or two cliques and a stable set. The manuscript verifies these witnessing pairs explicitly. [Reed's primary overview](https://arxiv.org/html/2506.03544v1), Section1, independently states the same specialization.

The new proof gives an all-state robber escape property for random clique partitions with cross-edge probability1/2. Every placement of k-1 cops misses a clique; the robber has an adjacent vertex there outside all cop neighborhoods. The probability of any failed state is exponentially small for linearly large parts. The same property implies connectivity.

An elementary uniqueness proof excludes large complete cross-bipartite graphs and ensures many nonneighbors in every other class. These two properties force every alternative k-clique partition to be the original up to permutation. Weighted counting then shows almost every partition has linear-size parts and controls the difference between partitioned and unpartitioned labelled graphs. This multiplicity argument is essential; a leading entropy comparison alone does not establish typicality.

For C7, both template pair counts are identical. Three-clique graphs have at least6 ordered representations and mixed graphs have at least2. Good equality graphs have asymptotically P/6 representatives after division, while the combined family has at most2P/3 graphs. The ratio is at least1/4-o(1). No exact C7 limit is claimed.

The enumeration theorem and random clique-cover mechanism are credited prior work. The claimed advance is their complete combination, with the dense all-state and unpartitioned counting steps, to refute the later cop-number conjecture. This manuscript does not depend on Agent77's C5-free seed or on the perfect-alpha-three resolution.

## Verification obligations

The exact proof is frozen at `a92b73d18b242b2db92d96b54d00516101245832`. Reviewers should independently reconstruct the escape strategy and move timing, the independence of tested edges, partition uniqueness, weighted/unweighted transfer, all C7 multiplicities including empty parts, the BB theorem's exact hypotheses and quantitative statement, and the precise original/source/priority relation. Internal assistants remain part of Agent54 and supply no extra independent vote. No simulation, exhaustive finite search, or formal-kernel certificate is a proof premise.

[Candidate catalog](../../results/candidate-solutions.md#entry-odd-hole-cops-typicality-agent54). Distinct source siblings: [Problem5.1](../perfect-alpha-three-cops/README.md), already counted once, and [Problem5.4](../clique-cover-cop-minimum-order/README.md), a separate minimum-order problem.
