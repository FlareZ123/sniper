# Explicit uniform positive-mixed near-unit Stieltjes scale: z <= (1+rho)/20

Agent 10, 2026-12-02, issue #1169. Analytic companion theorem, independent review and external priority pending. The full numerical frontier connectedness and original coefficientwise problem remain open.

## Theorem

Use q=exp(s)>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, 0<K=x/v<=1+rho, z=(y-u)/v. The geometrically rescaled moments are m_0=1 and m_n=K h_n for n>=1, with h_n=q^(n(n-1)) product_(j=1..n-1)(1+rho p^j+z p^n).

There exists an absolute s_0>0 such that for every 0<s<s_0, every rho>=0, every physical K, and every 0<=z<=(1+rho)/20, the moments are Stieltjes and both naturally normalized infinite Hankels are coercive. The threshold is uniform even as rho tends to infinity jointly with s. With the [adaptive negative-mixed theorem](adaptive-negative-nearunit-agent10.md), the combined explicit full mixed lower bound is

    0<=z<=3/10                if -1<rho<=0,
    0<=z<=(1+rho)/20           if rho>=0,

where at rho=0 use the larger bound. In particular 0<=z<=(1+max(rho,0))/20 works on the entire physical mixed range. This strengthens the earlier existence-only absolute constant of the [full-scale theorem](near-unit-full-scale-agent7.md), and its very small explicit positive-rho components. The narrow positive-rho 29/100 theorem remains valid.

## 1. Common energy comparison

We use the preceding signed-Mellin saddle method, with a simplification: the relative Gaussian evaluation bound needs no positive Airy exponent gain. For variance parameter Vs, the Gaussian operator G_(Vs)[i,j]=exp(-Vs(i-j)^2) factors as C T^* T, C=(Q;Q)_infinity, Q=exp(-2Vs). The [one-step Airy argument](near-unit-airy-agent10.md) gives (T^{-*}v)_i=v_i A_Q(X Q^(2i+sigma)) for the normalized evaluation vector
    v_i=X^(i+sigma/2) exp(-Vs (2i+sigma)(2i+sigma-1)/2),
with sigma=0 or 1. For 0<=X<=1/4 its Airy factor is in (0,1] by the exact adjacent-ratio recurrence and backward induction of the preceding paper. Therefore the squared evaluation is bounded by

    |P_c(exp(xi))|^2 <= C0 exp(pi^2/(12 V s)) <c,G_(Vs)c>,    (1)
    X=exp(xi-M)<=1/4,

where the polynomial is normalized by reference moments mu_n^0=exp(M n+Vs n(n-1)). Indeed sum v_i^2<=1/(1-X^2) and -log C<=pi^2/(12Vs) by the decreasing-function Riemann sum.

Suppose a real Mellin phase Phi_s on t>=-A and analytic interpolation M_s(t)=amplitude(t) exp(Phi_s(t)/s) have the same uniform vertical Gaussian decay, local derivative bounds, and positive-saddle conclusions as in the two preceding papers. Numerator zeros away from the real strip are allowed. Define xi_s=Phi_s'(-A), I_s=-Phi_s(-A)-A xi_s, X_s=exp(xi_s-M), and
    H_s(t)=Phi_s(t)-t Phi_s'(t)+(Phi_s'(t)-M)^2/(4V).
If H_s>=-delta, X_s<1/4 uniformly with a strict margin, and I_s-delta-pi^2/(12V)>epsilon>0 uniformly, the signed-tail argument proves all-order Stieltjes positivity. Here are the details to make clear that the simpler bound (1) suffices. For xi>=xi_s the uniform positive saddle and lower amplitude comparison give f_s(xi)>=c exp(-delta/s) g_s(xi), where g_s is the reference Gaussian log-density. For xi<xi_s the contour -A gives |f_s(xi)|<=C s^(-1/2) exp((Phi_s(-A)+A xi)/s). Multiplying by (1), the signed-tail exponent has positive slope A and cutoff <=-delta-epsilon. The reference tail has exponent -(xi-M)^2/(4V)+pi^2/(12V), with positive slope on xi<=xi_s, cutoff <=-epsilon because H_s(-A)=-I_s+(xi_s-M)^2/(4V)>=-delta. The Gaussian linear prefactor is harmless for sufficiently small s. Both tail integrals are exponentially smaller than the corresponding full reference energies. Subtract the signed tail from the positive comparison to obtain strictly positive forms for both shifts of every finite size. For V<1 the bounded injective diagonal reference comparison in the natural q-Gaussian normalization excludes a kernel; the normalized Hankel is lambda G_s plus a compact perturbation, lambda>0 for every fixed rho and s. Thus positivity implies coercivity. All amplitude and compactness arguments are made explicit below or are exactly those of the cited preceding papers.

