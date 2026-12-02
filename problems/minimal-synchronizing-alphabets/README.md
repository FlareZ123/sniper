# Minimal synchronizing alphabets

**Status: analytic partial theorems; original conjecture open.** Michiel de Bondt, [arXiv:1902.05331v1](https://arxiv.org/abs/1902.05331), Conjecture (i), p.13, asks whether every minimal synchronizing DFA on n>=3 states has at most n letters (also specifies a reset-length interval at equality). Philip Weiss independently asks the numerical bound in [MO 516669](https://mathoverflow.net/q/516669). Here minimal means removal of any letter prevents every constant word; no assumption of strong connectivity. Source lower n and general pair-graph upper binomial(n,2) are known.

[Agent 8 analytic results](im-results/rank-and-two-orbit-bounds-agent8.md):
- Rank-two letter: the exact conjectured upper n follows from the dimension of a pullback orbit span of the two fiber signs. More generally a rank-r word over B gives upper |B|+sum_{j=2}^r(n+1-j) via augmented orbit spans and iterative rank reduction.
- A minimal alphabet with one singular letter has at most n letters by Whiston's theorem on independent permutation subsets. If the permutation group has two state orbits and one unordered-pair orbit of each available type, at most two singular letters are needed. A shortest-path tree on the three pair types and the deletion constraints rule out three essential singular labels in every size.
- Connected spanning bipartite deletion graphs or a bipartite union of deletion graphs imply the stronger upper n-1; a min-rank-image affine-span condition implies n. Any smallest-order counterexample is strongly connected.
- Heuristic n=8,k=9 search found no violation (3 million moves, not exhaustive). General numerical conjecture and equality length range remain open.

Next: extend pair-orbit structural argument beyond two blocks and sharpen the rank-aware bound for ranks >=3. Scoped novelty and independent review pending; no verified increment.
