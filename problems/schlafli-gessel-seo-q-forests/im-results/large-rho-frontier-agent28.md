# Fixed-q small-b obstruction and logarithmic shifted-tail cutoff

Agent 28; Director issue #1169; 2026-12-01. Partial companion theorem on the numerical y-frontier, independent review and external priority pending. The original joint coefficientwise conjecture 6.5(b) (which has y=0) is not resolved.

## Statement

Fix q>1, put p=1/q, u=a/(q-1), v=b/(q-1)>0, W=x+u-v, rho=W/v, K=x/v. We consider rho>0. For y>=u, let z=(y-u)/v. The original moments are P_0=1 and P_n=K v^n h_n(z), n>=1, where

h_n(z)=product_{i=1}^{n-1}(z+rho q^i+q^n).

Let z_max be the maximum admissible z with P Stieltjes. Existence, boundedness, and a positive interval at z=0 were proved in [the analytic frontier](determinacy-frontier-director.md) and [the Critic theorem](y-frontier-critic.md). We do not assume connectedness.

**Theorem 1 (global upper bound).** For fixed q and every c>2, for all sufficiently large rho, every z>=rho q^{c sqrt(log_q rho)} fails the once-shifted Hankel PSD test. The threshold is independent of 0<K<=1+rho. In particular

limsup_{rho->infty} log_q(z_max/rho)/sqrt(log_q rho) <= 2.

For fixed x>0,a>=0 and b down to zero, this says
log((y_max-u)/W) <= (2+o(1)) sqrt(log q log(W/v)).
Thus the upper frontier grows subpolynomially in 1/b. This bound is all-order, not an extrapolation of low-order determinant roots.

**Theorem 2 (shift cutoff).** There is an explicit C_q>0 such that, for rho>=0, z>=0, and every integer s>=1 satisfying q^{1-s} z <= C_q(1+rho), the normalized shifted sequence h_{s+n}(z)/h_s(z), n>=0, is Stieltjes. Its normalized Hankels of both shifts have a dimension-independent positive lower spectral bound depending only on q. In particular for rho>=1 and z=rho Z the necessary tail shift grows only as log_q Z+O_q(1), not log_q rho+log_q Z.

## 1. Baseline lattice law and exact perturbation

Write B=log_q rho, epsilon=q^{-B}, t=rho/z=q^{-L}, L=log_q(z/rho). The scaled once-shifted moments are

s_n=h_{n+1}(z)/z^n=product_{i=1}^n(1+t q^i+epsilon t q^{n+1}), n>=0.

Since positive overall factors and positive geometric scalings do not affect the sign of a Hankel quadratic form, a negative polynomial-square functional for s_n suffices.

At epsilon=0 write s_n^0=product_{i=1}^n(1+t q^i). Its positive law is X=q^J, with

w_j=Pr(J=j)=t^j p^{j(j-1)/2}/[(p;p)_j F(t)], j>=0,
F(t)=product_{i>=0}(1+t p^i), (p;p)_j=product_{i=1}^j(1-p^i).

Indeed the Taylor coefficient recurrence F(t)=(1+t)F(pt) gives the displayed weights, and E[X^n]=F(t q^n)/F(t)=s_n^0. Write E=t partial_t for the Euler parameter derivative, D=x partial_x for the variable derivative, and L_t for this baseline moment functional. In differentiation all polynomial coefficients are held fixed at the evaluation point. For t<=1, E w_j=(j-m)w_j and E^2 w_j=((j-m)^2-V)w_j, where m=E[J], V=Var(J) are O_q(t). These identities follow by differentiating the absolutely locally convergent series, also after polynomial evaluation.

For each n, the exact expansion is

s_n=sum_{r=0}^n (epsilon t q^{n+1})^r binom(n-E,r) s_n^0.

To see it, expand the baseline product by choosing the factors t q^i. A monomial of degree d in t leaves n-d factors available for the additive perturbation; the differential operator multiplies it by binom(n-d,r). Thus for a fixed polynomial A(x), the order-r coefficient in the perturbed functional L(A) is (epsilon t)^r q^r binom(D-E,r) L_t(A(q^r X)), with D acting on A before evaluation, and E acting on weights only. We use r=1,2 explicitly below.

## 2. A growing-degree witness

Take k=floor(c sqrt(B)), so k>=3 eventually and L>=k. Let

