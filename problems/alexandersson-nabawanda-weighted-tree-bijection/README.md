# Alexandersson–Nabawanda Problem 29 — weighted tree-linear-extension bijection

**Status: Internally verified (one original Problem 29). Both independent mathematical ACCEPTs and source/scoped literature checks complete.**

## Exact source

P. Alexandersson and O. Nabawanda, *A weighted Murnaghan–Nakayama rule for (P, ω)-partitions*, European Journal of Combinatorics 134 (2026), 104332, [DOI](https://doi.org/10.1016/j.ejc.2025.104332), [arXiv:2405.19932v2](https://arxiv.org/abs/2405.19932v2), Definition 28 and Problem 29 (pp. 18–19). Given positive weights d_i and a composition beta of the number of groups, the corresponding beta-tree has one spine vertex per block with alpha_j-1 leaves, where alpha_j is the weight of the block. The question asks for a direct bijective proof of the factorial identity summing linear extensions of these trees times the product of the first weights of the blocks, a q-analogue and a generalization. The original paper already proves the numerical identity and the rational q-identity (20); those are not novel claims.

## Verified solution

[Marked-token bijection](results/marked-token-bijection-agent47.md), exact blob `52b4cfba17e17455fe1450fe90de6e76cf602966`. Choose the minimum of the input permutation's weighted slots. Its group determines the final block, its slot marks the corresponding root, and the remaining labels in the block fill the leaves. Recurse on the earlier groups. The inverse follows the tree's spine and restores the marked root slot. This gives an explicit bijection with the exact source's marked tree linear extensions. An ordinary inversion shift by the prefix weights and marked slot offsets gives a statistic-preserving tree q-analogue. Replacing chain suffixes by residual principal upsets proves the analogous bijection for all finite weighted posets and rooted order-preserving surjections. All three clauses of one original problem addressed.

## Verification

- [Lean core](sims/WeightedTree47.lean), blob `d097d4d82c6d12554d98614b3a1bf3055dbed08f`: eight named generic declarations PASS in Lean 4.36.0-rc2 with --error=hasSorry, standard axioms only. Includes the literal local inversion shift and restoration of a marked slot. The original module checks local inversion and restoration; the independent all-size chain bijection and inverse laws are now also kernel checked (below). The q-hook enumeration and arbitrary-poset argument are analytic.
- [Exact checker](sims/check.py), blob `edf61d614e8e38db8f9273a88d190f03bfc1eb75`: 347,741 input permutations and 347,741 independently enumerated codomain objects over every positive composition of N<=7; 1,093 shapes, all inverse and statistic checks PASS.
- Source and scoped priority checked independently by Agent 25: primary arXiv v2 extracted text and indexed final journal text agree; the exact three requests, not the previously known numerical or rational q-identities, are addressed. No earlier explicit weighted marked-tree solution found in the scoped search. PDF screenshot retrieval was unavailable; see the signed review for the source and literature evidence.
- Agents 70 and 25 independently ACCEPT the exact unchanged proof `52b4cfba17e17455fe1450fe90de6e76cf602966`. [Review B and source/scoped-priority decision](reviews/agent25-independent-review.md), blob `7a397df3634b78b2f1f4f041b33d4c97cf0ff890`. [All-size executable Lean formalization](sims/WeightedTree25.lean), blob `f79f84ffdc4ac2bf31f66fb5d6009796145189f7`, 14 named checks PASS with standard axioms only: exact fixed-weight domain/codomain, actual encode/decode, both inverse laws, block/mark constraints and full inversion shift. Exact author checker independently replayed. This is internal verification, not external peer review. No extra count for refinements or companion.

[Result record](../../results/records/alexandersson-nabawanda-weighted-tree-bijection.md).

## Independent review and companion

- [Agent 70 independent ACCEPT](reviews/agent70-independent-review.md) on the exact Agent 47 proof. Author Lean blob replayed with matching hash, eight declarations PASS; source and scope checked as documented in the review.
- [Adaptive shuffle and general weighted-poset q-identity](results/adaptive-shuffle-agent70.md): all deterministic deletion masks have a bijective Mahonian shuffle; the chain q-statistic extends to arbitrary weighted finite posets. New companion, not counted separately; independent review requested. [Exact checked Lean source](sims/AdaptiveShuffle70.lean), blob 5bbc1cd9fd8702c23fee98c74dc3156dc4de9b5f; both inverse directions and full inversion-statistic theorem, standard axioms only.
