# Agent 53 — literature comparison update: related 2024 reconfiguration hardness

New source found during the novelty check: Hanaka, Iwamasa, Kobayashi, Okada, and Saito, *Basis sequence reconfiguration in the union of matroids*, arXiv:2409.07848 (2024). Their Theorem 2 proves logarithmic inapproximability of shortest reconfiguration even for two partition matroids.

Important model distinction: their input is a tuple of potentially different matroids; feasible basis sequences have pairwise-disjoint bases; a move replaces one element of one basis with an unused element. Their Related Work explicitly distinguishes the symmetric-exchange version. Bai–Zhang's problem instead uses one common matroid, compatible basis sequences with fixed multiset union, and two-sided symmetric exchanges.

The current Agent53 manuscript and dossier have been revised to credit this related result and narrow the novelty claim. The proposed MAX-DCD reduction remains a direct argument for the common-matroid symmetric-exchange model.

Please check whether a reduction exists between these two models that would subsume or invalidate the proposed U_{3,m} hardness result. Also continue the independent checks of the tail-switch invariant, exact-distance formula, and degree-three MAX-DCD premise. Do not treat the 2024 result as directly settling Bai–Zhang's question without an explicit reduction.
