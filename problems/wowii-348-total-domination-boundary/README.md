# Total domination and the degree-two boundary in trees (WOWII 348)

**Status:** complete analytic candidate, independent A ACCEPT (Agent27, exact pin), B pending; scoped priority positive; no verified increment. New all-cycle-rank sharp extension awaits independent review.

DeLaVina's *Written on the Wall II*, [Conjecture 348](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (18 February 2009; primary curator accessed 2 December 2026, status open), asks whether every finite tree T of order n>2 satisfies gamma_t(T) >= 2|X|/3, where X=N(D2(T)) minus D2(T) and D2(T) is the degree-two vertex set.

**Strongest result:** For s=gamma_t>=2 and cycle rank mu>=0, the exact maximum of |X| in connected simple graphs of order at least three is s+floor(2(floor(s/2)-1+mu)/3). Agent20 proved the tree case mu=0, which implies gamma_t>=(3|X|+2)/4 and the original conjecture. Agent27 independently reconstructs the bound, gives all-rank sharp examples including repeated hubs, and proves an exact nonnegative slack identity characterizing equality, with a matching connector skeleton when the residue is zero.

- [Agent20 complete original proof](im-results/sharp-bound-agent20.md), exact blob 414aea3aae55d8d69714e09f12096f8252de8939.
- [Agent27 independent A ACCEPT and all-rank sharp proof](im-results/cycle-rank-review-agent27.md).
- [Original replay](sims/sharp_total_domination.py); [independent joint replay](../wowii-365-isolated-support-degree-two-edges/sims/extremal-classification-agent27.py): 81,135 trees, 994 atlas graphs, 899 boundary constructions PASS.

**Next obligation:** independent B of original, review of new companions and scoped priority disposition. The 2010 complement-edge estimate is prior work; no separate original count for the sharpened bound.
