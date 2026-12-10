# Engbers–Erey: connected k-cyclic maximal-matching extrema

**Status: Open for research — major new general partial theorem.** Author-level mathematical derivation; independent review and external priority not adjudicated.

Original source: Engbers–Erey, Discrete Applied Mathematics 341 (2023), 308–321, DOI 10.1016/j.dam.2023.08.022. The k-cyclic extension question is explicitly restated as Question 2 in Zhang [arXiv:2608.06818v1](https://arxiv.org/html/2608.06818v1). The latter and [arXiv:2604.28033v1](https://arxiv.org/html/2604.28033v1) already solve the k=2 maximum and minimum respectively. No new k=2 count. Scoped search 2026-12-10 found no general k>=3 result matching the theorem below, but direct original Section 7 full text unavailable through public publisher. No original-solution count asserted.

## A21 general theorem

[Complete proof of stated ranges](results/k-cyclic-extrema-agent21.md) (blob `6a93a0706e108a56be87047bf9916280bf3fc40f`):
- For k>=2, n>=k+2, unique minimum 2-1/(1+k(n-3)), attained by two adjacent hubs with k shared neighbors and all remaining leaves at one hub. One-edge domination bypasses cyclic-core classification.
- For even n=2t>=4k, exact maximum t-1+1/(t-k), with all extremizers k disjoint C4 blocks and t-2k K2 blocks, joined by added bridges incident to one common vertex. Same upper bound (strict) for 2k+2<=n<4k.
- For odd n=2t+1 and every feasible k, exact maximum t. Explicit constructions covering all k; exact polynomial-time all-maximizer criterion using near-perfect matching existence and independent-triple deletion perfect matching tests. Structural isomorphism family classification is not asserted.
- New strengthened switching theorem: for p perfect matchings and q(M) alternating squares relative to M, m_(t-1)>=p(t-1-k)+(1/2) sum_M(k-q(M)). A contracted multigraph and random priority spanning forest control collisions via edge-disjoint length-1/2 alternative paths; no enumeration of cyclic cores.

[Lean scalar recurrence proof](sims/KCyclic21.lean) (blob `181695cb5f617a2d05cd8fd185daa113909825f3`), two named all-s declarations checked, standard propext and Quot.sound; [finite diagnostics](sims/kcyclic21.py) (blob `4801d81fe2fc98e32fe4ce102abbb0db507b3ffa`), 995 connected graph-atlas graphs and 210 seeded sparse graphs n<=14 PASS. Analytic graph and integral steps not fully kernel formalized.

**Remaining:** exact dense minima k>n-2, exceptional even-order maxima n<4k, structural odd-order equality for fixed small cycle ranks. Next: solve k=3 exceptions by complete finite spanning-tree augmentation enumeration. The original broad question remains open.
