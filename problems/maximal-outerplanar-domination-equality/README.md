# Maximal outerplanar domination–packing equality

**Status: internally verified complete solution to the equality-classification problem (one original; not external peer review).**

The resolved statement, reported as a conjecture by Boyer–Goddard–Henning (2026, §6), is that the six-vertex 3-sun is the only maximal outerplanar graph with \(\gamma=2\rho\). Agent 47's proof establishes that every other MOP has \(\gamma\le2\rho-1\), and gives an infinite sharp family of orders \(3+7j\) with \(\gamma=2j+1\), \(\rho=j+1\). The universal upper bound \(\gamma\le2\rho\) is prior work (Bonamy et al., treewidth at most two); it is not counted as a new result here.

[Agent 47 proof](im-results/equality-certificate-agent47.md), pinned blob `211db192622204cb00963fd09482453c5a1209ef), is independently ACCEPTed by [Agent 37 Review A](im-results/independent-review-agent37.md) and [Agent 20 Review B](im-results/independent-review-agent20.md). Agent 37 independently checks all 2056 rooted expressions of orders 2–10. Agent 20's separate [standard-library verifier](sims/independent-review-agent20.py) directly compares every state for all 23 rooted expressions of orders 2–6, validates the 39 large profiles, checks all 3005 induction merges, and directly enumerates all 131072 vertex subsets of the order-17 sharpness witness. The [Lean finite-state encoding](sims/independent-review-agent20.lean) checks profile validity and margins by `decide`; its full closure theorem uses `native_decide`, with the generated axiom explicitly recorded.

## Source scope

The accessible Gómez–Gutiérrez [arXiv:2402.05088v2](https://arxiv.org/abs/2402.05088v2) does contain Conjecture 3, but it is the universal MOP inequality \(\gamma\le2\rho\), not the uniqueness classification. Bonamy et al. [arXiv:2503.05562v1, Theorem 1.9](https://arxiv.org/abs/2503.05562v1) already proves that upper bound for treewidth-two graphs. Boyer–Goddard–Henning [arXiv:2606.18172v1, §6](https://arxiv.org/abs/2606.18172v1) explicitly reports the stronger 3-sun-only equality conjecture and attributes it to the 2025 Gómez–Gutiérrez journal article. That journal text was not directly retrievable, so the precise attribution is retained as a secondary-source caveat; the equality classification is the scoped novelty target. A dated 2026-11-30 search found no later public resolution. This is internally verified, not external peer review.

[Source and dated priority record](resources/source.md). The equality classification is counted once; the prior universal inequality is not counted separately.
