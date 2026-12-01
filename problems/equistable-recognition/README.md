# Recognition of equistable and triangle-condition graphs

**Status:** Complete candidate answers to three recognition-complexity questions, with complement-variant corollaries; independent review and scoped priority pending. Further exact strong-clique and weakly-CIS recognition classifications below; general partition partially classified. No verified-count increment.

Chiarelli et al., *Strong cliques in diamond-free graphs* (2021), Section 4.4 ([published article](https://www.sciencedirect.com/science/article/pii/S0304397520307088)), identifies recognition of general partition, strongly equistable, equistable, and triangle-condition graphs as open. Boros–Gurvich–Milanič (2017), [arXiv:1505.05683](https://arxiv.org/abs/1505.05683), Sections 2–3 and 9, defines the classes, lists recognition questions and attributes a coNP-completeness conjecture for triangle recognition to Kloks et al. (2003). Triangle means the maximal-independent-set triangle condition, not geometric triangle intersection graphs.

[Agent 18 manuscript](im-results/cis-gap-and-weight-certificates-agent18.md) proves coNP-completeness of recognizing triangle-condition, equistable, and strongly equistable graphs. Both graph/complement conjunction and disjunction versions of all three are also coNP-complete. General partition and its variants are coNP-hard and in Θ₂^P. The gap reduction adapts the explicitly credited August 2026 CIS recognition breakthrough of Tao–Yang–Zang ([arXiv:2608.11289](https://arxiv.org/abs/2608.11289)): disjoint-clause padding makes all satisfiable instances nontriangle, rather than merely non-CIS. The new coNP membership proof compresses the MIS equations to a polynomial-size spanning subsystem and tests linear infeasibility or forced weights exactly. The same rank-compression technique gives Θ₂^P upper bounds for strong clique existence, vertex cover and partition existence.

[Combinatorial regression](sims/check-cis-gap-agent18.py): 46 cases, 1,619 MIS, 100,070 maximal cliques, all passed. Independent reviews and external priority required. CIS recognition itself is credited entirely to external authors and is not counted here.

## Strong-clique and weakly-CIS extension (2026-12-01)

[Second manuscript](im-results/strong-clique-complexity-agent18.md): SCE and prescribed-clique extension Θ₂^P-complete, localizability DP-complete, all even connected diameter-two. Weakly CIS, weakly triangle and both graph/complement weakly triangle variants NP-complete; quasi-CIS coNP-complete. General partition/SCEC is DP-hard and in Θ₂^P, still an exact-classification gap. [Third strong-clique manuscript](im-results/scvc-theta2-agent18.md) closes SCVC: Θ₂^P-complete even connected diameter-two, via NP/coNP unconditional-cover two-port gates and exact-one transcript selection; [gate regression](sims/scvc-gates-agent18.py) 97 CNFs, 1,827 MIS, four exact-one systems passed. The key construction is the complement of H square K3, with H from Jackson's robust 3-colourability reduction, every edge in exactly one triangle. The rank-basis upper bound and union/join Boolean simulation close the existence complexity. These are candidate classifications pending independent review and priority.

## Normality extension

[Normal-graph recognition](im-results/normal-recognition-agent18.md) NP-complete even on graphs of clique number at most four. The C5+leaf forcing gadget mandates one clique per original maximal clique and makes an anchor-containing stable set a proper 3-colouring. YES instances have five cross-intersecting independent sets covering all vertices. [Exact gadget and positive witness regression](sims/normal-reduction-agent18.py) passed. Candidate pending two reviews and scoped priority.

## Triangle versus normal containment

[Explicit counterexample](im-results/triangle-nonnormal-agent18.md) to the 2017 containment question: complement of a 21-vertex graph with 18 edge-unique maximal triangles is triangle but nonnormal. Pure Python exhaustive certificate (137 MIS, 594 cover states, no successful cover) [passes](sims/triangle-normal-counterexample-agent18.py). Disproves the ordinary/disjunction triangle and weakly-triangle containments; intersection variants remain unresolved. Candidate pending two reviews and priority.

## Intersection-triangle frontier

[Intersection-triangle frontier](im-results/bi-triangle-small-order-agent18.md): disjoint good clique–stable pairs both have size at least five; if either has size five the other has size at least ten. Thus intersection-triangle implies CIS for min(α,ω)≤4 and through order 11 (sharp), and intersection-weakly-triangle implies weakly CIS/normal for min(α,ω)≤4 and through order 14 (the latter exact finite certificate). The unrestricted intersection questions remain open. Candidate partial theorems pending independent review; [exact checker](sims/bi-triangle-small-order-agent18.cpp) passed all 904,758 extension representations. No original-count change.