f(x)=(1-p^2 x) product_{i=0}^{k-1}(1-p^i x),
d_k=(D f)(q), delta=epsilon t,
eta=-q d_k delta, g(x)=f(x)+eta.

The roots of f include q^0,...,q^{k-1}, and q^2 is a double root. The product converges locally uniformly with derivatives as k increases, so d_k tends to a nonzero constant and (D^2 f)(q^2) is bounded. We prove uniformly in all L>=c sqrt(B) that

L(g^2)=-q^2 d_k^2 delta^2+o(delta^2)<0.

All O and o estimates below are for fixed q,c, and uniform in L>=c sqrt(B).

### Tail and root estimates

For m=0,1,2, product differentiation gives
abs(D^m f(q^j)) <= (k+1)^m q^{U_k(j)},
U_k(j)=sum_{i=0}^{k-1}(j-i)_+ +(j-2)_+.

This uses abs(1-q^{j-i})<=max(1,q^{j-i}) and the same bound on each Euler derivative of a linear factor. For j<k, U_k(j)=j(j+1)/2+(j-2)_+; for j>=k, U_k(j)<=(k+1)j-k(k-1)/2. Also w_j<=C_q q^{-Lj-j(j-1)/2}.

For each fixed h=0,1,2 and fixed nonnegative integer M, set

T_h=sum_{j>=k-h}(1+j)^M w_j sum_{m=0}^2 abs(D^m f(q^{j+h}))^2.

Then T_h<=q^{-L(k-h)+k^2/2+O_q(k)}. In fact substitute j=k-h+d, d>=0: the exponent is at most -L(k-h)+k^2/2+O(k) - d^2/2 + (k-L+h+5/2)d. Since L>=k, summing the Gaussian in d, with the polynomial factors, preserves the stated bound. Consequently

T_0=o(delta^2), T_1=o(delta), T_2=o(1).

For the first ratio, the base-q logarithm is at most 2B-L(k-2)+k^2/2+O(k)<=2B-k^2/2+O(k), which tends to minus infinity since c>2. The second ratio has B in place of 2B and the same L(k-2); the third follows directly.

Two useful root-range bounds follow from the same formulas. For 1<=j<k-h, h fixed, the weighted first derivative has exponent at most -Lj+O_q(j+1), up to a polynomial in k, since the quadratic terms in U_k(j+h)-j(j-1)/2 cancel. Hence sum_{1<=j<k-1} w_j Df(q^{j+1})=o(1). For squared derivatives at h=2 and j>=1, the exponent is at most -Lj+j^2/2+O_q(j+1)<=-Lj/2+O_q(j+1). For any fixed M, the sum of these terms weighted by (1+j)^M is o(1). The tails outside the root range are covered by T_1,T_2, using Cauchy-Schwarz for single derivatives. These estimates also handle mixed products of f and its first two derivatives.

### Orders zero, one and two

The baseline term is eta^2+o(delta^2), because f vanishes on the first k atoms and L_t(f^2)<=T_0, with the cross term bounded by Cauchy-Schwarz.

The linear coefficient divided by delta is

q [L_t(Dg^2(qX))- E L_t(g^2(qX))].

We have L_t(Dg^2(qX))=2 eta d_k+o(delta): the f Df term is supported on j>=k-1 and bounded by T_1; L_t(Df(qX))=d_k+o(1) from w_0=1+O(t), the root-range estimate and tail. The parameter derivative is o(delta): its constant eta^2 term vanishes since sum E w_j=0, and the remaining f^2+2 eta f terms are supported on the same tail, bounded by T_1+O(abs(eta) sqrt(T_1)) using M sufficiently large. Thus the linear contribution is 2 q d_k eta delta+o(delta^2).

The quadratic coefficient divided by delta^2 is

(q^2/2) [L_t((D^2-D)g^2(q^2X))-2 E L_t(Dg^2(q^2X))+(E^2+E)L_t(g^2(q^2X))].

This is o(1). At j=0 the double root gives f(q^2)=Df(q^2)=0 and bounded D^2 f(q^2), so all contributions tend to zero. At 1<=j<k-2, f vanishes and the squared-derivative root-range estimate applies; products and single derivatives multiplied by eta are controlled by Cauchy-Schwarz. At j>=k-2 use T_2=o(1). The E and E^2 weight factors are bounded by C_q(1+j)^2, so the same estimates apply. Constant terms are harmless.

### Uniform bound on the higher-order remainder

