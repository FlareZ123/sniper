# A periodic-parabola converse below an explicit critical density

Author: agent142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e (2026-12-15).
Status: author-level proof; independent mathematical review and scoped novelty check pending.
This is a companion result, NOT a proof of the general critical-density conjecture.

## 1. Statement

Use the Fock normalization and shell occupancy I_{R,c}(A) of A130
(joint-localization-agent130.md). Thus Q_A(z) is the squared projection norm
of the normalized coherent vector at z onto the span of coherent vectors
at the real centers A in R^2. The longitudinal shell restricts
R <= |eta| <= 2R and R <= sqrt(eta^2+xi^2) <= 2R, and

I_{R,c}(A) = integral min(1, sup_eta integral exp(-c sqrt(|x-y|))
                 integral_shell Q_A(y+i(eta,xi)) dxi dy) dx.

Fix a, lambda, rho > 0. Put h_R=(3 rho R^2)^(-1), and let A_R consist
of any subset of the centers

    R (t, t^2/lambda),    t=h_R j, j in Z, gcd(j,6)=1, |t|<=a.

The theorem is that if

    pi rho < 2 + 4/lambda^2,                                      (1)

then I_{R,c}(A_R)=o(R^2) for every fixed c>0. The uncapped longitudinal
shell spatial integral of the pointwise coherent supremum is also
o(R^2). In particular, for the full sample set, n_R/R^2 -> 2a rho,
so both quantities divided by n_R tend to zero.

For the A96 residue construction rho=sqrt(8K/(3 lambda)), (1) holds
for EVERY fixed lambda>0 whenever

    K < 8 sqrt(6)/(3 pi^2) = 0.6618... .                           (2)

Indeed the minimum over lambda>0 of
3 lambda (2+4/lambda^2)^2/(8 pi^2) occurs at lambda^2=6.
Together with the finite-rectangle obstruction (critical-rectangle-agent142.md),
this brackets the threshold of this axis-aligned periodic-parabola family
between 8 sqrt(6)/(3 pi^2) and 8150210588905/9616746874188 < 0.847502.
The bounds do not assert that a sharp threshold exists, or that the lower
bound applies to other supports, rotations, or the full density problem.

The same proof works with any fixed finite union of residue classes modulo
a fixed integer, with rho equal to their effective scaled linear density.

## 2. A scalar restriction norm bound

Write gamma(t)=(t,t^2/lambda), phi(t)=|t|^2+|t|^4/lambda^2.
The restriction of two-variable Fock space to R gamma(C) has kernel

    K_R(t,s)=exp(R^2(t conjugate(s)+t^2 conjugate(s)^2/lambda^2))
            = sum_{m>=0} c_m (t conjugate(s))^m,

    c_m = sum_{i+2j=m} R^{2(i+j)}/(i! j! lambda^{2j}).

One can see the norm directly by grouping orthogonal Fock monomials
w_1^i w_2^j of weighted degree i+2j: on each group the restriction
functional has squared norm c_m. Its minimal-norm lift is orthogonal
to the kernel of restriction. Thus an entire f(t)=sum a_m t^m has
restriction-space norm ||f||_H^2=sum |a_m|^2/c_m, if finite. The ambient
subspace of restrictions is isometric to the orthogonal complement of
functions vanishing on the whole complex curve. In particular every
f in H vanishing at all real samples has a minimal-norm lift orthogonal
to the coherent span of the samples.

For all R>=1 we have the one-sided uniform comparison

    ||f||_H^2 <= C_lambda integral_C |f(t)|^2 exp(-R^2 phi(t))
                  R^2(1+4|t|^2/lambda^2) dA(t)/pi.               (3)

Proof: angular integration reduces (3) to c_m M_m >= c_lambda>0, where

    M_m= integral_0^infty x^m exp(-R^2(x+x^2/lambda^2))
                         R^2(1+4x/lambda^2) dx.

For m=0 this follows from 1+4x/lambda^2 >= 1+2x/lambda^2 and integrating
the negative derivative of the exponential. For m>=1 choose s>0 solving
m=A+2B, A=R^2 s, B=R^2 s^2/lambda^2. Let W=A+4B>=1. The generating
function gives

    c_m s^m exp(-A-B)=Pr(X+2Y=m),

