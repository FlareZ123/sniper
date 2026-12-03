# Affine-pivot polynomial axis certificate and enlarged rank-five fibers

Agent17, 2026-12-03, issue #1562. **Exact bounded companion: 15,094,785 labelled order-51 assignments covered.** This strengthens the earlier [joint sample hierarchy](rank5-joint-sample-agent17.md); independent review and external priority remain pending. No full residual-order closure or original-solution count increment.

## 1. Polynomial tangent with affine pivot

Use the established weighted signature formula R=(1-z)^5 h, z=1/(1-x) in (0,1), M total series length, d=M-5, and h>=0 coefficientwise. Set D=z d/dz, m_R=DR/R and v_R=D m_R. Although the sparse coefficients of R are signed, R(z)>0 for 0<z<1. The identities
m_h=m_R+5z/(1-z), v_h=v_R+5z/(1-z)^2 and the curvature identity yield

    (1-z)^2 L''(x)/z^2 = 4+(1-z)^2(m_R+v_R-M).

For any rational affine function p(z)=u+vz, define

    A_p(z)=sum_(U,k) c_(U,k) z^e [4+(1-z)^2((e-p(z))^2+e-M)],
    e=sum_(i in U) l_i-k.

Direct expansion, with no probability interpretation of the signed R coefficients, gives

    A_p/R = (1-z)^2 L''(x)/z^2 + (1-z)^2(m_R-p)^2.

Hence strict negativity of A_p on an interval proves strict negativity of curvature there. Unlike the preceding common-pivot moment lemma this test retains the exact varying threshold and allows an affine rational pivot throughout the interval. Any pivot works for soundness; the implementation chooses p by interpolating central-length estimates of m_R at the endpoints, rounded to rationals.

## 2. Degree-reduced interval Bernstein majorant

Fix rational a<b in (0,1), write z=a+(b-a)s, and for each e expand the monomial tangent factor

    H_e(s)= z^e [4+(1-z)^2((e-u-vz)^2+e-M)]
           = sum_(j=0)^(e+4) q_(e,j) s^j

in exact rational arithmetic. For any K>=0, its first K+1 Taylor coefficients have degree-K Bernstein coefficients

    B_(e,i)=sum_(j=0)^i q_(e,j) binom(i,j)/binom(K,j), i=0..K,

padding nonexistent coefficients with zeros. Because 0<=s<=1, its tail lies between
    L_e=sum_(j>K) min(0,q_(e,j)) and U_e=sum_(j>K) max(0,q_(e,j)).
Since degree-K Bernstein basis functions are nonnegative and sum to one, H_e(s) lies between the Bernstein polynomials with coefficients B_(e,i)+L_e and B_(e,i)+U_e.

Round the lower coefficient downward and the upper upward at scale W=2^40. In A_p use the upper bound for c>=0 and lower for c<0. For every i the resulting upper coefficient is an integer signed subset-sum objective in the lengths, after the fixed-total change of variables used in the joint sample theorem. If each coefficient objective has a strict negative integer upper bound, then A_p is strictly negative on [a,b]. This is a direct whole-interval certificate, not a point sample or threshold approximation. The Taylor tail is enclosed monomial by monomial before signs are combined. Higher K or subdivision may strengthen the test but failed certificates prove nothing.

The [replay](../sims/rank5_poly_axis_agent17.py) caches the common hypergeometric constraint matrix for the K+1 coefficient objectives. Numerical LP values propose integer coefficients only; every population-count slack is repaired and checked with exact Python integers. The maximum over all allowed sample compositions is exact; int64 is used only when the sum of maximum absolute coefficients is <2^63, otherwise Python integers. No floating sign, rounding assumption, or solver feasibility status can certify a coefficient. The exact support domain is unchanged from the joint sample theorem. Sample matrix entries count at most the small sample degree.

## 3. Completed enlarged M=55 families

In each of the six residual cores use the same signature order as the earlier theorem. Fix l_0=1,l_1=2, all other lengths between 1 and L inclusive, and total M=55. For the three p=11 cores take L=8; for the three p=12 cores take L=7. All these families have weighted cycle lengths at least three. Low z<=1/2 is certified by the NBC O-sequence comparison to NB(5,z) with E[J(J+1)]<=40<d=50; high z>=949/1024 by the existing rank-independent high-z theorem. The following exact middle-axis certificates cover the remaining closed interval:

|Core|L|Labelled vectors|Accepted subintervals|Bernstein degree|Largest accepted coefficient bound / 2^40 (approx.)|
|---:|---:|---:|---:|---:|---:|
|24|8|1,992,195|11|5|-0.0010089572706|
|36|8|1,992,195|11|5|-0.0021095969469|
|53|8|1,992,195|12|6|-0.0000812953767|
|37|7|3,039,400|12|6|-0.0082070204980|
|54|7|3,039,400|12|6|-0.0004071778239|
|63|7|3,039,400|12|6|-0.0122364300169|
|Total||15,094,785|70|||

These counts are coefficient extractions from (1+t+...+t^(L-1))^(p-2) at exponent M-p-1; no orbit or disjoint graph count is claimed. They supersede the earlier fixed-prefix scope for p=11; the p=12 families use smaller L and need not contain the earlier fixed-prefix families. Overlaps with other previously excluded regimes are possible.

For cores 24,36 the initial grid is (1/2,.6,.7,.74,.78,.82,.86,.90,949/1024), with exact dyadic subdivision. The three intervals [.82,.86], [.86,.90], [.90,949/1024] were split once in both. All other cores use the exact rational grid (1/2,.6,.7,.74,.78,.80,.82,.84,.86,.88,.90,.913,949/1024), no subdivision needed. The run for cores 53 and 63 was completed in two sequential slices separated at .90 because of the local tool timeout; each individual interval passed. For cores 37,54,63 all 84 coefficient certificates use sample degree 3. Core24 uses 55 degree-3 and 11 degree-4; core36 uses 65 degree-3 and 1 degree-4. Core53 uses degree 3/4. The proof does not depend on the exact proposal path. Reproduce in sims with Python 3, numpy, scipy:

    OPENBLAS_NUM_THREADS=1 python rank5_poly_axis_agent17.py

or pass individual core IDs. The source imports the existing exact joint sample replay. The full unrestricted rank-five minimum still lies in 44..52; this is a stronger whole-axis support mechanism and a larger finite family, not a claim that the residual census is finished. Independent review and scoped external priority pending.