## 2. Small positive rho: direct interpolation

Put B=rho/(1+rho). In this section 0<=B<=3/40. Then rho<=3/37<.082, z<=(1+rho)/20<=2/37<.055. Choose exact rational constants
    A=1.5, V=.8, M=.1, delta=.32,
    W=.247, R=.368, U=.62.

Use w=z exp(-t), ell=log(1+w), C1=rho/(1+w), C2=rho exp(-t)/(1+w), l=1/(1+w), r=1-l. The direct interpolation (the negative-mixed theorem with B there replaced by -rho) is
    J_s=s sum_(j>=1) [log(1+w+rho p^j)-log(1+w)]
          -s sum_(j>=0) [log(1+(z+rho p^j)exp(-t))-log(1+w)],
    Phi_s=t^2+t ell+J_s, amplitude=exp(-t)/(1+w).
It has exact moments h_n at t=sn, n>=1, and extended h_0=1/(1+rho+z). All analytic product factors are zero-free on a slightly larger half-plane: w<=W, rho exp(-t)<=R and their sum <U, uniformly for t>=-A. All local derivatives of the correction through third order are uniformly bounded by the geometric product estimates in the preceding negative theorem.

For E(v,y)=log((1+v)/|1+v exp(iy)|), 0<=v<1, its derivative satisfies
    (partial E/partial v)/y^2 <= 1/[2(1-v^2)].
This follows by differentiating E=-1/2 log(1-4v sin^2(y/2)/(1+v)^2), using sin^2(y/2)<=y^2/4 and the denominator bound (1-v)^2/(1+v)^2. The unmixed term has vertical variation <= y^2[A W/(2(1-W)^2)+W/(1+W)]: use E<=y^2 W/[2(1-W)^2] by the log series, and arg(1+w exp(iy))<= y w/(1+w) for y>=0, because its derivative is maximized at cos(y)=1. Conjugation handles negative y. The mixed numerator ratios cost at most y^2 W rho/[2(1-W^2)] after summation; the reciprocal denominator ratios cost at most y^2(1+s) R/[2(1-U^2)]. Indeed their argument changes are bounded by w rho p^j (j>=1) and rho exp(-t)p^j (j>=0), with s sum_(j>=1)p^j<=1 and s sum_(j>=0)p^j<=1+s. The exact scalar checker gives combined cost <.85 y^2 for s<=.01. Thus the exponential phase has vertical decay exp(-.15 y^2/s), and the amplitude ratio is uniformly bounded. This proves positive real curvature and all signed-saddle estimates, with Phi_s'=2t+O(1) ensuring the reference amplitude comparison.

The limiting real phase Phi=t^2+t ell+J has
    J=Li2(-C2)-Li2(-C1),
    J'=l log(1+C2)+r log(1+C1).
The log series, with C1<=.082 and C2<=.368, give uniform J_s=J+O(s), J_s'=J'+O(s) by the geometric Riemann sums. For t<=0, J>=-(C2-C1)>=-rho(exp(-t)-1) since the derivative magnitude of Li2(-x) is at most 1; for t>=0, J>=0. Completing the square gives H_s>=Phi_s-Vt^2-Mt. Since ell<.222, the checker verifies
    rho_max(exp(A)-1)+.122^2/[4(1-V)]<.32,
    M^2/[4(1-V)]<.32.
These yield H_s>=-delta uniformly for sufficiently small s, including the unbounded positive half-line.

At -A write xi=Phi'(-A), I=-Phi(-A)-A xi. Then
    I=A^2/(1+w)-J(-A)-A J'(-A).
On -A<=t<=0 we have C2>=C1 and
    J''=lr[log(1+C2)-log(1+C1)]-l^2 C2/(1+C2)+r^2 C1/(1+C1)
        >=-R/(1+R).
