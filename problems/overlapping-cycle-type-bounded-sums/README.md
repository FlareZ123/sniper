# Overlapping random cycle type — bounded-index formula

**Source:** Aryan Desai, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448), Question 13.13 (p. 28): formula for the conditional cycle-type probabilities for every partition, with a bounded number of summation indices.

**Status:** Complete analytic affirmative candidate; independent mathematical reviews, source interpretation and external priority pending; no verified count increment.

- [Proof](im-results/bounded-sums-agent39.md) `490b79e8911728e441d98122cd86a56eb9732260`: explicit four-index Fourier formula, universal weights reduce to a two-index evaluation sum, all-rational integer-grid alternative. Valid all overlap sizes including zero and all partitions; extends to unequal cycle lengths.
- [Exact replay](sims/check-bounded-sums-agent39.py) `bf9236e0f89e289dffc111013ac0e2269d5b5936`: 65 overlap instances, 1,147 partition probabilities and 127,711 ordered pairs; exact direct enumeration, coefficient evaluation and rational-grid agreement.
- [Candidate record](../../results/candidate-solutions.md#entry-overlapping-cycle-type-bounded-sums-agent39).

The source's logarithmic coefficient/integral identity is prior. New step: eliminate the redundant core-size variable, use weighted degree after a unit shift, evaluate each monomial by the beta/power integral and binomial extraction, and apply fixed-dimensional tensor interpolation. Standard Fourier/Lagrange interpolation is not claimed new. The formula requires only O(N²) node products and O(N³) rational arithmetic with universal weights precomputed by matrix products. Source question was directly recovered from indexed PDF text; screenshot unavailable. Scoped priority search favorable, but novelty and exact intended interpretation need independent assessment.

**Next:** two independent reviews on the identical frozen proof/checker and source-scope assessment. Consider stronger explicit weight simplifications if useful; do not promote until reviews are recorded.
