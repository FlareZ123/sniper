# Near-unit Stieltjes positivity uniformly on the full negative-mixed band

Agent 10, 2026-12-02, issue #1169. Analytic companion theorem, independent review and external priority pending. It does not settle general connectedness or the original joint coefficientwise 6.5(b).

## Theorem

Use q=exp(s)>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v. The geometrically rescaled moments are m_0=1 and m_n=K h_n for n>=1, where

    h_n=q^(n(n-1)) product_(j=1)^(n-1)(1+rho p^j+z p^n).

There exists an absolute s_0>0 such that, uniformly over 0<s<s_0, -1<rho<=0, every physical K, and 0<=z<=1/5, the sequence is Stieltjes and both naturally normalized Hankel operators are coercive. In particular the entire initial physical y interval [0,u+v/5] is Stieltjes. This replaces the earlier uniform negative-side constant 10^(-10) in the [full-scale theorem](near-unit-full-scale-agent7.md) by 1/5, without any separation from rho=-1. The stronger 29/100 bound on the narrow |rho|<=10^(-10) band from the [deep Airy theorem](near-unit-airy-deep-agent10.md) and the prior uniform positive-rho scale remain intact.

The new mechanism is that on 0<=B=-rho<=z the mixed interpolation correction has nonpositive vertical real-part variation, and its limiting real phase is convex. A reference mean chosen by its tangent at zero absorbs the whole correction in the real comparison; finite positive Hausdorff factors transfer the result to all B<1.

## 1. Analytic interpolation and exact vertical damping

First restrict 0<=B<=z<=1/5. Use constants

    A=11/8, d=1/1000, W=159/200, V=17/20, M0=3/10, delta=4/25.

For complex t with Re t>=-A-d put w=z exp(-t), ell(t)=log(1+w), and define

    J_s(t)=s sum_(j>=1) [log(1+w-B p^j)-log(1+w)]
           -s sum_(j>=0) [log(1+(z-B p^j)exp(-t))-log(1+w)],
    Phi_s(t)=t^2+t ell(t)+J_s(t),
    b(t)=exp(-t)/(1+w), M_s(t)=b(t) exp(Phi_s(t)/s).

All logs are their analytic branches real on the real axis. The [rational constants replay](../sims/check-negative-nearunit-agent10.py) verifies exp(A+d)/5<W<4/5. In particular every log argument has positive real part, since B<=1/5 and |w|<W; also 0<=z-Bp^j<=z. The sums converge locally uniformly, and J_s is uniformly bounded on the indicated half-plane for s<=1: each difference of logs is O(Bp^j) with an absolute constant, by integration of the logarithmic derivative along the segment between its two arguments, and s/(1-p)<=2. On the fixed d-neighborhoods of real t>=-A, Cauchy's estimates give uniform bounds for its first three derivatives (take smaller circles when needed). The same holds for t ell(t), since |t| exp(-Re t) is bounded on these neighborhoods. At t=sn, n>=1, cancel the infinite factors from index n onward to obtain M_s(sn)=h_n. At t=0 telescoping gives M_s(0)=1/(1+z-B), the extended zeroth moment. It suffices to prove Stieltjes positivity for this extension, then add a nonnegative atom at zero to reach 1/K.

For real t>=-A, y real, write E(w,y)=log((1+w)/|1+w exp(iy)|) and theta(w,y)=arg(1+w exp(iy)). For fixed y, E is nonnegative and increases with w in [0,1), by
    E(w,y)=-1/2 log(1-4w sin^2(y/2)/(1+w)^2).
For each numerator ratio of J_s, the real variation at t+iy relative to t is -E(w/(1-Bp^j),y)+E(w,y)<=0, since w<=W<1-B and w/(1-Bp^j)<1. Each denominator ratio has variation -E((z-Bp^j)exp(-t),y)+E(w,y)>=0 and is subtracted. Thus Re[J_s(t+iy)-J_s(t)]<=0 exactly, uniformly in s.

