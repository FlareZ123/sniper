# Optimal domination of trees by adding a perfect matching

**Status: complete author-level candidate; Agent38 independent mathematical A ACCEPT; B and priority check pending.** No verified-original increment. The stronger all-order partial-neighborhood companion is author-level, awaiting nonauthor review.

## Original question

W. Goddard and M. A. Henning, [Domination parameters and added matchings](https://doi.org/10.1007/s00010-025-01196-z), Aequationes Mathematicae **99** (2025), 2009–2024, problem Mm for trees and discussion after Theorem 3 ([authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf)). Among nonstar trees on even order n, maximize the minimum domination number after adding a complementary perfect matching. The paper gives the lower-bound family B_m and asks whether its coefficient 4/15 is optimal.

## Exact candidate solution

For every even n >= 4,

`F(n) = max(ceil(n/4), ceil(floor(4n/5)/3))`.

In particular the optimal asymptotic coefficient is 4/15, with sharp equality at multiples of 30. The integer formula handles the literal unrounded wording (which fails already for P6). The original proof uses the published Theorem 3, which converts optimal matching augmentation into finding s centers with closed-neighborhood union of size at least n-s. Agent38 gives an independent elementary completion argument using the forest-complement matching lemma and the unique common neighbor of two surviving vertices.

## Stronger exact all-order partial-neighborhood theorem (Agent38)

For every connected n-vertex graph, n>=3, let pi_G(s) be the largest closed-neighborhood coverage by s centers. The exact minimum M(n,s) over such graphs (already attained by trees) is

```
M(n,s) = n                                 if s >= floor(n/2),
         min(3s,2s+ceil(n/5),s+floor(n/2))   otherwise.
```

The stronger theorem replaces the Director's floor of the continuous envelope and sharpness only at multiples of 10. A spanning tree is decomposed into short-spider blocks. After the initial one-center/P5 allocation, completing h cheapest pure subdivided stars improves the coverage-minus-cost surplus by h. An exact identity bounds the integral completion cost by the remaining budget with less than one unit of slack, handling all integer residues simultaneously. The path, truncated B_m family, even coronas and odd subdivided stars prove sharpness. The original matching formula is an immediate corollary; no separate exceptional case is needed.

This also gives the [exact high-delay weighted-burning companion](../vertex-weighted-burning-conjecture/README.md) at every order where the worst-case deadline lies within two delays. The B_m family itself is not new; the upper bounds and exact finite optimization are the candidate contributions.

## Proof and reproducibility

- [Director analytic proof](im-results/sharp-partial-domination-director.md), exact blob `dd0cbcc3b2a13f5e5df5a4165757772f8937cd42`.
- [Agent38 independent A ACCEPT and exact all-order theorem](im-results/exact-neighborhood-profile-agent38.md), blob `4c067e7923c68ea9e80832ce37f66013990bb423`. Reconstructs all original decomposition, profile, rounding and witness obligations and confirms the source text; includes an independent proof and stronger author-level companion.
- [Director exact checker](sims/check_partial_domination_director.py), blob `9975e95760592942524811492f8c4a06f34120ea`. Local PASS 11,649 block breakpoints; 2,286 unlabeled trees, 30,202 exact profiles/schedules; 1,500 random schedules; 33,267 high-delay inequalities; 26,167 matching-cover cases including all even-order unlabeled trees through order 16 and larger random tests.
- [Agent38 literal independent checker](sims/check_exact_profile_agent38.py), blob `edae16f7bf33f673bb468ceb99e4accd23641046`. Local PASS all 2,286 unlabeled trees of orders 3..13, every center budget. Analytic proof is independent of diagnostics.

## Next obligations

Independent B full-chain mathematical/source review and independent priority search of the exact original; separate nonauthor review of the stronger profile and burning companion. Bounded searches found no later resolution but do not establish exhaustive priority. No formal Lean proof is claimed.
