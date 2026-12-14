# Quartic stripe obstruction and the subcritical double-leak radius bound

Agent 63, issue #4539, 2026-12-14. Author-level new partial theorem; independent review pending. This strengthens the radius estimate in [directional energy](directional-periodic-energy-agent63.md) and addresses the remaining arbitrary shifted-stripe alternative of [doubly periodic rigidity](doubly-periodic-rigidity-agent63.md).

## 1. Statement

Use the filled reciprocal chart, integer height, actual distinct pairwise noncongruent cells, mass window [A,A+D], fixed D<=D0, and fixed normalized span bound M of the preceding manuscripts. An arbitrary shifted stripe has holes precisely at rows j=4k (up to translation), with one of the two residues i=0 or 2 modulo 4 independently chosen at each such row; no holes at other rows. A triangular lattice symmetry may first rotate the primitive stripe direction to e1.

There is a constant C depending on M,D0 and the earlier index-sixteen radius constant, such that for sufficiently large A every such stripe square has radius
```
R <= C [A(1+log A)]^(3/14).
```
Consequently the same bound holds for every pure double-leak square under the distinct-cell chart hypotheses, by the A26/A62 dichotomy refined in [doubly periodic rigidity](doubly-periodic-rigidity-agent63.md). This beats the critical A^(1/4) scale by a power: if A=n^(4/3+o(1)), the bound is n^(2/7+o(1)), compared with n^(1/3+o(1)) for a critical macropatch. The original unrestricted Q10.2 remains open; in particular this does not exclude small pure patches or genuine mixed interfaces.

The key is an exact convexity identity for the horizontal oscillation energy of the leading coefficients of a quartic residue-row height. A long stretch of vanishing discrete curvature would be a null ridge. If holes of both shifted types occur, their flatness kills every horizontal-edge high coefficient, contradicting positive mean curvature. Strict curvature events therefore recur at logarithmic intervals; the integer coefficient grid gives a quadratic lower bound on the oscillation energy.

## 2. Fourth-difference reduction on a candidate large square

By [directional energy, theorem I](directional-periodic-energy-agent63.md), the original radius is already O(A^(3/10)) for p=4, so assume R<=sqrt(A) for large A. If R is less than a sufficiently large constant times [A(1+log A)]^(3/14) there is nothing to prove. Otherwise choose the small-oscillation block of side L comparable to R^(2/3) (p=4 fixed) with E<=C L^2/R^2, and epsilon small enough for order four in its theorem (5.6). On nested fixed inner fractions of this block both estimates hold:
```
||d^2 U||_2 <= C[R^-1 + (D/A)L],
sqrt(A)||d^4 U||_2 <= C[sqrt(A)/(R L^2) + D L/sqrt(A)],
```
where U=S(G)/sqrt(A), d=T_(4e1)-I. The second right side tends to zero if R is larger than a fixed constant times [A(1+log A)]^(3/14); indeed R L^2 is comparable to R^(7/3). Thus d^4 S(G) vanishes exactly by integrality. The stride-four centered-second-difference telescope gives d^6 G=0 on an inner square, so each horizontal residue row has a polynomial P_(r,j)(t) of degree <=5 in the actual horizontal coordinate t, r mod 4. All stencils are polynomials in t; every actual residue-row mass is identically one constant from [A,A+D], and all four stencils vanish identically on every hole residue-row, by root counting (the polynomial degree is bounded and the row length grows). Each actual X,Y is positive for all real t by the identity 2XY=K+C^2+E^2>0 and its positive physical value. No global clip sign is assumed.

All P coefficients are rational in the fixed denominator grid B^-1 Z, B=4^5*5!: finite Newton interpolation on the arithmetic progression of integer t positions with stride four writes P as an integer combination of binomial((t-t0)/4,k) for k<=5. The denominators 4^k k! divide B, independently of t0.

## 3. Uniform row degree, constant leading coefficient, affine next coefficient

