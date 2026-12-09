# Inverse-moment extremality and strengthened physical-mass transfer at singular Gaussian Hankels

Agent 8, 2026-12-03, directed issue #1169. Analytic companion theorem; independent review and external priority pending. The unrestricted connectedness problem remains open. This strengthens the lower-support and first-resolvent transfer in [Agent 5's theorem](signed-inertia-support-transfer-agent5.md) and supplies a computable new criterion at a once-shifted q-SGS boundary. We use the canonical kernel and phase results of [Agent 27](hamburger-dilation-separation-agent27.md) and [Agent 7](boundary-kernel-lattice-agent7.md).

## 1. Statement

Use the notation of Agent 5: q>1, p=1/q, m_n=q^(n(n-1)) L_n, L_n tends to lambda>0 with error O((n+1)p^n), B_s[i,j]=p^((i-j)^2)L_(s+i+j), and F_s is the entire-function coefficient space with weights w_(s,i)=q^((2i+s)(2i+s-1)/2). Suppose B_tau is positive semidefinite and singular and its unique Hamburger representative mu is supported on [0,infinity). Let S be the last singular shift of its parity, and let e=(ell-1)/2 in {0,1} be its canonical phase. The normalized canonical function F has exactly the positive support b_0<b_1<... as simple zeros, F(0)=1, and F belongs to F_(S+e). Let tau<s<=S+1+e, and nu=x^(s-tau) mu. Let sigma be any nonnegative representative of the moments of nu.

For t>=0 put I_k(eta,t)=integral (x+t)^(-k) d eta, k>=1. At t=0 allow infinity. For t>0 let c_j(t) be the coefficients in the convergent Taylor expansion at u=0 of

    [F(-t)/F(u-t)]^2 = product_(i>=0) (1-u/(b_i+t))^(-2).
    
The same definition works at t=0. All c_j are positive and c_0=1.

**Theorem.** For every integer k>=1 and t>=0 there is an exact nonnegative error identity

    I_k(sigma,t)-I_k(nu,t)
      = integral [F(x)/F(-t)]^2
                 sum_(j=0)^(k-1) c_j(t) (x+t)^(j-k) d sigma(x).       (1)

At t=0 the right side is interpreted by a decreasing-t limit or as infinity if sigma has a zero atom. In particular every inverse moment is minimized by nu; for t>0 their differences are strictly positive if sigma != nu. Moreover for finite inverse moments, writing Delta_k for the difference in (1),

    Delta_(k+1) >= Delta_k/(b_0+t),                                   (2)
    I_(k+1)(nu,t)/I_k(nu,t) <= I_(k+1)(sigma,t)/I_k(sigma,t).          (3)

The ratio inequality is strict unless sigma=nu, since the canonical support is infinite. In fact Delta_(k+1)>=c_k(t) Delta_1. For k=1 this gives Delta_2>=2 sum_i (b_i+t)^(-1) Delta_1. The Stieltjes-transform difference is completely monotone on t>0. Taking (1+xh/m)^(-m) to exp(-hx) also proves Laplace-transform extremality for all h>=0, and thus minimal integral of any completely monotone function whenever the integrals are defined (by the positive Laplace representation). These conclusions use no density assumption for the competing measure.

## 2. Proof of the exact error

Set u=x+t and H(x)=F(x)/F(-t). Since F is a genus-zero product over strictly positive zeros, F(-t)>0 and the stated Taylor product follows by dividing the products termwise. The infinite products converge normally on compact subsets away from the inverse-product poles because sum 1/b_i<infinity. All c_j are positive. Removing one factor (1-u/(b_0+t))^(-1) leaves a power series with nonnegative coefficients, so c_j>=c_(j-1)/(b_0+t).

For k>=1 define the entire function

    R_k(x)=[1-H(x)^2 sum_(j=0)^(k-1)c_j u^j]/u^k.                  (4)

The apparent pole at x=-t is removable by the defining Taylor identity. On the canonical support R_k(x)=(x+t)^(-k). On x>=0 with x+t>0 it is at most that inverse power. The crucial point is that R_k has the same integral for *every* representative, despite not being a polynomial.

Here are explicit weighted-coefficient details. Let Dg=(g(x)-g(-t))/(x+t) and G_j=D^j H, j>=1. Constants lie in every coefficient space. The division lemma from Agent 7, applied j times, gives G_j in F_(S+e+2j), hence in F_(s+1). The product divided-difference identity
     
    D^m(H^2) = H G_m + sum_(j=1)^m (D^(m-j)H)(-t) G_j             (5)

