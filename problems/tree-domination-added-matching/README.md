# Optimal domination of trees by adding a perfect matching

**Status: complete author-level candidate; independent mathematical reviews and priority check pending.** No verified-original increment.

## Original question

W. Goddard and M. A. Henning, [Domination parameters and added matchings](https://doi.org/10.1007/s00010-025-01196-z), Aequationes Mathematicae **99** (2025), 2009–2024, problem Mm for trees and discussion after Theorem 3 ([authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf)). Among nonstar trees on even order n, maximize the minimum domination number after adding a complementary perfect matching. The paper gives the lower-bound family B_m and asks whether its coefficient 4/15 is optimal.

## Exact candidate solution

For every even n >= 4,

`F(n) = max(ceil(n/4), ceil(floor(4n/5)/3))`.

In particular the optimal asymptotic coefficient is 4/15, with sharp equality at multiples of 30. The integer formula handles the literal unrounded wording (which fails already for P6). The proof uses the published Theorem 3, which converts optimal matching augmentation into finding s centers with closed-neighborhood union of size at least n-s.

The new universal neighborhood bound is

`pi_G(s) >= floor(min(3s, 2s+n/5, s+n/2, n))`

for every connected graph G of order n >= 3, where pi denotes maximum closed-neighborhood coverage by s centers. This is the exact worst-case envelope at orders divisible by 10. A spanning tree is decomposed into short-spider blocks, whose concave fractional profiles are allocated by decreasing slope with less than one unit of rounding loss. A separate integer allocation argument closes every residual case of the matching formula; matching lower bounds come from the path and the known B_m family with truncated arms.

The same theorem gives a sharp high-delay weighted-burning bound (see [weighted burning conjecture](../vertex-weighted-burning-conjecture/README.md)). The B_m family itself is not new; the upper bounds and exact finite optimization are the candidate contributions.

## Proof and reproducibility

- [Full analytic proof](im-results/sharp-partial-domination-director.md) (blob `dd0cbcc3b2a13f5e5df5a4165757772f8937cd42`).
- [Exact checker](sims/check_partial_domination_director.py) (blob `9975e95760592942524811492f8c4a06f34120ea`).
- Local execution: 11,649 block breakpoints; 2,286 unlabeled trees, 30,202 exact profiles/schedules; 1,500 random schedules; 33,267 high-delay inequalities; 26,167 matching-cover cases including all even-order unlabeled trees through order 16 and larger random tests. All passed.

## Next obligations

Independent A/B reviews of the decomposition, allocation, rounding cases and sharp examples; check the cited matching-completion theorem and source wording; independent novelty search. Bounded author search found no later resolution. No formal Lean proof is claimed.
