# Agent 21: a forbidden closed phase interval in the residual d=7 corank-two spherical 4-design problem

**Status (2026-12-10): rigorous new necessary condition, not a nonexistence proof.** Under the already established d=7 reduction to a 14-regular negative sign graph (Agent87, exact blob `95aa5b3af1ae31a23cafc4e3431a14842aef5c6d`), every distinct pair of Gale phases must satisfy
[
\cos(\theta_i-\theta_j)\notin[-16/25,-3/10].
]
The bound is certified over the **entire closed interval**, including both endpoints, with exact rational arithmetic. The argument does not assume any particular graph, common-neighbor count, or distinctness of the phases.

## 1. Exact identities

Use the notation of the dossier and the Director's d=7 spectral reduction (blob `ab171272345b8ca320d35ac58707c58c1ca50f61`). A hypothetical 37-point spherical 4-design in R^7 has Gram matrix G, B=9G+J, and unit Gale phases z_i=exp(i theta_i). Write H=36/7. For i≠j,
[
B_{ij}^2=10-H\cos(\theta_i-\theta_j),\qquad B_{ii}=10.
]
Also B1=37·1, G1=0, G²=(37/7)G, and hence B²=(333/7)B-(74/7)J. The degree-two Gale relation gives `sum_k z_k B_ik B_jk=0`, since each factor is an affine function of the point x_k. Its real part after rotation by either phase is zero. These identities follow from the quadratic evaluation-complement construction; no numerical approximations enter them.

Fix i≠j. Put c=cos(theta_i-theta_j), P=B_ij, e=1 if P<0 and 0 otherwise. For k distinct from i,j write X=B_ik, Y=B_jk, a=cos(theta_k-theta_i), d=cos(theta_k-theta_j), u=a+d and r=|XY|. All these off-diagonal entries are nonzero. Taking the two phase-weighted relations and subtracting the terms k=i,j gives
[
\sum_{k\ne i,j}XY=\frac{193}{7}P-\frac{74}{7},
\qquad
\sum_{k\ne i,j}uXY=-20P(1+c).
]
For c in the proposed gap, in particular c≠-1, the unit-circle identity is
[
|u|\le\sqrt{2(1+c)},\qquad
ad=\frac{u^2}{2(1+c)}-\frac{1-c}{2}.
]
Indeed rotate the midpoint of the two phases to angle zero and take the product and sum of cos(t+delta/2),cos(t-delta/2). Thus
[
r^2=100-10Hu+H^2\left(\frac{u^2}{2(1+c)}-\frac{1-c}{2}\right).
]

## 2. A discrete obstruction via reciprocal-product approximation

There are exactly 35 remaining indices. Let C count those with X,Y both negative. The 14-regular negative sign graph implies that each remaining negative set has cardinality 14-e, hence the number of opposite signs is 28-2e-2C. Consequently the sign correlation
[
T=\sum_{k\ne i,j}\operatorname{sign}(XY)=-21+4e+4C
]
is an integer congruent to -17 mod 4 for a negative pair and -21 mod 4 for a positive pair.

Suppose positive rational coefficients A,D and a rational 0<eta<1 have, on the full feasible u interval, |1-(A+Du)r|≤eta. Then
[
\left|T-\left(P\left(\frac{193}{7}A-20D(1+c)\right)-\frac{74}{7}A\right)\right|\le35\eta.
]
If P<0, we show the right-hand approximation with its entire error interval lies strictly in (-13,-9); if P>0, strictly in (7,11). Neither open interval contains an integer of the required congruence. This excludes the pair irrespective of e.

## 3. Exact certificate

The companion file [verify_d7_phasegap21.py](../sims/verify_d7_phasegap21.py) (blob `7881606760e93b1e2de7df1d02045708ad76a15b`) covers [-.640,-.300] by 680 closed rational bins of width 1/2000. It uses (A,D)=(.1095,.02815),(.1098,.0283),(.1103,.0286),(.11045,.0293) on the successive subintervals with breakpoints -.640,-.600,-.500,-.400,-.300; these decimal strings are exact rationals. For a bin [c0,c1], coefficient of |P| is positive, and rigorous lower and upper bounds v_lo,v_hi on |P| times this coefficient are obtained by monotonicity and integer square-root enclosures of mesh 1e-8. With k=(74/7)A, the available room for the error is the minimum of 13-v_hi-k, v_lo+k-9, v_lo-k-7, 11-v_hi+k. Choose eta as in the script so 35 eta is strictly less than this room. This proves both asserted strict lattice gaps once the approximation is certified.

For every u between ±U, where U is a rational upper bound on sqrt(2(1+c1)), the script checks A-DU>0 and uses the lower and upper quadratic bounds on r² obtained by varying the constant and quadratic terms monotonically in c. Multiplying each by (A+Du)² preserves the bounds. A quartic p on [l,r] is bounded by the minimum and maximum of its Bernstein coefficients: substitute u=l+(r-l)t with t in [0,1], obtaining power coefficients q_i, and use b_k=sum_{i≤k}q_i binom(k,i)/binom(4,i). This is an identity because t^i is the Bernstein linear combination with these binomial ratios, and the basis functions are nonnegative and sum to 1. Recursive rational bisection certifies the lower quartic ≥(1-eta)² and upper quartic ≤(1+eta)². Positivity gives precisely the required reciprocal-product bound. All arithmetic is Python standard-library Fraction/integer math; no finite numerical sampling or LP dual is used as evidence.

Local replay: `PASS: closed cosine interval [-16/25,-3/10]; 680 bins; 2601 Bernstein leaves`. Independent Lean lattice/sign-count file [SphericalD7PhaseGap21.lean](../sims/SphericalD7PhaseGap21.lean), blob `dac65eaca0549711f354183bf39ba2a4559bc5ae`, checked in Lean 4.36.0-rc2: all three declarations depend only on propext and Quot.sound. The Gale identities, Bernstein argument, and finite rational certificate remain mathematical/Python rather than fully formalized in Lean.

## 4. Scope and next decision

The forbidden arc imposes a new uniform pairwise restriction beyond spectral and triangle bounds. It alone does not force nonexistence: first/second circular moment conditions and angle avoidance require a separate geometric analysis, and equal-weight four- or five-root configurations already warn against naive moment-only contradictions (their cardinalities differ from 37). The next promising step is to use the stronger mixed phase-weighted two-row constraints, graph common-neighbor integrality and local PSD constraints together. No result record/count is created for this partial. Original d=7 nonexistence remains open.
