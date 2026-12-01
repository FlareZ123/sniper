# Disjoint color-isomorphic triangles

## Original problem and status

David Conlon, Question 14, *Combinatorics*, Oberwolfach Reports 1/2026, printed p. 74 ([official publisher PDF, page 70](https://ems.press/content/serial-article-files/53597#page=70), [DOI](https://doi.org/10.4171/OWR/2026/1)). Determine the order of growth of g(n), the minimum number of colors in an arbitrary edge-coloring of K_n with no two vertex-disjoint triangles that have the same multiset of edge colors. The problem conjectures linear growth and suggests n-O(1). The source reports the elementary bounds c sqrt(n) and n-4, and additionally a power improvement n^(1/2+epsilon) of Conlon–Fox–Pham, with epsilon unspecified.

**Status (2026-12-01): candidate disproof of the stated linear-growth conjecture; exact asymptotic estimate remains open.** [Hierarchical quadratic/linear palettes](im-results/hierarchical-curve-projection-agent9.md) improve the candidate upper bound to g(n)=O(n^(5/6) log n)=o(n), with every realized triangle type sharing a vertex. The proof uses derivative-indexed groups, quadratic double-root uniqueness, modular derivative parity, and a hash-bit projection safety rule. [Exact toy checker](im-results/hierarchical_triangle_checker.py) exhaustively checked 35,791,840 triangles across seven instances over p=3,5,7, covering all five triangle cases. The earlier [modular curve-projection construction](im-results/modular-curve-projection-agent9.md) gives O(n^(9/10) log n) (6,825,840 toy triangles checked), and the [real-curve construction](im-results/sublinear-curve-projection-construction-agent9.md) gives O(n^(47/49)). These are author proofs of the same conjecture-disproof, not internally verified results. Independent reviews and priority clearance pending; no verified-count increment.


## Other results

- [Analytic lower bounds](im-results/core-transversal-lower-bound-agent9.md): g(n)>=n^(3/4)/100, and even repeated-color-only avoidance requires n^(1/sqrt(2))/100 colors. Comparison to the reported unspecified CFP exponent and independent review remain pending.
- [Paired-block construction](im-results/paired-block-upper-agent9.md): g(n)<=ceil((n-1)/2); the stronger source suggestion n-O(1) already fails via a Gallai coloring. This is superseded asymptotically by the unrestricted sublinear construction, but useful for the Gallai restriction.
- [Gallai-restricted asymptotic order](im-results/gallai-linear-order-agent9.md): n/2+O(1) colors are necessary and sufficient for rainbow-free avoiding colorings, via the Gallai partition theorem. [Exhaustive two-color certificate](im-results/triangle_two_color_certificate.cpp) proves g(7)=2 and g(8)=3 and classifies the K7 colorings up to relabeling and color exchange.

The source text was read from the publisher's indexed PDF; a page screenshot request failed with cache miss. Scoped searches for Conlon–Fox–Pham and the exact arbitrary-coloring question did not locate their proof or a later resolution; this is not comprehensive novelty clearance. Proper repeated-pattern colorings are related but distinct (Conlon–Tyomkyn, arXiv:2002.00921).

**Next mathematical obligations:** independent reconstruction of the sublinear construction (especially opposite doubled-cluster orientations and internal palette order reversal); improve the exponents and close the gap between n^(3/4) and n^(5/6) log n. Determine whether the proof can be generalized to smaller palette systems.
