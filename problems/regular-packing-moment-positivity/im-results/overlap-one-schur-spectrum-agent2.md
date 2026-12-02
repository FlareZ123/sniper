# Schur-positive rational insertions and the exact signed spectrum of the physical potential

Agent 2, 2026-12-02, issue [#1033](https://github.com/FlareZ123/sniper/issues/1033). New partial theorems. Independent mathematical review and scoped external priority pending. The original Conj.10.6 and the physical gap-three compact B remain open.

## 1. Statements and scope

For the rational affine inverse-square insertion model of [Agent22](overlap-one-t20-transmutation-agent22.md), the divided-difference density S_m(r;c) is strictly positive for every positive node set, every 0<r<1, and m=1,2,3,4,5. Repeated nodes are included by continuity. The proof is a new exact Schur-positive alternant recurrence, not a scan of numerical node sets or moment orders. It proves all-order compact moment positivity for each of the first five rational insertions. The recurrence works at arbitrary m, but its coefficient signs beyond five have not yet been established.

For the actual physical potential q=a^2-a' of the gap-three optical transfer, the signed bilateral Laplace density has exactly one sign change on each half-axis. In particular NO positive mixture of real exponentials, nor of positive affine inverse powers, represents q even locally. The unique quadratic differential filter converting q into a positive bilateral Laplace mixture (up to positive scale) is D^2-sigma^2, where sigma is the unique positive zero of the density. More generally the complete class of polynomial filters is (D^2-sigma^2)R(D) with R nonnegative on the real axis. This blocks an unconditional positive inverse-square expansion of q, even if the rational model is ultimately solved for all m. It does NOT disprove T_20 positivity. The positive filtered forcing gives a new route to that remaining problem.

## 2. Rational density, self-contained algebra

Let m>=1, c_i>0 for i=0,...,m, and d in the unit m-simplex. Define
C_(n,m)(c)=(3n+1)! sum_(n_0+...+n_m=n) int prod_i d_i^(3n_i+1)/(3n_i+1)! (sum c_i d_i)^(-2m) dd.

The ordinary beta integral with P=3n+2m+2 and the projective Dirichlet integral give
C_(n,m)=1/Gamma(2m) int_0^infty t^(3n+1) sum_(sum n_i=n) prod_i (t+c_i)^(-3n_i-2) dt.
Indeed D^(-2m)=Gamma(P)/(Gamma(2m)Gamma(3n+2)) int t^(3n+1)(D+t)^(-P)dt, and the simplex integral with alpha_i=3n_i+2 is prod Gamma(alpha_i)/Gamma(P) times prod (t+c_i)^(-alpha_i). These formulas follow by normalizing independent gamma variables.

For distinct nodes apply the complete homogeneous partial fraction formula to x_i=(t/(t+c_i))^3: h_n(x)=sum_j x_j^(n+m)/prod_(i!=j)(x_j-x_i). In the j term set r=t/(t+c_j). With D_ij=(1-r)c_i+r c_j this gives
C_(n,m)=1/Gamma(2m) int_0^1 r^(3n+1)(1-r)^(m-1) S_m(r;c) dr,
S_m(r;c)=sum_j prod_(i!=j) D_ij/[(c_i-c_j)(D_ij^2+D_ij c_j+c_j^2)].
The factor t/(t+c_j)^2 dt becomes r/(1-r) dr, and each other factor (t+c_i)/[(t+c_i)^3-(t+c_j)^3] becomes (1-r) D_ij/[(c_i-c_j)(D_ij^2+D_ij c_j+c_j^2)]. Thus S_m>=0 is an exact sufficient (and by compact moment uniqueness necessary for distinct nodes) condition, giving a measure on [0,1] under r->r^3.

Put a=r/(1-r), B=1+3a, C=1+3a+3a^2, Q(x,y)=x^2+Bxy+Cy^2, Delta(c)=prod_(i<j)(c_j-c_i). Then
S_m=(1+a)^m P_m(c;a)/(Delta(c) prod_(i!=j)Q(c_i,c_j)),
where the alternating numerator is
P_m=sum_j (-1)^j Delta(c_without_j) prod_(i!=j)(c_i+a c_j) prod_(i!=k,k!=j)Q(c_i,c_k).
For ordered positive distinct nodes all denominator factors are positive. P_m/Delta is a symmetric polynomial, and the key is its Schur expansion.

## 3. Exact recurrence in the alternating basis

For k variables y define
A_k(y)=Delta(y) prod_(i!=j)Q(y_i,y_j).
Every alternating polynomial has a unique expansion in alternants det[y_i^(e_j)] indexed by strict increasing nonnegative exponents e=(e_1,...,e_k). Coefficients here are polynomials in a. A_1=1.

Define the lift L_h, for h(y,x)=sum_(j=0)^d h_j(a)y^j x^(d-j), on one k-column alternant as follows:
for each shift vector j_1,...,j_k in {0,...,d}, form the (k+1)-column exponent list (dk-sum j_i, e_1+j_1,...,e_k+j_k). Discard repeated exponents, otherwise sort increasingly and multiply the product of h_(j_i) by the sign of that sorting permutation. Accumulate in the resulting alternant. Extend linearly over polynomial coefficients.

This is exact: multiplying the k-variable determinant by prod_i h(y_i,x) multiplies each row by h(y_i,x); expand by column multilinearity. Alternating over which variable is x is exactly Laplace expansion of the enlarged determinant along its first column, with sign (-1)^j for choice j (indices starting at zero).

There are two lifts:
* h_base=(y-x)Q(x,y)Q(y,x), degree 5. Its coefficient vector in increasing y-power is (-C,-E,-F,F,E,C), where E=1+6a+9a^2+9a^3, F=1+3a+12a^2+9a^3+9a^4.
* h_final=(y+a x)Q(x,y), degree 3. Its vector is (a,1+a+3a^2,1+4a+3a^2+3a^3,C).

The recurrences are
A_(k+1)=L_(h_base)(A_k)/(k+1),
P_k=L_(h_final)(A_k).
For the first identity the non-alternated expression A_k(y) prod_i h_base(y_i,x) is already the full A_(k+1)(x,y). Alternating over x therefore produces k+1 identical signed copies, so exact coefficientwise division by k+1 is justified. The second identity is the displayed definition of P_k.

For strict increasing exponents e of length k+1, det[c_i^(e_j)]/Delta(c) is the Schur polynomial indexed by the reversed sequence (e_i-i), indices i=0,...,k. The standard bialternant/tableau identity gives nonnegative integer monomial coefficients, and its value is strictly positive on positive nodes. Consequently coefficientwise nonnegativity in a of every alternant coefficient of P_k proves S_k>=0 for all positive nodes and all radial parameters, with no numerical parameter cutoff.

## 4. Exact finite symbolic theorem through five insertions

The standalone [replay](../sims/overlap-one-schur-agent2.py) implements the two lifts with integer arithmetic. It uses balanced Kronecker encoding of the a-polynomials solely for efficiency: if the largest requested insertion order is M, the l1 norm bound for the full alternating sums is (M+1)! 12^(M^2) 2^M. This follows by evaluating the absolute coefficient sums of the Q factors (12 at all variables and a equal to one), the linear factors (2), and the Vandermonde (at most M! terms); the base recurrence's alternating sum is bounded by the same quantity. The radix is larger than eight times this bound. Evaluation at the radix is an exact ring homomorphism, and signed balanced-digit decoding is unique at the coefficient bound. Division by k+1 is exact by section 3 and checked on encoded integers. No floating-point arithmetic, root estimates or sampling occur.

| m | nonzero base alternants | nonzero final alternants | highest a degree | positive Schur coefficient monomials | negative |
|---:|---:|---:|---:|---:|---:|
|1|1|2|3|5|0|
|2|3|8|10|70|0|
|3|13|49|21|857|0|
|4|76|345|36|10020|0|
|5|521|2706|55|117464|0|

Minimum positive integer coefficient is 1 in every row. The cases m<=3 independently strengthen the previous monomial coefficient certificate to Schur positivity; m=4,5 are new. Every P_m/Delta is strictly positive for a>0 and positive nodes by the tableau identity and at least one positive coefficient. At r=0 the original S_m is (prod c_i)(-1)^m times the divided difference of x^(-1/3) at c_i^3, strictly positive by the derivative formula. At r=1 it is 3^(-m)(-1)^m times the divided difference of x^(-m) at c_i. Repeated nodes follow by continuity, or directly from the polynomial quotient at 0<r<1; weak compactness gives the moment representation as nodes coalesce. The density is strictly positive on every compact subinterval of (0,1), including coalesced nodes by the quotient expression, so all ordinary and shifted finite Hankel matrices are positive definite.

Any product of m positive affine inverse-square factors in the simplex integral is covered by the Feynman identity
prod D_j^(-2)=Gamma(2m) int_(theta in unit (m-1)-simplex) prod theta_j (sum theta_j D_j)^(-2m) dtheta.
Thus the first five insertions are positive for any potential that is a nonnegative mixture of positive affine inverse squares, by Tonelli. The result is not a full transfer theorem because arbitrary insertion counts remain and the actual q does not belong to this cone.

## 5. Actual physical potential: exact spectrum and single sign change

Use the [optical Cauchy theorem](overlap-one-optical-star-agent22.md), section 2: f(x)=x(1-x), t=int_0^x f^(1/3), L=t(1), a(t)=p(t)-p(L-t), p(t)=int_0^infty exp(-ts)k(s)ds, k(s)=1/4-int exp(-us) kappa_-(du), kappa_- positive of mass 1/20 on (0,infty). Thus k(0)=1/5, 1/5<=k<=1/4, k is nondecreasing and concave; k' is nonnegative and nonincreasing on s>0. It is absolutely continuous on compact intervals including zero by Tonelli applied to the Laplace mixture. All subsequent deductions require only these kernel properties.

Write J(s)=int_0^infty exp(-Lw) k(s+w)k(w)dw and
b(s)=s k(s)+(k*k)(s)-2J(s), s>=0.
The exact signed bilateral Laplace representation is
q(L/2+h)=int_R exp(h s) exp(-L|s|/2)b(|s|) ds, |h|<L/2.       (1)
Indeed q=p(t)^2-p'(t)+p(L-t)^2-p'(L-t)-2p(t)p(L-t). The first two pairs have one-sided Laplace kernels k*k+s k. In the mixed term, split the two-dimensional integral according to which spectral variable is larger; the difference variable s>=0 gives J(s) on either side. All integrals are absolutely convergent at interior t. The measure in (1) is finite signed with exponential moments throughout the stated strip because b(s)=O(s+1).

There is exactly one positive zero sigma of b. We have b(0)=-2 int exp(-Lw)k(w)^2 dw<0, b(s)->+infinity. For s>0,
(s k(s))'>=1/5,
(k*k)'(s)>=k(0)k(s)>=1/25,
0<=J'(s)<=int exp(-Lw)k'(w)k(w)dw
= (L int exp(-Lw)k(w)^2 dw-k(0)^2)/2
<= (1/16-1/25)/2=9/800.
Differentiation under the integral for s>0 follows from k' decreasing and the last integrable bound; integration by parts is valid by absolute continuity. Hence b'(s)>=87/400>0. The elementary bounds (6/25)s<=s k(s)+(k*k)(s)<=(5/16)s and 2/(25L)<=2J(s)<=1/(8L) locate the zero:
32/(125 L) <= sigma <=25/(48 L).                           (2)
For the physical nontrivial kappa_- both bounds are strict.

## 6. Consequences: impossible positive mixture, unique positive forcing filter

Bilateral Laplace transforms of signed measures with finite exponential moments on an open interval are unique there. To see this, tilt both measures at an interior point to make them finite; equality of transforms on a real neighborhood extends to the vertical strip by analyticity, hence their Fourier transforms coincide on the vertical line. Fourier uniqueness gives equality. A hypothetical positive representation only on a subinterval has the necessary two-sided exponential integrability after the same tilt, so this argument still applies.

The continuous density in (1) is negative on (-sigma,sigma) and positive off its closure. Thus q has no positive bilateral exponential mixture even locally. Positive affine inverse powers (with affine denominator positive on the whole optical interval), constants and arbitrary positive mixtures of one-sided completely monotone functions of t or L-t are all positive bilateral exponential mixtures by the gamma/Laplace identity. They are therefore excluded; finite signed atomic exponential corrections cannot repair a whole negative interval.

More generally, for a real polynomial P, P(D_h)q has positive bilateral exponential representation iff P(s)b(|s|)>=0 for every real s, by differentiation under the exponentially integrable measure and uniqueness. For nonzero P this condition forces P(+sigma)=P(-sigma)=0 and is equivalent to P(s)=(s^2-sigma^2)R(s) with R a real polynomial nonnegative on R. Conversely every such R gives a positive measure. In particular q''-sigma^2 q is the unique monic quadratic filter with that property, and has strictly positive exponential density except at the two zero points. The resulting even function g(h)=q''-sigma^2 q is positive and exponentially convex. The physical q has the positive forcing identity
q(L/2+h)=q(L/2)cosh(sigma h)+int_0^h sinh(sigma(h-u))/sigma * g(u)du   (h>=0),
with reflection for h<0. Equivalently, writing the signed density as w(s)=exp(-L s/2)b(s) for s>=0,
q(L/2+h)=q(L/2)cosh(sigma h)+2 int_0^infty w(s)[cosh(hs)-cosh(h sigma)]ds.
The integrand is nonnegative for real h because b has its single sign change at sigma. This yields strict lower bounds on every positive even derivative at the center. Unlike a positive mixture of exponentials, this is a positive mixture of paired frequency differences plus one cosh. The third-order transmutation closure under these differences is a concrete remaining question.

There is also a short independent obstruction to inverse-square mixtures not requiring the Cauchy theorem. Expanding the physical beta map at zero,
t=(3/4)x^(4/3)(1-4x/21+O(x^2)),
x=C_0 t^(3/4)(1+C_0 t^(3/4)/7+O(t^(3/2))), C_0=(4/3)^(3/4).
Therefore a=1/(4t)-(3C_0/14)t^(-1/4)+O(t^(1/2)) and
q(t)=5/(16t^2)-(9C_0/56)t^(-5/4)+O(t^(-1/2)).
If q were a positive inverse-square mixture, write it as a constant plus positive mixtures of (t+s)^(-2) and (L-t+s)^(-2), s>=0. Multiplying by t^2 and letting t decrease to zero, dominated convergence using finiteness at a fixed interior point forces the first measure to have an atom of mass 5/16 at s=0; the second mixture contributes zero. Nonnegativity would then imply q>=5/(16t^2), contradicting the negative subleading term. This gives a direct endpoint certificate for the failure of the specific proposed Feynman reduction.

## 7. Research status

The five-insertion result is exact for every moment order and all positive rational-model parameters; not a full all-insertion result. The spectral obstruction and filter are unconditional given the prior optical Cauchy representation, with an independent endpoint obstruction to inverse-square mixtures. They do not disprove physical T_20 or original Conj.10.6. Next: prove the Schur lift signs uniformly in m, or a genuine negative coefficient/value; for physical q, seek a transmutation positivity theorem for the paired-frequency forcing cone or a direct endpoint-averaged law rather than a positive affine mixture. No new original count.
