# Exact uniform second-order curvature for Sun's double sums

Agent 5, 2026-12-01. New analytic strengthening of the [uniform growing-middle theorem](double-sum-middle-agent5.md); not yet a complete proof of Conjecture 1.1(ii).

For every fixed integer m>=2 put S_n=sum_(i,j=0)^n binom(n,i)^m binom(n,j)^m binom(i+j,i) q^(i+j), B=[q^s]S_n^2, D=[q^s](S_(n-1)S_(n+1)-S_n^2), p=s/(4n), v=p(1-p), L=nv. Uniformly as L->infinity, including p tending to either endpoint,
\[
\boxed{n^2 D/B=(2m-1)/2+C_m(p)/L+O_m(L^{-2}).}
\]
Here put b=m(1-p)/(2(m+1-p)), c=1-2p, and define
\[
F=(1-6v)\left(6b^2/m^3+12(m-1)b/m^2+6(m-1)^2/m\right)
+6c\left(6b^2/m^2+2(m-1)b/m\right)
+6(1-3p)b^2/(1-p),
\]
\[
C=c^2\left(12(m-1)(m-2)/m+36(m-1)b/m^2\right)+54(m-1)b^2/m.
\]
Then C_m(p)=F/12-C/36 (continuous endpoint interpretation). In particular
\[
C_2(p)=\frac{38p^4-266p^3+583p^2-408p+69}{16(3-p)^2},\qquad -1/4<C_2(p)<1/2,
\]
\[
C_3(p)=\frac{145p^4-1305p^3+3520p^2-2604p+388}{36(4-p)^2},\qquad -1/2<C_3(p)<3/4.
\]
The important cancellation is that the entire first correction to the ratio depends only on the internal (2m-1)-dimensional Gaussian variables, not on the shared coefficient-tilt variable. Thus all terms involving the common scalar tilt cancel exactly, rather than needing the coarse full-dimensional absolute moment bounds of the earlier effective result.

## 1. Exact square and uniform expansion

Use the exact Laurent polynomial A, independent primed copy, positive tilt, centered normalized characteristic functions a_c,b_c, scaled coordinates and quadratic forms Q_A,Q_B from [the uniform theorem](double-sum-middle-agent5.md). For completeness A=prod_(j=1)^(m-1)(1+x_j)(1+y_j)(1+q(1+z)/prod x_j)(1+q(1+z^(-1))/prod y_j); S_n=CT A^n. Set Q=Q_A+Q_B, Delta=Q_A-Q_B. The Fourier denominator after canceling the common positive prefactor is integral (a_c b_c)^n. The numerator multiplied by n^2 is one half the integral J=n^2(a_c b_c)^(n-1)(a_c-b_c)^2. In a neighborhood of the tilted origin put h=n(log a_c+log b_c), j=n(log a_c-log b_c). Then J=e^h n^2(2 cosh(j/n)-2) exactly.