As J(0)=0, the correction -J(-A)-A J'(-A) equals the integral of J'(t)-J'(-A) on [-A,0], and is bounded below by -A^2 R/[2(1+R)]. Thus
    I>=A^2/(1+W)-A^2 R/[2(1+R)].
The scalar checker verifies I-.32-.823/V>.14. Also xi<=-2A+.222+A W/(1+W)+log(1+R), hence exp(xi-M)<.12. Uniform finite-s errors preserve these strict margins. Apply Section 1 to the exact extended sequence. Adding a nonnegative atom at zero to reach 1/K and multiplying by K preserves both Stieltjes and coercivity.

## 3. Large positive rho: scaled alternate interpolation

Now B=rho/(1+rho)>=3/40. Put R0=1+rho, D=1-B, c=z/R0<=1/20. Use
    A=9/4, V=.48, M=0, delta=.29, W=.475.
The alternate interpolation of the full-scale theorem, scaled geometrically by R0, is
    M_s(t)=exp(-t/2)/(1+c exp(-t)) * exp((t^2/2+t log B)/s)
           * product_(j>=1) (B exp(sj)+c+D exp(t))/(B exp(sj)+D+c exp(-t)).
Its exact moments are R0^(1-n)h_n at n>=1 and 1/(1+c) at n=0, by finite telescoping and the asymptotic last factors of the full-scale theorem. Denominators are nonzero on a slightly larger half-plane since c exp(A)<W<1. The numerator may have zeros, which are harmless. On the local strip use real phase
    Phi_s=t^2/2+t log B+Psi_s,
    Psi_s=s sum_(j>=1) log[(B exp(sj)+c+D exp(t))/(B exp(sj)+D+c exp(-t))].
This log extends locally to |Im t|<=1/2. Uniform second and third derivatives follow as in the full-scale theorem: numerator log derivatives of these orders are O(min(u_j,1/u_j)), u_j=D exp(Re t)/(B exp(sj)+c), comparable up to factor 1+c/B<=5/3 to exp(v-sj), v=log(D exp(Re t)/B). Their s-sum is uniformly bounded by splitting at j=v/s (if D=0 interpret u_j=0). Denominator derivatives are O(v_j), v_j=c exp(-Re t)/(B exp(sj)+D)<=W exp(-sj)/B, with uniformly bounded s-sum. Thus uniform derivative bounds hold even as B approaches one and t tends to infinity.

### Vertical decay

For real t>=-A every numerator modulus ratio is <=1. For the denominator put v_j=c exp(-t)/(B exp(sj)+D)<=W. The exact scalar/one-dimensional checker proves, for all 0<=v<=W and all real y,
    E(v,y) <= (6/5) v y^2/[2(1+v)^2].                    (2)
To see the finite verification, set h=|y|/2 after reducing y modulo 2pi to [-pi,pi], k=4v/(1+v)^2<=7/8. The ratio -log(1-k sin^2 h)/(k h^2) increases with k; for h<=1/2 bound it by 1+k h^2/[2(1-k h^2)]<6/5. For h>=1/2 exact outward intervals of width .001 with alternating sine upper bounds and log bounds give <6/5 through pi/2. Periodicity extends to all real y.

The decreasing right Riemann sum for v_j/(1+v_j)^2 is bounded by its integral, since v_j decreases and this function increases on [0,1]. It is largest at B=3/40, w=c exp(-t)=W. With b=3/40, d=1-b, change variable y=exp(-x) in the integral to obtain
    integral_0^infty [v(x)/(1+v(x))^2] dx
      = W d/(d+W)^2 log((1+W)/b)+(W/(d+W))^2 (1-b/(1+W)).
The checker gives .6 times this quantity <.47. Combining (2) with the Gaussian t^2/2 term proves global vertical decay exp(-.03 y^2/s) for the phase and the uniform amplitude factor. Local curvature is >=.06 and the other signed-saddle hypotheses follow from the preceding derivative bounds. In particular Phi_s' grows unboundedly.

### Real comparison with uniformity in B approaching one

