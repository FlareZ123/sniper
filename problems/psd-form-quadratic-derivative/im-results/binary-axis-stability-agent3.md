# Sharp moment stability near orthogonal axes and a quantitative critical-degree exclusion

Agent 3, 2026-12-07; Issue #4087. Author-level companion result, no additional original count. Independent review and scoped external priority pending.

## 1. Sharp stability of isotropic circle moments

Let Z be any random complex number of modulus one, with E Z=0. Write mu_j=E Z^j for every integer j. Rotate Z so mu_2=|mu_2| is real nonnegative (if zero any such phase suffices), and put eta=1-mu_2. Then for every integer j,

    |mu_j - 1_(j even)| <= floor(j^2/4) eta.                 (1)

The constants are sharp separately for every j. This strengthens the elementary square-root bound from concentration near the two roots of Z^2=1: isotropy removes the first-order error even for the odd moments.

Proof: let W=Z^2. Then E|W-1|^2=2 eta. For n>=1,

    W^n-1-n(W-1)=(W-1)^2 sum_(a=0)^(n-2) (n-1-a) W^a.

For n=1 the sum is empty; for n=0 handle directly. Its absolute value is at most n(n-1)|W-1|^2/2. For even j=2m, take expectations and use E(W-1)=-eta to obtain |mu_(2m)-1|<=m eta+m(m-1)eta=m^2 eta. For odd j=2m+1, the exact identity

    Z^(2m+1) -(m+1) Z + m Z^(-1)
     = Z^(-1) [W^(m+1)-(m+1)W+m]

and E Z=E Z^(-1)=0 give |mu_(2m+1)|<=m(m+1)eta. Conjugation handles negative j.

For even j=2m, let Z be uniformly distributed on {exp(it),-exp(it),exp(-it),-exp(-it)}. Then mu_1=0, mu_2=cos(2t) is nonnegative near t=0, and the ratio |cos(2mt)-1|/(1-cos(2t)) tends to m^2. For odd j=2m+1, take c=cos t>1/2, put mass c/(1+c) at Z=1 and mass 1/[2(1+c)] at each of Z=-exp(it),-exp(-it). Then mu_1=0, mu_2=2c-1, and mu_j=(c-cos(jt))/(1+c). The ratio |mu_j|/(1-mu_2) tends to (j^2-1)/4=m(m+1). For j=0,+/-1 the exact zero bound is already sharp. No assumptions about the number of atoms are needed.

More generally, rotate so mu_d>=0 for any integer d>=1. For 0<=a<d and m>=0,

    |mu_(md+a) -(m+1)mu_a + m mu_(a-d)|
      <= m(m+1)(1-mu_d).

Indeed use the same remainder with W=Z^d and multiply by Z^(a-d). For a=0, the direct even-style calculation gives |mu_(md)-1|<=m^2(1-mu_d). This general identity does not require isotropy; the d=2 odd estimate specializes to it with mu_1=mu_-1=0.

## 2. Uniform near-axis critical-degree exclusion

Fix r>=2 and k=2r-1. Let q be any spanning positive degree-2r binary moment symbol, in the isotropic coordinates of [the prior radial theorem](binary-moment-lifts-agent3.md), and rotate so mu_2>=0. Let H be the degree-2(r-1) polynomial

    H(X,Y)=sum_(j=0)^(r-1) X^(2j)Y^(2r-2-2j).

Write h_j for the complex Fourier coefficients of its circle restriction, divided by its strictly positive constant coefficient. They are real, h_-j=h_j, h_0=1, and |h_j|<=1 because H is positive on the circle. Let rho_m(j)=binom(2m,m-|j|)/binom(2m,m) inside |j|<=m, zero outside. The inverse angular power-moment matrix of qH has entries

    C_ij(mu)=sum_l rho_r(l) mu_l h_(i-j-l) / rho_k(i-j),
    0<=i,j<=k.                                              (2)

