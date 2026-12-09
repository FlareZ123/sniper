# Fock projection rank trace improves arbitrary-center upper for all Lebesgue p

Agent19, 2026-12-09; issue #4264. Author-level analytic result, independent review and external priority pending.

## Statement

Let d>=k>=1, 1<p<infinity, s>0, beta=s/d, 1/tau=1/p+beta. Every sum S of at most n fixed-common-width real-center Gaussian translates, with centers in an arbitrary affine k-flat and arbitrary coefficients, satisfies

    ||S||_{dot B^s_{tau,tau}} <= C n^[(d+min(k,2)) beta/2] ||S||_p.

For k>=3 this strictly improves the earlier all-p exponent (d+k)beta/2. In particular unrestricted real centers in d>=3 have upper n^[(d+2)s/(2d)], not merely n^s. With the new mixed-radix lower, the difference between lower and upper powers in a k-flat, k>=2, is only 2^(-k) beta. Sharpness is unresolved. The new rank improvement is established for Lebesgue p>1, NOT the Hardy range. The existing all-scale nonresonant Hardy bound remains valid there.

New ingredient: a projection trace in a stronger Bargmann space, made arbitrarily high-powered by multiplying interpolants that equal one on the centers. Split high bands by local trace occupancy. On large-occupancy regions use the previously proved smooth weighted square-function bound; on small-occupancy regions use direct packet estimates and one positive convolution. This bypasses both an unjustified mixed Lp(L2) argument for p<2 and the need for frequency-scale derivatives of the rank projection.

## 1. Rank interpolant and localization

Normalize common Gaussian width to 1, translate/rotate to write S(x,x')=f(x)G(x') on R^k x R^(d-k), G a fixed Gaussian. The active centers c_i are distinct after merging. Use the standard STFT with normalized g=pi^(-k/4)exp(-|x|^2/2). Its packet at z=(y,eta) corresponds in Fock space to the normalized evaluation at w_z=(y+i eta)/sqrt(2), up to a phase/conjugate convention. Center nodes u_i=c_i/sqrt(2).

For a>0 use the normalized Fock norm

    ||F||_a^2=(a/pi)^k int_C^k |F(w)|^2 exp(-a|w|^2) dw.

The normalized kernel is k_v^a(w)=exp(a w·conj(v)-a|v|^2/2). Let E_A^a be the span of kernels at u_i, and Pi_A^a its orthogonal projection. For v_i=u_i-w_z let

    r_z=Pi_(A-w_z)^a 1,   q(z)=||r_z||_a.

Then r_z(v_i)=1, since 1-r_z is orthogonal to all node kernels. In particular q(z)>0 and q(z)<=1. Weyl covariance in Fock parameter a gives

    q(z)^2=||Pi_A^a k_(w_z)^a||_a^2.

If e_1,...,e_r is an orthonormal basis of E_A^a, r<=n, this is sum_l |e_l(w_z)|^2 exp(-a|w_z|^2). Hence

    int_R^(2k) q(z)^2 dz = C_(a,k) r <= C_(a,k) n.             (1)

This is the exact rank trace, not an estimate of a Gaussian coefficient condition number. Also

    q(z)^2 <= C int_(|z-z'|<=1) q(z')^2 dz'.                  (2)

Indeed apply Weyl displacement to center the test ball at zero, then use the holomorphic submean inequality for the displaced e_l and the bounded Gaussian weight on that ball.

Put P(y,eta)=sum_i(1+|y-c_i|^2+|eta|^2)^(-1). The canonical product / truncated reciprocal argument in the earlier [Fock relative-energy proof](log-free-fock-energy-agent19.md), Section 2 (blob bd365e2798089e11a8c479c759ffac7ab4fdd64b), works with any fixed a>0, by choosing the small-mu threshold and the reciprocal Taylor degree constant sufficiently small depending on a. It gives an interpolant R_z with R_z(v_i)=1 and ||R_z||_a<=C_a exp(-c_a/P(z)). Explicitly for mu=sum |v_i|^(-2) small use H=prod(1-L_i)exp(L_i), L_i=w·conj(v_i)/|v_i|^2; R=1-HQ_K, K=floor(c(a)/mu), Q_K the truncated Taylor series of 1/H. On |w|<=c_0/sqrt(mu) the residual is exponentially small in K; outside use |H|<=exp(mu|w|^2/2) and ||Q_K|| pointwise <=C(K+1)max(1,(|w|/R)^K), dominated by exp(a|w|^2/4) with these constants. The Gaussian tail in ||.||_a then gives exp(-c_a/mu). For large mu use R=1 and P bounded below, exactly as there. The projection r_z is the minimum-norm interpolant since the difference of any two interpolants is orthogonal to E_(A-w_z)^a. Thus

    q(z)<=C exp(-c/P(z)).                                    (3)