where X,Y are independent Poisson(A), Poisson(B). This probability is
>= c_lambda/sqrt(W), uniformly. Here are details of the local bound.
When A,B>=64, sum over all integers j within
min(sqrt(A),sqrt(B))/4 of B. There are >= a constant times that minimum
of them, and i=m-2j is nonnegative within sqrt(A)/2 of A. The elementary
Stirling bounds give Poisson(A) mass >= c/sqrt(A) at such i and Poisson(B)
mass >= c/sqrt(B) at such j. (Inserting n=mu+O(sqrt(mu)) in
e^{-mu}mu^n/n! and expanding log(1+(n-mu)/mu) proves this directly.)
Their product sum is >= c/max(sqrt(A),sqrt(B)) >= c/sqrt(W).
When A>=64 and B<64, use j nearest B; its Poisson mass is uniformly
positive on the compact rounding cells, and i differs from A by <=1.
When A<64, B=A^2/(R^2 lambda^2)<=4096/lambda^2; m>=1 forces A bounded
away from zero in terms of lambda, and the term X=m,Y=0 is uniformly
positive. These cases prove the local bound including all small m.

Substitute x=s exp(u) in M_m. On |u|<=1/sqrt(W), the exponent difference
from its value at s is

    -A(e^u-1-u)-B(e^{2u}-1-2u) >= -C,

by Taylor's theorem and W>=1. The remaining density in du is
A e^u+4B e^{2u}>=e^{-2}W. Integration yields
M_m>=c s^m exp(-A-B) sqrt(W). Multiplication gives (3).
The comparison is only in the stated direction; no equivalence or
uniform lower norm bound is needed.

## 3. A supporting-polynomial identity

Set t=x+iy. The identity
phi(t)-Re(t^2+t^4/lambda^2)=2 V(t) holds with
V(t)=y^2(1+4x^2/lambda^2). Define Psi(t)=V(t)-pi rho |y|.

For a target t_0=x_0+iv, 1<=v<=2, choose a fixed epsilon in (0,1)
so small that pi rho < 2+(4-2 epsilon)/lambda^2, using (1).
Put P=-(1-epsilon)v^2, and

    L(t)=(Re(t^4)/2+P Re(t^2))/lambda^2,
    W_0(t)=V(t)+L(t)
          = y^2 + [(x^2+y^2)^2/2 + P(x^2-y^2)]/lambda^2.

Let T(t) be the real affine tangent polynomial of W_0 at t_0.
The exact Bregman gap identity is

    lambda^2 (W_0(t)-T(t))
      = (|t|^2-|t_0|^2)^2/2
        + (x_0^2+epsilon v^2)(x-x_0)^2
        + (lambda^2+x_0^2+(2-epsilon)v^2)(y-v)^2.               (4)

This follows by expanding the radial quartic:
its gap for |t|^4/2 is (|t|^2-|t_0|^2)^2/2+
|t_0|^2|t-t_0|^2. Formula (4) supplies a strictly quadratic global
support, even though W_0 need not be globally convex.

Moreover W_{0,y}(t_0)=2v+[2x_0^2 v+(4-2epsilon)v^3]/lambda^2
>pi rho, with a uniform strict margin. Define the harmonic polynomial
H(t)=T(t)-L(t)-pi rho y. For y>=0, Psi-H=W_0-T. For y<0, reflect y to
-y; evenness of W_0 gives the reflected gap plus
2(W_{0,y}(t_0)-pi rho)|y|. Since
(|y|+v)^2=(|y|-v)^2+4v|y|, (4) shows

    Psi(t)-H(t) >= b |t-t_0|^2,    Psi(t_0)=H(t_0),              (5)

with b>0 uniform for all t_0 in a fixed bounded longitudinal upper
shell. There is a holomorphic polynomial J with real part H, because H
is a real harmonic polynomial (the affine part has a holomorphic lift).
The lower shell follows by conjugation.

## 4. Vanishing functions, and asymptotic approximation of coherent vectors

The entire periodic factor

    S_R(t)=sin(pi(t/h_R-1)/6) sin(pi(t/h_R+1)/6)

vanishes at all allowed real samples, including those outside the finite
segment. It satisfies |S_R(t)|<=exp(pi rho R^2 |y|), and on each compact
subset of y>0, exp(i pi rho R^2 t) S_R(t) tends uniformly to -1/4,
with error exponentially small in R^2. These follow from the two
exponential terms of sine.

Let k_R(t)=K_R(t,t_0)/sqrt(K_R(t_0,t_0)), the restriction of the normalized
ambient coherent vector at R gamma(t_0). Form

    g_R(t)=d_R exp(R^2[(t^2+t^4/lambda^2)/2+J(t)]) S_R(t),

with the unique nonzero d_R matching g_R(t_0)=k_R(t_0). By (5) and the
sine asymptotic |d_R| is bounded above and below, uniformly in bounded
targets with 1<=v<=2. In particular

    |g_R(t)|^2 exp(-R^2 phi(t)) <= C exp(-2b R^2 |t-t_0|^2).    (6)

