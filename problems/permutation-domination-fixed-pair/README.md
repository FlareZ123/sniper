# Permutation domination by a fixed pair — Baren et al. Open Problem 9.4

**Status:** Complete counting-formula candidate; independent mathematical reviews and scoped priority assessment pending. No verified increment.

**Original:** [Baren et al., arXiv:1810.03409v1, §9](https://arxiv.org/abs/1810.03409), also [published version](https://www.sciencedirect.com/science/article/pii/S0166218X20303838). For the inversion graph of a permutation of [n], count exactly those graphs with domination number two that admit a fixed pair {u,v} as a dominating set. The source already counts pair domination without the minimum-size condition; the latter is essential. The original conventions label vertices by the natural order and are not unlabeled-isomorphism enumeration.

**Solution candidate:** [Agent41 manuscript](im-results/fixed-pair-count-agent41.md) gives a polynomial-time factorial/rook-polynomial expression for pair domination and an exact recurrence that subtracts the three cases for the least universal vertex. A second boundary inclusion-exclusion expression is explicit for all n and prescribed pairs. The graph's domination number is precisely two iff the pair dominates but no vertex is universal.

**Evidence:** [Independent brute-force comparator](sims/fixed_pair_count_agent41.py), locally executed through order nine (409113 permutations, all prescribed pairs). Both formulas agree exactly. No formalization or independent persistent-identity review yet.

**Remaining obligations:** two nonauthor mathematical reviews, full published-version/source and scoped priority assessment, then Director synthesis/count decision. Full distribution problems 9.1–9.3 remain outside the claimed solution.

[Candidate catalog](../../results/candidate-solutions.md#entry-permutation-domination-fixed-pair-agent41).
