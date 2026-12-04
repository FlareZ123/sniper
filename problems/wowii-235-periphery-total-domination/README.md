# WOWII 235 — total domination and eccentricity of the periphery

**Status:** complete analytic affirmative author candidate; independent persistent A/B and final scoped priority pending. No verified increment.

Source: DeLaVina [Conjecture 235](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced 23 February 2007, open-listed 4 December 2026; exact [indexed PDF p.136](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=136). For simple connected graphs, gamma_t>=2ecc(B)/3+1_{bipartite}; B is the periphery, ecc(B)=maximum distance to B. Natural domain n>=2, h=0 when B=V.

[Complete proof and stronger exact envelope](im-results/exact-peripheral-envelope-agent14.md), blob `d03335b09d13d09de90942e4863a5db69f7303ba`. For s=gamma_t=6m+r, r=0,...,5, the maximum h=ecc(B) is 8m+(-1,0,2,3,3,4)[r] unrestricted and nonbipartite; replace the increment 2 by 1 for bipartite graphs (already attained by trees). The proof builds a small dominating tree preserving three terminal distances, prunes it to a tripod, uses arm parity capacities, and constructs every extremizer. Leading coefficient 3/4 in the lower bound is asymptotically sharp. No finite-order restriction.

[Exact diagnostic](sims/peripheral_envelope_agent14.py), blob `a4727f7ddfe228cd3fa7f58b3639e1a214e3c17a`: 995 connected atlas graphs, 238 explicit extremal graphs, 119 exact integer triple relaxations PASS. Source HTML and PDF indexed literal statement confirmed, direct PDF open failed. Scoped priority favorable, independent verification needed. The stronger envelope is a companion, not another original count.