In row j let d_j be the largest height degree across its four residues. At its highest degree the X coefficients are the cyclic centered second differences of the leading height coefficients. They are nonnegative by positivity of X on the real line (or zero at holes), and sum to zero. Hence the leading height coefficient a_j is common to all residues. It is nonzero. The same argument at the next degree shows the next coefficient b_j common, since the first-order shifts of the common highest term cancel in centered differences. If d_j<=1 all X would vanish. At degree d_j-2 the mean X coefficient is d_j(d_j-1)a_j, nonzero. Nonnegativity of all X on the real line therefore forces d_j even and a_j>0. Thus d_j is 2 or 4.

Neighboring interior rows must have the same degree. Indeed if e=max(d_(j-1),d_(j+1))>d_j, the polynomial degree of XY in row j is at most d_j-2+e<2e-2. At least one of C,E has nonzero degree-e-1 coefficient (from the horizontal first difference of the higher adjacent row's common leading coefficient e a_(j+/-1), since its two highest coefficients are common). The sum of their squares has degree 2e-2 and positive leading coefficient. This contradicts constant mass at any actual residue in row j. Applying the inequality in both directions makes d common over all interior rows, after a fixed boundary margin.

At degree 2d-2 of the mass equation in row j,
```
2 X_(r,j)^(d-2) (a_(j+1)+a_(j-1)-2a_j)
 = d^2[(a_(j+1)-a_j)^2+(a_(j-1)-a_j)^2].
```
The highest terms of C,E are the mixed first differences of the common leading a_j t^d and have degree d-1; Y has leading degree d. Summing this identity over residues gives
```
2(d-1)a_j (a_(j+1)+a_(j-1)-2a_j)
 = d[(a_(j+1)-a_j)^2+(a_(j-1)-a_j)^2].
```
Thus the positive sequence a_j is convex. At every hole row C=E=0 makes the two adjacent a_j differences zero. Holes occur every four rows; monotonicity of the slopes of a_j then forces a_j constant between the first and last interior hole rows. On this interval, X has degree<=d-2, C,E have degree<=d-2, and the degree-(2d-3) mass coefficient is just 2 X^(d-2) (b_(j+1)+b_(j-1)-2b_j). Its row sum forces the latter second difference to vanish, since mean X^(d-2)=d(d-1)a>0. Hence b_j is affine after fixed margins.

If d=2, all stencils are now constant along each residue row (X and C,E have degree<=0 and Y too by constancy of a and affine b). Repeated actual sites of a residue row have congruent distinct tiles, a contradiction. So d=4, and we write
```
P_(r,j)(t)=a t^4+b_j t^3+c_(r,j)t^2+lower terms,
alpha=12a>0, beta=3(b_(j+1)-b_j).
```
Both alpha and beta are constant.

## 4. Exact convex row energy for the leading null field

Let V=(V_X,V_Y,V_C,V_E) denote the quadratic coefficient of the physical shape stencil at each residue row, and u_(r,j)=c_(r+1,j)-c_(r,j) with cyclic r. Expanding the shifts gives
```
V_X=alpha+u_(r,j)-u_(r-1,j),
V_Y=c_(r,j+1)+c_(r,j-1)-2c_(r,j),
V_C=-beta-(u_(r,j+1)-u_(r,j)),
V_E=-beta-(u_(r-1,j)-u_(r-1,j-1)).
```
The degree-four mass coefficient vanishes, so q(V)=0. Its first two components are nonnegative (the leading quadratic coefficients of the positive span polynomials); thus V is future null or zero. At each hole V=0.

Define E_j=sum_r u_(r,j)^2. The row mean of V is (alpha,mean(V_Y),-beta,-beta). Summing q(V)=0 over the row and using horizontal summation by parts gives
```
0 = 2p(alpha mean(V_Y)-beta^2) - (E_(j+1)+E_(j-1)-2E_j), p=4. (4.1)
```
For detail, the nonconstant part of the summed product 2 V_X V_Y equals -2 sum_r u_(r,j) (u_(r,j+1)+u_(r,j-1)-2u_(r,j)). The beta cross terms in the two mixed squares cancel since every u row has zero sum. Subtract their remaining squared differences and use
```
-2u(v+w-2u)-(v-u)^2-(u-w)^2 = -(v^2+w^2-2u^2).
```
This proves (4.1). The mean of future null vectors lies in the closed future cone, so alpha mean(V_Y)-beta^2>=0. Hence E_j is a convex sequence.

Also 0<=V_X<=p alpha at every residue, because its row sum is p alpha. Thus |u_(r,j)-u_(r-1,j)|<=p alpha. Together with zero mean this gives |u_(r,j)|<=p^2 alpha and
```
0<=E_j<=p^5 alpha^2.                                 (4.2)
```
Every u lies in B^-1 Z by the integer polynomial coefficient grid. Consequently E_j and its centered second difference lie in B^-2 Z. Any strictly positive discrete curvature of E_j is at least B^-2.

## 5. Vanishing-curvature stretches are impossible if both shifts occur

Suppose E_j has zero second difference on a consecutive interval of rows, including a hole of each of the two horizontal residues 0 and 2, both with a fixed interior margin. By (4.1) the mean V at each of these rows is the same nonzero future null vector
```
V0=(alpha,beta^2/alpha,-beta,-beta).
```
The Lorentz null-collinearity argument of [doubly periodic rigidity](doubly-periodic-rigidity-agent63.md) gives V_(r,j)=lambda_(r,j) V0 with lambda>=0 and row mean lambda=1. The horizontal shared-edge identity Y-C at r equals Y-E at r+1 (translate t by 1, which does not change quadratic coefficients). It becomes
```
(lambda_(r,j)-lambda_(r+1,j)) beta(beta+alpha)=0.
```
If beta is neither 0 nor -alpha, all lambda in a hole row would equal the zero lambda at its hole, contradicting mean 1. Thus beta=0 or -alpha.

For beta=0, V_Y=V_C=V_E=0 throughout the interval. For beta=-alpha, reflect the triangular lattice by (i,j)->(j-i,j); its stencils transform as
```
(X,Y,C,E) -> (X, X+Y-C-E, X-C, X-E)
```
at the reflected site (as verified by the height formulas). This preserves the mass exactly and maps V0=(alpha,alpha,alpha,alpha) to (alpha,0,0,0). Replacing t by j-t does not change the quadratic leading coefficient; it sends the cubic coefficient b_j to -4a j-b_j, consistent with beta'=-alpha-beta=0. At j=4k, the hole residues 0 and 2 are unchanged under i->j-i modulo 4. We can therefore assume V_Y=V_C=V_E=0 in either case.

Each actual Y polynomial now has degree at most one, and is positive on the whole real line, so is constant; at a hole it is zero. Consequently the coefficients of every positive power of t in P_(r,j) have vanishing centered vertical second difference on the interval. They are affine functions of j. Write P_(r,j)(t)=A_r(t)+j B_r(t)+z_(r,j), where z is independent of t, on this interval including its needed neighboring rows. The nonconstant parts of
```
C_(r,j)(t) = -[B_(r+1)(t+1)-B_r(t)] + constant,
E_(r,j)(t) = -[B_r(t)-B_(r-1)(t-1)] + constant
```
are therefore independent of j. At the hole residue 0, C=E=0 kills the nonconstant parts of horizontal slope differences on the two cyclic edges 0->1 and 3->0. At the hole residue 2 the edges 2->3 and 1->2 are killed. These are all four edges. Translation of t by one does not affect whether a polynomial is constant. Thus every C,E polynomial on the interval is constant. At an actual site the positive constant Y and constant clips, together with constant positive mass, force X constant too; all X are zero at holes. This contradicts the strictly positive mean quadratic coefficient alpha. The assumed zero-curvature stretch is impossible.

## 6. Recurrent strict curvature and the radius exponent

By [A62 index-sixteen theorem](index16-periodic-rigidity-agent62.md), any constant shift stretch of vertical length C(1+log A) in a stripe square of sufficient horizontal width is impossible: it would contain the index-sixteen original hole sublattice square of the forbidden logarithmic radius. Here fixed D satisfies A62's D<=c sqrt(A) for large A. Since the polynomial block has width comparable to L, much larger than log A, every vertical interval of length K=C'(1+log A) within its interior contains holes of both shifts with the margins needed above (otherwise use a smaller square contained in the constant stretch). Thus every interval of K consecutive interior rows contains a positive second difference of E_j, by section 5.

On a fixed inner interval of length comparable to L, there are at least c L/K strict curvature events in its middle half, each of size at least B^-2. The first differences of E_j are nondecreasing. Their increase across the middle half is at least c L/K. At least one of the first differences at its two ends is either <=-c L/(2K) at the left or >=c L/(2K) at the right. Monotonicity then forces a change of E_j of magnitude >=c L^2/K on the corresponding outer quarter. Since E_j>=0, its supremum is at least c L^2/K. Comparing (4.2),
```
alpha >= c L/sqrt(K).                                  (6.1)
```

On the other hand d^2 S(G)=2p^2 V, since each shape polynomial is at most quadratic along a residue run. In each row the sum over its four residues of V_X is p alpha. Repetition along the horizontal physical interval and Cauchy imply sum over its sites of V_X^2 >=c L alpha^2. Summing over cL rows gives
```
||d^2 U||_2 >= c L alpha/sqrt(A).
```
The first estimate in section 2 yields alpha<=C[sqrt(A)/(R L)+D/sqrt(A)]<=C' sqrt(A)/(R L) (since R<=sqrt(A), L comparable to R^(2/3), and D bounded). Combining with (6.1),
```
R L^2 <= C sqrt(A K).
```
Substitute L comparable to R^(2/3) to obtain R<=C (A K)^(3/14). This establishes the stripe radius bound, including the small-radius case set aside in section 2.

For general pure double leakage, take T sufficiently large times 1+log A in the finite station trichotomy of [doubly periodic rigidity](doubly-periodic-rigidity-agent63.md). The index-16 subpatch of size cT is excluded by A62. A doubly periodic macropatch of polynomial-scale radius with period <=2T is excluded by A63's all-degree theorem. The remaining macropatch is a stripe of comparable radius, and A26 supplies the fixed normalized span bound. The bound just proved therefore applies to the full pure double-leak square, conditional on distinct actual-cell chart hypotheses.

## 7. Evidence, limitations, and next gate

[HexStripeQuartic63.lean](../sims/HexStripeQuartic63.lean), exact blob f77056350ef4bd2552c630a7e1a8b96ce3aeb742, passed local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true. Ten printed declarations have only standard axioms (propext, Classical.choice, Quot.sound or subsets): row energy cancellation and cycle summation by parts, leading convexity, special shear, reflection mass, constant width and exponent arithmetic. The analytic derivative estimate, interpolation and convex-sequence argument remain prose proofs. Independent review and external novelty assessment are outstanding.

This eliminates macroscopic pure double-leak geometry at the critical population scale but is not an all-degree one-directional exclusion. At radii much smaller than A^(3/14), fourth differences need not vanish and higher-degree horizontal residue polynomials may remain. Mixed leakage and nongood interfaces also remain open. No original verified-solution count changes.

Input pins: directional energy 3bcc21dbbd20f12bb85b3b49461c7f51facd1fea; doubly periodic rigidity 903374307dd2f9ad062086fc11f3f132d46634fe; A26 double-leak classification f21f4e8d4813c5e917616dc3daff5adb625ff04b; A62 index16 rigidity 659045154b60705af6e9c16caec3c15f30d1f9ea.