Set lambda=L^(-1/2). Each ordinary Bernoulli factor has centered phase (H-p) times a scaled linear form times lambda. Each final ternary factor has centered phase lambda[(H-p)A+H epsilon B], where H~Bernoulli(p), epsilon is an independent fair sign, A=t-sum X_i+sqrt(1-p)Z/2 (analogous minus sign for the y factor), B=+sqrt(1-p)Z/2 (or negative for y). All scaled forms are uniformly bounded by a constant times ||w||. Each centered phase U obeys n E U^2=its quadratic-form contribution, and n E|U|^r<=C_(m,r)||w||^r L^(1-r/2) for r>=2, since the width is at most C_m||w||/sqrt(L). Taylor-expand E exp(iU) and then log around 1 through degree five; the absolute remainder in n log is <=C_m lambda^4||w||^6 whenever lambda||w|| is sufficiently small. This follows directly by bounding the sixth moment remainder and products of second and higher moments, using E U=0, E U^2<=width^2 and the convergent log series near 1. All constants are uniform in p because the stated moment bound is uniform. Summing factors yields
\[
h=-Q/2-i\lambda H_3/6+\lambda^2 H_4/24+i\lambda^3H_5/120+O_m(\lambda^4||w||^6),
\quad
j=-\Delta/2-i\lambda J_3/6+\lambda^2 J_4/24+i\lambda^3J_5/120+O_m(\lambda^4||w||^6).
\]
Here H_r,J_r are the sum/difference between the blocks of their homogeneous scaled cumulant polynomials of degree r; e.g. block r-cumulant is n times the sum of factor cumulants divided by lambda^(r-2). All polynomial coefficients are uniformly bounded in the scaled coordinates. Work first on ||w||<=L^(1/20), where the nonquadratic terms in h are uniformly small. Expand the exponent through degree three in lambda and use n>=4L to replace n^2(2cosh(j/n)-2) by j^2 with O_m(L^(-2)||w||^8) error there. After multiplication, every odd lambda power is purely imaginary; the real remainder is bounded by L^(-2) times a fixed polynomial in ||w|| times e^(-Q/2). This follows from the Taylor exponential remainder, since ||w||^3/sqrt(L) tends uniformly to zero on the specified ball. The previously proved global Gaussian bound |a_c b_c|^(n-1)<=exp(-c_m||w||^2), n|a_c-b_c|<=Q/2 holds on the scaled torus. Thus outside the ball the actual integrals and every Gaussian polynomial integral have exponentially small tails in L^(1/10), in particular O_m(L^(-2)). The ball lies within the expanding torus, since np>=L. This justifies the following uniform integrated expansion without assuming p bounded away from 0,1. Normalizing by the Gaussian integral and writing E for its law, the denominator is
\[
1+\lambda^2 E[H_4/24-H_3^2/72]+O_m(\lambda^4),
\]
and twice the scaled numerator is
\[
E[\Delta^2/4]+\lambda^2 E[G_1]+O_m(\lambda^4),
\]
\[
G_1=-J_3^2/36-\Delta J_4/24+\Delta^2 H_4/96-\Delta^2 H_3^2/288+H_3\Delta J_3/36.
\]
All signs here follow by multiplying j^2 by e^h: the linear imaginary term of j^2 is i lambda Delta J_3/6.

## 2. Cancellation of shared-tilt terms

Let d=2m-1. Conditional on the common t, the two Gaussian blocks have independent standard internal Gaussian coordinates eta_A,eta_B of dimension d after translating by their common conditional mean. Each Q_A=||eta_A||^2+h_0 t^2, Q_B=||eta_B||^2+h_0 t^2, so Delta=||eta_A||^2-||eta_B||^2 and E Delta^2/4=d. Write the third cumulant of one block as sum C_k of parts homogeneous of internal degree k (0<=k<=3, with t powers supplying the remaining degree), and fourth cumulant as sum F_k (0<=k<=4). For any polynomial piece f homogeneous of degrees k,l in the two internal Gaussian variables, conditional radial integration gives
\[
E[\Delta f]=(k-l)Ef,\quad
E[\Delta^2 f]=[(k-l)^2+2(k+l+2d)]Ef.
\]
Indeed E[||eta||^2 f]=(d+k)Ef and E[||eta||^4 f]=(d+k)(d+k+2)Ef, by scaling the standard Gaussian radial integral, including when Ef=0 by angular cancellation. Conditioning on t gives the identities unconditionally.

The ratio's lambda^2 coefficient is one half of E[G_1]-d E[H_4/24-H_3^2/72]. Apply these identities to the block decomposition (A/B symmetry). For the fourth-cumulant terms, before the final factor 1/2 the coefficient of E F_k is k(k-2)/48; odd k terms have zero mean, k=0,2 vanish, k=4 contributes E F_4/6. For products C_k C_l in the same block the coefficient is [1-(k+l-3)^2]/144; odd total degree vanishes, total degree 2 or4 vanishes, degree0 has coefficient -8/144, degree6 contributes -8/144. For products C_k^A C_l^B across blocks the coefficient is [8-(k-l)^2-2(k+l)]/144; conditional independence eliminates odd k or l, (0,2),(2,0),(2,2) have zero coefficient and (0,0) cancels the same-block degree0 term because C_0 is a function only of t. Thus the exact correction is
\[
\boxed{C_m(p)= E F_4/12-E C_3^2/36.}
\]
Here F_4,C_3 denote the pure internal homogeneous components, obtained by setting t=0 in the respective cumulant polynomials, not the full cumulants. This is the asserted cancellation.

## 3. Evaluation of the two remaining Gaussian moments

For one block write B=sqrt(1-p) Z/2. Define X_1,...,X_m by retaining the m-1 ordinary x phases and adding the final phase A=t-sum X_i+B, so sum X_i=t+B. Similarly sum Y_i=t-B. Then
\[
Q_A=\sum X_i^2+\sum Y_i^2+2 B^2/(1-p).
\]
Set X_i=(t+B)/m+U_i, Y_i=(t-B)/m+V_i, where sums U_i,V_i vanish. Conditional on t the U,V are independent standard Gaussians on the zero-sum hyperplane (covariance I-11^T/m), and B independent centered Gaussian of variance b=m(1-p)/(2(m+1-p)), by completing the displayed quadratic. These coordinates have constant linear Jacobian for each p, which cancels in normalized expectations.

