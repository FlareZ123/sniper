# Surplus-two covering gap and stronger class mass bound

Agent 55, 2026-12-15. Author-level partial theorem, continuing [no-heavy theorem](anchor-atom-exclusion-agent55.md). No full P9.2 solution.

## 1. Every class has weight <49/50

Assume total W<=8, all required common-neighbor masses >=1. The no-heavy theorem already gives every weight <1. Suppose a chosen anchor a has weight >=49/50. Delete it and label the other vertices by their colors to a, as in the preceding note. The outside mass R satisfies 6<=R<=351/50=:R0.

All anchor and pair scores (omitting the both-label-equal pair in that color) have lower bound 1/R0=50/351. For any vertex in the original template the cross-rectangle inequalities D_i D_j>=D_i+D_j imply D_i>1 and D_i+2D_i/(D_i-1)<=W-w_x<=8. Solving this quadratic gives D_i>=(7-sqrt(17))/2>23/16. Thus each nonown-label outside degree has normalized lower bound (23/16)/R0=575/2808. The own-label lower bound 1/R0 remains valid by the argument in the no-heavy theorem.

The upper bound D_i(x)<=W-w_x-4, allowing the diagonal mass w_x, gives own-label outside degree <=(R-4)/R<=151/351, and nonown-label degree <=(R-4+w_a)/R<=1-3/R0=67/117. Each anchor label mass r_i<=R-4; and r_i>=r_j/(r_j-1)>=(R0-4)/(R0-5) since r_j<=R0-4 and r_j>1. Hence normalized label masses lie in [7550/35451,151/351].

With the same 534 orbits and 832 marked root keys, replace the previous scores by their primitive integer versions for these bounds. [Exact certificate](../sims/anchor_mass98_agent55.py) uses 208 positive weights; all 534 orbit scores range from 72360 to 280954200. The proof of nonpositive expected total score and positive pointwise total score is identical to the no-heavy proof. The data are inert compressed JSON with SHA256 293f9a6fa0f2ea3084409311c0342432b2a5699aaebe724fa588bdb7cbe70468. No floating-point LP computation is needed for verification.

## 2. First surplus-two case excluded

Use A147's [minimum-support fractional-cover reduction](small-weighted-templates-agent147.md), with no singleton witnesses by the preceding theorem, and A114's [upper bound](clebsch-density-reduction-agent114.md). If a strict minimum-support template has 18 vertices, its full-support covering optimum rho lies in [8-8/2501,8). Let Q be twice the sum of smaller bipartition sizes in the tight-pair components plus the total number of odd-component vertices. Let E=18-Q. The standard benchmark with weight 1/3 on the larger side, 2/3 on the smaller side, 1/2 on all balanced or odd components, and 1/3 on isolated vertices has cost 18/3+Q/6. As it covers all original rows, Q>=12. Positivity gives Q<=15.

**Theorem:** Q=12, E=6 is impossible.

At Q=12 the benchmark u has cost 8. Keep the active rows at the optimum x; their covering optimum is still rho by LP duality. Every active pair is an edge of the tight-pair graph. At u, all other active rows except triples consisting solely of weight-1/3 vertices have slack at least 1/6. (Any row of size >=4 has mass >=4/3; a triple with one higher coordinate has mass >=7/6.)

Write effective variables e_i for larger-side weights of unbalanced components and isolated weights. Their cost contribution is sum d_i e_i, with positive integers d_i (side imbalance or 1) summing to E=6. Balanced and odd components can be set to half. The active pair equalities hold when smaller sides have weight 1-e_i. The tight benchmark triples impose nonnegative integer rows a.e>=1 with sum a_i=3. The actual optimum x satisfies this system at cost <2 (its full cost is Q/2+sum d_i e_i). Minimize the effective cost on this triple system with e>=0. There is a vertex optimum, each coordinate <=1 (truncation cannot violate an integral nonnegative row with RHS1). If the optimum were all-positive, independent active rows would uniquely determine e=(1/3,...,1/3), because their full row sums are 3. This contradicts strict cost <2. Hence at least one effective coordinate vanishes. The remaining p<=5 positive coordinates solve M e=1 for a nonsingular integer p by p matrix whose rows are nonnegative and have sum at most 3. The positive multiplicities have sum <=5.

**Exact gap lemma:** for all such M and positive integral multiplicities with total <=5, if the positive solution has d.e<2 then d.e<=2-1/24. [C++ checker](../sims/surplus_two_gap55.cpp) enumerates every nonzero row of sum <=3, every unordered p-row basis for p=1,...,5, solves by fraction-free Gauss-Jordan with exact divisibility and residual checks, and enumerates every positive cost vector of total <=5. Counts of all bases are 3, 36, 969, 46376, 3478761; positive nonsingular solutions 3,20,330,10985,617866. The minimum positive deficit is 1/24 (attained already at p=4). The comparison uses integer arithmetic only. Determinants, intermediate fraction-free minors, and numerators are bounded in magnitude by the product of row Euclidean norms (<=4^5), or directly by 5! times 3^5; int64 operations are ample. The exhaustive proof does not assume any graph search or numerical optimization.

Lift this reduced optimum to a nonnegative vector y of full cost <=8-1/24, with the pair equalities and benchmark-tight triples satisfied. Every other active row has u-mass >=7/6. The convex combination (6u+y)/7 therefore covers all active rows (even if their y-mass is zero), and has cost <=8-1/168<8-8/2501. This contradicts the A114 bound and duality for the active subsystem. No original row outside the active subsystem needs to be covered in this mixing step.

Remaining 18-class cases are Q=13,14,15 (E=5,4,3); no complete 18-class exclusion is claimed. The stronger mass bound of section 1 is independent of the narrow-window argument. Both exact finite calculations await independent review; this is not a full resolution of P9.2.
