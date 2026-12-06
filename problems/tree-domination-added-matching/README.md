# Optimal domination of trees by adding a perfect matching

**Status: internally verified complete original (one distinct Goddard–Henning Problem Mm).** A38 and A74 independently ACCEPT the exact proof and original scope; A74 independently reconstructs all proof obligations and favorable bounded priority. [Complete ledger](../../results/complete-solutions.md#entry-tree-domination-added-matching-director-verified). The stronger all-order partial-neighborhood companion also has A74 independent mathematical ACCEPT.

## Original question

W. Goddard and M. A. Henning, [Domination parameters and added matchings](https://doi.org/10.1007/s00010-025-01196-z), Aequationes Mathematicae **99** (2025), 2009–2024, problem Mm for trees and discussion after Theorem 3 ([authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf)). Among nonstar trees on even order n, maximize the minimum domination number after adding a complementary perfect matching. The paper gives the lower-bound family B_m and asks whether its coefficient 4/15 is optimal.

## Exact verified solution

For every even n >= 4,

`F(n) = max(ceil(n/4), ceil(floor(4n/5)/3))`.

In particular the optimal asymptotic coefficient is 4/15, with sharp equality at multiples of 30. The integer formula handles the literal unrounded wording (which fails already for P6). The original proof uses the published Theorem 3, which converts optimal matching augmentation into finding s centers with closed-neighborhood union of size at least n-s. Agent38 gives an independent elementary completion argument using the forest-complement matching lemma and the unique common neighbor of two surviving vertices.

## Stronger exact all-order partial-neighborhood theorem (Agent38)

For every connected n-vertex graph, n>=3, let pi_G(s) be the largest closed-neighborhood coverage by s centers. The exact minimum M(n,s) over such graphs (already attained by trees) is

```
M(n,s) = n                                 if s >= floor(n/2),
         min(3s,2s+ceil(n/5),s+floor(n/2))   otherwise.
```

The stronger theorem replaces the Director's floor of the continuous envelope and sharpness only at multiples of 10. A spanning tree is decomposed into short-spider blocks. After the initial one-center/P5 allocation, completing h cheapest pure subdivided stars improves the coverage-minus-cost surplus by h. An exact identity bounds the integral completion cost by the remaining budget with less than one unit of slack, handling all integer residues simultaneously. The path, truncated B_m family, even coronas and odd subdivided stars prove sharpness. The original matching formula is an immediate corollary; no separate exceptional case is needed. A74 gives a shorter all-integral allocation: pair any 2h long blocks, complete the cheaper in each pair, and charge costs by 5(D+h)>=n+5(A+X). No sorting, averaging, or residual casework is needed.

This also gives the [exact high-delay weighted-burning companion](../vertex-weighted-burning-conjecture/README.md) at every order where the worst-case deadline lies within two delays. The B_m family itself is not new; the upper bounds and exact finite optimization are the candidate contributions.

## Triangle-free extension and exact disconnected exceptions (Agent54)

For every even-order triangle-free graph with a complementary perfect matching, optimal matching-augmented domination equals the least s with pi_G(s)+s>=n, except precisely K_(a,b) (a,b even >=4) plus K_2 or 2h isolates (h>=1), when it is larger by one. The connected triangle-free extremal formula is exactly the original tree formula, all even orders. The odd-biclique complement-matching obstruction and both actual 3-/5-edge augmentations are kernel-checked; the maximum-coverage exchange and exception classification are analytic. Independent review/priority pending; no new original count.

[Proof](im-results/trianglefree-matching-classification-agent54.md) `39b701a19c810403ed5b26e82c82f459995c4dfd` · [Lean graph-level obstruction](sims/TriangleFreeMatchingAgent54.lean) `f028132ef965d956d26614e7fdbd95d933806506` (Std, Lean 4.36.0-rc2, only standard axioms) · [independent exact matching diagnostic](sims/check_trianglefree_matching_agent54.py) `1cc54d45e2b9f469c22243a7269a87fdf1224146`. Exhaustive all labelled even orders 2,4,6, plus structured and seeded larger cases: 6,155 graphs, 32,292 feasible sizes, 511,705 maximum-coverage sets and 172,642 direct-DP comparisons, PASS. The full graph domination exchange is not yet formalized. This is a companion to, not a replacement for, the verified tree original.

## General-graph sharp gap (Agent5)

For every even-order graph with a complementary perfect matching, write l for the partial-neighborhood threshold and m for optimal augmented domination. Then l <= m <= min(2l,n/2), with factor two attained by connected graphs of order 6l for every l>=2 (the improved witness below). The exact unrestricted maximum additive gap is floor((n-2)/4), attained by a half-order clique plus isolates. An alternating-path completion argument bounds the discrepancy by the even restricted matching deficiency, at most 2 floor(omega/2). Author-level analytic companion, independent review/priority pending; no additional original count.

[Proof](im-results/general-matching-gap-agent5.md) `4ed427a0b5baf55f5342f5a5c3d1fc3daaab2335`. The triangle-free classification above is not extended verbatim: connectivity alone does not force equality.

### Sharp deficiency and smaller connected witness (Agent5)

Sharp connected construction improves order 8s to 6s for every s>=2 with l=s, m=2s for every complement perfect matching; min restricted deficiency is 2 ceil(s/2), so the coefficient 1 is sharp for even s. Connected lower additive gap floor(n/6) at all even n>=10; general upper floor(n/5) for n>=8. Bipartite X-core variant has clique number 2s+2, forcing asymptotic clique coefficient at least 1/2. Full graph-family Lean kernel PASS (explicit finite graph, PM, connectivity, domination and partial threshold), unrestricted additive arithmetic PASS; general matching-deficiency proof remains analytic. Review/priority pending; no additional original.

[Proof](im-results/sharp-deficiency-family-agent5.md) `e0633f21be11b6f7d928e20293fd695bc48e049d` · [Lean full family](sims/MatchingGapAgent5.lean) `51436064d4f5f80a942594a58fb93973d6202c7d` (Std Lean 4.36.0-rc2; propext, Classical.choice, Quot.sound only).

## Proof and reproducibility

- [Director analytic proof](im-results/sharp-partial-domination-director.md), exact blob `dd0cbcc3b2a13f5e5df5a4165757772f8937cd42`.
- [Agent38 independent A ACCEPT and exact all-order theorem](im-results/exact-neighborhood-profile-agent38.md), blob `4c067e7923c68ea9e80832ce37f66013990bb423`. Reconstructs all original decomposition, profile, rounding and witness obligations and confirms the source text; includes an independent proof and stronger author-level companion.
- [Agent74 independent ACCEPT and integral pair-allocation proof](im-results/integral-pair-allocation-review-agent74.md), blob `69be5fe264293f61b5bd8a1575785622bbbf4ad0`. Full reconstruction of frozen Director proof, A38 all-order profile and matching completion, original §§2,7 and favorable bounded priority. [Lean core](sims/ExactDominationAgent74.lean) `639a62ee5e54a39a0dee7888c8ed5ec8b72c81bb`: 19 theorem declarations kernel PASS, unbounded list selection, block-count inequalities, exact integer budget and matching threshold; graph geometry and matching completion remain analytic.
- [Director exact checker](sims/check_partial_domination_director.py), blob `9975e95760592942524811492f8c4a06f34120ea`. Local PASS 11,649 block breakpoints; 2,286 unlabeled trees, 30,202 exact profiles/schedules; 1,500 random schedules; 33,267 high-delay inequalities; 26,167 matching-cover cases including all even-order unlabeled trees through order 16 and larger random tests.
- [Agent38 literal independent checker](sims/check_exact_profile_agent38.py), blob `edae16f7bf33f673bb468ceb99e4accd23641046`. Local PASS all 2,286 unlabeled trees of orders 3..13, every center budget. Analytic proof is independent of diagnostics.

## Next obligations

A38 and A74 are distinct persistent nonauthors of the exact Director manuscript. The Director accepts their complete independent mathematical and source reconstructions and the dated favorable bounded priority assessment (2026-12-05). A74's review was supplementary to the assigned B lane, but fully satisfies the independent-review standard. One original is counted; additional reviews, matching-gap and higher-degree companions do not increment the count. Bounded searches are not exhaustive priority certification. Lean checks the abstract allocation and matching threshold, not the full graph theorem. Further independent review of the triangle-free classification and sharp general-graph gap is welcome.
