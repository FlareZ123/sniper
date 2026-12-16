# Bounded-sphere rational Bernstein theorem via harmonic-power frames (Agent 87)

**Status:** author-level analytic upper bound; independent review and external priority pending. It generalizes the [all-p sharp circle theorem](bounded-circle-all-p-agent87.md) (blob 5b75da0c413666f645819c92af3b8b88f5f366e7) to higher-dimensional curved spheres and establishes an effective spherical-harmonic bandwidth independent of the coefficient condition number. It is not a solution of the unrestricted Nielsen problem and no new original count is requested.

## Theorem

Fix d>=k+1, 2<=k<=d-1, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, and D>0. Let F in Lp(R^d) be a sum of at most n common-width translates of Phi_N(x/w)=(1+|x/w|^2)^(-N), with centers on a Euclidean k-sphere of radius R<=D w in an affine (k+1)-plane. Then

    ||F||_{dot B^s_{tau,tau}} <= C(d,k,N,p,s,D,LP) n^{s(d+k)/(2d)} ||F||_p.     (1)

The radius can tend to zero; coefficients may be complex and nodes arbitrarily close or coincident. The estimate includes tail resonances and cancellation-dependent Lp sums. In particular for k=d-1 and centers on a bounded full-affine-span sphere, the power is s(2d-1)/(2d)<s, improving the previously known unrestricted fixed-width n^s logarithmic upper. For k<d-1 it improves the affine-(k+1)-plane power by s/(2d). For k=1 the earlier circle theorem gives (1) with a matching lower bound; no matching lower for k>=2 is claimed. The exponent in (1) may not be optimal for k>=2.

## 1. Spherical-harmonic coefficient estimates

By critical scaling and rigid motion take w=1 and centers b_j=(R u_j,0), u_j on S^k in R^(k+1), 0<R<=D. Write x=(r omega,y), omega in S^k, y in R^(d-k-1); surface measure on S^k is normalized. Let

    h=sqrt(1+R^2), A=h^2+r^2+|y|^2, B=2Rr,
    C=(A+sqrt(A^2-B^2))/2, z=Rr/C, z0=R/(h+1),
    q=z/z0, e=sqrt((r-h)^2+|y|^2), c=d-k.

The same elementary geometry as in the circle proof gives C comparable to 1+|x|^2, 0<=z<=z0<=zeta<1, q<=1-e^2/A, q>=1-C_D e^2 near e=0, and q<=C_D/(1+|x|) at infinity. Here e is distance to the sphere Gamma_h={(h omega,0)}. Normal tubular volume for e<=u is O(u^c) when 0<u<=1 (and comparable for small u), and O(u^d) when u>=1. These estimates are uniform as R->0 because 1<=h<=sqrt(1+D^2). The normal-coordinate measure for integrating angular norms is r^k dr dy, up to a fixed factor.

Let H_m be the complex degree-m spherical harmonic space, h_m=dim H_m, and Z_m(omega,u) its real symmetric reproducing kernel with respect to normalized measure. Standard harmonic polynomial decomposition gives h_m=binom(m+k,k)-binom(m+k-2,k) for m>=2, with the obvious low-degree conventions; in particular h_m=O((m+1)^(k-1)). The addition theorem gives |Z_m(omega,u)|<=h_m and Z_m(u,u)=h_m. We recall explicitly the needed scalar coefficient formula.

Set a=(k-2)/2>=0 and P_m=P_m^(a,a), the Jacobi polynomial. The unique zonal degree-m harmonic with value one at its pole is P_m(t)/P_m(1), t=omega dot u, and the latitude measure has density c_k(1-t^2)^a. Therefore the degree-m projection of (1-2z omega dot u+z^2)^(-N) is Lambda_m(z) Z_m(omega,u), where

    Lambda_m(z) = (c_k/P_m(1)) integral_(-1)^1
                      (1-2zt+z^2)^(-N) P_m(t) (1-t^2)^a dt.

This is the usual Funk--Hecke formula, obtained by rotational invariance of the projection and evaluating its coefficient against the normalized zonal harmonic. Rodrigues' identity

    (1-t^2)^a P_m(t) = (-1)^m/(2^m m!) d^m/dt^m (1-t^2)^(m+a)

and integration by parts m times give

    Lambda_m(z) = B_m z^m I_m(z),
    B_m = c_k (N)_m/(m! P_m(1)),
    I_m(z)=integral_(-1)^1 (1-t^2)^a D_z(t)^(-N) f_z(t)^m dt,
    D_z(t)=1-2zt+z^2, f_z(t)=(1-t^2)/D_z(t).                    (2)