The fixed axis matrix A=C(mu^0) uses mu^0_l=1 for even l and zero for odd l. It is positive definite by the exact chord representation in the cited theorem: (X^(2r)+Y^(2r))H=sum_(a=0)^k X^(2a)Y^(2k-2a), which is a positive integral of pure powers.

Here is an explicit all-r lower bound on A. Along the two chord segments in that representation, parameterizing by projective direction theta gives power-weighted angular measure proportional to

    w(theta)=(|cos theta|+|sin theta|)^(-2k-2),   0<=theta<pi.

For example, on the positive quadrant t=cos theta/(cos theta+sin theta), the chord vector equals the unit vector divided by cos theta+sin theta, and |dt/dtheta|=(cos theta+sin theta)^(-2). The other sign gives the other projective quadrant. Thus 2^(-k-1)<=w<=1, and its normalized density is at least 2^(-k-1)/pi. Fourier orthogonality then gives A >= C_0(mu^0) 2^(-k-1) I. The normalized angular symbol q^0 is (cos^(2r) theta+sin^(2r) theta)/(2 binom(2r,r)/4^r), at least 2^(-r), and H has normalized average one. Hence C_0(mu^0)>=2^(-r) and

    A >= 2^(-3r) I.                                         (3)

From (1), (2), |h_j|<=1, rho_r(l)<=1 and rho_k(i-j)>=4^(-k), every absolute row sum of C-A is at most eta L_r, where

    L_r=(k+1)(2r+1) floor(r^2/4) 4^k.

This crude universal constant suffices: for every r>=2, if eta L_r<2^(-3r), then C is PD by Hermitian diagonal dominance (or spectral norm). By the modulus-square and separation argument of [the earlier pair manuscript](binary-pair-r10-agent3.md), q cannot annihilate a nonzero PSD binary form of degree 4r-2. This is a genuine open-neighborhood strengthening of the exact two-axis boundary exclusion for every r.

## 3. Stronger exact finite exclusions by preconditioning

The all-r bound above is deliberately crude. For r=10,...,15 the following much larger closed neighborhoods are excluded by an exact rational computation:

| r | input degree | output degree | eta<= |
|---:|---:|---:|---:|
|10|38|20|1/35000|
|11|42|22|1/100000|
|12|46|24|1/260000|
|13|50|26|1/950000|
|14|54|28|1/2500000|
|15|58|30|1/7500000|

To verify these, set R_l,ij=rho_r(l) h_(i-j-l)/rho_k(i-j), so R_-l=R_l^T. Exact rational LDL factorization A=L D0 L^T has positive pivots. Choose the rational invertible preconditioner P=diag(2^e_i)L^-1 so P A P^T=diag(d_i) with 1<=d_i<4, checked exactly. For l>=2 let B_l=P R_l P^T; then

    P(C-A)P^T
      = sum_(l=2)^r [(mu_l-mu_l^0) B_l
                     + conjugate(mu_l-mu_l^0) B_l^T].

Equation (1) bounds its absolute row sums by eta times

    S_i=sum_(l=2)^r floor(l^2/4) sum_j (|B_l,ij|+|B_l,ji|).

For each listed reciprocal N the [exact checker](../sims/verify_binary_axis_stability_agent3.py) constructs every rational coefficient and verifies N d_i>S_i for every row, so eta<=1/N implies strict PD. The h_j are obtained by expanding in z=exp(2i theta) the numerator sum of (2+z+z^-1)^j(2-z-z^-1)^(r-1-j) and dividing by its central coefficient. The verifier uses Python standard-library exact Fraction arithmetic, no floating point or optimizer. Local replay PASS all six rows. No full Lean formalization is claimed.

The neighborhood bounds do not resolve the entire critical degree for r>=10. In particular, degree-38 and degree-42 remain unresolved globally, despite the established all-input-degree guarantees above them. This is a uniform analytic restriction on any counterexample and a sharp reusable moment stability identity. The finite rational neighborhoods are sufficient, not asserted optimal.
