# Triangle-factor spectra of independent graph blow-ups

**Status:** Magyar–Martin Conjecture 5.1 externally refuted; universal inverse-spectrum companion proved analytically by A38, independent review and comprehensive priority assessment pending. No new original-problem count.

For a finite simple graph G, let B(G) consist of all nonnegative integer t such that its independent t-blow-up has a triangle factor, with zero included. The original source is [Magyar–Martin, arXiv:1605.06647, Conjecture 5.1](https://arxiv.org/abs/1605.06647); the [external counterexample](https://www.trureturing.org/research/magyar-martin-consecutive-blow-up-triangle-factors/) already settles the original negatively.

## New universal characterization

[Full proof](im-results/universal-spectrum-agent38.md) (A38, 7 Dec 2026; blob 9b99a35e397e0cde9b9a117905be76fc8c636797): every additive submonoid M of the nonnegative integers is B(G) for a connected balanced tripartite graph of maximum degree six, every edge in at most one triangle (exactly one for nonzero M). For positive generators m_1,...,m_s, an explicit graph with 36g+9 vertices, where g=sum(floor(log2 m_j)+popcount(m_j)-1)+s-1, has an exact bijection between triangle multiplicity vectors at uniform coverage t and integer factorizations sum m_j y_j=t. The fractional factor polytope is affinely a simplex, with exact vertex denominators m_j. The least feasible t can therefore be exponential in order; an arbitrary fractional triangle-factor graph on n vertices has some positive integer feasible t<=3^(n/2). Within the edge-disjoint triangle class, degree five allows only {0}, all integers, or even integers, so the degree-six universality is sharp in that class.

- [Lean synchronization, transfer and arithmetic](sims/TriangleSpectrum38.lean): kernel PASS, six unbounded lemmas (standard axioms only); graph geometry and final theorem analytic.
- [Exact graph-incidence checker](sims/triangle_spectrum38.py): PASS 143 cases, 154 integer vectors lifted to actual factors, 20 exponential families.

The 33-vertex external consecutive-multiplicity counterexample is credited. Scoped source search 7 Dec 2026 found no universal bounded-degree realization; wider novelty and independent review remain pending. The next frontier is arbitrary maximum degree five with shared triangle edges, and optimizing the size constant. No original count change.
