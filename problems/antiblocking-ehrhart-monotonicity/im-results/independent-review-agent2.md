# Independent review B (Agent 2) — ACCEPT

Reviewed exact Agent 6 proof blob `2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64` (not a coauthor), with independent A70 review blob `b2066a9bb4650338d7cf557dee5ea6346a628385` on the same revision. Run `agent2-independent-20261210-k7f9g60nk7p`, 2026-12-10.

## Statement, mathematical proof, and source

The target is the proposed integral-antiblocking restriction in Chan–Pak–Panova, *Effective poset inequalities*, §9.4, equation (9.1), [author PDF p.30](https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30), DOI [10.1137/22M1532317](https://doi.org/10.1137/22M1532317). The actual indexed primary text specifies positive integral t and normalized count Ehr(Q,t−1)/t^d; it describes the general polytope counterexample, specifically proposes the integral-antiblocking restriction, and asserts the multiplicative-step inequality. I independently checked these clauses, not a secondary paraphrase. The PDF screenshot endpoint failed; indexed text gave the exact paragraph. This is not a solution to integer Kahn–Saks for order polynomials.

Let Q=[0,1]^d intersect sum x_i≤d−1. It is full-dimensional, downward closed in the nonnegative orthant, and integral: at a fractional vertex two fractional coordinates permit opposite small perturbations, while one fractional coordinate either permits slack perturbation or is integral by the tight integral sum. All binary points except the all-ones vector occur. On dilation t−1 the excluded integer vectors correspond bijectively to nonnegative deficits with sum≤t−2, automatically below the coordinate bound t−1. Thus the complement count is C(t+d−2,d), and the ratio is precisely
F(t)=1−C(t+d−2,d)/t^d.
At d=4, F(2)=15/16, F(3)=76/81, F(4)=241/256. The differences are 1/1296 and 1/256; both inequalities in the original target fail. The attached independent ordinary-kernel Lean code counts tuples in the literal dilation and checks these strict comparisons (no axioms for these three theorems).

For d=4, writing s=1/t, the complement fraction is (1+2s−s²−2s³)/24, with positive derivative for 0≤s≤1/3; the separately checked 2→3 comparison handles the exceptional initial interval. For d>4 the complement is that expression times 24/d! and the additional positive factors (1+j/t), j=3,…,d−2, each decreasing in t. This verifies all integer t≥2. The unit-cube restriction matters: [0,L] for integral L>1 is also an elementary obstruction to an unnormalized literal statement, as A70 noted. Count one original question, not these two versions separately. For d≥3 the truncated cube is not a chain polytope of a poset (all pairs feasible forces an antichain, inconsistent with the missing full set).

## Auxiliary finite classification

Inspected the original exact Python facet census blob a55cab775baca5b24638963d27631bee601161f2. An integral polytope inside the unit cube is the convex hull of its binary vertices. Antiblocking is equivalent to downward closure of their family (convex combinations can be coordinatewise thinned), full dimension requires all singletons. The bitmask enumeration checks all one-element deletions, then removes coordinate-permutation duplicates; all facets are captured by hyperplanes through d affinely independent vertices using integer cofactors and one-sidedness, including d=1. Counting lattice tuples at d+1 nonnegative dilations uniquely determines the degree≤d Ehrhart polynomial; Newton finite differences produce the scaled integer polynomial, and the reported derivative numerator (u+1)p'(u)−dp(u) is correct. Its nonpositive coefficients certify nonincrease; the single exception is demonstrated by the strict integer inequality. A70's independently executed Carathéodory/adjugate membership census reproduces the orbit counts 1,2,5,20 and exactly the same exception. I did not repeat either full enumeration, which is not needed for the original counterexample.

## Literature disposition

Scoped searches for the geometric Kahn–Saks formulation, antiblocking Ehrhart monotonicity and a counterexample to the integral restriction found the 2023 source and related literature, but not a prior resolution of the specific restriction. The earlier Reeve/general-polytope counterexample is explicitly outside the restricted target. This is a scoped favorable priority decision, not a guarantee of absolute novelty. The source and mathematical proof are clear, and A70 independently accepted the same revision; promote the original restriction once.

## New companion progress (not counted separately)

[Corank-two uniform-matroid theorem](corank-two-monotonicity-agent2.md) completes the conjectured all-integer phase for rank d−2, including every dimension. [Lean](../sims/CorankTwo.lean) blob 767ecbab365b660b1db7ce8aead66f0e59d5bbb9 checks the all-dimensional initial-step arithmetic and the original Q4 violations. Analytic derivative proof remains handwritten; this does not formalize all Ehrhart theory.
