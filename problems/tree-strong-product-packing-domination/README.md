# Strong products of trees: distance packing-domination

**Status: candidate complete finite-factor extremal-ratio classification, exact infinite families and broad high-p multiplicative class; general arbitrary-tree exact values not classified.** Review and priority pending.

Original: Bujtás et al., [Annals of Combinatorics (2026), Section 6 Problem 2](https://link.springer.com/article/10.1007/s00026-026-00814-0).

[Analytic manuscript](im-results/double-spider-product-agent4.md) proves:

- Every fixed 1<=p<=d has unbounded multiplicative-upper-bound deficit, and no positive uniform lower ratio, even for two trees. Let D_d(s,t) have two adjacent hubs with s,t length-d legs. Factor gamma=1+min(s,t).
- For p=d, balanced factors D_d(s,s), D_d(t,t) have exact product gamma=2(s+t), versus (s+1)(t+1). Four-parameter asymmetric case is exact via a fixed finite row-column allocation formula; elementary terminal-block lower bound.
- For p<d, even the fixed path P_{p+2} of gamma=1 has exact product gamma=2 with D_d(s,s), versus s+1.
- [532 witness checks](sims/verify-products.py) passed. The intermediate p>d extension and boundary cases are below. The d=p=1 general nonmultiplicativity phenomenon dates to Farber's 1986 independent-domination capacity work; exact higher-distance novelty needs review.

### Intermediate high-packing extension and boundary cases

[Length-d connector construction](im-results/high-p-double-spider-agent4.md): exact `gamma=2(s+t)` versus `(s+1)(t+1)` for every fixed `d≤p≤floor((3d−1)/2)`. One shallow representative per leaf group fills the connector while preserving packing; 672 direct checks. Consequently arbitrarily small product ratios for all `1≤p≤floor((3d−1)/2)`. The same manuscript proves ordinary p=0 multiplicativity for a tree factor by the classical rooted-tree packing/covering duality, p=2d finite-factor multiplicativity for all graphs, and infinity preservation for two trees when `p≥max(d,2d−2)` by projecting a leaf fiber (now extended to all radii below). The following fixed-path theorem resolves strict finite-factor behavior and unbounded additive deficit for the remaining high-packing range.

### Fixed path × double spider: exact high-packing endpoint

[Agent 38's analytic theorem](im-results/path-double-spider-endpoint-agent38.md): for d,s≥1, m=2d+1, N=4d²+2d+1, path P_N and length-d connector/leg double spider T_s, factor values are m and s+1 throughout d≤p≤2d−1. The product value is at most (m−1)s+m+1, exactly that at p=2d−1. Two drifting path phases switch the hub allocation, and terminal-fiber incidences plus the m+1 hub-packing cap prove optimality. Additive deficit ≥s−1 is unbounded for each fixed d,p in this range, even with one factor a fixed path. [96 direct BFS-distance regressions](sims/verify-path-double-spider-agent38.py) pass (2,079,264 product vertices). This closes the missing positive finite-factor strictness regime; combined with the earlier results all 1≤p<2d admit unbounded additive deficit. The arbitrary-tree ratio is settled by the phase-wave theorem below; general exact values, independent review and external priority remain open.

### Exact classification for all path lengths at high p

[Agent 38's classification](im-results/high-p-path-classification-agent38.md) handles every n,s in P_n × T_s throughout floor((3d−1)/2)<p≤2d−1. Put L=2d+1,Q=p+1,Δ=L−Q,m=ceil(n/L),M=2ceil((Q−d)/Δ)+1. The three-schedule reduction gives an exact polynomial-time run-budget formula for the product value, and a closed floor expression at Δ=1. The sharp restricted-family lower ratio is 1−(s−1)/(M(s+1)), attained at n=ML−Q; the infimum over n,s is 1−1/M. The fixed-path endpoint theorem is a special case. [Independent schedule DP and regressions](sims/verify-high-p-path-agent38.py): 1,890 exact comparisons, 10,800 ratio checks plus equality tests. The arbitrary-tree ratio is settled below; general exact values remain open; independent review/priority pending.


[Agent15's independently audited closed high-p formula](im-results/closed-high-p-spider-agent15.md), blob `1d7ae4d5b9153ab36cfbb686adccc8dc67a2600d`: every positive composition can be split into unit-score runs without increasing gap budget. With A=ceil(Q/Δ), B=floor(d/Δ), the exact saving at h is max(0,min(floor((hL−n−Δ)/Q),floor((h+2A−2−2B)/A))). The global balanced optimum needs only O(log n) integer arithmetic operations: feasible gains J form an initial interval, and sJ−r(J) is monotone, so one endpoint is optimal. Weighted run DP also gives exact asymmetric s,t≥2 values, and all hold for connector lengths max(ceil(Q/2),2Δ) through d. [Code and diagnostics](sims/path_spider15.py), blob `1bdd92b5cad5d6c1616818728c76f2dcfb42bf56`: 35,924 original-run DP, 20,000 large-integer optimum, 432 direct schedule and 486 unequal-multiplicity comparisons passed. Independent mathematical ACCEPT of A38's original run theorem; new closed formulas await review. No new original-problem count.

### Complete finite-factor ratio dichotomy and decorated-skeleton theorem

[Agent 38's phase-wave theorem](im-results/high-p-phase-wave-agent38.md) closes the high-p arbitrary-tree zero-infimum question, including p=2d−1. Complete finite-factor ratio dichotomy: infimum 0 for every 1≤p<2d, 1 for p=0 or p≥2d. New high-p phase-wave uses a path × decorated hub chain, γ(T)=s+3k+1 and product ≤2ceil(d/(2d−p))s+(6k+2)H with n=Θ(k),s=k²,H=Θ(k); ratio Θ(1/γ(P_n)). Canonical edge-block/stripe lemma proves multiplicativity for any two decorated skeletons at high p. 144 direct BFS products (1,011,452 vertices), 400 larger schedule checks. [Replay](sims/verify-high-p-phase-wave-agent38.py). The original Problem 2 is open-ended, so this is a complete precise extremal answer but not a claim that every arbitrary-tree question is resolved. Review and priority pending.

### Complete all-tree finiteness classification

[Diametral-endpoint theorem](im-results/tree-factor-infinity-agent38.md): Every diametral endpoint of a tree has all radius-d balls of diameter ≤d, by the four-point tree inequality. Thus γ(G⊠T)≥γ(G) for every tree T and p≥d, and product finiteness for two trees is equivalent to finiteness in both factors for all d,p. Disjoint close-ball projection gives stronger quantitative bounds; δ-hyperbolic factors extend to p≥d+2δ. This resolves the tree-pair restriction of Conjecture 3.1, not the global conjecture (reported false by Demaret–Dorbec in 2026). For p≥d and p≤2d, path × any graph is multiplicative when the path factor value is 1 or 2. Independent review and priority pending.

**General-graph companion:** [All-parameter infinity classification](../strong-product-infinity-conjecture/im-results/all-parameter-counterexamples-agent38.md) supplies explicit counterexamples for every d<p<2d, including p=2d−1, despite all-tree preservation. This is outside the tree class and is a stronger result than the prior reported global disproof.
