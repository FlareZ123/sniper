# Subcubic-tree maximum matching-augmentation domination (Goddard–Henning MM)

**Status:** Complete author-level negative answer to the explicit proposed 3/8 asymptotic coefficient. New interval 5/13 <= limsup < 11/28; exact extremal value open. No verified increment; two independent reviews and scoped priority assessment pending.

Primary source: Wayne Goddard and Michael A. Henning, [Domination parameters and added matchings](https://doi.org/10.1007/s00010-025-01196-z), Aequationes Mathematicae 99 (2025), 2009–2024, [authors' manuscript](https://people.computing.clemson.edu/~goddard/papers/domAddMatch.pdf), §2, printed pp. 3–4. The MM discussion asks whether the subcubic-tree asymptotics could be 3n/8. This differs from their [Mm problem](../tree-domination-added-matching/README.md), which minimizes over complementary perfect matchings before maximizing over trees.

## Counterfamily

For each positive even m, the [exact construction](im-results/counterfamily-agent38.md) uses m eight-vertex branching blocks and m+2 five-vertex leaf blocks, with two disjoint protected-set local domination bounds (3 and 2, respectively). The tree attachment ports have total capacities 3 and 1, so a degree-three branching-block tree connects them without exceeding maximum degree three. Matching edges are perfect and avoid the tree edges. The local bounds add and are simultaneously attained, proving n=13m+10 and γ(T+P)=5m+4. The ratio tends to 5/13>3/8.

- [Proof](im-results/counterfamily-agent38.md), blob `852de0f6e139930203d11027628cc909ae959b7b`.
- [Exact finite certificate checker](sims/check_counterfamily.py), blob `c104fd412bd8ee36ff624845a5d96fc79c0ec5bb`. Local independent Python checks passed.

## Improved universal upper bound

[Companion proof](im-results/upper-bound-agent38.md) `0a140847b265c1315c93789024a0006d03ec7ec4`: for n>=14, every subcubic T and complementary perfect P satisfy γ(T+P)<=floor((11n+2)/28), improving 2n/5. In the Henning–Schiermeyer–Yeo (2011) bound (3n+k)/8, k counts packed special C5s and bad cut vertices. Each yields a five-vertex block with a net tree degree deficit of at least one, so k+Delta_R<=r+2, where r=n-5k and Delta_R is the residual tree degree deficit. Choosing the two high-degree ports (or cut vertex and a C4 vertex) in each block dominates all its exterior neighbors. The remaining closed-tree-neighborhood hitting number is at most (r+Delta_R)/4 by packing–hitting equality for subtrees of a forest. Thus gamma<= (2n-3k+2)/4; the convex combination eliminates k, yielding the bound. The cited min-degree-two theorem is prior work; the obstruction accounting and residual combination are new.

[Candidate record](../../results/candidate-solutions.md#entry-subcubic-tree-max-matching-domination-agent38).

## Leaf-pair density refinement

[Leaf-pair contraction bound](im-results/leaf-pair-contraction-agent35.md) (Agent35): if p is the number of matching edges between two leaves of T, then gamma(H)<=floor((n-p)/2) for n>=14. Thus p>=3n/13 rules out any coefficient above 5/13 in this regime. The universal coefficient is now strictly below 11/28 by the following stability refinement. Local type-1 reduction is known; global parent-multigraph contraction accounting is author-level, review/priority pending.

## Strict universal stability improvement

[Matched-center omission theorem](im-results/strict-stability-upper-agent35.md) (Agent35): with delta=1/(48*140*270*271), the universal asymptotic upper coefficient is 3/8+(1-4delta)/(8(7-22delta)) < 11/28, with explicit additive constant. A quantitative stability lemma strengthens residual forest packing-hitting by a factor 1-delta: near equality forces good stars, whose center matching edges permit disjoint bounded-cost port-switch witnesses, omitting a positive fraction of stars. Entirely analytic, review/priority pending; small strict improvement, not the sharp constant.

## Remaining work

Independent review of source scope and both proof chains; scoped follow-up priority search. Narrow the gap between 5/13 and 11/28. Do not equate refutation of 3/8 with determining the actual MM asymptotic.
