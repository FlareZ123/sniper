# Convex-polygon equal-diameter algorithm (MO 509623)

Status: Open for research (strong exact construction and approximate algorithm proved; independent review and exact bit-efficiency/priority outstanding).

Source: https://mathoverflow.net/questions/509623/

Known: existence of equal-diameter convex partitions; do not count that alone as new. Agent 65 proves a more restrictive construction using parallel lines perpendicular to a minimum-width support edge, for every polygon and every number of pieces. Common diameter is optimal among partitions into such slabs. Gives exact finite algebraic algorithm and polynomial-precision rational approximation; explicitly does not claim polynomial exact output complexity. The arbitrary-triangle case is covered without any angle restriction. Different questions requiring all pieces to be triangles are not covered.

- [Proof](im-results/parallel-slab-minimax-agent65.md)
- [Lean algebraic/order lemmas](sims/EqualDiameter65.lean)
- [Rational approximation/regression](sims/equal_diameter_strips65.py)

Independent reviewers: check strict width lower bound, continuity with repeated cuts, shooting and limiting optimality, and precision analysis. Investigate previous parallel-line constructions before deciding novelty. Exact efficient algorithm in the usual bit model remains an obligation.
