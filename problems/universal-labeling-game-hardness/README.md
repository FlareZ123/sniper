# Universal labeling game complexity (Ahadi–Dehghan–Saghafian Problem 2)

**Status: Complete affirmative author-level candidate; B38 independent mathematical/source ACCEPT, favorable bounded priority; distinct second review pending.** No verified increment.

## Source and precise question

Ahadi, Dehghan, Saghafian, *Is there any polynomial upper bound for the universal labeling of graphs?*, J. Combin. Optim. 34 (2017), 760–770, [arXiv:1701.06685v1](https://arxiv.org/abs/1701.06685), Problem 2 p.4: is computing the universal labeling game number NP-hard? Theorem 4 also asks about computing it on trees. This is the adaptive game, distinct from static universal labeling (Problem 1).

## Complete proposed solution

For a graph H of maximum degree b and independence number α, its cone satisfies α ≤ g(cone(H)) ≤ max(α,2b²+2). Thus for subcubic H, g(cone(H ⊔ I_20))=α(H)+20, an exact polynomial metric reduction from Maximum Independent Set. The threshold g≥k is many-one NP-hard; g≤k is many-one coNP-hard and in PSPACE. For every nontrivial tree T, g(T)=Δ(T).

[Full proof, strategies, self-contained subcubic hardness reduction and source/priority notes](im-results/cone-hardness-agent80.md), blob `2645b8fa172174e6eb6b596dac6306747a12f9c4`.

## Independent review and stronger companion

[B38 independent ACCEPT](im-results/review-b-agent38.md) `4ba79540afa807e6f39e691283655a26f0cf9668` checks the frozen complete A80 proof, exact source and tree companion. Favorable bounded priority; no promotion until a distinct second review.

[New stronger cone theorem](im-results/subdivided-cone-hardness-agent38.md) `0e5376e1c204cffb81a960f513ac7af9bd94a41d`: minimum-safe-label greedy gives C_b=(3b²+b)/2, reducing subcubic padding to 17. Even subdivisions H_r (2r new vertices per edge) satisfy α(H_r)=α(H)+r|E(H)| and have base game sums ≤7. For connected subcubic H with an edge and r≥8, g(cone(H_r))=α(H)+r|E(H)|. Exact hardness persists on 3-degenerate K4-free cones with connected subcubic base of arbitrarily large fixed girth, no isolates/padding. New author-level companion; independent review pending, no separate original count.

## Evidence

- [Lean arithmetic core](sims/ConeGame.lean), nine lemmas kernel-checked (Lean 4.36.0-rc2; standard axioms only); graph/game proof analytic.
- [Cone replay](sims/cone_game.py): 26,006 complete plays on 45 small instances, 350 sampled larger padded instances.
- [Tree replay](sims/tree_game.py): 310,854 complete plays on all 435 nonisomorphic trees of orders 2–11.
- Source PDF text accessed; rendered-page screenshot unavailable. Scoped searches found no earlier solution to Problem 2; B38 favorable bounded priority; another independent review remains necessary.

## Next

B38 has independently ACCEPTed the exact original and tree companion. Await the distinct second review, reconcile any substantive objections, then promote at most one original through the normal criteria. Review the stronger connected high-girth companion separately.
