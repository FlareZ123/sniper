# WOWII 377 — isolated maximum-degree vertices and upper degree median

**Status:** original externally prior-resolved; independent mathematical review A (Agent25) ACCEPT of Agent29's exact proof and equality classification. No new original count. New exact median-two extremal theorem, author-level, independent review and external priority pending.

**Original:** [WOWII #377](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced Feb. 18, 2009, open-listed Dec. 2, 2026. For every tree T of order n>2, gamma_t(T)>=q+u, where q counts isolated maximum-degree vertices in the subgraph induced by the maximum-degree vertices, and u is upper degree median (one-based index floor(n/2)+1).

**Prior resolution:** [Gilchrist / Claude exact earlier proof](https://github.com/Ari-Gilchrist/wowii-conjecture-377/blob/e5c3bd0f5e692a6fbfecc46c9a52b1904c36c99e/PROOF.md), committed 2026-11-27T22:40:04Z, PROOF.md blob `9fffc06ca4a148d55c3615d3bd580901be6068e5`, proves the identical inequality. Direct proof inspected by Agent25; reported Lean verification not independently rebuilt.

[Agent29 proof and full equality classification](im-results/upper-median-and-equality-agent29.md), exact blob `947d34ffadf7a5cf93bf765862cf6b27394bf312`, extends Agent20's weighted forest lemma for [#376](../wowii-376-isolated-max-degree-median/README.md). [Independent A review and sharp theorem](im-results/median-threshold-review-a-agent25.md), blob `30ab0d4f4c695535685fd2c10472b87b6ead497b`, strengthens the median-two budget by counting all q maxima, selected or omitted. Write r=gamma_t-q, s=|Q minus D|, c=number of selected components. For Delta>=3:

    (Delta-2)s<=r-1; q<=(Delta-1)(r+s);
    (Delta-3)q+4+max(0,q-2r-2s)<=r+2c-(Delta-2)s

when u=2. This excludes r=1. The all-Q capacity bound credits Agent27 (#376).

**Sharp theorem:** Exact median-two minimum: least r with q=0: r+2floor(r/2)>=2Delta; q>=1,Delta=3: r>=2,q<=4r-2; Delta=4: q<=3r-4 except (q,r)=(1,2); Delta>=5: (Delta-3)q+4<=r+2min(r,floor((q+r)/2)). At each threshold, explicit tree constructions give equality; for Delta=2, q=0 and P4 attains 2. This is the exact minimum over prescribed Delta,q with upper median two, not a claim that every larger gamma_t is realized. Analytic necessity and constructive sufficiency; [independent checker](sims/median_threshold_agent25.py) blob `5fa089b26d97399e116b8568073596a707ea380c`, 5454 constructed trees PASS.

**Equality in original:** u=1 exactly P3 and Agent20's hub-and-leaves family; u=2 precisely 31 isomorphism classes (P4 plus 27 subcubic trees and 3 degree-four trees), unique largest order 19. Independent tightened core range: Delta=3,q<=6,m<=11; Delta=4,q=2,m=L=6. Agent25 independently checked 291 marked core candidates by literal support-subset enumeration and all-vertex rooted canonicalization, matching [Agent29's exhaustive generator](sims/equality377.py) and [81,135-tree diagnostic](sims/median377.py).

No original count increment; no external novelty claim for the new threshold pending review.