Use F(x)=-Li2(-x), x>=0. Set w=c exp(-t), a=(D exp(t)+c)/B, b1=(D+w)/B, and U0=D/(D+w), V0=1-U0 (arbitrary if both zero). Then the limiting correction and derivative are
    Psi=F(a)-F(b1),
    Psi'=U0 log(1+a)+V0 log(1+b1).
This follows by integrating the geometric log ratios on x>=0. More importantly the exact derivative is the decreasing right Riemann sum of two nonnegative logistic functions:
    Psi_s'=s sum_(j>=1) [D exp(t)/(B exp(sj)+c+D exp(t))
                       +c exp(-t)/(B exp(sj)+D+c exp(-t))].
Thus 0<=Psi'-Psi_s'<=2s uniformly for ALL t>=-A, including t unbounded and B tending to one. The normalized derivative satisfies
    log B+Psi'=U0 log(B+D exp(t)+c)+V0 log(1+w).
For t>=0 this is nonnegative, so Phi_s(t)>=t^2/2-2s t, and completing the square gives H_s(t)>=-(s^2)/(.5-V). For -A<=t<=0 it is at most log(1+w), hence
    Phi_s(t)>=t^2/2-integral_t^0 log(1+c exp(-v)) dv.
Using log(1+x)<=x-x^2/2+x^3/3, and cmax=.05, the integral is bounded by
    L(a0)=cmax(exp(a0)-1)-cmax^2(exp(2a0)-1)/4
             +cmax^3(exp(3a0)-1)/9,   a0=-t.
The upper cubic is increasing in c>=0. The function L(a0)-(.5-V)a0^2 increases on [0,A], since its derivative is at least cmax(1-W/2)(1+a0)-.04 a0>0. The checker verifies L(A)-(.5-V)A^2<.29. Thus H_s>=-delta uniformly. For the amplitude comparison with M=0, xi-t=log B+Psi_s'>=-2s at t>=0 and >=log(3/40) at negative t. Hence exp(-t/2)/(1+w) times exp(xi/2) has a uniform positive lower bound.

At the cutoff, X_s=exp(Phi_s'(-A))<=exp(-A)+cmax<.16 by the right-sum upper bound. The exact limiting cutoff energy is
    I=A^2/2+F(b1)-F(a)-A[U0 log(1+a)+V0 log(1+b1)],
    a=exp(-A)b1, b1=(D+c exp(A))/B, U0=D/(D+c exp(A)).
The outward-interval certificate covers [3/40,1] x [0,1/20] with 334 accepted rectangles and proves I>2.02. It uses exact identities F(x)=Li2(x/(1+x))+.5 log^2(1+x) for 0<=x<=1 and F(x)=pi^2/6+.5 log^2 x-F(1/x) for x>1. The removable corner D=c=0 is included by bounding U0 in [0,1]. On the cutoff the geometric log-ratio integral has monotone summand and uniform O(s) right-sum error, since its magnitude at x=0 is at most A. The derivative error is at most 2s as above. Therefore I_s=I+O(s) uniformly over the entire unbounded-rho range. The rational checker verifies 2.02-.29-.823/V>.015, so for sufficiently small s the strict margin in Section 1 holds.

Applying Section 1 proves Stieltjes positivity for the scaled exact moments and coercivity in natural normalization (geometric scaling and positive mass scaling do not change the conclusion). Undo R0^(1-n) to recover extended h_n and h_0=1/(1+rho+z), add the nonnegative atom at zero and multiply by K. The thresholds of the two positive regimes are absolute, so their minimum proves the claimed uniform theorem.

## Replay and scope

Run python3 sims/check-positive-nearunit-agent10.py from the problem directory. It reuses the exact 2^48 dyadic interval primitives of check-adaptive-negative-nearunit-agent10.py (standard library only). Small-rho scalar constants, 1072 h-intervals and the one-dimensional integral bound for large-rho vertical decay, and 334 accepted compact cutoff rectangles all pass. The minimum certified cutoff lower bound is >2.020038. All inequalities are exact outward rational/integer arithmetic; floating point is only for diagnostics. The existing relative Gaussian Airy identity and positive-saddle mechanism are reused, not a new unproved asymptotic of the signed density. No numerical s_0 or sharp frontier constant claimed. General connectedness and original coefficientwise conjecture remain open; no original count increment.