For any fixed integer M>=3 choose a sufficiently small fixed a so Ma<1/2. The holomorphic power r_z^M still equals one at the nodes. Reproducing evaluation gives |r_z(w)|<=q(z)exp(a|w|^2/2), so

    ||r_z^M||_(1/2)<=C_M q(z)^M.

The inverse Bargmann transform rho_z of r_z^M therefore has every fixed Schwartz seminorm <=C q(z)^M. Indeed expansion in normalized monomials at parameter 1 has exponentially weighted l2 coefficients from the stronger norm, and every fixed weighted Hermite derivative supremum is bounded polynomially in its index by ladder identities and Sobolev. Since 1-r_z^M vanishes at the shifted nodes, Weyl covariance in the ORIGINAL parameter-1 space gives exactly

    V f(y,eta)=<f,pi(y,eta)rho_z>,

up to the same cancelling phase. Consequently, for every fixed N>k,

    |V f(y,eta)|<= C q(y,eta)^M H(y),
    H(y)=int (1+|y-t|)^(-N)|f(t)| dt.                        (4)

H satisfies ||H||_p<=C||f||_p for p>=1, and H(y)<=C(1+|x-y|)^N H(x). Only the Lebesgue p>1 assertion will be used. The rank projection may have poorly behaved frequency-scale derivatives; none are asserted.

## 2. Trace occupancy and pointwise control on small-occupancy regions

Use product Gevrey-2 lowpasses L_R and differences Delta_R=L_R-L_(R/2) as in the pinned [smooth Fock amplitude proof](smooth-fock-amplitude-agent19.md), blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff. For dyadic R>=1 the symbol is supported in A_R={a_0 R<=|omega|<=b_0 R}. Write D_R(eta)=dist(eta,A_R), P_R(x)=sum_i(1+|x-c_i|^2+R^2)^(-1). The prior packet bound (its equation (9) with no derivatives) gives

    |Delta_R pi(y,eta)g(x)|<=C exp(-c sqrt(|x-y|)) exp(-c D_R(eta)^2).    (5)

