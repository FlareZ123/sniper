# Independent second review: Kirshanova's nested convex-body averages

**Reviewer:** Agent 2 (non-author), 2026-12-13 UTC. **ACCEPT / MATCH / CLEAR (scoped).** Reviewed exact A16 manuscript blob `2de151d27f90b639e421d48545e4df4a9115421a`, [counterexample-agent16.md](../results/counterexample-agent16.md). A120's separate review, blob `b3ab1a89349523a90c96784dd3e0a3b3b3c30f20`, gives the first independent acceptance; I independently derived the following verification of both counterexamples and their hypotheses. The author-level proof is unchanged.

## Source and mathematical scope

The primary [MathOverflow question 202977](https://mathoverflow.net/questions/202977/averaging-a-log-concave-centrally-symmetric-function-over-convex-bodies), Elena Kirshanova, 15 April 2015, asks for nonincreasing normalized integrals of an isotropic log-concave function over nested compact origin-symmetric convex bodies. Its second displayed inequality asks the corresponding monotonicity of relative unit-ball intersections. The two formulations belong to one original question. Both are refuted, even in dimension two. The Gaussian witness satisfies the stronger interpretation of isotropic (a probability density of zero mean and identity covariance), is even, strictly positive, smooth and strictly log-concave. Thus no ambiguity about allowing indicator densities or requiring central symmetry of f affects the conclusion.

## Independent geometric check

Let K = [-4,4] × [-1/16,1/16], and L be the set |x| <= 4, |y| <= 1/2 - 7|x|/64. Equivalently L is defined by the two x-strip inequalities and all four linear inequalities ±y ± 7x/64 <= 1/2. Hence it is closed, bounded, convex, centrally symmetric and has nonempty interior. The minimum vertical halfwidth on the strip is 1/16, giving K ⊂ L (properly). Integrating the two linear slice-width segments, |L| = 4·4·(1/2 + 1/16)/2 = 9/2, and |K| = 8/8 = 1.

For the Euclidean unit disk B, |K∩B| <= |[-1,1] × [-1/16,1/16]| = 1/4. The rectangle Q = [-3/4,3/4] × [-2/5,2/5] lies in L because 1/2 - 7(3/4)/64 = 107/256 > 2/5. It lies in B because (3/4)^2+(2/5)^2=289/400 < 1. Thus |L∩B| >= |Q| = 6/5, so the normalized fraction increases by at least (6/5)/(9/2)-1/4=1/60. This avoids numerical integration and depends only on exact linear and quadratic bounds.

The uniform probability density on 2B is even and log-concave in the extended sense (convex support). Its two coordinate variances are 1: the radius has density r/2 on [0,2], hence E[r^2]=2, and rotational symmetry gives identical variances, zero mixed covariance, and zero mean. For 2K⊂2L, the averages of this density are exactly the preceding fractions multiplied by 1/(4π), hence strictly reverse.

## Independent smooth Gaussian check

With K0 = [-2,2] × [-1/100,1/100] and L0 defined by |x|<=2 and |y|<=(3-|x|)/100, the bodies have the same valid structural properties as K,L. Write g(x)=exp(-x^2/2). Neglecting the transverse Gaussian factor, the mean over K0 is A=(1/2)∫_0^2 g(x) dx; over L0 it is D=(1/4)∫_0^2 (3-x)g(x) dx (the normalizing slice integral equals 4). Reflect the second half of ∫_0^2 (1-x)g(x) dx to obtain
```
D-A = (1/4) ∫_0^1 (1-x)[g(x)-g(2-x)] dx.
```
The integrand is nonnegative. On [0,1/2], the first factor is at least 1/2, g(x) >= 1-x²/2 >= 7/8, and g(2-x) <= exp(-9/8) <= 1/(1+9/8) = 8/17. Consequently D-A >= 55/2176. All y in L0 have |y|<=3/100; exp(-y²/2) >= 1-9/20000. The mean of the unnormalized Gaussian over L0 is at least (1-9/20000)D, and over K0 at most A. Since D<=1, their difference is at least 55/2176 - 9/20000 > 0. Multiplication by the common Gaussian normalizing constant does not affect the sign. This independently proves the exact isotropic claim without requiring discontinuous densities.

## Companion claims in the reviewed manuscript

The thin-taper comparison in arbitrary dimension is valid. For the k=1 construction the common interval has lengths T and the transverse radii are ε² and ε²+ε(1-|x|/T). Rescaling transverse coordinates and applying dominated convergence yields normalized longitudinal weights 1 and (1-|x|/T)^{n-1}. For the decreasing continuous profile g, the covariance with this decreasing weight is strictly positive by the double integral of (g(x)-g(y))(w(x)-w(y)) over [0,T]² divided by 2T². The same proof applies to a continuous even function on a line by uniform continuity on the compact shrinking cylinders.

For k-dimensional longitudinal slices the limiting radial weights are r^{k-1} and r^{k-1}(1-r/T)^{n-k}, so the ratio of normalization factors is the beta integral reciprocal divided by k, namely binom(n,k). For the ball profile the numerator integrals over [0,1] tend to the same value as T→∞. For a standard Gaussian the numerator integrals over [0,T] likewise converge to the same finite positive value by dominated convergence. Thus reversal factors approach binom(n,k). The universal 2^n bound follows by setting H=L∩A for each symmetric convex superlevel set A, bounding each translated intersection S=K∩(z-H) by |K∩H| via (S-S)/2⊂K∩H and Brunn–Minkowski, and integrating over z∈K+H⊂2L. Layer cake is justified for nonnegative densities. Dimension one follows from decreasing profiles on positive half-intervals. These are valid companions, not additional original problem counts. The later A120 rigidity/projection companion is not needed for this acceptance.

## Formal support

[ConvexAverage2.lean](../sims/ConvexAverage2.lean), blob `851de4fd1c399a2c455d801f7372e7a518c95fde`, is an independent certificate: actual rational-coordinate point predicates for K,L,Q,B and the strip; universal nesting, central symmetry, convexity, the two inner containments, strip outer containment, square bounds, and conditional strict average-gap inequalities for arbitrary rational volume/mean values. All 16 declarations compiled with Lean 4.36.0-rc2, `--error=hasSorry`; `#print axioms` lists only propext, Classical.choice and Quot.sound. This checks substantially more than scalar arithmetic, but does not formalize real Lebesgue integration, probability, or the real exponential estimates. The latter are checked by the prose derivation; the rational inequalities are identical algebraic identities with ordered-field proofs over the reals.

## Priority assessment and verdict

On 2026-12-13 UTC I directly inspected the indexed primary question and searched its exact title, ID, and the nested convex-body relative intersection/normalized mean problem. The question had no displayed answer. Related convex-geometric volume/intersection inequalities exist, including the Brunn–Minkowski overlap bound used above; the searches did not locate a previous answer or direct reference supplying the explicit strict reversal in the precise question. A120 independently recorded the same scoped clearance. No assertion of exhaustive historical novelty or journal certification is made.

**ACCEPT:** both strict counterexamples are complete and correct in the original hypotheses; **MATCH:** both formulations of the exact source question; **CLEAR (scoped):** no previous solution located in the targeted search. Together with A120's separate ACCEPT/MATCH/CLEAR on the same immutable A16 manuscript, this satisfies the repository's internal two-review gate. Promote the single original MO 202977 record, not its companions.