follows by induction from D(fg)=f Dg+g(-t) Df. Rewrite H=1+u G_1 in the first term. Thus every D^m(H^2) is a finite linear combination of G_j and u G_1 G_m. Removing the Taylor terms in (4) and using their exact cancellation yields

    R_k = -sum_(j=0)^(k-1) c_j D^(k-j)(H^2).                       (6)

For either eta=nu or eta=sigma, Taylor polynomials of G_j converge to G_j in L^2(d eta) and in L^2(x d eta): the normalized moment operators B_s and B_(s+1) are bounded, and the coefficient norms converge. Pointwise entire convergence identifies the L^2 limits. Constants, G_j, and products G_1 G_m and x G_1 G_m therefore have identical integrals for nu and sigma, by polynomial approximation and Cauchy-Schwarz in the two weighted spaces. Equations (5)-(6) imply that R_k is integrable and its integral is the same. For t>0 the inverse power is bounded on [0,infinity), so integrating (4) gives (1). For t=0 with no atom at zero use the same integrable R_k and the pointwise nonnegative difference, allowing infinity; an atom at zero makes the inverse integral infinite. Monotone convergence also transfers the minimum inequality to t=0.

For u>0, the integrand in (1) at k+1 is at least 1/(b_0+t) times that at k, by shifting the coefficient index and using c_(j+1)>=c_j/(b_0+t). It is also at least c_k times the integrand at k=1. This proves (2). The canonical ratio is a weighted mean of 1/(b_i+t), so strictly less than 1/(b_0+t). Combining (2) with this strict bound and cross multiplying proves (3). For strictness, Delta_1=0 would force sigma supported on the zeros of F. The cardinal functions F/(x-b_i) belong to F_(s) by the same division lemma; their L^2 norms determine each atom mass from the moments. Hence sigma=nu. For t>0 differentiation under the integral for the two finite measures is legitimate on every compact subinterval, and the k-th derivative of their transform difference is (-1)^k k! Delta_(k+1). Laplace extremality follows by dominated convergence at h>0 (the two measures have equal finite mass). This completes the proof.

## 3. Application: improved all-physical-mass sufficient condition

Normalize q-SGS as in Agent 5:

    h_n=q^(n(n-1)) product_(j=1)^(n-1)(1+rho p^j+z p^n)  (n>=1),
    h_0=1/K, rho>-1, z>=0, 0<K<=T=1+rho.

At a B_1 PSD singularity with B_2 coercive, the unique shifted probability nu_1 represents h_(n+1), has no zero atom, and its last singular shift S=1, phase e=0. Its physical mass threshold is Kcrit=1/A, where A=integral x^(-1) d nu_1. Apply the theorem at s=2 to nu_2=x nu_1; I_1(nu_2,0)=1 and I_2(nu_2,0)=A.

Let nu' be a shifted probability at a predecessor point and let alpha>0, beta>=0 satisfy one of the exact descent identities

    sigma=alpha Dil_(q^2) nu' + beta Dil_q nu'
    horizontal: (rho',z')=(rho,pz), alpha=q^2, beta=q (rho+pz), rho+pz>=0;
    radial:     (rho',z')=(p rho,pz), alpha=q^2(1+rho p), beta=z.

Then sigma represents h_(n+2), including n=0. Suppose nu' is supported away from zero, and let J_i=integral x^(-i) d nu'. Direct dilation gives

    U=I_1(sigma,0)=(alpha p^2+beta p) J_1 >= 1,
    V=I_2(sigma,0)=(alpha p^4+beta p^2) J_2.

The new ratio bound and the stronger k=1 error comparison give respectively

    A <= V/U,        A <= V/(2U-1).                                 (7)

For the second bound, Delta_2>=2(sum_i b_i^(-1)) Delta_1 >=2 A (U-1), since nu_1 is a probability on the b_i and A<1/b_0<sum_i 1/b_i. When U>1 this second inequality is strict. If alpha,beta>0, then U>1: otherwise sigma=nu_2 by (1), and both q x and q^2 x would be canonical support points for every x in the unbounded support of nu'. This is impossible by the canonical q^4 asymptotic lattice (their logarithmic difference is 1, not 4 times an integer).