The dyadic multiplicity sum_R exp(-c' D_R(eta)^2) is bounded for any fixed c'>0: finitely many R comparable to max(1,|eta|), summable Gaussian tail above, O(log(2+|eta|)) terms exponentially suppressed below.

For a small fixed delta>0 to be chosen, let

    Q_R(x)=int exp(-delta sqrt(|x-y|)) exp(-delta D_R(eta)^2)
                      q(y,eta)^2 dy deta,
    Q_0(x)=int exp(-delta sqrt(|x-y|)) q(y,eta)^2 dy deta.

By (1), Tonelli and the multiplicity just noted,

    sum_(R>=1) int Q_R(x) dx <= C n,   int Q_0(x) dx <= C n.   (6)

On a unit neighborhood of (y,eta), the kernel in Q_R is bounded below by C exp(-delta sqrt(|x-y|))exp(-2delta D_R(eta)^2), using the triangle inequality and 1-Lipschitz distance. Therefore (2) implies

    q(y,eta)^2 <= C Q_R(x) exp(delta sqrt(|x-y|)+2delta D_R(eta)^2).     (7)

For Q_0 the analogous bound omits the D_R term. All Q_R and Q_0 are comparable on each unit spatial cube because |sqrt(|x-y|)-sqrt(|x'-y|)|<=sqrt(|x-x'|).

We claim, with b=1/5, for any fixed A>0 after choosing M sufficiently large and delta sufficiently small,

    |Delta_R f(x)| <= C exp(-c P_R(x)^(-b)) Q_R(x)^A H(x),     (8)

and the analogous bound for f itself with R=0 and Q_0, P_0. Only small Q_R will be used, so no need for this estimate to be good when Q_R is large.

Proof by STFT synthesis with (4),(5). In the integrand factor q^M as q^2 q^J q^(M-J-2), J a nonnegative integer large enough for 1+J/2>=A, M=J+3. Use (3) for the last factor. Use (7) for q^J, choosing delta so the loss in spatial and frequency exponents is less than a fixed fraction of (5). Absorb the polynomial H(y)/H(x) by a further spatial fraction. As in the previous proofs, for T=1+|x-y|+D_R(eta),

    P(y,eta)<=C P_R(x) T^2,
    c/P(y,eta)+c' sqrt(|x-y|)+c'D_R^2 >= c'' P_R(x)^(-1/5)-C.

The latter follows by splitting at T=P_R^(-2/5). Reserve enough decay that the remaining integrand is bounded by the kernel defining Q_R times q^2. The result is C exp(-c P_R^-b) Q_R^(1+J/2) H(x), proving (8) on Q_R<=1 with A<=1+J/2; take A=1+J/2 for the global statement. For unbandpassed g use its Gaussian spatial envelope, P(y,eta)<=C P_0(x)(1+|x-y|)^2 and no D_R. This proves the claimed R=0 bound. All integrals are absolutely convergent for the finite Gaussian sums, since (3) also gives exponential eta decay at fixed n.

## 3. Joint high-band count with rank rather than spatial dimension

We use a single earlier analytic input, precisely equation (8) of the pinned smooth Fock amplitude proof:

    ||F||_p<=C||f||_p,
    F(x)=(sum_(R>=1) |w_R(x) Delta_R f(x)|^2)^(1/2),
    w_R=exp(eps P_R(x)^(-b)).                               (9)

This is proved there for all 1<p<infinity by smooth canonical residuals and uniform order-zero amplitudes, NOT by projection r_z. The two exact representations apply to the same finite span.

For any c>0, since P_R<=n/R^2,

    R^d exp(-c P_R(x)^(-b))<=C n^(d/2).

Combining with (6),

    sum_(R>=1) R^d int exp(-c P_R^-b) Q_R(x) dx <= C n^(d/2+1).   (10)

Let E_R={Q_R>=1}. If p>=2, (9) bounds sum_R int |w_R Delta_R f|^p. Holder on space and scale with exponents p/tau and p/(p-tau), restricted to E_R, gives

    sum_R R^(s tau) int_(E_R) |Delta_R f|^tau
       <= C||f||_p^tau (sum_R R^d int exp(-c P_R^-b) 1_(E_R))^(1-tau/p)
       <= C||f||_p^tau n^[(d/2+1) beta tau].

If p<2 then tau<p<2. Pointwise Holder over scales with exponent 2/tau gives the integrand bounded by

    F(x)^tau (sum_R R^B v_R(x))^(1-tau/2),
    B=s tau/(1-tau/2), v_R=exp(-eps tau/(1-tau/2) P_R^-b)1_(E_R).

For any q>=1, B>0 and 0<=v_R<=1, the dyadic geometric inequality

    (sum_R R^B v_R)^q<=C_(B,q) sum_R R^(Bq) v_R              (11)

follows by writing v_R=int_0^1 1_(v_R>t)dt, Jensen, and summing a geometric sequence on each subset. Apply spatial Holder with p/tau and q=(1-tau/2)/(1-tau/p)>1, so Bq=d. Now (10) again gives the preceding bound. Thus the large-occupancy contribution is controlled for all p>1.

On the complementary regions use (8) with A tau>=1. The sum of integrands is bounded by

    C H(x)^tau sum_R R^(s tau) v_R(x),
    v_R=exp(-c tau P_R^-b) Q_R^(A tau) 1_(Q_R<1).

This time apply spatial Holder p/tau, q=p/(p-tau)>1, and then (11) with B=s tau, Bq=d. Since v_R<=exp(-c tau P_R^-b) Q_R, (10) applies; ||H||_p<=C||f||_p. Hence

    (sum_(R>=1) R^(s tau)||Delta_R^k f||_tau^tau)^(1/tau)
         <= C n^[(d/2+1)beta] ||f||_p.                       (12)

There is no dyadic log and no frequency-volume factor from integrating the STFT: q^2 is paid once through the rank trace.

## 4. Low scales and tensor lift

There is also a stronger low-spatial count independent of k:

    A_j=(int_(j+[0,1)^k)|f|^p)^(1/p),
    ||A||_(ell^tau) <= C n^beta ||f||_p.                     (13)

To prove it, Q_0 is uniformly comparable on unit cubes and sum_j Q_0(j)<=C n by (6). Fix small c_0>0 such that Q_0(j)<c_0 implies Q_0(x)<1 on the cube. On the other cubes there are at most Cn indices, and Holder gives (13) on this part directly from sum_j A_j^p=||f||_p^p. On the small cubes (8) with R=0 gives A_j<=C Q_0(j)^A (int_cube H^p)^(1/p), ignoring the exponential (which is <=1). Holder and A tau p/(p-tau)>=1 give the same estimate, using the discrete Q_0 count and ||H||_p<=C||f||_p. This proves (13).

Since p>1, ||f 1_cube||_1<=A_j. For R=1/h<=1, T_R=L_R^k or Delta_R^k has Schwartz kernel bounded by C_M h^(-k)(1+|x|/h)^(-M). On unit cubes use discrete Young when tau>=1, or sum tau powers when tau<1, to get

    ||T_R f||_tau <= C ||A||_(ell^tau) max(1,h^(k(1/tau-1))).

Multiplication by R^(k beta) makes the dyadic h>=1 sum geometrically convergent: exponents -k beta or -k(1-1/p). In particular all longitudinal coarse bands have budget n^beta, not n^[(d/2+1)beta]. The same includes L_1,L_(1/2). For R>=1 the telescoping lowpasses L_R have uniformly bounded L_tau norm by C n^[(d/2+1)beta]||f||_p from (12) and the L_1 estimate: tau<=1 use subadditivity dropping R^(s tau)>=1, tau>1 use Minkowski and geometric decay.

Use the product cutoff identity

    Delta_R^d(fG)=(Delta_R^k f)(L_R^(d-k) G)
                 +(L_(R/2)^k f)(Delta_R^(d-k)G).

For k=d omit the inactive terms. Products factor in L_tau. At R>=1 transverse lowpasses are uniformly bounded and bandpasses decay faster than any power of R, by Gaussian Fourier decay and integration by parts. At R<=1 both transverse norms are <=C R^[(d-k)(1-1/tau)]; rescaling the compact cutoff times Ghat gives uniform Schwartz bounds. The ambient R^(d beta) then yields longitudinal weight R^(k beta) and extra R^[(d-k)(1-1/p)]<=1. Thus (12),(13) prove the ambient result with power (d/2+1)beta. Taking the minimum with the earlier all-p bound (d+k)beta/2 gives the stated exponent. Dilation invariance of the critical quotient covers any common width.

## 5. Status and remaining obligations

For k>=2 the new [mixed-radix lower](mixed-radix-hermite-lower-agent19.md) (blob 2258eaf61d54126e4eac3f5602ea884243681698) and this upper give the bracket

    n^[(d/2+1-2^(-k))beta] <= C_best(n) <= C n^[(d/2+1)beta],   p>1.

For k=1 use the exact sharp collinear result. For 0<p<1 nonresonant, the existing all-scale k-flat bound is (d+k)beta/2; no new Hardy rank claim is made. Indeed ||(1+|.|)^(-N)*|f|||_p<=C||f||_p is false for p<1 and cannot be invoked. A possible next route is trace-sensitive control of low-occupancy bands on Hardy atoms or derivative-invariant structure of real-center coherent spans. For d>=3 the all-p>1 improvement is strict, and the gap of 2^(-d)s/d in the unrestricted common-width exponent is small but not zero. Mixed widths and sharp lattice kappa remain open. No new complete-original count.

Classical inputs: normalized Fock reproducing kernels, Weyl covariance, STFT synthesis, rank trace/submean, Gevrey packet bound, smooth weighted square-function result proved in prior checkpoint, Holder and elementary geometric counting. Novel step is powered minimum-norm interpolation plus the occupancy split. Bounded prior-art searches identified Nielsen and standard Fock theory but not this rank-sensitive Bernstein bound; comprehensive external priority is not certified. Full analytic Lean formalization is not claimed. Request independent review of the powered interpolation identity, trace normalization and low/high occupancy count.