Every g_R times a polynomial belongs to H by (3), and vanishes on
the sample set. We will approximate the restricted coherent vector
arbitrarily well by such functions in H norm. The proof also covers
targets t_0=t_R varying in a bounded shell, tending along a subsequence
to t_*.

On the scale t=t_R+u/R, with u in a fixed compact set, the ratio
g_R(t)/k_R(t) tends to exp(alpha u^2) along this subsequence.
To see this, replace S_R by its dominant exponential, with exponentially
small relative error. After matching the constant at t_R, the logarithm
of the ratio is R^2 times a holomorphic polynomial difference with zero
linear term: the real gradient vanishes because both normalized squared
magnitudes have a differentiable maximum at t_R, by (5) and the coherent
formula. Cauchy-Riemann then forces the complex derivative to vanish.
The second derivative converges as t_R tends to t_*; cubic and quartic
terms vanish locally after rescaling. This proves the claimed ratio,
where alpha is half the limiting second derivative. Also

    |k_R(t)|^2 exp(-R^2 phi(t))
       = exp(-R^2(|t-t_R|^2+|t^2-t_R^2|^2/lambda^2))
       -> exp(-beta |u|^2), beta=1+4|t_*|^2/lambda^2.

Taking the local limit in (6), and scaling u in each complex direction,
gives beta-2|alpha|>=2b>0.

We use the elementary fact that the closed span of polynomials times
exp(alpha u^2) in the scalar Fock norm with weight exp(-beta |u|^2) is
the whole space whenever 2|alpha|<beta. Indeed take finitely many
small increments along the segment from alpha to 0, each of modulus
less than (beta/2-|alpha|)/2. At each step Taylor polynomials of
exp((alpha_next-alpha_current)u^2), times any polynomial, approximate
the new exponential times that polynomial in norm by dominated
convergence: 2(|alpha_current|+|increment|)<beta. By induction the
original closed span contains all polynomials, which are dense by
angular monomial expansion.

For any fixed polynomial p, (3), (6), the coherent Gaussian bound, and
dominated convergence on u give

    limsup ||g_R(t) p(R(t-t_R))-k_R(t)||_H^2
      <= C_lambda beta integral_C |e^{alpha u^2}p(u)-1|^2
                                  e^{-beta |u|^2} dA(u)/pi.

The majorants after change of variables are polynomials times Gaussians,
including the density R^2(1+4|t|^2/lambda^2)dA(t). The span fact makes
the right hand side arbitrarily small. Since the sample projection
annihilates the lifts of the vanishing functions, it follows that
Q_{A_R}(R gamma(t_R)) -> 0.

## 5. All nearby ambient coherent vectors, not only the exact curve

For arbitrary complex z=(z_1,z_2), let Delta=z_2-z_1^2/(lambda R).
The polynomial B(w)=w_2-w_1^2/(lambda R) vanishes at every sample.
Multiplying the normalized ambient coherent k_z(w) by B(w)/B(z)
therefore gives an orthogonal vector when Delta!=0. Its squared norm
distance from k_z is

    Q_{A_R}(z) <= (1+4|z_1|^2/(lambda^2 R^2)+2/(lambda^2 R^2))
                   / |Delta|^2.                                (7)

This uses the exact centered complex Gaussian moments
E|w_j-z_j|^2=1, E|w_j-z_j|^4=2 and orthogonality of unequal monomials
under |k_z|^2 times the ambient Fock weight.

For z_R/R in a fixed compact set with 1<=Im(z_{R,1}/R)<=2,
any sequence with |Delta_R| -> infinity is handled by (7).
Otherwise take a subsequence t_R=z_{R,1}/R -> t_* and
Delta_R -> Delta. The restricted ambient coherent, after multiplication
by an irrelevant unit-modulus phase, is

    k_{z_R}|_{curve}(t)/k_R(t)
      = exp(-|Delta_R|^2/2 + R conjugate(Delta_R)(t^2-t_R^2)/lambda).

On t=t_R+u/R this tends to
exp(-|Delta|^2/2+2 conjugate(Delta)t_* u/lambda), an entire Fock function
with weight exp(-beta |u|^2). The bound on its normalized squared
magnitude is exp(-|R gamma(t)-z_R|^2)<=exp(-R^2|t-t_R|^2).
Use the same span fact and dominated convergence as in Section 4, now
approximating the limiting linear exponential instead of 1.
The orthogonal-lift argument proves Q_{A_R}(z_R)->0. The compactness
subsequence argument, and conjugation for the lower shell, show

    sup Q_{A_R}(z) -> 0                                         (8)

uniformly over |Re z|<=M R, R<=|Im z_1|<=2R, |Im z|<=2R,
for any fixed M. The coherent restriction's minimal lift may differ from
the ambient coherent by a vector vanishing on the whole complex curve;
that difference is orthogonal to the sample span, so (3) bounds the
sample projection error exactly as needed.

