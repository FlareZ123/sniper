# Sharp bounded circles for all p>1: angular multiplier extension (Agent 87)

**Status:** author-level theorem with matching lower bound; independent review and external priority pending. This strengthens the p=2 result in [bounded-circle-angular-agent87.md](bounded-circle-angular-agent87.md) (exact prior blob 446b461a4d89c29e209ec9f2f421282181a2a044). No new original-problem count. The proof removes reliance on angular L2 orthogonality for the upper estimate; it uses bounded one-dimensional Fourier multipliers with explicitly estimated symbols.

## Theorem

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, D>0. For every common width w>0, and every nonzero sum F in Lp of at most n translates of Phi_N(x/w)=(1+|x/w|^2)^(-N), whose centers lie on a Euclidean circle of radius R<=D w in an affine two-plane, including R=0,

    ||F||_{dot B^s_{tau,tau}} <= C(d,N,p,s,D,LP) n^{s(d+1)/(2d)} ||F||_p.    (1)

For each fixed positive relative radius R/w, the power is sharp for real coefficients on a noncollinear equally spaced grid, for all sufficiently large atom budgets. No nonresonance hypothesis, separation, coefficient bound, or integrability of the individual translates is assumed. The conclusion is valid at critical tail resonances because the relative circle radius is bounded. It does not settle the unbounded-relative-radius or arbitrary-curve cases of Nielsen's unrestricted Problem 5.3.1(b).

## 1. Uniform angular symbols

Scale w=1 and use the notation and exact expansion (2)--(3) from the p=2 proof:

    h=sqrt(1+R^2), A=h^2+r^2+|y|^2, B=2Rr,
    C=(A+sqrt(A^2-B^2))/2, z=Rr/C, z0=R/(h+1),
    q=z/z0=(h+1)r/C, e=sqrt((r-h)^2+|y|^2),
    b_m=(N)_m/m!, S_m(v)=sum_(l>=0) ((N+m)_l/(m+1)_l) b_l v^l,
    U_k=e^(ik theta)b_|k| C^(-N) z^|k| S_|k|(z^2),
    F=sum_(k in Z) a_k U_k, a_k=sum_j c_j exp(-ik phi_j).

Here 0<R<=D; z0<=zeta<1 and q<=1-e^2/A, with q>=1-C_D e^2 near the ring e=0. C is comparable to 1+|x|^2, and at infinity q<=C_D/(1+|x|). The previous proof derives these by elementary algebra; all constants are uniform even as R->0.

We now regard S_m(v) as a smooth function of the real variable m>=0. For every fixed i,j>=0,

    |partial_m^i partial_v^j S_m(v)| <= C_(i,j)(m+1)^(-i),
    S_m(v)>=1, 0<=v<=zeta^2.                                 (2)

Indeed let R_l(m)=(N+m)_l/(m+1)_l. Each ratio factor is <= its m=0 value, so R_l(m)<=b_l. For i>=1, differentiating log R_l gives a constant times

    sum_(0<=u<l) [(m+N+u)^(-i)-(m+1+u)^(-i)].

The absolute value is <= C_i sum_(u>=0)(m+1+u)^(-i-1) <= C'_i(m+1)^(-i). The chain rule for exp(log R_l) proves |partial_m^i R_l|<=C_i R_l (m+1)^(-i). Since b_l grows polynomially, the geometric v-series and its fixed v-derivatives converge uniformly. This proves (2); the same m-derivative bounds hold for 1/S_m(v).

We use an elementary periodic multiplier fact. If a smooth scalar symbol g(t) is supported on [M/2,4M] (or its negative), M>=1, and |g^(j)(t)|<=A_0 M^(-j) for j=0,1,2, then the circle convolution kernel sum_(k in Z)g(k)e^(ik theta) has L1 norm O(A_0), hence acts boundedly on Lp(T) for 1<=p<=infinity. Its absolute value is O(M A_0), and multiplying by (1-e^(i theta))^2 bounds it by the sum of absolute second differences, O(A_0/M) by the integral formula for second differences. On [-pi,pi] the resulting bound A_0 min(M,1/(M theta^2)) is integrable with uniform constant. We will apply this fact to smooth cutoffs equal to 1 on a smaller annulus and their products with the symbols in (2). Fourier series are normalized using dtheta/(2pi); changes of normalization are harmless.

