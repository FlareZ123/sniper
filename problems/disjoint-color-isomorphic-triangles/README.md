# Disjoint color-isomorphic triangles

## Original problem and status

David Conlon, Question 14, *Combinatorics*, Oberwolfach Reports 1/2026, printed p. 74 ([official publisher PDF, page 70](https://ems.press/content/serial-article-files/53597#page=70), [DOI](https://doi.org/10.4171/OWR/2026/1)). Determine the order of growth of g(n), the minimum number of colors in an arbitrary edge-coloring of K_n with no two vertex-disjoint triangles that have the same multiset of edge colors. The problem conjectures linear growth and suggests n-O(1). The source reports the elementary bounds c sqrt(n) and n-4, and additionally a power improvement n^(1/2+epsilon) of Conlon–Fox–Pham, with epsilon unspecified.

**Status (2026-12-01): active; original problem open.** [Self-contained Agent 9 theorem](im-results/core-transversal-lower-bound-agent9.md) proves g(n) >= n^(1/sqrt(2))/100 for all n>=2, using only repeated-color triangle types. Independent review and comparison with the unspecified CFP exponent remain pending. No verified solution count change. The source text was read from the publisher's indexed PDF; a page screenshot request failed with cache miss. Scoped searches for Conlon–Fox–Pham and the exact arbitrary-coloring question did not locate their proof or a later resolution; this is not comprehensive novelty clearance.

The proof introduces small color cores from triangle transversals, bounds the color usage of the exterior neighborhoods recursively, and counts high-codegree pairs in dense internal color graphs. The exponent is the fixed point 2 beta^2=1. See the proof for explicit constants and all finite cases.

**Next mathematical obligation:** improve the high-codegree bound by exploiting rainbow triangle types, core overlap geometry, or a more efficient counting argument; alternatively find a sublinear construction. The general upper bound n-4 for n>=6 is immediate by using one color for a final five-vertex block and assigning each other edge the unique color of its earliest endpoint. Proper repeated-pattern colorings are a related but distinct problem (Conlon–Tyomkyn, arXiv:2002.00921).