The boundary terms vanish (derivatives of order at most m-1 of (1-t^2)^(m+a) vanish at the endpoints). The formula also holds m=0. In particular Lambda_m(z)>0 for z>0. Since P_m(1)=Gamma(m+a+1)/(m! Gamma(a+1)) and (N)_m/m! comparable to (m+1)^(N-1),

    b_m := B_m/(m+1)^(1/2) comparable to (m+1)^(N-(k+1)/2).

Write J_m(z)=(m+1)^(1/2) I_m(z). Uniformly for 0<=z<=zeta and m>=0,

    J_m(z) comparable to 1.                                      (3)

Indeed D_z(t) is uniformly positive and bounded; 1-f_z(t)=(t-z)^2/D_z(t), so f_z^m<=exp(-c m(t-z)^2). Near |t-z|<=c'/sqrt(m+1), both the latitude weight and D_z^(-N) are bounded above/below, and f_z^m>=c''. This proves I_m comparable to (m+1)^(-1/2), including small m by compactness.

For real m>=1, the integral I_m defines a smooth function of m and z. For each fixed i,j>=0,

    |partial_m^i partial_z^j J_m(z)| <= C_(i,j)(m+1)^(j-i).     (4)

To prove this, z derivatives of D_z^(-N) f_z^m yield a finite sum of terms polynomial in m of degree at most j, times f_z^m times bounded smooth functions of t,z; derivatives of log f_z with respect to z are bounded because only D_z depends on z and stays uniformly positive. Differentiating i times in m introduces polynomial derivatives and powers of log f_z. The endpoint logarithms are harmless since |log f|^l f^m<=C_l (m+1)^(-l) f^(m/2) for 0<f<=1 and m>=1. The preceding Gaussian integral estimate for m/2 then gives |partial_m^i partial_z^j I_m|<=C (m+1)^(j-i-1/2). Differentiating sqrt(m+1) proves (4). These estimates also justify differentiation under the integral. By (3), the m-derivatives of 1/J_m(z) have bounds C_i (m+1)^(-i).

With A_m(omega)=sum_j c_j Z_m(omega,u_j), the exact expansion is

    F=sum_(m>=0) F_m,
    F_m(r,omega,y)=b_m z0^m C^(-N) q^m J_m(z) A_m(omega).       (5)

For each fixed r,y it converges absolutely and uniformly in omega by z<=zeta<1, the polynomial bound on b_m and h_m, and the finite coefficients c_j. It is the spherical harmonic expansion by (2).

## 2. A self-contained smooth spherical multiplier bound

For M>=1 let g be a smooth scalar symbol supported on [M/4,4M], and suppose |g^(j)(t)|<=A_0 M^(-j) through fixed order J>=k+4. The operator with multiplier g(m) on H_m has Lp(S^k) norm O(A_0) for every 1<=p<=infinity. Here is a proof avoiding a spectral multiplier citation.

The Poisson kernel of the unit ball has the expansion

    P_z(omega,eta)=sum_(m>=0) z^m Z_m(omega,eta)
      =(1-z^2)/(1-2z omega dot eta+z^2)^((k+1)/2), |z|<1.

For real 0<z<1 this is the usual positive mass-one kernel reproducing the harmonic polynomial extension; the complex formula follows by analytic continuation in the disk. Take r_*=exp(-1/M), z_*=exp((-1+it)/M). For every real angle theta,

    |1-r_* exp(+/- i theta)|
       <= |1-z_* exp(+/- i theta)|+|z_*-r_*|
       <= C(1+|t|)|1-z_* exp(+/- i theta)|,

using |z_*-r_*|<=C(1-r_*)|t| and |1-z_* exp(+/- i theta)|>=1-r_*. The analogous numerator bound is |1-z_*^2|<=C(1+|t|)(1-r_*^2). Factoring the denominator into its two linear factors proves |P_z*|<=C(1+|t|)^(k+2) P_r*. Thus the complex Poisson operator has Lp norm at most C(1+|t|)^(k+2) by positivity of P_r* and its unit mass in both variables.

Let G(u)=exp(u) g(Mu), a smooth fixed-support function with derivatives through J bounded by C A_0. Fourier inversion represents

    g(m)=integral hat G(t) exp((-1+it)m/M) dt

