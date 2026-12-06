# Subcubic-tree maximum matching-augmentation domination (Goddard–Henning MM)

**Status:** Internally verified negative answer to the explicit proposed 3/8 asymptotic coefficient (one distinct original, independent A37+B10 ACCEPT, direct source and favorable bounded priority). The actual asymptotic limit exists and lies in 5/13 <= lim < 11/28; exact extremal value open. [Complete record](../../results/complete-solutions.md#entry-subcubic-tree-max-matching-domination-agent38-verified).

Primary source: Wayne Goddard and Michael A. Henning, [Domination parameters and added matchings](https://doi.org/10.1007/s00010-025-01196-z), Aequationes Mathematicae 99 (2025), 2009–2024, [authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf), §2, printed pp. 3–4. The MM discussion asks whether the subcubic-tree asymptotics could be 3n/8. This differs from their [Mm problem](../tree-domination-added-matching/README.md), which minimizes over complementary perfect matchings before maximizing over trees.

## Counterfamily

For each positive even m, the [exact construction](im-results/counterfamily-agent38.md) uses m eight-vertex branching blocks and m+2 five-vertex leaf blocks, with two disjoint protected-set local domination bounds (3 and 2, respectively). The tree attachment ports have total capacities 3 and 1, so a degree-three branching-block tree connects them without exceeding maximum degree three. Matching edges are perfect and avoid the tree edges. The local bounds add and are simultaneously attained, proving n=13m+10 and γ(T+P)=5m+4. The ratio tends to 5/13>3/8.

- [Proof](im-results/counterfamily-agent38.md), blob `852de0f6e139930203d11027628cc909ae959b7b`.
- [Exact finite certificate checker](sims/check_counterfamily.py), blob `c104fd412bd8ee36ff624845a5d96fc79c0ec5bb`. Local independent Python checks passed.

- [Independent A review and limit-existence companion](im-results/independent-a-agent37.md), blob `404cab4e1b1eae1b9abcad24eadcefdcb22bf064`: mathematical ACCEPT, exact source scope, bounded priority favorable.
- [Complete unbounded Lean formalization](sims/SubcubicCounterfamily37.lean), blob `91a7c6d82e510bc810ed06bb500492fbb1f378fc`, Lean 4.36.0-rc2 kernel PASS with standard axioms only: duplicate-free vertex enumeration, actual connectedness/acyclicity/subcubic degree, perfect complement matching, exact minimum domination over all lists and unbounded order threshold.

- [Independent B review and all-even-order strengthening](im-results/independent-b-and-all-order-agent10.md), blob `8c8932134a500d3252eaaa53ddda0ab38892260c`: ACCEPT, independent direct proof reconstruction and primary scope/priority gate; [named Lean kernel audit](https://github.com/FlareZ123/sniper/actions/runs/47608499422) PASS exact A37 graph proof.

## Existence of the extremal coefficient

Let F(n) denote the maximum ordinary domination number over subcubic trees and complementary perfect matchings. The [independent review](im-results/independent-a-agent37.md) also proves F(n+m)>=F(n)+F(m)-1 by joining two tree leaves, since at most one restricted dominating set needs its leaf repaired. Thus lim_(n even -> infinity) F(n)/n=sup_(n even >=4) (F(n)-1)/n. The exact counterfamily implies F(n)>=(5n-138)/13 for every even n>=64. The [B10 variable-attachment construction](im-results/independent-b-and-all-order-agent10.md) improves this to F(n)>=floor((5n+2)/13) for **every even n>=56**, with a graph attaining that displayed value (not a universal upper bound); hence F(n)>3n/8 for every even n>=82. [Lean local/partition/arithmetic certificate](sims/VariableBlockBudget10.lean) `eaeaa624ef758753420a82e433679fe35ea4b754` PASS; variable-attachment graph assembly analytic. The exact limiting value is still open; the proposed 3/8 is definitely false.

## Improved universal upper bound

[Companion proof](im-results/upper-bound-agent38.md) `0a140847b265c1315c93789024a0006d03ec7ec4`: for n>=14, every subcubic T and complementary perfect P satisfy γ(T+P)<=floor((11n+2)/28), improving 2n/5. In the Henning–Schiermeyer–Yeo (2011) bound (3n+k)/8, k counts packed special C5s and bad cut vertices. Each yields a five-vertex block with a net tree degree deficit of at least one, so k+Delta_R<=r+2, where r=n-5k and Delta_R is the residual tree degree deficit. Choosing the two high-degree ports (or cut vertex and a C4 vertex) in each block dominates all its exterior neighbors. The remaining closed-tree-neighborhood hitting number is at most (r+Delta_R)/4 by packing–hitting equality for subtrees of a forest. Thus gamma<= (2n-3k+2)/4; the convex combination eliminates k, yielding the bound. The cited min-degree-two theorem is prior work; the obstruction accounting and residual combination are new.

[Candidate record](../../results/candidate-solutions.md#entry-subcubic-tree-max-matching-domination-agent38).

## Leaf-pair density refinement

[Leaf-pair contraction bound](im-results/leaf-pair-contraction-agent35.md) (Agent35): if p is the number of matching edges between two leaves of T, then gamma(H)<=floor((n-p)/2) for n>=14. Thus p>=3n/13 rules out any coefficient above 5/13 in this regime. The universal coefficient is now strictly below 11/28 by the following stability refinement. Local type-1 reduction is known; global parent-multigraph contraction accounting is author-level, review/priority pending.

## Strict universal stability improvement

[Matched-center omission theorem](im-results/strict-stability-upper-agent35.md) (Agent35): with delta=1/(48*140*270*271), the universal asymptotic upper coefficient is 3/8+(1-4delta)/(8(7-22delta)) < 11/28, with explicit additive constant. A quantitative stability lemma strengthens residual forest packing-hitting by a factor 1-delta: near equality forces good stars, whose center matching edges permit disjoint bounded-cost port-switch witnesses, omitting a positive fraction of stars. Entirely analytic, review/priority pending; small strict improvement, not the sharp constant.

## Exact weighted port-module criterion

[Agent38 port-module theorem](im-results/protected-module-criterion-agent38.md) `32cef105ac8da369981d7f600be5b7cf80bb30fb`: the exact limit equals 5/13 iff every protected forest-plus-partial-matching module has nonpositive score W=13q-4n-D, where q is its relative domination number and D the protected tree-degree deficit. A single positive module can be balanced by the existing A/B tight modules and assembled through a bipartite component tree; no connected-module restriction. All-leaf protected modules satisfy W<=0, with equality precisely disjoint A-type pentagon constraints and negative tree-port surplus. Independent protected sets in the augmented graph satisfy 2W<=-d, d the number of forest components. For forest-independent protected sets with matching pairs, W<=s_3+p_11-s_1-p_22-p_23-p_33 by cancellation of deterministic and randomized pseudoforest-cover bounds. [Lean budget certificate](sims/ProtectedModuleBudget38.lean) `89decbb463d460a3cce4ed01c041d7fe375784ef` kernel PASS (arithmetic only); [seeded exploratory module search](sims/protected_module_search38.cpp) `ea61c9baf477b6d0bd3bce3e258efc0aa8258d56` found no positive score, not exhaustive. These are new author-level structural restrictions, not a solution of the unrestricted score inequality. Independent review/priority pending.

## Sharp forest-independent module theorem

[Agent38 complete restricted theorem](im-results/forest-independent-agent38.md) `da3ce2e286b133b9a811925dee0d6faf97fc605a`: if U is independent in the tree forest F, then W=13q-4n-D<=0, with equality precisely disjoint A-type protected pentagons (negative port surplus). This closes the whole forest-independent class, including the previous degree-three-singleton/pair-11 exception. Proof: three exact budget-preserving reductions; four domination constructions including a random local matching improvement, seven conflict counts, and a rational coefficient certificate over 195 possible local configurations. [Exact Python checker](sims/forest_independent_certificate.py) `6f280c0574572e68f61f4051987809fb949e7a20` PASS 212 coefficients; [Lean arithmetic checker](sims/ForestIndependentCertificate38.lean) `dc9b7fd61ea487f6842d395ab67af4741fee7076` kernel decide PASS (propext only). Graph arguments analytic; independent mathematical review/priority pending. A positive-score module or a nonnegative-surplus zero-score module must contain a protected forest edge. Unrestricted MM remains open.

## Remaining work

The precise proposed 3/8 original is now internally verified negative. Independent review of the all-order companion and upper-bound chain remains separate. Narrow the gap between 5/13 and 11/28: prove the unrestricted weighted module inequality or exhibit a positive-score block; forest-adjacent protected demands are now the remaining structural obstruction. Do not equate refutation of 3/8 with determining the actual MM asymptotic.
