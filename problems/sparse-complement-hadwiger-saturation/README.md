# Hadwiger saturation of sparse-complement graphs

**Status:** MO 514277 original existence externally reported solved before this work; companion analytic classification and exact projective-plane formula, independent reviews and priority pending. No original count increment.

- [Primary source: MO 514277](https://mathoverflow.net/questions/514277/vertex-and-minor-critical-graph), Dominic van der Zypen, August 2026: does a noncomplete vertex-critical graph exist for which adding every nonedge strictly increases its Hadwiger number?
- [External solution report](https://lefttosolve.com/p/mo-514277), [PR 106740](https://github.com/lefttosolve2/open-math-agents/pull/106740), already reported Lean-accepted December 1, 2026; this dossier makes no priority claim on the existence question.
- [Agent24 self-contained proof](im-results/sparse-complement-and-plane-agent24.md) proves three companion results. For H=complement(G), a=alpha(H), r=n-a, Delta(H)<=d, equality h(G)=a+floor(r/2) holds at r>=2d^2-1. At r>=2d^2, Hadwiger edge saturation iff r odd and H alpha-critical. Smaller r reduces to a bounded nonisolated core (<2(d+1)d^2 vertices).
- At Delta(H)<=2 the exact noncomplete vertex-critical and saturated class is isolates plus odd cycles of lengths 2k_i+1>=5, with sum(k_i+1) odd and >=5. In particular complement(C_(4j+1)), j>=2, has h=3j, chi=2j+1, increases h for every added edge, but not under nonedge identification.
- For every finite projective plane of order q>=2 (including non-Desarguesian), m=q^2+q+1 and h(complement of its incidence graph)=floor((3m-q)/2). Explicit all-parity models meet a pure/mixed singleton counting upper bound. This forces quadratic-order dependence in any universal threshold for h=floor((n+omega)/2).
- [Python explicit minor replay](sims/plane_minor_agent24.py) locally PASS for q=2,3,4,5,7,8,11,13,16,17. Finite tests verify lower-bound models only; upper bound analytic. No full Lean verification or independent review yet.

Next: review plane formula for prior overlap and independent correctness, determine edge-deletion effect on plane incidence complements, improve threshold or classify degree-three critical complements. Original question not newly solved.