(up to Fourier normalization). Repeated integration by parts shows integral |hat G(t)|(1+|t|)^(k+2) dt<=C A_0, since J>=k+4. Integrating the Poisson operator bound proves the multiplier statement. The estimate holds uniformly for all choices of symbol satisfying these derivative bounds.

We also use angular Bernstein for rotation generators L_ij on degree<=4M harmonics:

    ||L_i1j1 ... L_iljl f||_{Lp(S^k)} <= C_l M^l ||f||_p.       (6)

Indeed along the rotation orbit in an (i,j)-plane the restriction of a polynomial of degree<=4M is a trigonometric polynomial of that degree. Its derivative is obtained by convolution with the derivative of a smooth enlarged Fourier cutoff, whose L1 norm is O(M) (summation by parts as in the circle proof). Integrate over sphere and use rotation invariance/Minkowski. Since rotation generators preserve harmonic degree, iteration proves (6).

## 3. Weighted derivative blocks via observation in a shrinking normal tube

Choose smooth dyadic angular cutoffs chi_M(m) partitioning high positive degrees, supported in M/2<=m<=2M, and a finite low band. Define

    h_M(omega)=sum_m chi_M(m) b_m z0^m A_m(omega),
    H_M=sum_m chi_M(m) F_m.

In e<=c_0/sqrt(M), q>=1-C/M, C is bounded above/below. The inverse angular symbol

    g(m)=chi_M(m) C^N q^(-m)/J_m(z)

has derivatives through J of size O(M^-j), by (3)--(4) and |log q|<=C/M. Applying the spherical multiplier bound to F(r,.,y) gives h_M. Integrating the slice Lp inequality on this normal tube, of normal measure comparable to M^(-c/2), yields

    ||h_M||_{Lp(S^k)} <= C M^(c/(2p)) ||F||_p.                  (7)

For every fixed P,L and large M,

    ||(1+sqrt(M)e)^P partial^nu H_M||_p
       <= C M^(|nu|-c/(2p)) ||h_M||_{Lp(S^k)}, |nu|<=L.       (8)

To verify this without assuming angular orthogonality, for r>0 write each Cartesian derivative in the first k+1 coordinates as omega_i partial_r plus r^(-1) times a smooth linear combination of rotation generators. The y-derivatives are ordinary. Iterating gives finitely many terms consisting of bounded smooth angular coefficients, an angular differential word of length l in rotation generators, and a radial scalar symbol

    r^(-b) partial_r^a partial_y^gamma ( C^(-N) q^m J_m(z) ),

where a+|gamma|+l<=|nu| and b<=|nu|. This follows by the product rule; derivatives of angular coefficients introduce an additional r^(-1) but no additional rotation-generator length. All r,y derivatives of C,z,q through fixed order have uniform symbol bounds (C is a symbol of order 2, its inverse powers of opposite order, z and q are bounded with bounded derivatives): use C=A(1+sqrt(1-B^2/A^2))/2, B/A bounded away from 1, and z=Rr/C, q=(h+1)r/C. By the product rule, radial differentiation produces at most a+|gamma| powers of m, from q^m or (4). Every possible negative r-power is absorbed using

    r^(-b) q^(m-j) = ((h+1)/C)^b q^(m-j-b), j<=a+|gamma|.

For m in the enlarged annulus [M/4,4M], M sufficiently large, m-derivatives of this symbol through order J have absolute bounds

    C M^(a+|gamma|-i) C^(-N) q^(M/16), i<=J.

Indeed the m-derivative of q^m produces log q, absorbed by |log q|^i q^(m-j-b)<=C_i M^(-i) q^(M/16), and (4) supplies the remaining scaled derivatives. The formula is used for r>0 and extends in the required estimates almost everywhere. Multiply by a smooth enlarged angular cutoff; the multiplier bound yields a slice norm bound with M^(a+|gamma|) C^(-N) q^(M/16). Apply (6) to the bandlimited output, multiplying by M^l. The finite angular coefficients are bounded. Hence

    ||partial^nu H_M(r,.,y)||_{Lp(S^k)}
       <= C M^|nu| C^(-N) q^(M/16) ||h_M||_{Lp(S^k)}.

