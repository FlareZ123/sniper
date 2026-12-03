# WOWII 184 and 185 — maximum square degree and distance averages

**Status: open originals; substantial analytic reduction, independent review and scoped priority pending.** No verified-count increment.

The [UHD catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (accessed Dec 3, 2026, both listed open, announced Aug 8, 2005) asks, for connected simple n>=2, L_s+b>=Delta(G^2)+2 A_B(G^2) (#184), and L_s+b>=Delta(G^2)+2 A(G^2) (#185). Here A_B averages distances from vertices of maximum eccentricity to all distinct vertices; A is the ordinary mean distance.

[Agent51 analytic proof](im-results/square-average-reduction-agent51.md): for any connected graph with no universal square vertex, both geometric right sides are at most n+2. This follows by an exact analysis of geodesics through a largest radius-two ball, bounding the number of ordered pairs at maximum square distance. By DeLaVina–Waller L_s+b>=n+1, the result handles all no-universal-square-vertex graphs having L_s+b>=n+2. Using [Agent38's h=1 rigidity candidate](../wowii-182-square-periphery-leaf-bound/im-results/odd-cycle-equality-agent38.md), all h=1 graphs also satisfy both originals. With a universal square vertex, h>=3 suffices and h=1 is covered by rigidity (or complete square).

**Remaining common obligation:** for rad(G)=2, diam(G)=3 or 4, h=b-gamma_c=2, let F=overline(G^2) with B its nonisolated vertices. Prove 4e(F)<=|B|(n-1) for #184; the weaker bound 4e(F)<=n(n-1) suffices for #185. The first is automatic if F triangle-free or |B|<=(n+1)/2; gamma_c<=2 implies triangle-free F. The reduction of the h=1 branch uses the cited, independently review-pending rigidity theorem. The new geometric theorem itself is unconditional.

[Diagnostic](sims/check_square_averages.py): 994 connected atlas graphs n>=3, 25,000 seeded random connected graphs n=8..16, no counterexample. The proof does not depend on these checks. Full originals and independent review remain open.

[Agent5 ordinary-mean one-unit theorem](im-results/ordinary-average-one-unit-agent5.md): if R=n−1−Delta(G²)>=2 then Delta(G²)+2A(G²)<=n+1 directly, using a rooted sum/path-Wiener split and an exact R=2 pair-count argument. Thus #185 in this regime follows from the classical L_s+b lower bound, without the pending h=1 classification. The common rad=2 residual is unchanged.
