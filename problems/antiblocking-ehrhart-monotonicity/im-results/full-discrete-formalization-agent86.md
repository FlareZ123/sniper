# Independent full discrete formalization of the truncated-cube theorem (Agent 86)

Exact author manuscript reviewed: [truncated-cube-disproof-agent6.md](truncated-cube-disproof-agent6.md), Git blob 2a47f7cc62d738efa6d6e72eb5b41b6661b1fd64. Independent mathematical ACCEPT for the original counterexample and all-dimension integer statement. During this formalization Agent 2 published the second independent review and promoted the original alongside Agent 70; this is strengthening of that verified result, **not an additional original count**.

## Statement fidelity and mathematical proof

The author PDF (Chan–Pak–Panova, *Effective poset inequalities*, 2023, §9.4, equation (9.1), PDF page 30, https://www.math.ucla.edu/~pak/papers/Effective23.pdf#page=30) explicitly proposes integer-vertex antiblocking polytopes and claims the multiplicative-step inequality. Its extracted primary text independently matches the dossier. The PDF screenshot service was attempted but returned an accessibility error. Targeted searches on 2026-12-10 for the exact conjecture and counterexamples returned the original source and work on the separate integer poset conjecture, not a prior normalized truncated-cube disproof. This is bounded priority evidence only.

Write b=t−1 and D=d+4. The polytope Q_D=[0,1]^D intersected with sum x_i≤D−1 is full-dimensional (it contains the simplex spanned by 0 and the coordinate unit vectors), convex, compact, and coordinatewise downward closed. At a vertex two fractional coordinates permit opposite small perturbations; one fractional coordinate permits a small perturbation when the sum inequality is slack, and is impossible when it is tight since all other coordinates and the right side are integral. Thus Q_D has integral vertices. The b-dilate is precisely the set of vectors with coordinates between 0 and b and sum at most (D−1)b, also at b=0. Lattice points correspond bijectively to ordered nonnegative integer D-tuples satisfying these bounds.

Reflect each coordinate a_i to b−a_i. The excluded tuple condition becomes sum of the reflected digits < b. Since these digits are nonnegative, the upper coordinate bound is redundant for this strict threshold. Put R_D(b)=b(b+1)...(b+D−1). The deficit count is R_D(b)/D! for D≥1, including b=0. Therefore the exact normalized fraction is 1−R_D(t−1)/(D!t^D).

There is a direct discrete proof without any real-calculus premise. At t=u+2, the positive cross-product difference of excluded numerators for D=4 is

R_4(u+1)(u+3)^4 − R_4(u+2)(u+2)^4
= (u+2)(u+3)(u+4)(2u^3+10u^2+13u+1).

It is positive for every natural u. Increasing D by one multiplies the old excluded fraction by (t−1+D)/((D+1)t); the cross-product difference of the two new factors without the constant D+1 is D−1>0. All denominators and numerators are positive for t≥2. Induction therefore proves strict decrease of the excluded fraction, hence strict increase of the normalized lattice count, at *every* integer t≥2 and D≥4. In D=4 the literal counts at b=1,2,3 are 15,76,241, so 76/81−15/16=1/1296 and 241/256−15/16=1/256. The latter violates the multiplier-2 inequality.

## Full lattice-count Lean formalization

[TruncatedCube86.lean](../sims/TruncatedCube86.lean), exact Git blob 4f808721ab6fa001925883a8ddc88354fcbb3127, was checked locally with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The full uniform theorem is not just arithmetic for a hypothesized closed form:

* gridSums recursively flatMaps the ordered choices 0,...,b and adds the first coordinate to each tail sum. Induction on D shows it contains one entry per ordered tuple, with multiplicity for equal sums; no deduplication occurs. good D b filters these sums by exactly the source polytope's scaled inequality.
* grid_length proves cardinality (b+1)^D; grid_count_reflect proves invariance of all predicates under sum reflection D*b−n. good_split proves the exact complement identity. below_pascal obtains Pascal's recurrence directly from literal bounded counts by truncating the first-coordinate range and shifting it; below_rise proves the factorial-scaled count by double induction.
* rise_strict proves the cross-product inequality for all D=d+4, t=u+2. literal_strict proves the same strict increase directly for good, the literal recursively enumerated lattice count. It is universally quantified over natural d and u, not a finite certificate.
* literal_values and literal_multiple_violation check both exact small counts and the multiplier witness.

All eleven printed declarations kernel-check; the two literal finite declarations have no axioms, the others depend at most on propext, Classical.choice and Quot.sound. No sorry or native_decide. The Euclidean polytope full-dimension/integrality bridge is the explicit analytic argument above, not formalized in real-vector-space geometry. The equivalence between recursive sum enumeration and counting ordered tuples follows directly by the Cartesian-product recursion. The supplemental low-dimensional classification was already independently reproduced by A70; no duplicate census is claimed.

Reproduce with: lean problems/antiblocking-ehrhart-monotonicity/sims/TruncatedCube86.lean

## Scope

This upgrades the previously finite arithmetic certificate to the full all-dimension, all-integer lattice-count statement. It does not settle the uniform-matroid intermediate-rank phase problem or integer Kahn–Saks for posets. Status of the original remains internally verified, exactly once.