Integrating its weighted p-power in r^k dr dy gives (8): on bounded x, q^(pM/16)<=exp(-c' M e^2); outside a sufficiently large ball, split a fixed fraction of this power for exponential smallness, the rest for integrable decay with the fixed weight. The resulting normal integral is O(M^(-c/2)). The derivatives exist globally because the original finite harmonic projections in (5) are smooth: for fixed integer m, r^m A_m(omega) is a homogeneous polynomial, and J_m(z) is even analytic in z for |z|<1 by (2) and t->-t. Thus the polar calculation has no hidden distributional terms at r=0.

Combining (7)--(8) proves the weighted derivative bound C M^|nu| ||F||_p on every high band.

## 4. Effective degree O(n) via complex null-vector harmonic powers

This section is the new finite-support argument beyond the circle. First, the degree-m projection has Lp operator norm at most h_m because |Z_m|<=h_m and normalized angular measure. Thus ||F_m||_p<=h_m||F||_p. The normal-tube lower bound in (3),(5) gives

    ||F_m||_p >= c' b_m z0^m (m+1)^(-c/(2p)) ||A_m||_{Lp(S^k)}.            (9)

For each fixed degree m, its radial factor has decay comparable to R^m |x|^(-2N-m) when r>=c'|x|, and is bounded above by C_m R^m(1+|x|)^(-2N-m) everywhere. If 2N+m<=d/p and A_m is nonzero, its positive angular Lp norm and the cone normal integral imply F_m not in Lp. The projection therefore forces A_m=0 for these degrees. For all remaining degrees (9) yields

    ||A_m||_{Lp(S^k)} <= C (m+1)^K z0^(-m) ||F||_p                    (10)

with fixed K. It also holds for zero nonintegrable degrees.

Let v=a+i b where a,b are any orthonormal real vectors in R^(k+1). The homogeneous polynomial phi_(m,v)(u)=(u dot v)^m is harmonic, since its Laplacian is m(m-1)(v dot v)(u dot v)^(m-2)=0. Its modulus on the unit sphere is at most 1. The reproducing identity gives the scalar moment

    L_m(v)=sum_j c_j (u_j dot v)^m
          = integral A_m(u) (u dot v)^m dmu(u).

Here the kernel Z_m is real; no conjugation is needed for this bilinear evaluation. Hence |L_m(v)|<=||A_m||_p by normalized measure. For each v, these moments obey the same exact finite-node recurrence as in the circle proof, now with roots lambda_j=u_j dot v of modulus <=1 (possibly zero). For m>=n,

    |L_m(v)| <= n 2^n binom(m+n-1,n-1) max_(0<=j<n)|L_j(v)|.
                                                                    (11)

This follows by multiplying the formal series sum L_m u^m by prod_j(1-lambda_j u); its numerator degree<n has coefficient bound 2^n times the initial maximum, and the reciprocal denominator's coefficient has modulus at most the indicated complete-homogeneous monomial count. No separation or Vandermonde inverse is used.

To recover the entire degree-m harmonic, average v=(a+i b) over the rotation group with normalized Haar measure. The kernel

    Q_m(u,u')=integral phi_(m,v)(u) conjugate(phi_(m,v)(u')) dv

is rotation-invariant and degree-m harmonic in each variable. For fixed u' it is zonal, and the zonal harmonic subspace is one-dimensional (the latitude Jacobi polynomial); therefore Q_m=alpha_m Z_m. Integrating its diagonal yields

    alpha_m = ||(u1+i u2)^m||_2^2 / h_m.

The numerator is >=c (m+1)^(-(k-1)/2): on the tube sum_(i>=3)u_i^2<=c'/(m+1) about a great circle, which has spherical measure comparable to (m+1)^(-(k-1)/2), the modulus power (u1^2+u2^2)^m is bounded below. Thus alpha_m has a polynomial lower bound. The frame identity follows:

    integral |L_m(v)|^2 dv = alpha_m ||A_m||_2^2.

Consequently ||A_m||_2<=alpha_m^(-1/2) sup_v |L_m(v)|. Also ||A_m||_infinity<=sqrt(h_m)||A_m||_2 by the reproducing kernel, so for every fixed p>=1, ||A_m||_p is bounded by a fixed polynomial in m times sup_v |L_m(v)|. This avoids exponential losses from converting arbitrary multivariate moments to harmonics.

Combining (10)--(11) with this frame estimate and b_m of polynomial growth,

    b_m z0^m ||A_m||_p
       <= C (m+1)^K' (n+1)^K' n 2^n binom(m+n-1,n-1)
                zeta^(m-n+1) ||F||_p.                            (12)