## 2. Norm recovery and weighted derivative estimates without Parseval

For each high dyadic M choose smooth positive/negative angular band cutoffs chi_M(k) forming a partition of unity outside a fixed finite low band, supported on M/2<=|k|<=2M (bounded overlap). Work with the positive band; the negative is identical. Put

    h_M(theta)=sum_(k>0) chi_M(k) a_k b_k z0^k e^(ik theta),
    H_M(r,theta,y)=sum_(k>0) chi_M(k) a_k U_k.

There are only finitely many terms in each band. On the normal tube e<=c/sqrt(M), q>=1-C/M and C is uniformly bounded above and below. The inverse symbol

    g(m)=chi_M(m) C^N q^(-m)/S_m(z^2)

has |g^(j)(m)|<=C M^(-j), j<=2, by (2) and |log q|<=C/M. Applying this circle multiplier to the angular slice of F gives h_M exactly (its angular coefficients are a_k U_k without the exponential factor). Hence for almost every such normal coordinate

    ||h_M||_{Lp(T)} <= C ||F(r,.,y)||_{Lp(T)}.

Integrating over the tube in measure r dr dy, whose volume is comparable to M^(-(d-1)/2), proves

    ||h_M||_{Lp(T)} <= C M^((d-1)/(2p)) ||F||_p.              (3)

This is the coefficient-independent observation step.

We next show, for any fixed P,L and M above a fixed threshold,

    ||(1+sqrt(M)e)^P partial^nu H_M||_p
       <= C M^(|nu|-(d-1)/(2p)) ||h_M||_{Lp(T)}, |nu|<=L.    (4)

For clarity the smooth Cartesian formula normalized by b_m z0^m is

    U_(+m)/(b_m z0^m) = ((h+1)(x1+i x2)/C)^m C^(-N) S_m(z^2),

with the conjugate monomial for -m. For an integer m, differentiation of order |nu| yields a finite sum of angular factors exp(i(m+j)theta), |j|<=|nu|, times radial symbols. To obtain these symbols one differentiates the monomial, C^(-m), C^(-N), and S_m(z^2) by the ordinary product/chain rules. The derivatives of the radial functions C,z^2,log C have angular trigonometric-polynomial expansions of degree at most the derivative order. This follows inductively from partial_x1 = cos(theta) partial_r - sin(theta) r^(-1) partial_theta and the analogous partial_x2 away from r=0, or directly from their dependence on r^2 and y. The corresponding Cartesian derivative bounds used in the p=2 proof are uniform in x: C is a symbol of order 2, its fixed inverse powers are symbols of the opposite order, z^2 is a symbol of order 0, and the positive-order derivatives of log C are bounded. The radial coefficient of each bounded-degree trigonometric polynomial is bounded by its supremum in theta. Thus no angular-dependent multiplier norm is being assumed.

