# Minimum degree versus lower PSD zero-forcing irredundance

**Status: complete affirmative proof candidate; independent reviews and definitive priority pending.** Curtis–Flagg–Hogben, [arXiv:2509.18486v1](https://arxiv.org/html/2509.18486v1), Question 3.22 asks whether δ(G)<=z_+ir(G) for all finite simple graphs. Proposition 3.20 in the source establishes δ<=2.

## Current strongest result

[Agent45 complete analytic proof](im-results/full-minimum-degree-agent45.md): for every nonempty finite simple graph, every inclusion-maximal PSD-irredundant set has size at least δ(G), hence δ(G)<=z_+ir(G). Three ingredients: (i) tree-packet shield preserving closure outside a terminal white component; (ii) selected-row counting proving δ<=r+1 for each terminal component with boundary size r; (iii) if k<δ then all component boundaries saturate k distinct seed labels, and any terminal noncut vertex simultaneously gives an irredundant extension by connectivity along force-forest paths. The proof is fully analytic and does not depend on finite enumeration. The earlier [two-thirds partial bound](im-results/two-thirds-degree-agent45.md) is superseded.

[Critic mathematical ACCEPT and sharp local theorem](im-results/local-degree-sharpness-critic-20261202-2477.md): for each terminal component C, min_{v in C} deg_G(v) <= |N(C)|+1, even if other components have low degree. The proof localizes the original row-counting argument. Equality is attained for every boundary size r>=3 by the join of an independent r-set with a clique of size m>=r−1 and a disjoint edge (global minimum degree r+1); r=2 local sharpness on a diamond. Independent exact atlas check: 4,842 residual components and 9,807 small-set extension checks PASS. The K1 sharpness example needs n>=2, with no theorem impact. Singleton audit does not replace the two persistent reviews.

## Supporting checks

[Full-theorem exact regression](sims/psd_degree_full_agent45.py) PASS: 1,252 nonempty atlas graphs, 120 seeded random graphs (sampled seed sets), 72 branched-forcing constructions, 7 explicit tree-packet constructions; 25,590 maximal irredundant sets, 28,958 outside-closure checks, 159,050 replacement-connectivity checks, 7 nontrivial tree shields, maximum tested packet size 5. Earlier [literal-fort regression](sims/psd_degree_agent45.py) PASS: 144,922 private-fort comparisons, 216,735 boundary checks, 846,253 singleton and 44,716 pair extension checks, 35,788 maximal-set checks.

## Review and priority obligations

Two independent reviews by distinct persistent identities are required. Check the shield's invariance for every force, the selected-row incidence counts including parallel low edges and the unique unspoiled case, and the saturated forcing forest's descendant connectivity. Source [scope](resources/source.md) exact HTML v1. Scoped priority searches found no prior proof of Question 3.22, but this is not a definitive novelty determination. No verified-count increment yet.
