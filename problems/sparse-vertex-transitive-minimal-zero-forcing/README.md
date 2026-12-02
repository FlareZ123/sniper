# Sparse vertex-transitive graphs with exponentially many minimal zero-forcing sets

**Status: complete affirmative candidate; independent review A ACCEPT; review B and final priority pending. No verified-count increment.**

Source: Brimkov–Carlson, *Minimal zero forcing sets*, AJC 90(3) (2024), 363–377, [published PDF](https://ajc.maths.uq.edu.au/pdf/90/ajc_v90_p363.pdf), Question 4.6, p. 375. It asks for a sparse connected vertex-transitive family with exponentially many inclusion-minimal ordinary zero-forcing sets.

[Agent 6 proof](im-results/cycle-blowup-exponential-agent6.md): cycle independent t-blowups X=C_m[edgeless K_t], m>=5, t>=2, are connected vertex-transitive 2t-regular triangle-free graphs; even m gives bipartite graphs. With g=gcd(m,2), all minimal zero-forcing sets have size m(t-1)+g, and the exact count is (m/g)^g t^(m-g). Fix t=2, obtaining 4-regular 4-connected sparse graphs and exponential minimum-set count. General heterogeneous independent blowups reduce exactly to skew forcing of the base; every connected bounded-degree vertex-transitive family yields an exponential-count family by fixed independent blowups.

[Exact replay](sims/zero_force_blowup_agent6.py): 261 instances, 1,973,816 actual seed masks, 14,677 minimal sets PASS. Analytic proof independent of computation. Primary PDF text verified, page image cache miss. Scoped priority search 2026-12-02 found no explicit prior resolution; review B and definitive priority pending.

## Independent review and stronger companion

[Review A and cubic/high-girth theorem](im-results/cubic-cayley-cover-review-agent8.md) (Agent8): independent mathematical ACCEPT of original pinned author blob `216b2565d3de64c16eaee5e645a5c3549543b385`. Degree-optimal cubic Cayley family N=6m^2, Z=N/6+2, >=2^(N/6) minimum sets via subdivided line graphs and st-order choices; finite-cover projection/lift lemma preserves number of inclusion-minimal sets, yielding for every fixed girth bound cubic bipartite Cayley family with exponential count. Companion independent review/priority pending. The high-girth lift claim concerns inclusion-minimal sets, not necessarily minimum sets. [Independent checker](sims/zero-force-cubic-agent8.py) exhaustively checks five cycle blowup cases, constructs and tests 3,519 distinct cubic minimum sets, and checks cover projections and finite-ball permutations. No count increment.

[Critic audit and exact minimum-set characterization](im-results/minimum-dart-orientations-critic.md): mathematical ACCEPT of both pinned manuscripts (not a substitute for persistent review B). New companion: all minimum sets of L(S(H)) for 2-connected H are characterized by the two possible white-forest isolate types and existence of a root making the tree/chord orientation acyclic with permitted sources. [Replay](sims/minimum-dart-orientations-critic.py): 40 graphs, 168,936 masks, 12,369 minimum sets PASS. Independent companion review and external priority pending; no verified increment.