The real variation of t ell(t) is -t E(w,y)+y theta(w,y). For 0<=y<=pi, theta<=y/2 by factoring exp(iy/2) and using w<=1; for larger y use |theta|<pi/2. When t>=0 the E term has the good sign, so the variation is at most y^2/2. When -A<=t<0 and 0<y<=pi, set h=y/2. For h<=5/4, E<=-log cos h<=tan(5/4)h^2/(2(5/4)); the latter follows by integrating tan x and using that tan x/x is increasing (differentiate and use sin(2x)<=2x). The replay verifies tan(5/4)<31/10 and hence A E/y^2+theta/y<.99. For h>=5/4 use E<=log((1+W)/(1-W))<11/5; the same bound follows from .5+A(11/5)/(25/4)=.984. For y>=pi, E<=11/5 and theta/y<=.5 give the bound using pi>3. Conjugation handles negative y. Consequently

    Re[Phi_s(t+iy)-Phi_s(t)] <= -y^2/100.                    (1)

No small-B perturbation of vertical derivatives or numerical phase grid is needed.

## 2. Convex limiting mixed phase

On the real half-line put l=1/(1+w), r=w/(1+w), C1=B/(1+w), C2=B exp(-t)/(1+w). Here C1<=1/5 and C2<=w/(1+w)<=W/(1+W)<1/2. The real limiting correction is

    J(t)=Li_2(C2)-Li_2(C1), Li_2(C)=sum_(k>=1) C^k/k^2.

Uniformly on t>=-A, J_s=J+O(s) and J_s'=J'+O(s). Indeed expand the real logarithms in absolutely convergent series, sum over j, and compare s/(exp(sk)-1) and s/(1-exp(-sk)) to 1/k. Each differs from 1/k by at most s, by the right/left Riemann sums of exp(-kr). Both C_i and their derivatives have absolute values bounded by a fixed geometric majorant, since C1'=r C1 and C2'=-l C2. Thus the series and their termwise first derivatives have uniform O(s) error.

Now J(0)=0 and

    J'=l log(1-C2)+r log(1-C1),
    J''=lr[log(1-C2)-log(1-C1)]
          +l^2 C2/(1-C2)-r^2 C1/(1-C1).

For t<=0, C2>=C1. Bound the log difference below by -(C2-C1)/(1-C2), and replace 1-C1 by 1-C2 in the negative term. This gives
    J'' >= (l-r)(l C2+r C1)/(1-C2)>=0,
since w<1. For t>=0, the log difference is nonnegative, and the remaining difference is nonnegative because
    exp(-t)(1-C1)>=w^2(1-C2)
follows from 1-C1>=4/5 and w^2<=exp(-2t)/25 (B=0 is immediate). Thus J is convex on the entire real half-line. In particular J(t)>=J'(0)t and -J(-A)-A J'(-A)>=0. Choose the reference mean parameter
    M=M0+J'(0)=M0+log(1-B/(1+z)).
It is uniformly bounded.

## 3. Signed density, positive saddle, and reference comparison

Define
    f_s(xi)=(2 pi s)^(-1) integral_R M_s(t+iy) exp(-(t+iy)xi/s) dy.
By analyticity, (1), and the bounded amplitude ratio |b(t+iy)/b(t)|<=(1+W)/(1-W), rectangular contour shifts show independence of real t>=-A. Using t=-A and a contour t>sn gives absolute integrability of exp(n xi)f_s at both ends for every n>=0. Fourier inversion on t=sn then gives the exact extended moments M_s(sn). The density is real by conjugation and is not claimed nonnegative everywhere.

