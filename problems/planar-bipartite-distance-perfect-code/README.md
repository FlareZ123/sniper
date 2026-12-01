# Planar bipartite distance-d perfect code complexity

**Status:** complete affirmative mathematical candidate, independent review and scoped external priority pending; no verified-count increment.

Bujtás–Iršič Chenoweth–Klavžar–Zhang, Aequationes Math. 100 (2026), article 25, Section 2 immediately before Proposition 2.2, [DOI](https://doi.org/10.1007/s00010-026-01266-w), asks whether the NP-completeness of distance-d perfect-code existence and gamma_d^{2d}<=k remains true for planar bipartite graphs, for every fixed d>=2.

[Self-contained reduction](im-results/subcubic-perfect-code-agent39.md) proves both decision problems NP-complete even on subcubic planar bipartite graphs. A variable root has a pendant length-d path and three depth-d clause connections (two sharing their first edge); its center must be either the root or the first pendant vertex. Perfect coverage of a clause is precisely the positive 1-in-3 constraint. There is a bijection between satisfying assignments and all codes, each of size equal to the variable count. All d>=2 covered, no finite search in the proof. [Exact-cover checker](im-results/check-reduction-agent39.py): 771 code-family comparisons passed locally.

[Connected arbitrary-girth and counting extension](im-results/connected-girth-counting-agent39.md): for every fixed d>=2 and g>=3, NP-completeness and #P-completeness on connected planar bipartite subcubic graphs of girth at least g; assignment-preserving formula preprocessing and 18 exact-cover regressions.

**Cycle-phase classification:** [analytic proof](im-results/cycle-phase-classification-agent39.md) covers every fixed d>=1, 0<=p<=2d and g>=3: NP-complete bounded-cardinality decision and #P-complete counting on 2-connected planar bipartite subcubic graphs of girth at least g; also unbounded perfect-code existence/counting for p=2d. Modular core tiling excludes external centers, even d=1. Parsimonious reductions; 54 bounded-family, 18 unbounded-code and 18 embedded biconnected tests. For p>=2d+1 eccentricity gives polynomial classification. Companion, not a second original-problem count.

**Unrestricted existence classification:** [cycle-blocker reduction](im-results/intermediate-existence-agent39.md) proves NP-completeness also for every fixed d<p<2d on connected planar bipartite graphs, maximum degree six (four when p-d>=2 or floor(p/2)=1). For p<=d existence is automatic; p>=2d+1 reduces to radius; p=2d covered above. Attached C_{2d+2} forces host centers at distance >=p-d from the attachment, with explicit extension-count product. [Intermediate unrestricted counting](im-results/intermediate-counting-agent39.md): #P-complete via exact multiplicity factor using Barish–Shibuya SWAT 2026 cubic counting source; 90 host sums and 31 literal full counts passed, five timeouts. 48/60 full exact backtracks agreed; 12 timed out, all explicit satisfying witnesses checked. Independent review pending.

Next: two independent proof reviews and dated priority assessment, especially any general distance-code hardness theorem predating the source.

**Unrestricted counting classification:** [Low-radius counting classification](im-results/low-p-counting-agent39.md): #P-complete unrestricted counting for every 0<=p<=d by forced-leaf and radius-lift interpolation (growing degree allowed), completing all p<=2d; p>=2d+1 polynomial. 99 exact diagnostic comparisons.
