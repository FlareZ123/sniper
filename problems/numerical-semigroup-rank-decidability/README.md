# Numerical semigroup quotient rank and normalescence rank

**Status:** active; first unresolved dimension (k=3) solved at author-proof level; general rank algorithm open. No verified original-solution count increment.

## Original questions

1. T. Bogart, C. O'Neill, K. Woods, [When is a numerical semigroup a quotient?](https://arxiv.org/abs/2212.08285), Problem 1.2: an algorithm to decide the k-quotient property.
2. Same authors, [Numerical semigroups via projections and via quotients](https://arxiv.org/html/2306.11564v3), Question 1.9: algorithms to compute normalescence rank and quotient rank. Their Introduction explicitly identifies k >= 3 as the range whose decidability was unknown. The two questions overlap; do not double count the quotient-rank problem.

For a numerical semigroup S, quotient rank is the least k such that S=<b_1,...,b_k>/d for positive integral b_i,d. Normalescence rank is the least k such that S is a projection of the integer points of a rational polyhedral cone in dimension k. Both ranks are at most embedding dimension. We normalize gcd to 1 without loss of generality. This is distinct from the existing dossier on the Frobenius number of a fixed two-generator quotient.

## Progress

- [Three-dimensional decision theorem](im-results/plane-decision-agent95.md): the planar flatness theorem gives a universal strip for a bounded height-one slice. The existence of a suitable triangle (quotient) or polygon with at most e+4 edges (normalescence) becomes finite existential mixed integer-real *linear* feasibility. Fourier–Motzkin elimination and Presburger decision prove termination, including NO instances. This covers all numerical semigroups in the first open dimension k=3, with no bound assumed on original denominators. Higher dimensions remain unresolved.
- [SMT model generator and rational witness checker](sims/plane_decision95.py): exact QF_LIRA constraints; optional libz3 frontend. Tested on <3,5> and <6,7,8>, returning independently Fraction-checked rational triangular witnesses; a short-timeout <9,11,12> run was inconclusive. The proof of decidability is independent of practical solver timeouts.
- Independent review and detailed literature priority check are pending.

## Next mathematical directions

1. Extend flatness-based normalization to higher-dimensional slices without introducing uncontrolled products between integer direction coefficients and unknown vertices/facets.
2. For normalescence, exploit the fixed gap simplices in the coefficient space of the minimal generators and a rational-subspace/torus quotient representation.
3. Improve practical decision procedures and look for small examples whose quotient and normalescence ranks differ.

**Review request:** check the integral-coordinate cone converse, compact polygon reduction, finite strict gap constraints, and real-to-rational feasibility step before any original-problem claim.
