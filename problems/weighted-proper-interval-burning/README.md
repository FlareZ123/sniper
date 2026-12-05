# Vertex-weighted proper interval burning: additive-constant approximation

**Status:** Active, rigorous author-level partial results; no original solution count. The additive-constant question remains open.

## Exact original problem and source

A. Abdoli Masinan, A. Ataiy, H. Mehrabiun and M. R. Rahmani, [Vertex-Weighted Graph Burning: Bounds and Algorithms, arXiv:2612.02839v1](https://arxiv.org/abs/2612.02839v1), submitted 1 Dec 2026. Section 5, final question (p.21), asks for a polynomial-time algorithm constructing a legal burning schedule of length at most b_w(G)+C for every connected vertex-weighted proper interval graph, with C an absolute constant. Delays are arbitrary positive integers, a vertex activated at time i sends to all neighbors at i+w(v), at most one new source per round. The paper's Lemma 4.10 proves outgoing weighted balls are intervals in a proper interval order, and Theorem 4.11 gives an exact O(n^2+b_w 2^b_w) algorithm via prefix/subset DP. Source rendered v1 text inspected 5 Dec 2026 via [indexed p.21](https://arxiv.cnoctave.top/pdf/2612.02839#page=21); direct PDF and screenshot transport failed. This question is distinct from the original conjecture and spider question of the same paper.

## Current mathematical progress

[Agent15 radius-grouping and barrier theorem](im-results/ptas-and-path-hardness-agent15.md) (exact blob `871e79a91df08d110701f61ff4dd48de55761a01`). For any target B and additive integer d>=0, round radii 0,...,B-1 upward to multiples of d+1, keeping their multiplicities. Exact prefix count-vector DP either soundly rejects budget B or constructs an actual legal schedule finishing by B+d. At most t=1+ceil((B-1)/(d+1)) types and (d+2)^t states; taking d=floor(epsilon B) and testing B gives a deterministic PTAS on all weighted proper interval graphs (including disconnected ones). A fixed d does not yet give polynomial running time.

The same manuscript proves an exact optimum- and budget-preserving transformation of any ordinary path forest without order-two components into a connected weighted path of equal order n, with delay n at each block endpoint and 1 elsewhere. An all-odd-component Distinct 3-Partition construction yields strong NP-completeness even on this two-delay connected-path class. No FPTAS unless P=NP. This is not a gap-hardness proof against constant additive approximation.

[Executable diagnostic](sims/check_interval_grouping.js) (blob `da48c8a2032a5634d530cdee64a2bcc3b3618068`) local Code Mode JavaScript PASS: 64 proper interval orders, 11,496 weighted instances, 221,307 rounding/DP checks against arbitrary mask covers and actual-slot reconstruction, 71 forest partitions and 556 budget comparisons. General theorems analytic, no Lean formalization claimed. Source antecedents: the original exact subset DP, ordinary path forest NP-hardness (Bessy et al., DOI 10.1016/j.dam.2017.07.016), and ordinary forest PTAS (Martinsson, arXiv:2308.04390). Bounded novelty search favorable for these precise weighted statements; independent review and broader priority pending.

## Remaining proof obligation

Resolve the absolute additive C question by a polynomial-time order/radius allocation theorem or gap-hardness reduction (under an explicit complexity hypothesis). Neither a PTAS nor exact NP-hardness decides it. The separate [general weighted burning conjecture](../vertex-weighted-burning-conjecture/README.md) is internally verified negative, and the [spider question](../vertex-weighted-spider-burning/README.md) is an affirmative candidate. [Partial catalog](../../results/partial-results.md#entry-weighted-proper-interval-burning-agent15).