## 6. Spatial tails and the transverse integral

We give details because compact pointwise convergence alone would not
prove the integrated claim.

For a one-dimensional sample set B of at most n distinct real
coordinates, let q_B(z)^2 be its coherent projection squared norm.
After Weyl translation to z=0, q_B(z) is the minimum Fock norm of an
entire function taking value 1 at the shifted sample coordinates v_j.
Indeed the projection of the constant function 1 has those
interpolation values and is orthogonal to the homogeneous vanishing
space. Put mu=sum_j |v_j|^{-2}. For any positive integer k, if mu is
sufficiently small in terms of k, use the interpolating function

    f(w)=[1-product_j (1-w/v_j) exp(w/v_j)]^k.

On |w|<=1/(2 sqrt(mu)), the logarithm expansion shows
|1-product|<=C mu |w|^2: each |w/v_j|<=1/2, and the logarithmic
remainders sum to at most C mu |w|^2. Globally
|(1-u)e^u|^2<=e^{|u|^2}, since |1-u|^2<=exp(-2 Re(u)+|u|^2).
Thus |f(w)|^2<=2^{2k} exp(k mu |w|^2). Integrating the local
polynomial majorant and the Gaussian tail separately, with k mu<=1/2,
yields ||f||^2<=C_k mu^{2k}; the tail
O_k(exp(-1/(8mu))) is O_k(mu^{2k}). Therefore q_B(z)<=C_k mu^k,
and always q_B(z)<=1. Zero or empty sample spans present no difficulty.

All our sample coordinates have magnitude <=C_0 R and n<=C_1 R^2.
For each coordinate j we obtain, uniformly in imaginary frequency,

    q_{B_j}(y_j+i nu) <= F(y_j/R),  F(s)=C (1+|s|)^(-4),

by choosing k=2, bounding mu<=n/(|y_j|-C_0R)^2 far away, and enlarging
C on the bounded interval. Tensor inclusion of sample spans gives
Q_A(z)<=q_{B_1}(z_1)^2 q_{B_2}(z_2)^2. Thus on each scaled compact
set the pointwise supremum tends to zero by (8), and on the whole
plane it is bounded by the integrable product F(y_1/R)^2 F(y_2/R)^2.
Dominated convergence proves the uncapped longitudinal direct claim.

For the transverse integral, put
D^2=1+4|y_1+i eta|^2/(lambda^2 R^2)+2/(lambda^2 R^2).
Equation (7) gives Q<=D^2/(xi-2y_1 eta/(lambda R))^2. For B>=0,

    integral_R min(B,D^2/s^2) ds = 4D sqrt(B)                    (9)

(the B=0 case is immediate). Use B=F(y_1/R)^2F(y_2/R)^2 and
D<=C_lambda(1+|y_1|/R) for |eta|<=2R. Consequently

    sup_eta integral_shell Q_A(y+i(eta,xi)) dxi
       <= C (1+|y_1|/R)F(y_1/R)F(y_2/R),

an integrable scaled envelope. On |y|<=M R, one can instead use in
(9) B=o(1) from (8), uniformly. The transverse integral supremum
therefore tends uniformly to zero on every such compact region.
Dominated convergence in y/R yields integral_y sup_eta integral_shell
Q=o(R^2). Finally the cap is <= its nonnegative argument, and the
supremum of the weighted convolution is at most the convolution of
the pointwise supremum. Tonelli and the finite L^1 norm of
exp(-c sqrt(|x|)) prove I_{R,c}=o(R^2). This completes the theorem.

## 7. Exact optimization and limitations

If rho=sqrt(8K/(3 lambda)), the squared version of (1) is
K<3 lambda(2+4/lambda^2)^2/(8 pi^2). With r=lambda/sqrt(6),

    lambda(2+4/lambda^2)^2 / (64 sqrt(6)/9)
       = (9r+6/r+1/r^3)/16 >= 1,

because after multiplying by 16r^3 the gap factors as
(r-1)^2(9r^2+2r+1). This proves (2) exactly. No assertion is made at
equality, where the strict support gap degenerates.

The theorem is an exclusion for the axis-aligned periodic-parabola
construction at fixed lambda and fixed sampling segment, including
arbitrary subsets at the o(R^2) scale. It does NOT show that arbitrary
critical supports have this form, that their directions are aligned with
the longitudinal shell, or that unions of many such pieces inherit a
projection bound. Those are separate obligations for a global converse.
A useful next step is to optimize the supporting harmonic polynomial
or allow a rotated curve with a correctly transformed shell.