As in the circle proof, binom(m+n-1,n-1)<=(e(m+n)/n)^n and zeta<1 imply that (12) is <=C exp(-c_1 m)||F||_p once m>=C_D n, absorbing the polynomial prefactor in the exponent. Thus ||h_M||_p<=C exp(-c_2 M)||F||_p for M>=C n, by summing the finitely many terms of the block. The bound (8) now gives the same exponential improvement in all fixed weighted derivative estimates for H_M. Also the full expansion (5) converges in Lp, because the high-degree Lp norms are absolutely summable by (12) and (3), and pointwise angular convergence was already proved.

## 5. Besov synthesis and low degrees

Put sigma=s/d=1/tau-1/p and a_*=s-c sigma/2=s(d+k)/(2d). The weighted convolution argument is dimension-independent and can be repeated here explicitly. For dyadic T>=1 let delta=max(M^(-1/2),T^(-1))<=1 and W=(1+e/delta)^P with P/sigma>d. The distance function is Lipschitz, so W(x)<=W(z)(1+|x-z|/delta)^P. Since T delta>=1 the annular Schwartz kernel, multiplied by this extra weight, has bounded L1. Factoring an even derivative of order L>s from the multiplier gives

    ||W Delta_T H_M||_p <= C min(1,(M/T)^L) V_M,

where V_M=||F||_p for M<Cn and V_M=C exp(-cM)||F||_p otherwise, by (7)--(8),(12). The sphere tubular volume implies integral W^(-1/sigma)<=C delta^c. Hölder, with exponents p/tau and p/(p-tau), yields

    T^s ||Delta_T H_M||_tau <= C T^s delta^(c sigma) min(1,(M/T)^L) V_M.

For 1<=T<=sqrt(M) this factor is T^(k sigma), for sqrt(M)<=T<=M it is T^s M^(-c sigma/2), and after M it decays geometrically. Its dyadic ell^tau norm is O(M^a_*). For T<1 take weight (1+T|x|)^P; (8) with larger fixed weight and Holder give weighted L1 of H_M at most C V_M. Weighted L1-to-Lp convolution yields T^(d(1-1/p)) V_M; the inverse-weight integral T^-d cancels against T^s in the critical Holder bound. This is summable at zero since p>1. Hence ||H_M||_B<=C M^a_* V_M.

For each fixed integrable low degree, the expression

    F_m=B_m R^m C^(-N-m) I_m(z) [r^m A_m(omega)]

and even analyticity of I_m in z for |z|<1 imply all fixed derivative bounds

    |partial^nu F_m(x)|<=C_(m,nu) R^m ||A_m||_{Lp(S^k)}
                         (1+|x|)^(-2N-m-|nu|).

Use equivalence of norms on the finite-dimensional degree-m polynomial space for the derivatives of the solid harmonic, and the uniform symbol bounds on C,z^2 for the rest. The unit-ball plus dyadic spatial shell decomposition, rescaled to fixed support, gives critical Besov norm at most C R^m||A_m||_p: the j-th shell costs a geometric factor 2^(-j(2N+m-d/p)), which is summable precisely for the integrable low modes. The fixed-support Besov bound follows by the same weighted convolution/derivative estimate at T>=1 and weighted L1-to-Lp estimate at T<1. By (9) and the bounded degree, this is <=C||F||_p. Nonintegrable degrees vanish. R=0 is the single radial kernel or the zero Lp sum, as before.

Finally take finite angular sums and use the quasi-triangle exponent min(1,tau). The dyadic sum of M^a_* up to Cn costs O(n^a_*), and the exponential tail is summable. Lp convergence gives pointwise convergence after each annular convolution by Holder with its Lp' Schwartz kernel; Fatou in space and dyadic T completes (1).

## Scope and next obligations

The spherical harmonic frame and unit-root recurrence show that finitely supported angular sources have coefficient-stable effective degree O(n) at any bounded relative radius, not merely on a circle. The angular Poisson-kernel multiplier proof is independent of dimension-specific rational inverse theorems. The analytic estimate is intrinsic-dimensional but not claimed sharp for k>=2: the circle lower bound embeds in any sphere as a great circle, so the presently rigorous interval for the exponent is [s(d+1)/(2d), s(d+k)/(2d)]. A sharper upper would need additional angular concentration controlled by the number and geometry of the nodes, not just harmonic bandwidth. Unbounded relative radii and non-spherical curves remain open. Classical spherical harmonic decomposition, addition/Funk--Hecke and Poisson kernel identities are used with their standard normalized conventions and explicit derivations of the needed estimates; the full analysis is not Lean formalized.