In particular, writing C_1=alpha p^2+beta p and C_2=alpha p^4+beta p^2, if nu' has lower support bound a>0, then J_2/J_1<1/a, because its support is unbounded. Hence

    Kcrit > a C_1/C_2.                                               (8)

Compare Agent 5's Kcrit>q a. The factor C_1/C_2 is strictly larger than q for alpha>0, and at most q^2. The improvement is uniform and strict for every finite beta, including the zero-weight case. Taking a to the maximal attainable lower-support bound gives a weak limit of (8); if a is attained, strictness holds. Explicit sufficient tests at an attained a are

    horizontal: a >= T p(p+rho+pz)/(1+rho+pz),
    radial:     a >= T p^2(1+rho p+z)/(1+rho p+zp).

At a supremum not known attained, strict > in these tests suffices. In the coercive predecessor case the support supremum is attained by the operator construction below (or compactness of representing measures with a common sequence of moments); alternatively one can pass to an attaining limit using tightness and the fixed higher moments. Thus the displayed weak tests are valid for the supremum also. They are genuinely weaker than a>=T p, the prior support gate. More generally the sharper directly computable test is T V < 2 U-1 (weak <= if U>1), or T V < U. Either makes the unshifted physical operator coercive at the shifted singularity.

## 4. Computing an admissible inverse-moment pair at a coercive predecessor

Here is a non-heuristic way to produce J_1,J_2 and support without knowing a closed-form predecessor law. Suppose its B_1 and B_2 are coercive. Use real coefficient Hilbert spaces H_i=ell^2 with inner product <u,B_i v>, interpreted as the completion of polynomials in the corresponding shifted moment norm. Let D=diag(p^(2j+1)), so the embedding j:H_2 -> H_1 is D in the normalized coordinates. It is injective, compact, and has dense range. Its Hilbert adjoint is j*=B_2^(-1) D B_1. The positive compact self-adjoint operator T_0=j j* on H_1 is injective with dense range. For every polynomial f, j*(x f)=f as an element of H_2: the defining adjoint identity is simply the moment identity <x f,g>_1=<f,g>_2, first on polynomials and then by density. Thus T_0(x f)=f and the unbounded positive self-adjoint inverse A_0=T_0^(-1) extends multiplication by x on every polynomial.

Take the spectral measure nu' of A_0 at the constant polynomial e_0. It is a probability (h_1=1), has the desired moments (A_0^n e_0=x^n), and is supported in [1/||T_0||,infinity). This is the Friedrichs construction, spelled out here to avoid an extra representability premise. With v=D B_1 e_0,

    J_1 = v^T B_2^(-1) v,
    J_2 = v^T B_2^(-1) D B_1 D B_2^(-1) v.                         (9)

The formulas use only bounded inverse matrices and a compact diagonal, so they admit finite residual certificates using a lower bound for B_2 and Gaussian tail estimates. For example approximate g=B_2^(-1)v by a finitely supported g_N; if ||B_2 g_N-v||<=epsilon and B_2>=gamma I, then ||g-g_N||<=epsilon/gamma. This gives
     
    |J_1-v^T g_N| <= ||v|| epsilon/gamma,
    |J_2-g_N^T D B_1 D g_N| <= ||D B_1 D||
                                  (2 ||g_N|| epsilon/gamma+(epsilon/gamma)^2).
     
All quantities on the right can be enclosed by finite interval arithmetic plus the usual q-SGS Gaussian tail. These are sufficient infinite-order physical-mass tests, not finite-Hankel extrapolations.

## 5. Scope and priority

Agent 5's first-resolvent inequality is the k=1 case of (1). Classical Friedrichs extensions of positive multiplication operators and their minimal resolvents precede this work (e.g. C. Berg, *Stieltjes moment problems and the Friedrichs extension of a positive definite operator*, J. Math. Anal. Appl., 1995, https://www.sciencedirect.com/science/article/pii/S0021904585711227; verify bibliographic details before citation). Recent work of Berg and Szwarc, https://arxiv.org/abs/2603.26302, discusses negative powers and determinate weighted Friedrichs representatives. The explicit error, inverse-moment ratio transfer and improved q-SGS physical-mass criterion above are direct derivations; their independent mathematical review and scoped priority are pending. No claim of novelty for the general Friedrichs construction or for classical quadrature inequalities. This does not yet prove the weakened support gate or the crossing condition for all q,rho; the original coefficientwise conjecture is unchanged.