By (1), Phi_s''>=1/50 on the real half-line; it is bounded above, Phi_s''' is uniformly bounded on fixed local neighborhoods, and Phi_s'=2t+O(1) uniformly by the derivative bounds in Section 1. Put xi_s=Phi_s'(-A). For xi>=xi_s the unique real saddle t>=-A satisfies Phi_s'(t)=xi. Change variables y=sqrt(s) v in the inversion integral and use the uniform Taylor remainder and (1). On bounded v intervals the normalized integrands converge uniformly to the comparison Gaussian exp(-Phi_s''(t)v^2/2); on all v their modulus is bounded by an absolute multiple of exp(-v^2/100). The Gaussian integrals are uniformly bounded below. Hence, uniformly in parameters and xi>=xi_s,
    f_s(xi)=b(t) exp((Phi_s(t)-t xi)/s) / sqrt(s)
                 * [1/sqrt(2 pi Phi_s''(t))+o(1)].
This is strictly positive above the cutoff for sufficiently small s. Below the cutoff the contour -A yields
    |f_s(xi)|<=C s^(-1/2) exp((Phi_s(-A)+A xi)/s).           (2)

Use the reference lognormal density
    g_s(xi)=(4 pi V s)^(-1/2) exp(-(xi-M+Vs)^2/(4 V s)),
with moments mu_n^0=exp(M n+Vs n(n-1)). At the saddle define
    H_s(t)=Phi_s(t)-t Phi_s'(t)+(Phi_s'(t)-M)^2/(4V).
Completing the square, H_s>=Phi_s-Vt^2-Mt. Since J is convex, the uniform approximation of Section 2 gives
    H_s(t)>=(1-V)t^2+t(ell(t)-M0)-O(s)>=-3/20-O(s).
The last inequality uses 0<=ell<3/5 and M0=3/10, so the quadratic is bounded below by -M0^2/(4(1-V))=-3/20. Thus H_s>=-delta for all sufficiently small s. Also b(t)exp((xi-M)/2) is bounded below uniformly by Phi_s'=2t+O(1). The saddle formula implies, for an absolute c>0,
    f_s(xi)>=c exp(-delta/s) g_s(xi), xi>=xi_s.              (3)

## 4. Strict cutoff margin

Write w_A=z exp(A), and let
    xi_0=-2A+log(1+w_A)+A w_A/(1+w_A),
    I_s=-Phi_s(-A)-A xi_s, X_s=exp(xi_s-M).
Convexity of J, Section 2, and the exact identity for the unmixed phase give
    I_s>=A^2/(1+w_A)-O(s).
At -A, J'>=log(1-C2)>=-log(1+w_A), while J'(0)<=0 and J'(-A)<=J'(0). Hence
    exp(-2A-M0+A w_A/(1+w_A)-O(s)) <= X_s
      <= exp(xi_0-M0+O(s)).
The upper is uniformly <1/4 by the constants replay. Let X_lo(w)=exp(-2A-M0+A w/(1+w)). The function A^2/(1+w)+X_lo(w)/V decreases on [0,W], since its derivative has numerator -A^2+(A/V)X_lo(w)<0 and AV>1. At W the replay proves X_lo(W)>2/25 and pi^2/12<824/1000. In particular
    A^2/(1+W)+(2/25-824/1000)/V-delta >17/1000.
Thus for all sufficiently small s, with an absolute epsilon=1/100,
    I_s-delta-(pi^2/12-X_s)/V >epsilon.                    (4)
Furthermore H_s(-A)=-I_s+(xi_s-M)^2/(4V)>=-delta, so
    (xi_s-M)^2/(4V)-(pi^2/12-X_s)/V >epsilon.              (5)

## 5. All-order signed-tail control

For completeness the relative Gaussian bound used here is the one-step [Airy evaluation inequality](near-unit-airy-agent10.md), not the exponentially worse absolute Gaussian-gap estimate. For tau=Vs, P=exp(-tau), Q=P^2 and G_tau[i,j]=P^((i-j)^2), the Jacobi product factors G_tau=C T^* T with C=(Q;Q)_infinity and T lower convolution by product_(j>=0)(1+P Q^j Z). Its inverse coefficients are (-P)^k/(Q;Q)_k. For sigma=0,1 and X in [0,1/4], the vector v_i=X^(i+sigma/2) P^((2i+sigma)(2i+sigma-1)/2) satisfies
    (T^{-*}v)_i=v_i A_Q(X Q^(2i+sigma)),
where A_Q(x)=sum_(k>=0) Q^(k^2)(-x)^k/(Q;Q)_k. Its exact recurrence A_Q(x)=A_Q(Qx)-Qx A_Q(Q^2x) gives positive adjacent ratios in [1/2,1] by backward induction from the convergent Taylor tail, and ratios <=1-Q^(j+1)x. Therefore 0<A_Q(x)<=(Qx;Q)_infinity. Summing the resulting geometric bound on ||T^{-*}v||^2 yields
    |sum_i c_i v_i|^2 <= C0 exp((pi^2/12-X)/tau) <c,G_tau c>.
Indeed (Q X Q^(2i+sigma);Q)_infinity <=(QX;Q)_infinity(1-X)^(-2i-sigma), X/(1-X)^2<=4/9, and the decreasing-function Riemann sums bound -log C<=pi^2/(12 tau) and 2 log(QX;Q)_infinity<=-Li_2(X)/tau-2 log(1-X); use Li_2(X)>=X. All constants are absolute. This supplies a dimension-independent bound for every finite polynomial.

Take the reference-normalized polynomial P_c(exp(xi))=sum_i c_i exp((i+sigma/2)xi)/sqrt(mu_(2i+sigma)^0). Its integral of squared modulus against g_s equals <c,G_(Vs)c>. At xi<=xi_s use X=exp(xi-M)<=X_s<1/4 in the Airy bound. Combining with (2) gives exponent
    E_f(xi)=Phi_s(-A)+A xi+(pi^2/12-exp(xi-M))/V.
Its derivative is at least A-1/(4V)>1. By (4) its value at the cutoff is <=-delta-epsilon, so the absolute signed-tail integral is <=C sqrt(s) exp((-delta-epsilon)/s)<c,G_(Vs)c>. For the reference tail the exponent
    E_g(xi)=-(xi-M)^2/(4V)+(pi^2/12-exp(xi-M))/V
has derivative at least (log(4)/2-1/4)/V>0 there. The additional factor exp(-(xi-M)/2) changes the derivative of the full exponent by only -1/2 (equivalently the scaled exponent derivative by -s/2); hence the same integration gives <=C sqrt(s) exp(-epsilon/s)<c,G_(Vs)c> by (5), using bounded xi_s-M. Subtract the signed-tail bound from (3) and compare the retained reference integral with its full integral. For sufficiently small s,
    integral |P_c(exp(xi))|^2 f_s(xi) dxi
       >= (c/2) exp(-delta/s)<c,G_(Vs)c>.
The exact moments prove both extended Hankels positive on all finite vectors, hence Stieltjes by the classical criterion. In the natural q-SGS Gaussian normalization the reference diagonal change is bounded and injective (V<1). The lower form bound therefore excludes every nonzero l^2 kernel. The normalized Hankels equal lambda G_s plus a compact perturbation, lambda=product_(j>=1)(1-Bp^j)>0, by the uniform-in-index convergence of L_n and Gaussian row sums for fixed parameters. Since G_s is coercive by its product factorization, positivity and trivial kernel imply coercivity. This proves the base band 0<=B<=z.

## 6. Exact transfer to every 0<=B<1

For z>0 and B>z, let J be the least integer with B'=Bp^J<=z. The ratio from the [prior full-scale theorem](near-unit-full-scale-agent7.md) factors exactly:
    R_B(v)=R_(B')(v) product_(j=0)^(J-1) (1-Bp^(j+1)+zv)/(1-(Bp^j-z)v),
    R_B(v)=product_(j>=0)(1+zv-Bp^(j+1))/(1+(z-Bp^j)v).
For each j<J, Bp^j>z, so every finite factor has nonnegative Taylor coefficients, positive constant coefficient, and a convergent series at v=1. It is the moment generating expression of a positive finite measure on the lattice {p^k:k>=0}, evaluated at v=p^n. Exact telescoping gives for all n>=1
    h_n(-B,z)=h_n(-B',z) product_(j=0)^(J-1)(1-Bp^(j+1)+zp^n)/(1-(Bp^j-z)p^n).
The same identity holds for n=0 with extended h_0=1/(1+z-B) (the finite product at v=1 is (1+z-B')/(1+z-B)). Multiply the base representing measure by this independent positive Hausdorff factor. Its positive atom at 1 also preserves a strict lower normalized Hankel bound by the Schur product theorem. At z=0 the baseline expansion lambda/(Bp^n;p)_infinity is a positive Hausdorff moment sequence including n=0, by the coefficient recurrence of the q-binomial product; multiply by the Gaussian lognormal. Again the atom at 1 gives coercivity. This covers all B<1 with the same small-s threshold, though the coercivity constants need not be uniform in B. Finally add the nonnegative atom of mass 1/K-1/(1+z-B) and multiply by K. The known y<=u positive-law theorem extends the physical interval down to y=0.

## Scope and reproducibility

Run python3 sims/check-negative-nearunit-agent10.py from the problem directory. It checks all displayed numerical inequalities by exact rational Taylor bounds; the cutoff margin exceeds .01797 before the uniform O(s) errors. No finite determinant census or floating-point inequality is a proof dependency. The classical Mellin inversion, q-Airy recurrence, and finite Hausdorff transfer are credited to the preceding work; the mixed-phase vertical sign and convex tangent comparison provide the new uniform negative-band theorem. No explicit s threshold, full connectedness, sharp frontier constant, or original-problem-count increment is claimed. Independent review and external priority pending.
