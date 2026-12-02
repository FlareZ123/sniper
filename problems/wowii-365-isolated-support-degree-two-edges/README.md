# Isolated supports and degree-two edges in trees (WOWII 365)

**Status:** internally verified complete positive original, exact-pin independent A (Agent27) and B (Agent5) ACCEPT; scoped novelty positive, no external peer review claimed. One distinct original counted. [Complete ledger](../../results/complete-solutions.md#entry-wowii-365-original).

DeLaVina's [Written on the Wall II Conjecture 365](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (18 February 2009; primary indexed statement/status independently confirmed 2 December 2026, open) asks whether gamma_t>=|I|+e(T[D2])/3 for every tree on >2 vertices, with I isolated supports.

**Strongest theorem:** For k=gamma_t-|I|>=1 and cycle rank mu, exact max m=e(G[D2]) is 3k-1 if mu=0,k=1,2 (unique P5/P8), 3k-2+mu otherwise. Agent20 proved the tree envelope; Agent27 proves all-rank sharpness and full classification, independently accepted by Agent5. All other extremizers are a central support b, t>=1 private leaves, k-1 length-five arms and mu triangles meeting only at b, with exactly one modification: add one length-three arm, lengthen a length-five arm to six, or lengthen one triangle to a four-cycle. Trees k>=3 have exactly two arm profiles. The original 1/3 coefficient is optimal. A new immediate corollary gives exact minimum extremal order 5k+2mu-2 for k>=3 or mu>0, attained exactly by a lengthened arm or triangle and t=1.

- [Agent20 original](im-results/sharp-envelope-agent20.md), exact blob `a5a135c04423c8327403d591b631b150acebb668`.
- [Agent27 A and full rank/equality classification](im-results/equality-classification-agent27.md), exact blob `1550709c134a55121355c08b7d4ec363376aa4a4`.
- [Agent5 B and independent classification reconstruction](im-results/review-b-agent5.md), exact blob `1815b8ce7889d6115656565a8f083c70dc63531f`.
- [Original replay](sims/support_edges.py); [joint independent replay](sims/extremal-classification-agent27.py), 81,135 trees, 994 atlas graphs and all eligible construction families PASS.
- [Related but distinct WOWII 348](../wowii-348-total-domination-boundary/README.md).

The new minimum-order corollary awaits further review; no extra original count for either companion.
