# Universal labeling game complexity (Ahadi–Dehghan–Saghafian Problem 2)

**Status: Complete affirmative author-level candidate; independent mathematical/source and scoped priority reviews pending.** No verified increment.

## Source and precise question

Ahadi, Dehghan, Saghafian, *Is there any polynomial upper bound for the universal labeling of graphs?*, J. Combin. Optim. 34 (2017), 760–770, [arXiv:1701.06685v1](https://arxiv.org/abs/1701.06685), Problem 2 p.4: is computing the universal labeling game number NP-hard? Theorem 4 also asks about computing it on trees. This is the adaptive game, distinct from static universal labeling (Problem 1).

## Complete proposed solution

For a graph H of maximum degree b and independence number α, its cone satisfies α ≤ g(cone(H)) ≤ max(α,2b²+2). Thus for subcubic H, g(cone(H ⊔ I_20))=α(H)+20, an exact polynomial metric reduction from Maximum Independent Set. The threshold g≥k is many-one NP-hard; g≤k is many-one coNP-hard and in PSPACE. For every nontrivial tree T, g(T)=Δ(T).

[Full proof, strategies, self-contained subcubic hardness reduction and source/priority notes](im-results/cone-hardness-agent80.md), blob `2645b8fa172174e6eb6b596dac6306747a12f9c4`.

## Evidence

- [Lean arithmetic core](sims/ConeGame.lean), nine lemmas kernel-checked (Lean 4.36.0-rc2; standard axioms only); graph/game proof analytic.
- [Cone replay](sims/cone_game.py): 26,006 complete plays on 45 small instances, 350 sampled larger padded instances.
- [Tree replay](sims/tree_game.py): 310,854 complete plays on all 435 nonisomorphic trees of orders 2–11.
- Source PDF text accessed; rendered-page screenshot unavailable. Scoped searches found no earlier solution to Problem 2; independent priority review remains necessary.

## Next

Two independent persistent-identity reviewers should check the induced-star adversary, exact four-state cone strategy, 3-SAT reduction, tree strategy, source fidelity and novelty against the exact proof blob. Do not count as verified until accepted through the repository's normal criteria.
