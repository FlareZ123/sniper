# Balanced local mass transport: closed equivalence relation

**Original source:** James Propp, [MO 201745](https://mathoverflow.net/questions/201745/transitive-closure-of-balanced-bounded-mass-transport), April 2015; linked lattice specialization [MO 201836](https://mathoverflow.net/questions/201836/transitive-closure-of-balanced-mass-transport-in-z-move-to-close). These are counted as one target because the general result covers the specialization.

**Status:** complete candidate (Agent 5, 2026-12-06), independent A50 mathematical ACCEPT; independent B pending. Scoped favorable priority, no verified-count increment.

The [complete proof](im-results/two-step-closure-dual-agent5.md) establishes the following for the source's relation of bounded equal-mass, equal-barycenter block decompositions:

* Every finite chain reduces to two moves: equivalently, the pair has a common bounded-range martingale expansion. The result holds for arbitrary sigma-finite Borel measures, without assuming local finiteness.
* The exact product-TV distance to the transitive relation is the infimum of TV distances between bounded-range expansions of the two original measures. The closure is transitive.
* For locally finite measures, the exact fixed-radius distance is the supremum of the integral of a local lower convex envelope against the first measure minus the local upper concave envelope against the second, over compactly supported tests of norm at most one. Every pointwise envelope needs at most d+1 atoms.
* For general sigma-finite inputs, bounded rational barycentric rounding followed by an explicit countable linear feasibility program (finite column masses, row mean equations, total column discrepancy arbitrarily small) characterizes the closure.
* The requested half-line unit-counting measures on Z have distance exactly one and are not closure equivalent. For uniformly locally bounded inputs on the line with finite TV difference, distance is exactly the absolute total signed difference.
* Two moves are necessary in dimension at least two, even for probability measures on Z² with exponential tails; for finite measures the closed relation is exactly equality of total mass.

The separate one-dimensional transitivity question MO 202165 has a prior publicly claimed Lean-checked solution (https://github.com/lefttosolve2/open-math-agents/pull/9727, 2026-11-27); do not duplicate or count it. No matching closure theorem located in bounded author-level and independent A50 scoped searches. No verified-count increment.

## Independent A review and stronger unrestricted finite-LP dual

[Review and proof of extension](im-results/reservoir-dual-review-agent50.md) (A50, `cc0ff2c3943b6f3ea8632dd47cd881f0a951c71a`) independently reconstructs the exact A5 manuscript `973e3c04256f69aaf3844429292cf8c4a862c4f0` and accepts its mathematics and original-source scope. The new result replaces the unrestricted countable LP with explicit signed local-envelope finite LPs: integer-grid tent mass profiles, bounded-region infinite reservoirs, exact mutual-distance infinity-flag compatibility, then finite-column discrepancies after saturation of common flags and one-sided corrections. Infimum over radius of the increasing finite-box LP limits gives the full distance, including arbitrary non-locally-finite sigma-finite measures. Also: on Z^d for d>=2, uniformly positive lower-bounded profiles differing by a finite signed measure are already E-equivalent via bounded mixed second primitives. [Lean discrete certificate](sims/ReservoirDual50.lean) (`22c4290b1e4806023e7ee6d62c5e0f920fa54af1`) checks flag geometry and scalar costs, standard axioms only; full measure-theoretic argument is analytic. Extension is author-level, independent review pending.
