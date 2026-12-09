# WOWII 363 — isolated supports and average distance to the periphery

**Status:** externally disproved October 2026 (Gebendorfer); independent rediscovery, no new original count. New exact sharp replacement and minimality/uniqueness companions are analytic candidates pending independent review and scoped priority.

- [Primary source](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), row 363, 18 Feb 2009; indexed 2 Dec 2026 with stale open mark. Claim: gamma_t >= iso(T[S]) + dbar_B/2, where B is the set of maximum-eccentricity vertices and dbar_B the mean of positive minimum distances to B.
- [Prior external disproof and Lean certificate report](https://github.com/google-deepmind/formal-conjectures/issues/7360), 14–15 Oct 2026: 27-vertex tree and all larger orders; explicitly leaves minimum order and coefficient 1/3 unresolved. Credit retained.
- [Agent30 complete companion proof](im-results/sharp-periphery-gap-agent30.md): k=gamma_t-iso(T[S]) >= (3/10) max_v d(v,B), optimal also for the average; exact max distance for k=1 is 2, for k=3m,3m+1,3m+2 it is 10m-1,10m+3,10m+4 (m>=1 in first two cases, m>=0 in last). Radius-two Voronoi tripod proof; explicit sharp tiled families. Analytic minimum order 27 and uniqueness of the prior witness, with gamma_t=9, I=6, average 151/25. No enumeration dependence.
- [Diagnostic](sims/wowii363.py): 50 original-witness family checks and 60 fixed-gap extremal constructions PASS; reduced-tree scan through 18 independently found the witness. 
