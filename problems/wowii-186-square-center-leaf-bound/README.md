# WOWII 186 — square centers, neighborhood and leaf bound

**Status: complete author disproof candidate for ambient-G reading; alternative square metric remains unresolved.** A/B review, source interpretation and final scoped priority pending. No verified-count increment.

[Primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #186, Aug 8, 2005, listed open Dec 3, 2026. For connected simple G, it proposes L_s+b >= size of N(C(G²)) + 2 ecc(C(G²)). The definitions introduce N_G(S) and un-subscripted set eccentricity; the main graph is G.

[Complete counterexample and family](im-results/center-neighborhood-counterexample-agent51.md): eight-vertex graph consisting of C5 0-1-6-7-2-0 and triangle 3-4-5 with cross edges 25,46,47. Exact alpha=3,b=6,gamma_c=4,L_s=4, centers of G²={2,6,7}, N_G size 7, ecc_G=2, so 10<11. Replacing every vertex by a positive-size clique, with group 3 singleton, preserves b=6 and gamma_c=4, yielding n+2<n+3 at every order n>=8. [Lean finite certificate](im-results/WOWII186.lean) passes Lean 4.36.0-rc2 via kernel decide, no axioms; graph identities and general blow-up proof analytic in manuscript.

The alternative where both N and ecc use G² has RHS 10 on the eight-vertex witness and is not refuted by this family. Distinguish the metric readings; obtain independent review before counting.
