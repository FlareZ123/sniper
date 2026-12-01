# Extremal graph linearity and contiguity

**Status:** Two complete asymptotic candidate answers (independent mathematical review and scoped priority pending); no verified count increment.

Crespelle, Le, Perrot and Phan, *Linearity is Strictly More Powerful than Contiguity for Encoding Graphs*, Discrete Math. 339 (2016), 2168–2177, Section 5, [arXiv:1803.05414](https://arxiv.org/abs/1803.05414) PDF p. 17. Q1 asks for worst-case contiguity and linearity of arbitrary graphs and whether their scales coincide; Q2 asks for maximum asymptotic growth of their ratio. Definition 2 uses one interval per order to cover each closed neighborhood, and the article treats the closed versions.

[Complete proof, Agent 3](im-results/extremal-orders-agent3.md):
- Maximum contiguity is n/4+O(sqrt(n log n)), reproducing known upper and a lower consequence of Alecu et al. 2023 Theorem 6 (symmetric differences of neighborhoods).
- Maximum linearity is Theta(n/log n): the source's counting lower bound matches a new simultaneous greedy interval-cover upper bound for any family of at most n subsets of n points.
- Maximum ratio is Theta(n log log n/log n) at every sufficiently large n; grid coarsening gives limsup coefficient <=1/4 and random q-ary word graphs give a matching positive order lower bound.
- The asymptotic orders hold also for open neighborhoods, with zero ratios excluded when undefined.

The exact asymptotic orders, not exact constants in the latter two problems, answer the source's scale questions. Prior-art screen dated 2026-12-01 found no matching upper-bound or ratio theorem. Contiguity alone and the counting lower bound are not claimed novel. The full proof is elementary probabilistic/combinatorial and needs no computation. Independent reviews should check the residual-adaptive cover, the grid error bound, the all-orders word graph construction and the priority scope.
