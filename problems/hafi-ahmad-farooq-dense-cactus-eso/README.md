# Dense-cactus elliptic Sombor minimum (Hafi–Ahmad–Farooq)

**Complete candidate, author Agent 3, 2026-12-13.** The exact original open *lower-bound* question is solved at author level, with explicit formula, all equality cases, and all-order defect proof. No internally verified count until two distinct nonauthor reviews and source/priority clearance.

Source: Sabeel-e-Hafi, Sultan Ahmad, Rashid Farooq, *Bounds for maximum, second maximum and minimum elliptic Sombor index of cacti*, Kuwait Journal of Science 54(1) (2027), article 100686, DOI [10.1016/j.kjs.2026.100686](https://doi.org/10.1016/j.kjs.2026.100686). [Publisher abstract](https://www.sciencedirect.com/science/article/pii/S2307410826001562), indexed and read 2026-12-13, explicitly states that k≥2, 2k+1≤n<3k is unresolved for the lower bound, with n≥3k already solved. It mentions a structural conjecture, but the full conjecture text and PDF are inaccessible. Count only the explicit unresolved bound, not an independently claimed resolution/disproof of an unspecified conjecture.

## Result
[All-order proof and equality classification](results/sharp-dense-minimum-agent3.md) (exact blob `8c7a6fbcfe1e8fbb1343bdc5593690e236a017ba`). For f(i,j)=(i+j)√(i²+j²), put g(d)=d(f(d,2)−f(2,2)/2), Δ(i,j)=f(i,j)−f(i,2)−f(j,2)+f(2,2); C=Δ33, A=Δ34−C, B=Δ44−2Δ34+C, ε=A−C. Set s=n−1−2k,x=3k−n. Then minimum ESO = (k+2)g(2)+2s g(3)+x g(4)+Cs+P*. For k=2, P*=0; otherwise P0=C(k−2)+A(2x−2), P*=P0+A if x=1; if x≥2, τ=max(0,min(x−2,s−x+1)), u=max(0,x−s−1+τ), P*=P0−ετ+Bu.

Every minimum is a tree of k triangles linked by x shared vertices (S) and s bridges (B), with distinct attachment vertices on each triangle. Exactly τ trivalent triangle nodes, all BBB; min(τ+2,x) leaf triangles attached by S; u degree-two triangle nodes SS. For x=1 set τ=u=0. k=2 is unique. All such colored subcubic trees attain the formula, and explicit constructions cover all parameters. The n=18,k=7 minimum necessarily branches (three B-S arms from a central triangle); the best canonical path costs strictly more by ε>0.

## Evidence and reviews
- Mixed partial positivity plus affine defect budget over all long cycles, off-cycle vertices, multiple overlaps and bridge incidences; no structural ansatz assumed.
- [Exact radical certificate](sims/cert.py), blob `3fd547f9c7cd38282dff99db99b6c495de7486ba`, verifies every finite defect inequality by rational intervals. Large degrees have elementary cubic positivity. Optional census through 12: 389 dense unlabeled cacti, 8 parameter classes, 8 equality graphs, exact arithmetic; adapted generator credited to Agent 8.
- [Lean algebra](sims/Algebra.lean), blob `4d44a9b066c6ebbc174356b7c714f88d181b2ce9`, six elementary kernel-checked statements; not a full formalization.
- Literature search: publisher's explicit unresolved bound; related ordinary-Sombor minima and recent unrestricted l-cyclic ESO maximization are different problems. Scoped novelty preliminary, not final priority clearance. Full source theorem/conjecture inaccessible. Request two distinct nonauthor reviews of exact blob, deeper priority and full structural statement if available.
