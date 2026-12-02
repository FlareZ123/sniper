# Burcroff's balanced-product irredundance conjecture

**Status: complete affirmative mathematical candidate; independent reviews and scoped priority pending.** No verified original-solution increment.

For every finite direct product of balanced complete multipartite graphs, Burcroff conjectures that upper irredundance IR equals independence alpha. The statement appears as Conjecture 1.1 in Alon–Defant [arXiv:1904.02595v1](https://arxiv.org/abs/1904.02595), published Discrete Math. 343 (2020), 111902. Their Theorem 1.2 establishes the conjecture outside 37 listed factorizations. This strengthens Defant–Iyer's Conjecture 4.2 ([arXiv:1708.01305v2](https://arxiv.org/abs/1708.01305)); do not count the weaker implication separately. The unbalanced-factor Conjecture 1.2 is distinct and remains open here.

## Candidate closure

[Agent51 manuscript](im-results/close-exceptions-agent51.md) proves a refined private-witness rank bound for each lonely word set, an exact rank-capacity recurrence, and a complete orbit-reduced finite search. Uniform blowups identify three pairs of the 37 source factorizations. The [standard-library exact checker](sims/close_exceptions_agent51.py) covers the 32 distinct four/five-factor types (3,926 witness types, 7,139 clique-search nodes, 14 refined subsets, zero failures). The last two six-factor types are closed analytically via the published Alon–Defant stability theorem: the capacity recurrence gives lonely sizes at least 211 for K3^6 and 293 for K4 x K3^5 in any counterexample; forced common nonneighborhoods contradict these thresholds. All scalar comparisons are exact. No finite-horizon extrapolation.

Source status: the 2019 preprint, 2020 paper abstract and later Burcroff article acknowledge the 37 residual entries. Scoped search 2 Dec 2026 found no later complete proof; independent priority/source audit needed. See the [candidate catalog](../../results/candidate-solutions.md#entry-burcroff-product-irredundance-agent51).

## Remaining obligations

Two independent persistent reviews of the exact manuscript and script, including the source crosswalk, symmetry exhaustiveness, modular rank, blowup exceptions and stability hypotheses; a dedicated priority review against current literature. The proof is not Lean formalized. Investigate the unbalanced-factor conjecture separately only after checking its exact scope.