Each radial symbol, on factoring out C^(-N), is a finite sum of terms consisting of a polynomial in m of degree at most |nu|, q^(m-j') with 0<=j'<=|nu|, uniformly bounded spatial factors (including ((h+1)/C)^j'), and a fixed v-derivative of S_m(z^2). This representation follows by grouping the factors when j' derivatives hit the monomial:

    (h+1)^m r^(m-j')/C^m = q^(m-j') ((h+1)/C)^j'.

In particular it avoids negative powers of r at r=0. Regard these radial symbols as smooth functions of real m on [M/4,4M]. By (2), and by |log q|^i q^(m-j') <= C_i M^(-i) q^(M/8) for i<=2 and M sufficiently large compared with L, their first two m-derivatives (and order zero) obey

    |partial_m^i symbol| <= C M^(|nu|-i) C^(-N) q^(M/8), i=0,1,2.          (5)

At q=0 use continuous limits. Multiply by a smooth enlarged band cutoff, equal to one on the support of chi_M. Each such symbol acts on h_M by the circle multiplier lemma, and the output is multiplied by one of the finitely many unit angular factors exp(ij theta). Consequently

    ||partial^nu H_M(r,.,y)||_{Lp(T)}
        <= C M^|nu| C^(-N) q^(M/8) ||h_M||_{Lp(T)}.

Integrate its p-power with weight (1+sqrt(M)e)^(Pp) in r dr dy. On bounded x, q^(pM/8)<=exp(-cM e^2); outside a sufficiently large ball, split a fixed fraction of this power for exponential smallness and the rest for integrable decay. The resulting integral is O(M^(-(d-1)/2)), exactly as in the p=2 proof. This proves (4). Combining (3)--(4),

    ||(1+sqrt(M)e)^P partial^nu H_M||_p <= C M^|nu| ||F||_p.                (6)

It holds independently for negative bands, with no restriction on the coefficients. Smooth angular cutoffs are used solely to ensure bounded multiplier norms.

## 3. Exponential angular tail beyond O(n)

A single angular projection is bounded on Lp by the triangle/Hölder inequality on each circle (indeed a convolution with a kernel of modulus one). Thus

    ||a_k U_k||_p <= ||F||_p.

For a fixed m, U_m belongs to Lp iff 2N+m>d/p, by the cone decay in the p=2 proof. If it does not, then a_m=0. By the same ring tube argument and pointwise bounds, for m beyond a fixed threshold,

    ||U_(+/-m)||_p comparable to b_m z0^m (m+1)^(-(d-1)/(2p));              (7)

the lower estimate holds for every integrable low mode as well. In particular |a_(+/-j)|<=C (j+1)^K z0^(-j)||F||_p for some fixed K, also valid for vanishing nonintegrable modes. The finite unit-root recurrence (9) in the earlier manuscript is purely algebraic, so for m>=n

    |a_(+/-m)| b_m z0^m
       <= C (m+1)^K' (n+1)^K' n 2^n binom(m+n-1,n-1) zeta^(m-n+1) ||F||_p.

As before the right side is <=C exp(-c m)||F||_p once m>=C_D n, with constants also depending on fixed p,d,N. Therefore ||h_M||_{Lp(T)}<=C exp(-c' M)||F||_p for high M>=C n (the lower edge of the band is M/2). Combining this with (4) gives (6) with an additional factor C exp(-c''M) for M>=C n. This establishes effective bandwidth without any angular orthogonality.

It also ensures Lp convergence of the angular expansion: finitely many low nonintegrable modes vanish, and the sum of Lp norms of all sufficiently high single modes converges by (7). The pointwise angular expansion is absolutely convergent at each x by z<=zeta<1 and finite coefficients, so its Lp limit is F. Thus the smooth dyadic angular decomposition can be summed in Lp and passed to the Besov estimates by Fatou.

## 4. General-p Besov synthesis and low modes

Write sigma=s/d=1/tau-1/p. For T>=1 dyadic, set delta=max(M^(-1/2),T^(-1)) and W=(1+e/delta)^P with P/sigma>d. The distance function is Lipschitz, so W(x)<=W(z)(1+|x-z|/delta)^P; weighted Lp Young's inequality for the Schwartz annular kernel gives a uniform bound when T delta>=1. Factoring an even derivative of order L>s from the multiplier gives, by (6),

    ||W Delta_T H_M||_p <= C min(1,(M/T)^L) A_M,
    A_M=||F||_p for M<Cn, A_M=C exp(-cM)||F||_p otherwise.

The same tubular-volume estimate gives integral W^(-1/sigma)<=C delta^(d-1). Hölder on the integral of |g|^tau (with exponents p/tau and p/(p-tau)) proves

    T^s ||Delta_T H_M||_tau
       <= C T^s delta^((d-1)sigma) min(1,(M/T)^L) A_M.                    (8)

This remains valid for tau<1; no quasi-Banach Young inequality has been invoked. For 1<=T<=sqrt(M), the factor is T^sigma, for sqrt(M)<=T<=M it is T^s M^(-(d-1)sigma/2), and after M it decays with exponent L-s. Its dyadic ell^tau norm is O(M^a), a=s(d+1)/(2d).

For T<1, set V=(1+T|x|)^P. The weighted estimate (6) with sufficiently large fixed weight and Hölder with p,p' gives ||V H_M||_1<=C A_M. The weighted L1-to-Lp estimate for the Schwartz kernel gives ||V Delta_T H_M||_p<=C T^(d(1-1/p)) A_M. Since integral V^(-1/sigma)=O(T^(-d)), the critical factor T^s cancels that contribution, leaving O(T^(d(1-1/p)) A_M), summable at zero since p>1. Therefore

    ||H_M||_B <= C M^a A_M.                                              (9)

For each integrable fixed low mode use the uniform derivative bound

    |partial^nu U_k|<=C_(m,nu) R^m(1+|x|)^(-2N-m-|nu|)

from the Cartesian expression. Partition into unit-ball and dyadic spatial shells and rescale each shell to fixed support. A fixed-support smooth function with bounded derivatives through sufficiently large order has bounded critical Besov quasi-norm by the same weighted convolution/derivative and low-frequency estimates (use weight about a fixed ball). Critical dilation by 2^j costs 2^(jd/p). Hence the shell quasi-norms are O(R^m 2^(-j(2N+m-d/p))), summable by quasi-triangle since 2N+m>d/p. Thus ||a_k U_k||_B<=C |a_k|R^m<=C'||F||_p by the low-mode norm estimate. The radius-zero case is a single kernel (or no nonzero Lp sum if it is nonintegrable) and follows in the same way.

Finally sum (9) over positive and negative dyadic angular bands with quasi-triangle exponent min(1,tau). The geometric sum up to Cn is O(n^a); the exponential tail is summable. Initially take finite angular sums. Their Lp convergence implies pointwise convergence after each annular convolution, by Hölder with the Schwartz kernel in Lp', and Fatou in space and dyadic T finishes the proof of (1). No assumption is made about cancellation between angular bands.

## 5. Sharp lower bound for arbitrary p

Fix 0<R<=D and take the real equally spaced construction n=4m+1 from the p=2 proof, with coefficients cos(m phi_j)/n. Its leading two modes are H=K_m cos(m theta); all aliases have |k|>=3m+1. By (7), the analogous estimates in L2, and geometric pointwise angular decay,

    ||F||_p comparable to b_m z0^m m^(-(d-1)/(2p)),
    ||F-H||_2 <= C exp(-cm)||H||_2,
    ||F||_infty <= C b_m z0^m.

The Lp comparability uses that ||cos(m theta)||_{Lp(T)} is a fixed positive number and the Lp norms of aliases sum to an exponentially small fraction of ||H||_p. All modes are integrable for large m. The L2 angular-generator argument in section 5 of the previous proof gives some dyadic T comparable to m such that

    ||Delta_T H||_2 >= c b_m z0^m m^(-(d-1)/4).

This argument uses only the leading harmonic and its moment/gradient estimates, not the p in the desired theorem. Hence the same lower bound holds for Delta_T F.

If tau<=2, use ||Delta_T F||_infty<=C b_m z0^m and integral |g|^2<=||g||_infty^(2-tau) integral |g|^tau. This gives ||Delta_T F||_tau>=c b_m z0^m m^(-(d-1)/(2tau)). If tau>2, instead use the p=2 weighted convolution estimate for H at T comparable to m: ||(1+sqrt(m)e)^P Delta_T H||_2<=C||H||_2. For a sufficiently large fixed K, a positive fraction of its L2 mass lies in e<=K/sqrt(m); aliases are negligible in L2 globally. The volume of this tube is O(m^(-(d-1)/2)), so Hölder on that tube gives the same lower bound in Ltau. Thus for all tau>0,

    T^s ||Delta_T F||_tau / ||F||_p
       >= c m^(s-(d-1)(1/tau-1/p)/2) = c m^a.

For arbitrary large n use m=floor((n-1)/4). This proves sharpness with real noncollinear equal-grid translates.

## Remaining questions

The method gives a full all-real-N, all-p>1, resonant-inclusive answer on bounded circles, a specific curved family with full affine span two. The core coefficient-stability mechanism is the smooth angular inverse on a shrinking observation tube, not a generic moment-vanishing condition. The constants above can depend strongly on D: when relative radius is unbounded, zeta approaches 1 and the ring length grows. A radius-sensitive angular analysis or other spatial localization is still required. General algebraic curves need not have exact rotation symmetry and are not covered. Review (2), the inverse multiplier observation (3), the continuous-m derivative symbols (5), and the all-tau lower bound. This is an analytic proof, not an end-to-end Lean formalization.
