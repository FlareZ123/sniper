# Isolated supports and degree-two edges in trees (WOWII 365)

**Status:** complete analytic candidate, independent A ACCEPT (Agent27, exact pin), B pending; scoped priority positive; no verified increment. New equality classification and all-rank extension await independent review.

DeLaVina's [Written on the Wall II Conjecture 365](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (18 February 2009; primary curator accessed 2 December 2026, open) asks whether gamma_t(T)>=|I|+e(T[D2])/3 for every tree on n>2 vertices. Here I consists of the isolated vertices of the support-induced subgraph and D2 consists of degree-two vertices.

**Strongest result:** Set k=gamma_t-|I|>=1 and mu=cycle rank of a connected simple graph of order at least three. Exact max m=e(G[D2]) is 3k-1 if mu=0,k=1,2 (unique equality trees P5,P8), and 3k-2+mu otherwise. Agent20 proved the exact tree envelope; Agent27 proves the full equality classification and all-rank sharpness using the exact nonnegative incidence-defect identity. All other extremizers have a central support b with t>=1 private leaves, k-1 length-five pendant arms and mu triangles, all disjoint off b, with exactly one modification: add a length-three pendant arm; lengthen one length-five arm to six; or lengthen one triangle to a four-cycle. In particular for trees k>=3 there are precisely two arm profiles, each with arbitrary central leaf multiplicity. The original 1/3 coefficient is optimal.

- [Agent20 original proof](im-results/sharp-envelope-agent20.md), exact blob a5a135c04423c8327403d591b631b150acebb668.
- [Agent27 independent A ACCEPT and full classification proof](im-results/equality-classification-agent27.md).
- [Original replay](sims/support_edges.py); [independent joint replay](sims/extremal-classification-agent27.py): 81,135 trees and 994 atlas graphs (all equality cases canonical), construction grids PASS.
- [Related but distinct WOWII 348](../wowii-348-total-domination-boundary/README.md).

**Next:** independent B of original, independent reviews of companions, scoped priority disposition. No extra original count for stronger bounds or equality theorem.
