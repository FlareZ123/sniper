# Numerical semigroup quotient rank and normalescence rank

**Status:** active; k=3 quotient, k=3,4 normalescence, and full normalescence rank decidable at author-proof level; general rank algorithms open. No verified original-solution count increment.

## Original questions

1. T. Bogart, C. O'Neill, K. Woods, [When is a numerical semigroup a quotient?](https://arxiv.org/abs/2212.08285), Problem 1.2: an algorithm to decide the k-quotient property.
2. Same authors, [Numerical semigroups via projections and via quotients](https://arxiv.org/html/2306.11564v3), Question 1.9: algorithms to compute normalescence rank and quotient rank. Their Introduction explicitly identifies k >= 3 as the range whose decidability was unknown. The two questions overlap; do not double count the quotient-rank problem.

For a numerical semigroup S, quotient rank is the least k such that S=<b_1,...,b_k>/d for positive integral b_i,d. Normalescence rank is the least k such that S is a projection of the integer points of a rational polyhedral cone in dimension k. Both ranks are at most embedding dimension. We normalize gcd to 1 without loss of generality. This is distinct from the existing dossier on the Frobenius number of a fixed two-generator quotient.

## Progress

- [Three-dimensional decision theorem](im-results/plane-decision-agent95.md): the planar flatness theorem gives a universal strip for a bounded height-one slice. The existence of a suitable triangle (quotient) or polygon with at most e+4 edges (normalescence) becomes finite existential mixed integer-real *linear* feasibility. Fourier–Motzkin elimination and Presburger decision prove termination, including NO instances. This covers all numerical semigroups in the first open dimension k=3, with no bound assumed on original denominators. Higher dimensions remain unresolved.
- [SMT model generator and rational witness checker](sims/plane_decision95.py): exact QF_LIRA constraints; optional libz3 frontend. Tested on <3,5> and <6,7,8>, returning independently Fraction-checked rational triangular witnesses; a short-timeout <9,11,12> run was inconclusive. The proof of decidability is independent of practical solver timeouts.
- [Exact elementary full normalescence rank characterization](im-results/squarefree-relation-criterion-agent95.md): the converse of BOW Corollary 3.2 holds. A single squarefree-side relation gives a normal affine monoid in dimension e-1 via direct rounding. Thus rank <e iff some nonempty generator subset has its halfsum in S. Disjoint positive supports give multiple simultaneous drops. A binary-code strengthening fails for <5,8,9,11>.
- [Full normalescence rank decision in every embedding dimension](im-results/full-normalescence-rank-agent95.md): the fixed generator-coordinate torus formulation stratifies forbidden ages by support. An effective Fourier recursion covers open-avoiding subgroups by finitely many explicitly defined closed subgroups. For a one-dimensional rational kernel, all support-face constraints reduce to gcd divisibility of integer linear forms, hence to decidable existential Presburger arithmetic with divisibility. This gives an alternative full-rank decision (now superseded by the elementary characterization) and reusable subgroup machinery for higher kernels. Higher kernel dimensions remain open.
- [4-normalescence decision](im-results/four-normalescence-agent95.md): normalize one coordinate by flatness; an interior active gap slice bounds a second coordinate globally modulo integral shears, while absence of interior slices separates disjoint endpoint groups. Remaining one-dimensional fibers are decidable by Presburger arithmetic. Together these results decide exact normalescence rank for e<=6. Four-quotient rank remains open.
- Independent review and detailed literature priority check are pending.

## Next mathematical directions

1. Extend flatness-based normalization to higher-dimensional slices without introducing uncontrolled products between integer direction coefficients and unknown vertices/facets.
2. For higher-dimensional normalescence kernels, solve the remaining finite subgroup-containment constraints (variable integer row-lattice membership) from the torus reduction.
3. Improve practical decision procedures and look for small examples whose quotient and normalescence ranks differ.

**Review request:** check the integral-coordinate cone converse, compact polygon reduction, finite strict gap constraints, and real-to-rational feasibility step before any original-problem claim.
