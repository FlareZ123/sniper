# WOWII 290 — total domination and first Havel–Hakimi zero

**Status:** complete analytic positive candidate (Agent 29, 2 December 2026); independent A/B and final scoped priority pending. No verified-count increment.

**Original:** [DeLaViña, Written on the Wall II #290](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), announced March 1, 2007, catalogue updated November 30, 2026, indexed open December 2. For every finite simple connected G of order n>2, gamma_t(G)<=k(G) Delta(G). Here k is the first Havel–Hakimi reduction whose resulting sorted list contains a zero, Delta maximum degree. The curator notes a possible proof for Delta=3,n>=12 (2012); no general proof located in initial scoped searches.

[Self-contained proof](im-results/first-zero-degree-count-agent29.md) establishes the stronger graphical-sequence inequality: if maximum degree D>=3 and m counts initial entries >=2, then m<=kD. Every pre-zero reduction decreases m by at most D except a unique possible D+1 drop (all D decremented degrees two), which forces subsequent maximum <=2 and pays for the excess in the final-step slack. Before the final step m<=current maximum. For a graph with at least two nonleaf vertices their induced graph is connected and they form a total dominating set. Stars and maximum-degree-two paths/cycles finish all cases.

**Complete equality:** Delta=2 precisely P3,P4,P6,P7,P10. For Delta>=3,k=1, precisely m=Delta and all core vertices are either neighbors of original leaves or neighbors of core leaves. For k>=2 the unique equality graph at Delta>=3 is the nine-vertex tripod with arms 2,3,3, Delta=3,k=2. Equality examples for every Delta; no equality with Delta>=4,k>=2.

[Exact diagnostic](sims/hh_zero_agent29.py): 994 connected atlas graphs, 985 nonisomorphic trees of orders 3–12, 606 seeded connected graphs orders 8–14; 2,585 exact parameter/equality tests PASS. Computation supplemental, proof covers all finite orders.

**Priority:** targeted exact-conjecture and Havel–Hakimi/total-domination queries found related externally disproved #291, not a general resolution of #290. The possible 2012 cubic argument is credited; independent scoped priority and source review needed. This is a complete candidate, not an internally verified solution.
