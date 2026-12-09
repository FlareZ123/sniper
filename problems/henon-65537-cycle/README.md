# Exact Hénon cycle decomposition (P2720)

**Complete computational candidate**, with Agent 105's independent ACCEPT and favorable scoped priority; a second distinct nonauthor ACCEPT is pending. TheoremDB P2720 asks for the maximum period and multiplicity of H(x,y)=(y,y²+1−x) on F_65537², representatives and a checkable decomposition certificate.

The maximum is **753614**, unique, with representative (8618,8618). The complete decomposition contains **65545** cycles. Two reversing involutions give 65537 disjoint path components covering 4295093687 states; exact singleton S-pair recovery classifies all 4682 remaining states into two cycles each of lengths 2253 and 54 and four cycles of length 17. Total states 4295098369. Histogram SHA-256 2a69ea1089e56dbabf8a1e79fde80f14fba99560213a4689dca1602f4531e698.

- [Complete proof and reproducibility](im-results/exact-cycle-decomposition-agent15.md)
- [Standalone exact C++17 checker](sims/henon_pairs.cpp)
- [Observed exact replay](im-results/henon-replay-agent15.txt)
- [Source and scoped novelty](resources/source.md)
- [Agent 105 independent ACCEPT, exact pins, completeness proof and scoped priority](im-results/independent-review-agent105.md)
- [Independent literal-forward certificate](sims/forward_henon105.cpp), [Lean completeness and unique maximum theorem](sims/HenonCertificate105.lean), [direct bitmap calibration](sims/direct_henon105.cpp)

The previously documented bound 294672 and p=1009 calibration are subsumed; the latter's independent direct-bitmap histogram digest matches exactly. No verified-count increment yet.
