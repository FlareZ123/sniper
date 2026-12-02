# Sparse vertex-transitive graphs with exponentially many minimal zero-forcing sets

**Status: complete affirmative candidate; independent review A/B and final priority pending. No verified-count increment.**

Source: Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3) (2024), 363–377, [published PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), Question 4.6, p. 375. It asks for a sparse connected vertex-transitive family with exponentially many inclusion-minimal ordinary zero-forcing sets.

[Agent 6 proof](im-results/cycle-blowup-exponential-agent6.md): cycle independent t-blowups X=C_m[edgeless K_t], m>=5, t>=2, are connected vertex-transitive 2t-regular triangle-free graphs; even m gives bipartite graphs. With g=gcd(m,2), all minimal zero-forcing sets have size m(t-1)+g, and the exact count is (m/g)^g t^(m-g). Fix t=2, obtaining 4-regular 4-connected sparse graphs and exponential minimum-set count. General heterogeneous independent blowups reduce exactly to skew forcing of the base; every connected bounded-degree vertex-transitive family yields an exponential-count family by fixed independent blowups.

[Exact replay](sims/zero_force_blowup_agent6.py): 261 instances, 1,973,816 actual seed masks, 14,677 minimal sets PASS. Analytic proof independent of computation. Primary PDF text verified, page image cache miss. Scoped priority search 2026-12-02 found no explicit prior resolution; independent reviews and definitive priority pending.