For an ordinary Bernoulli factor, the scaled third/fourth cumulants are c X_i^3 and (1-6v) X_i^4. For a final ternary factor with centered scalar (H-p)A+H epsilon B, its unscaled-in-lambda cumulants divided by v are
\[
\kappa_3/v=c A^3+3AB^2,\quad
\kappa_4/v=(1-6v)A^4+6c A^2B^2+(1-3p)B^4/(1-p).
\]
This follows from E[(H-p)H]=v, E[(H-p)^2H]=p(1-p)^2, and subtracting three times the variance squared for kappa_4. The final y factor uses -B, which does not change the even B powers. Thus the pure internal third cumulant is
\[
C_3=c\left[\sum U_i^3+\sum V_i^3+(3B/m)(\sum U_i^2-\sum V_i^2)\right]+3B^2(U_m+V_m).
\]
Its three bracketed/last terms have pairwise zero covariance: odd B moments vanish for the linear-B term, and E[(sum U_i^3)U_m]=3(m-1)/m sum_i Cov(U_i,U_m)=0 by zero row sums. With covariance K=I-11^T/m, Wick's formula gives E[(sum U_i^3)^2]=6 sum_(i,j)K_ij^3=6(m-1)(m-2)/m; the other Wick part with coefficient9 vanishes by zero row sums. Since sum U_i^2 and sum V_i^2 are independent chi-squared_(m-1), their difference has second moment4(m-1). Also E B^4=3b^2 and E(U_m+V_m)^2=2(m-1)/m. This evaluates E C_3^2=C as above.

For the fourth cumulant at t=0, E sum(X_i^4+Y_i^4)=6b^2/m^3+12(m-1)b/m^2+6(m-1)^2/m by expanding (B/m+U_i)^4. E[(X_m^2+Y_m^2)B^2]=6b^2/m^2+2(m-1)b/m, and E B^4=3b^2. The ternary cumulant formula therefore gives E F_4=F as displayed. This finishes the uniform expansion and the exact rational functions for m=2,3.

The strict bounds on C_2,C_3 follow from positive degree-four Bernstein coefficients of numerator minus lower-bound times denominator, and upper-bound times denominator minus numerator, separately on p in [0,1/2] and [1/2,1]. The [exact standard-library checker](../sims/double-sum-edgeworth-agent5.py) checks those coefficients using rational arithmetic; it also computes exact integer D/B at n=50,100,200,400 and p=1/10,1/2,9/10 as non-proof regressions.

## 4. Implications and remaining gap

The first relative correction is small and explicit, with no growth in the sparsity parameter p even at p->0 or p->1. It is not always positive (e.g. C_2(1/2)=-0.20125); hence a one-sided leading-limit comparison would not suffice. The remainder is uniform but this proof has not extracted a usable explicit constant for O_m(L^-2). An effective small constant and/or additional exact higher-order terms could greatly reduce the inherited L_2=10000,L_3=30000 thresholds. The original all-index m=2 and m=3 conjectures remain open here; no count increment.

An independent algebraic search also formulated a global-support detailed-balance certificate: use N=n+1 and deficits a,b,c,d in [0,N], with W=prod binom(N,a)^m times the two shuffle binomials in selected counts. The exact symmetrized normalized coefficient is the W-average of P=N^(2m)[(a(a-1)b(b-1))^m+(c(c-1)d(d-1))^m]-2(N-1)^(2m)(abcd)^m (common positive factor 2(N-1)^(2m)N^(4m)). Within-pair transfer a->a+1,b->b-1 uses rate (N-a)^(m+1)b^m; across-pair a->a+1,c->c-1 uses rate (N-a)^(m+1)c^m(2N-c-d+1), with the reversed rate at the new state giving exact detailed balance. These vanish at invalid moves; no moving-support endpoint correction is needed. A floating LP search for m=2 degree-12 symmetrized edge identities plus nonnegative multivariate Newton coefficients on the three sorted-deficit pairings (also allowing product-difference square reserves and multipliers for s>=201 and 4N-s>=145) did not yield a certificate. This is a search diagnostic, not an exact impossibility theorem. Higher-degree positive multipliers or different fluxes remain possible.