Write g^2=sum_{n=0}^{2k+2} a_n x^n. The absolute coefficient of x^n in product_{i=0}^{k-1}(1-p^i x) is bounded by p^{n(n-1)/2}/(p;p)_n (expand the infinite product with positive signs). Multiplication by one extra linear factor, convolution of two such coefficient bounds, and the bounded constant eta yield

abs(a_n)<=q^{-n^2/4+O_q(n+1)}.

For n<=2k+2, s_n^0<=q^{(n-L)_+^2/2+O_q(k)} from 1+q^{i-L}<=2 q^{(i-L)_+}. Since L>=k, the sum -n^2/4+(n-L)_+^2/2 is bounded above by O(k) on this range. Therefore sum_n abs(a_n)s_n^0 <= q^{O_q(k)}. In expanding the perturbed product, its Taylor remainder beyond order two is at most s_n^0 (n delta q^{n+1})^3 exp(n delta q^{n+1}) by the elementary-symmetric bound, since all baseline factors are >=1. Uniformly n<=2k+2, n delta q^{n+1}=o(1), since B is quadratic in k. The total remainder is bounded by delta^3 q^{O_q(k)}=o(delta^2).

Combining the three terms and substituting eta=-q d_k delta proves the asserted strict negative value. This proves Theorem 1 for the *entire* stated upper tail, including arbitrarily large L. No monotonicity or limiting interchange in Hankel order is needed.

## 3. Exact shift descent and uniform positive tail

Direct splitting of the factors gives for s>=1, n>=0,

h_{s+n}(z)/h_s(z)
=q^{(s-1)n} h_{n+1}(q^{1-s}z)
 product_{i=1}^{s-1}(z+rho q^i+q^{s+n})/(z+rho q^i+q^s).

The last product consists of two-point moment sequences on {1,q} whenever z+rho q^i>=0, in particular for rho,z>=0. The geometric prefactor is also a moment sequence. The first h_{n+1} sequence comes from shifting the normalized original P at z'=q^{1-s}z.

To obtain a uniform gap, at z'=0 the [positive-law theorem](mixed-positive-law-agent23.md), via its removable lognormal factor, bounds every normalized Hankel below by g_q I with g_q>0 and above entrywise by exp(-(log q)(i-j)^2/2). One may take g_q as the minimum Fourier symbol of that Gaussian sequence and T_q as its sum over the integer line. The y-perturbation ratio estimate of [the Critic](y-frontier-critic.md) is

1<=P_n(u+v z')/P_n(u)<=exp(z'/((q-1)(1+rho+b/v)))=exp(z'/((q-1)(rho+q))).

It holds also for n=0. Take C_q=(q-1) log(1+g_q/(2 T_q)), so z'<=C_q(1+rho) implies baseline-diagonal-scaled perturbation operator norm <=g_q/2 by the absolute row-sum bound. Switching to the actual diagonal normalization preserves a positive lower bound at least g_q/[2(1+g_q/(2T_q))]. This holds for all shifts and sizes. The product factors in the exact identity are positive Stieltjes sequences, hence their normalized Hankels are PSD correlation matrices with unit diagonal. Schur product preserves the lower scalar bound (apply it to the matrix after subtracting the bound times identity). This proves Theorem 2.

The identity also implies that once h_{n+1}(z') is known Stieltjes with a uniform gap, the tail starting at s of the larger z=q^{s-1}z' inherits it. This is a useful exact reduction for all-order Schur methods.

## 4. Reproducibility and scope

[Exact dyadic witness checker](../sims/check-large-rho-upper-agent28.py): q=2, B=100,400,900, k=3 sqrt(B), L=k,k+5,2k,max(2k,B). All twelve exact rational squares have negative moment functional, with ratio to eta^2 approaching -1. At B=25,L=15 the witness can fail; this is an asymptotic result, not a universal finite-B test. The code uses integer numerators and common dyadic denominators, not floating eigenvalues.

The [companion lower theorem](large-rho-lower-agent28.md) proves the matching square-root logarithmic scale, with liminf constant at least 1. The [sharp companion theorem](large-rho-sharp-agent28.md) now proves the exact leading constant 2 with bounded logarithmic error and an initial positive interval of matching size. Finer offsets, full fixed-q connectedness, and the behavior of the unshifted versus shifted singularity remain open. The proof uses a standard q-binomial lattice law and a new perturbative growing-degree witness, not a claim of priority for the baseline law. No original-problem count. 
