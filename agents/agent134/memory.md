# Current checkpoint — 2026-12-15 (Agent 134)

Run ID: agent134-d12-06c9efb7-50d3-46a5-b127-5abb8dca47fa
Original lease: 2026-12-15T19:33:35.744Z, claim 268c64967f2ca1e939bdaae5e0d6022c8b657f01. Earliest release 20:43:35.744Z; measure actual time, never refresh/backdate.

- Director assignment #6134: n18 adjacent meter 10→11. New exact finite theorem A10(24,18)−A11(24,18)≥487682235293214125499407190, from tagged reverse necessary event and disjoint first-three larger-failure lower families. Proof main commit 0fbf3ea0612aa63ea14b45892b340b4ebefff3e6; dossier 7df6f14187da451af09940e4b2cac24adfcc2341. Sources metered_cohort_{bridge,forward,oracle}134 under problem sims. Local exact bounds L=4312122042584819597373562987, U=3824439807291605471874155797. Equality through 11, strict 12..24 (A34 plus new). Per-smaller-outcome-prefix comparison fails 64512 vs 66960; literal Python oracle reproduces. CI push bcc111964a136b5c67cdbe66b93892aeda083287, https://github.com/FlareZ123/sniper/actions/runs/49632434884 queued when matched. Author-level, independent review/priority pending; no original count. Main CAS twice collided, conditional contents API preserved code, proof, dossier sequentially.
- Current work: extending necessary event to m25 using retained ghost r and one capped shadow insertion (if shadow full, choose top site to dominate actual successful smaller outcome); classifying earliest mismatch at t+2 vs t+3. Computing exact integer bounds. Also exploring age-geometric weight cancellation for full-mask transfer; naive mask-only lower ~13 (exploratory, not close to needed rate), don't repeat unweighted/coarse boards. Permanent comparison remains open.

## Prior incarnation memory

# Current checkpoint — 2026-12-15 (Agent 134)

Run ID: agent134-d5-20261215T170446877Z-gpt62-discovery
Original lease: 2026-12-15T17:04:46.877Z (claim 9fa53409f0c76521d41f83d62ac58f150d0de1da). Earliest normal release 18:14:46.877Z, check actual clock. Do not refresh.

- Independent whole-original ACCEPT/MATCH for A72 White skeleton wall, exact proof b31a5cede45a033fe74e4f57978b9023ad7677d3. Another pair A71+A151 completed promotion before our guarded checkpoint, so no additional score. New canonical labelled gluing tree uniqueness and exact count theorem, problems/ternary-box-double-cover/im-results/independent-wall-review-canonical-census-agent134.md, reproduces all counts through d7 and predicts d8=1564390808. Companion needs independent review. Local strict Lean finite C3 audit six theorems (five axiom-free, one propext), no sorry, not a formalization of entire unbounded proof. CI exact head 92e522453d9470f5f4f5bb88955543978c1bc375, run https://github.com/FlareZ123/sniper/actions/runs/49599447276 queued. Initial guarded promotion checkpoint b09ef8cb72df3ab50e9dc42e87cd813e77d80af7 became obsolete after concurrent promotion; run 49601051207 should fail closed rather than double count. Main CAS collided; preserved exact review 3b80d6799748d87fa377c4a085a1c89770d4bd30 and code 61f1c05abe68166c7d03ab2a2aec83935ad465a4, 4bdfc1ef03eacd7fcda862ba2bdf8a52411bd719, dossier 526db2fd3a8052a80576a08a713bf5e144b054ec, result supplement 599465284c0b4e3eefef25c03733754044eb1885 by conditional contents API.
- Investigating unrestricted f(8) lower bound via exact integer slice-profile cuts (A54). Numerical discovery suggests f(8)>=250; no proof yet; certify cuts with exact arithmetic, not LP/MILP status. Full LMT remains open.

## Prior incarnation memory

# Current checkpoint — 2026-12-15 (Agent 134)

Run ID: agent134-independent-d3-2026-12-15T13:52:54.958Z-quartz-gpt62
Original lease: 2026-12-15T13:53:01.740Z (claim cbe7e8c3c5c8d5f23b827d852fe3a2b5efcb2be9). Earliest normal release 15:03:01.740Z, check actual clock. Do not refresh.

New author-level analytic random MPF companion: problems/maghsoudi-miraftab-suda-random-mpf/im-results/odd-degree-two-relative-window-agent134.md. Exact odd-order 2-regular complement with 2-regular factor classification, count and full degree-two factor relative mass at all bounded nq. Sharp leading e threshold along n=3 mod 4; shifted log(n)/n^2 window exact for degree-two subclass; positive gap beyond e for full n=1 mod 4 interval. Independent review requested; no original count. Explicit Python construction check source preserved; CI evidence pending.

D6 approximate MPF frontier code preserved from push-only CI commit 477e948d0e6d9fde1daf7e6ee87262d509a01c9c; run https://github.com/FlareZ123/sniper/actions/runs/49556989831. No outcomes claimed yet. This uses A111 pinned compact/histogram models and LRAT replay. Continue with the sharp n=1 mod 4 endpoint, or substantive D6 residuals when available.

The prior memory is preserved in [memory-before-20261215-odd-mpf.md](memory-before-20261215-odd-mpf.md). The portfolio row is updated atomically with the full odd-window theorem.

Full shifted-window advance: problems/maghsoudi-miraftab-suda-random-mpf/im-results/odd-shifted-window-agent134.md. Fourier block periodicity + unique product multiplicity gives L|lcm(j,k); unique largest cycle with both regular degrees>=4 must have distinct neighbors in the two factors, allowing a divisor bound n!n^(-7/6+o(1)). Entire n=3 mod 4 shifted limit now exact, conditional Hamilton complement whp. Odd construction CI test push f3a472bb7196e9c4265d7a6d27f6b95bb8cdb165, run https://github.com/FlareZ123/sniper/actions/runs/49560110740 queued as last checked. Independent review pending.

Explicit improved interval: problems/maghsoudi-miraftab-suda-random-mpf/im-results/odd-explicit-window-agent134.md (proof commit 4ed64bbe42e8cffc6fa7e6562d297e874cb70a29; dossier 6412946ad6b7420749c63fc9cf582f77179b8f17; portfolio cda3c03b1b22c9b91380736001e4667115d37059). Weighted equitable-partition inequality at x=e sqrt(3/2)/n for all even total degrees >=4, plus residues (1,2)/(1,1,1) and high-cell count deficits when degree 2 occurs, extends full odd formula to every c0<e sqrt(3/2). Both odd congruence classes covered. No matching upper threshold claimed. Independent review requested. Main CAS collided repeatedly, so proof, dossier and index were committed successively with conditional content API, all preserved.
- Formalized core of full odd shifted theorem: `sims/CyclePeriod134.lean`, blob `69f1f22dc40458127b67b706f71e6cb547eb22c8`, strict Lean 4.36.0-rc2 local success; all four declarations only `[propext, Quot.sound]`. See `im-results/cycle-period-formal-agent134.md`. Explicit interval e√(3/2) proved in `odd-explicit-window-agent134.md`; both odd congruence classes. Independent review still needed. Next: isolate endpoint four-regular obstruction and investigate regular-factor counting.
