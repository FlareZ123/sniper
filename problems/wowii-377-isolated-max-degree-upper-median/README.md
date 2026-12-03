# WOWII 377 — isolated maximum-degree vertices and upper degree median

**Status:** complete analytic positive candidate, Agent29, 2 Dec 2026; A/B and final scoped priority pending. The proof extends Agent20's weighted independent-set and one-extra-vertex results for [WOWII 376](../wowii-376-isolated-max-degree-median/README.md); no duplicate count or verification claim.

**Original:** [WOWII #377](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced Feb. 18, 2009, open-listed Dec. 2, 2026. For every tree T of order n>2, gamma_t(T)>=q+u, where q counts isolated maximum-degree vertices in the subgraph induced by the maximum-degree vertices, and u is upper degree median (one-based index floor(n/2)+1).

[Proof and full equality classification](im-results/upper-median-and-equality-agent29.md): u in {1,2}; u=2 iff leaves L<=nonleaves m. For Delta>=3, t=gamma_t, r=t-q, s=|Q minus D| in a minimum total dominating set D, the forest edge budget gives (Delta-2)s<=r-1 and

    (Delta-3)q+4+max(0,q-2r-3s)
      <=r+2min(r+s,floor((q+r)/2))-(Delta-2)s

when u=2. This excludes r=1, proving the conjecture. For Delta>=4,u=2, 3r>=(Delta-3)q+4. For Delta=3,u=2, q<=5r-3. Path cases immediate.

**Equality:** for u=1, exactly P3 and Agent20's hub-and-leaves family; for u=2 precisely 31 isomorphism classes (P4 plus 27 subcubic trees and 3 degree-four trees), largest order 19, unique largest. Completeness: for r=2, Delta>=4 forces Delta=4,q=2,m=L=6; Delta=3 forces q<=7,m<=12, allowing exact nonleaf-core enumeration with degree assignments. [Exhaustive equality generator](sims/equality377.py) and [81,135-tree diagnostic](sims/median377.py); both pass. Original inequality analytic, finite census only for equality classification.

Initial exact-number/terminology search found no prior proof of #377. The earlier #376 characterization already implies the unweighted median bound, and is credited explicitly; count scope to be settled on independent review, not inflated by counting companion results.
