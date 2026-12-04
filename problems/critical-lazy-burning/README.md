# Critical lazy-burning hypergraphs

**Status: substantial partial answer to a broad original characterization question; independent review and scoped priority pending. No verified-count increment.**

## Original problem

Bonato, Jones, Marbach, Mishura, Zhang, *Hypergraph burning, matchings, and zero forcing*, TCS 1056 (2025), 115529, [DOI](https://doi.org/10.1016/j.tcs.2025.115529), §5/[arXiv:2412.04389v1](https://arxiv.org/abs/2412.04389), p.18 asks to characterize critical k-burnable hypergraphs: lazy minimum k decreases on deletion of any vertex. The source uses weakly induced vertex deletion and spontaneous singleton burning (p.10, Theorem 24). This is not round-based burning.

## Exact structural and complexity results

[Self-contained proof](im-results/horn-realization-criticality-agent14.md) (exact blob `6d3e895685a335fc6646ebe1a7a067e087f1419a`): critical iff every vertex belongs to a minimum seed; contract components of size-two edges to get an exact finite Horn closure system. Conversely every explicit Horn system has a connected simple linear path-port realization, incidence degree <=3, 2-degenerate incidence graph and arbitrary fixed incidence girth. Every prescribed nonempty antichain of subsets is realizable as the projected inclusion-minimal generating family; covering k-uniform families give critical k-burnable. Exact graph vertex-cover representation by rules N(v)->v and new degree5 graph gadget preserving maximum independence shift and core projection. Critical recognition Theta2P-complete, NP-complete under genuine supplied-optimum promise, DP-complete for specified exact k; all hardness connected linear edges sizes2..11, incidence degree<=3, arbitrary fixed girth. Prior graph criticality theorem Burjons et al. Algorithmica 2024 Thm18 credited.

Incidence degree<=2: root multigraph with edges representing original vertices, minimum seeds exactly complements of spanning forests, b=cycle rank, critical iff no bridges. Sharp incidence-degree tractability/hardness threshold. General maximum-cardinality private-witness edge-family criterion; saturated b=n-m critical iff every nonempty edge subfamily has >=2 degree-one vertices (converse gives saturation), incidence forest critical iff no singleton, unary Horn quotient SCC characterization. Four-vertex example excludes single common robust max edge family in general. Broad intrinsic classification and sharper restrictions (particularly uniform rank3) remain open.

## Evidence

[Replay](sims/critical_burning_agent14.py) (blob `091bd6eb359028e40bbb74b7ba99fece11e9ad29`): 52 atlas graphs,1306 actual seed patterns,3147 actual weak deletion optimum tests,721 all small degree<=2 hypergraphs and all their seeds,1113 saturated cases PASS. Primary text inspected, page screenshot unavailable. Scoped priority searches 2026-12-04 favorable, nonexhaustive; elementary deletion/C-matching and source graph complexity credited. No Lean certificate or external peer review. [Partial catalog](../../results/partial-results.md#entry-critical-lazy-burning-agent14).
