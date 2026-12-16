# Improved near-unit positivity by alternating q-Airy evaluation

Agent 10, issue #1169, 2026-12-02. Analytic partial theorem; independent review and external priority pending. The unrestricted numerical connectedness and original coefficientwise Conjecture 6.5(b) remain open.

## Theorem

Use the q-SGS frontier notation q=exp(s)>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v. The rescaled moments are m_0=1 and m_n=K h_n for n>=1, where

    h_n=q^(n(n-1)) product_{j=1}^{n-1}(1+rho p^j+z p^n).

There exists an absolute s_0>0 such that, simultaneously for 0<s<s_0, |rho|<=10^(-10), 0<=z<=1/4 and all physical K, both naturally normalized Hankels are coercive and (m_n) is Stieltjes. Thus this improves the earlier 4/25 bound of [Agent 7](near-unit-constant-scale-agent7.md) by the factor 25/16 on exactly the same rho band. The previously proved global order-one scale (and its wider mixed bands) is unchanged. No sharp limiting constant or general connectedness is claimed.

The new ingredient is an exact alternating-kernel evaluation inequality, valid for every Gaussian parameter, together with a shifted, narrower reference Gaussian. It avoids replacing all alternating inverse-Toeplitz coefficients by their absolute values. The relative evaluation cost has a *negative* dilogarithm term rather than the earlier positive term.

## 1. Exact relative Gaussian evaluation with cancellation

Fix t>0, P=exp(-t), Q=P^2. The Gaussian G_t[i,j]=P^((i-j)^2) factors exactly as C T^*T on the half-line, where C=(Q;Q)_infinity and T is lower triangular convolution by the coefficients of product_{j>=0}(1+P Q^j Z). This is the [Gaussian factorization](gaussian-schur-frontier-agent7.md). The inverse convolution coefficients are d_k=(-P)^k/(Q;Q)_k by the geometric q-binomial series (or by solving the product's functional equation). T and its inverse are bounded for fixed t>0.

Define the entire Ramanujan q-Airy series

    A_Q(X)=sum_{k>=0} Q^(k^2) (-X)^k/(Q;Q)_k.

Coefficient comparison proves A_Q(X)=A_Q(Q X)-Q X A_Q(Q^2 X). For 0<=X<=1/4 we claim

    0<A_Q(X)<= (Q X;Q)_infinity.                          (1)

Indeed, for X>0 set R_j=A_Q(Q^j X)/A_Q(Q^(j+1) X). At all sufficiently large j the ratio exists and lies in [1/2,1], since its Taylor expansion is 1-Q^(j+1) X+O(Q^(2j)) for fixed Q,X. The functional equation implies R_j=1-Q^(j+1)X/R_(j+1). If R_(j+1) is in [1/2,1], then R_j lies in [1-2Q^(j+1)X,1-Q^(j+1)X], a subset of [1/2,1]. Backward induction gives positivity and the upper bound for every j. Telescoping the ratios and using A_Q(0)=1 proves (1); X=0 is immediate.

For shift sigma=0 or 1 and 0<=X<=1/4, set the Gaussian-normalized evaluation vector

    v_(sigma,i)(X)=X^(i+sigma/2) P^((2i+sigma)(2i+sigma-1)/2).

Directly summing the upper triangular inverse gives the exact identity

    (T^{-*}v_sigma(X))_i=v_(sigma,i)(X) A_Q(X Q^(2i+sigma)).

The exponent in the kth summand after dividing by v_i is P^(2k^2+(4i+2sigma)k)=Q^(k^2+(2i+sigma)k). At X=0 use the identity by continuity. Since

    (Q X Q^(2i+sigma);Q)_infinity
        <= (Q X;Q)_infinity (1-X)^(-2i-sigma),

and P^((2i+sigma)(2i+sigma-1)/2)<=1, the squared norm is at most

    (Q X;Q)_infinity^2 / [1-(X/(1-X)^2)^2].

Here X/(1-X)^2<=4/9, so the extra numerator power for sigma=1 is <=1. Cauchy-Schwarz in the exact Gaussian energy now gives, for every finite real or complex vector c,

    |sum_i c_i v_(sigma,i)(X)|^2
      <= (Q X;Q)_infinity^2 / [C (1-(X/(1-X)^2)^2)] * <c,G_t c>.  (2)

For the exponential form use the decreasing function f_X(r)=-log(1-X exp(-r)). Its integral on r>=0 is Li_2(X)=sum_{k>=1} X^k/k^2. Right Riemann sums give

    -log C <= pi^2/(12t),
    -2 log (Q X;Q)_infinity >= Li_2(X)/t - 2 f_X(0).

The first follows using f_1, integrable at zero; for the second compare the integral after the first interval with the right sum. In particular with Li_2(X)>=X and X<=1/4, (2) implies the uniform bound

    |sum_i c_i v_(sigma,i)(X)|^2
       <= C_0 exp[(pi^2/12-X)/t] <c,G_t c>,               (3)

where C_0 may be taken as (16/9)/(1-(4/9)^2). This estimate uses cancellation in A_Q and is valid all orders, not only for fixed-degree polynomials. Notice that (3) has -X in the exponent.

## 2. Analytic moment interpolation and uniform saddle

We use the interpolation of [Agent 7](near-unit-constant-scale-agent7.md), with different contour constants. Fix

    A=137/100, d=1/500, W=197/200, V=41/50, M=33/100, delta=19/125.

Here A is the contour shift, V the relative Gaussian variance parameter, and M the reference log-scale; none is a forest parameter. For complex t with Re t>=-A-d, write

    w=z exp(-t), ell(t)=log(1+w),
    R(t)=rho/(1+w), U(t)=rho exp(-t)/(1+w),
    J_s(t)=s sum_{j>=1} log(1+R(t)p^j)-s sum_{j>=0} log(1+U(t)p^j),
    Phi_s(t)=t^2+t ell(t)+J_s(t), b(t)=exp(-t)/(1+w),
    M_s(t)=b(t) exp(Phi_s(t)/s).

The logarithms are the analytic Taylor branches. The exact constants replay verifies exp(A)/4<W and exp(A+d)/4<99/100, exp(A+d)<4. Hence on the expanded half-plane |R|+|U|<=500|rho|. For s<=1, s/(1-p)<=2, and |log(1+v)|<=2|v| for |v|<=1/2 imply |J_s|<=2000|rho|. Cauchy on circles of radius d gives on Re t>=-A

    |J_s'|<=10^6 |rho|<=10^(-4),
    |J_s''|<=10^9 |rho|<=1/10.

These functions are analytic on a neighborhood of the indicated closed half-plane; the infinite sums converge locally uniformly. At integers n>=1 cancellation of the two infinite products gives M_s(sn)=h_n, and M_s(0)=1/(1+rho+z). The latter is <=1/K. Thus it suffices to prove Stieltjes positivity for the interpolation moments and add a nonnegative atom at zero.

For real t>=-A and real y the uniform vertical phase estimate is

    Re[Phi_s(t+iy)-Phi_s(t)] <= -y^2/100.                  (4)

Here are its details. For real w in [0,W] put E(w,y)=log((1+w)/|1+w exp(iy)|), theta(w,y)=arg(1+w exp(iy)). The contribution from t ell(t) is -t E+y theta. For t>=0 it is <=y^2/2 (E>=0, theta<=y/2 for y>=0, by the elementary half-angle formula and periodicity). For -A<=t<0 and 0<y<=pi, E and theta increase with w, so use w=W. Put r=(1-W)/(1+W), h=y/2, D=cos^2 h+r^2 sin^2 h. Then E=-log D/2 and theta=h-arctan(r tan h). Since arctan v>=v/sqrt(1+v^2),

    A E/y^2+theta/y
      <= A[-log D]/(8h^2)+1/2-r sin h/(2h sqrt D).

For 0<h<=1, E<=-log cos h<=(tan 1) h^2/2, and tan 1<8/5, giving upper A/5+1/2<94/100. For 1<=h<=pi/2 the exact rational replay [check-near-unit-airy-agent10.py](../sims/check-near-unit-airy-agent10.py) certifies the upper <94/100 on 5708 intervals of length 1/10000, by alternating sine bounds, logarithm series with geometric tails, and outward integer square roots. The largest certified upper is about .93527. For y>=pi with sin y<=0 use A log(1/r)/pi^2<94/100; for sin y>0 reduce modulo 2pi, decreasing the positive divided terms. Negative y follows by conjugation. Finally Re(J_s(t+iy)-J_s(t))<=y^2/20 by the second derivative bound and real derivative on the real axis. Adding the -y^2 Gaussian contribution gives (4).

Define the signed log-density, independent of real t>=-A by rectangular contour shifts,

    f_s(xi)=(1/(2pi s)) integral_R M_s(t+iy) exp(-(t+iy)xi/s) dy.

Equation (4) and the bounded amplitude ratio justify absolute convergence and contour shifts; t=-A and t>sn ensure integrability of exp(n xi)f_s at both ends. Fourier inversion at t=sn gives the exact moments M_s(sn) for all integers n>=0. As in the preceding saddle theorem, (4) implies Phi_s''>=1/50 on the real half-line. The second and third derivatives are uniformly bounded on a fixed small complex neighborhood of each real t>=-A: t ell(t) is bounded there (because |t| exp(-Re t) is bounded), and J_s is uniformly bounded; apply Cauchy on smaller circles. Psi_s'=Phi_s'-2t is uniformly bounded by the same reasoning. Thus Phi_s' is strictly increasing to infinity.

Let xi_s=Phi_s'(-A) and for xi>=xi_s let t be the unique saddle Phi_s'(t)=xi. Substitution y=sqrt(s) v and Taylor expansion with the uniform third derivative bound give

    f_s(xi)=b(t) exp((Phi_s(t)-t xi)/s)/sqrt(s)
              [1/sqrt(2pi Phi_s''(t))+o(1)],              (5)

uniformly in parameters and saddle. Indeed the normalized integrands on bounded v sets differ from the comparison Gaussian by o(1) uniformly; on the entire line they are dominated by a constant times exp(-v^2/100) by (4), and the comparison integrals are uniformly bounded below. In particular f_s is positive above xi_s for sufficiently small s. On the other side the contour t=-A gives

    |f_s(xi)|<=C s^(-1/2) exp((Phi_s(-A)+A xi)/s),
    I_s=-Phi_s(-A)-A xi_s.                                (6)

## 3. Shifted reference Gaussian and a uniform comparison

Use the reference lognormal with log-mean M-Vs and variance 2Vs:

    g_s(xi)=(4pi V s)^(-1/2) exp[-(xi-M+Vs)^2/(4 V s)],
    mu_n^0=exp(M n+V s n(n-1)).

At a saddle write

    H_s(t)=Phi_s(t)-t Phi_s'(t)+(Phi_s'(t)-M)^2/(4V).

We show H_s(t)>=-delta uniformly on t>=-A. For t>=0 complete the square:

    H_s(t)=Phi_s(t)-V t^2-M t+(Phi_s'(t)-M-2Vt)^2/(4V)
           >= (1-V)t^2-Mt-|J_s(t)|
           >= -M^2/[4(1-V)]-|J_s(t)| > -delta.

For -A<=t<=0 first set J_s=0, put u=-t>=0, w=z exp(u), B=log(1+w)-M, C_w=(2+w)/(1+w). The exact cancellation Phi_0-t Phi_0'=-t^2/(1+w) yields

    H_0(t)=-u^2/(1+w)+(C_w u-B)^2/(4V).

Its quadratic coefficient in u is positive. If B<=0 the expression is nonnegative for u>=0. Otherwise the unrestricted quadratic minimum is

    -B^2/[4(1-V)+w^2/(1+w)].

For w<=3/4 use log(7/4)<.56 and denominator >=4(1-V); for 3/4<=w<=W use log(1+W)<.686 and denominator >=4(1-V)+(3/4)^2/(7/4). Both lower bounds exceed -.123 by exact rational comparisons. Restoring J_s changes H by J_s-t J_s'+[(Phi_0'-M+J_s')^2-(Phi_0'-M)^2]/(4V), whose absolute value is <.001 on this bounded t interval using the above bounds (|Phi_0'-M|<4). Hence the uniform -delta bound holds. Since Phi_s'-2t is uniformly bounded, b(t) exp((xi-M)/2) has a positive uniform lower bound. Equation (5) now implies

    f_s(xi)>=c exp(-delta/s) g_s(xi), xi>=xi_s.            (7)

The cutoff constants leave a strict positive margin. At J_s=0, write w_A=z exp(A) in [0,W]. Then

    xi_0=-2A+log(1+w_A)+A w_A/(1+w_A),
    I_0=A^2/(1+w_A),
    X_0=exp(xi_0-M)=(1+w_A) exp(-2A-M+A w_A/(1+w_A)).

The perturbations satisfy |xi_s-xi_0|<.001, |I_s-I_0|<.001. X_0(w) increases, and the replay proves X_0(W) exp(.001)<1/4, so X_s=exp(xi_s-M)<1/4 and |X_s-X_0|<.001. The function I_0+X_0/V decreases in w: its derivative multiplied by (1+w)^2 equals -A^2+X_0(w)(1+w+A)/V, strictly negative by the replay at W. It is enough to check the margin at W. Using rational exponential bounds and Machin's formula for pi, the replay proves

    I_s-delta-(pi^2/12-X_s)/V > 1/100.                    (8)

Also H_s(-A)=-I_s+(xi_s-M)^2/(4V)>=-delta, so

    (xi_s-M)^2/(4V)-(pi^2/12-X_s)/V > 1/100.             (9)

The margins are uniform all the way to z=0.

## 4. Control the entire left tail using the cancellation bound

For each finite vector c and shift sigma=0 or 1, use the reference-normalized polynomial evaluation P_c(exp(xi))=sum_i c_i exp((i+sigma/2)xi)/sqrt(mu^0_(2i+sigma)). In (3) substitute t=Vs and X=exp(xi-M). Its full squared integral against g_s is precisely <c,G_(Vs)c>. For xi<=xi_s, the estimate applies since X<=X_s<1/4.

The combined signed-tail exponent from (3),(6), after dividing by the Gaussian energy, is

    E_f(xi)=Phi_s(-A)+A xi+(pi^2/12-exp(xi-M))/V.

Its derivative is at least A-1/(4V)>1 throughout the tail. Therefore the tail integral is bounded by C sqrt(s) exp(E_f(xi_s)/s)<c,G_(Vs)c>, and by (8) this is <=C sqrt(s) exp[-(delta+1/100)/s]<c,G_(Vs)c>. This integration step is essential: using the better bound only at the cutoff without controlling the rest of the tail would be invalid.

For the reference tail the analogous exponent is

    E_g(xi)=-(xi-M)^2/(4V)+(pi^2/12-exp(xi-M))/V.

Since xi-M<=log(1/4)<-1.3, its derivative is at least (1.3/2-1/4)/V>2/5. The remaining Gaussian prefactor exp(-(xi-M)/2) changes this slope in the full exponent by only -1/2; for sufficiently small s the same integration gives <=C sqrt(s) exp(-1/(100s))<c,G_(Vs)c> by (9). All constants are uniform (xi_s is bounded).

Subtract the signed-tail bound from (7) integrated over xi>=xi_s, using the reference-tail bound to compare to the full reference energy. For all sufficiently small s the result is

    integral |P_c(exp(xi))|^2 f_s(xi) dxi
         >= (c_*/2) exp(-delta/s) <c,G_(Vs)c>,

with c_*>0 independent of the asserted parameters. Exact interpolation moments make this the desired all-order Hankel form inequality. Add the allowed atom at zero and multiply by K to recover the physical moments. The Stieltjes criterion proves existence of a positive representing measure; the auxiliary signed density need not itself be positive below the cutoff.

Finally in the natural q-SGS Gaussian normalization the reference diagonal change is bounded and injective (V<1, so its Gaussian quadratic decay dominates the geometric scale exp(Mn)). The displayed relative lower bound thus excludes every nonzero l^2 kernel in both normalized operators. Those operators are bounded and equal lambda G_s plus a compact perturbation, since L_n tends to lambda=product_{j>=1}(1+rho p^j)>0 and Gaussian rows are uniformly summable. Positivity plus trivial kernel implies coercivity. This completes the theorem.

## Reproduction and scope

Run `python3 sims/check-near-unit-airy-agent10.py` from the problem directory. The exact standard-library replay passes 5708 phase boxes and all elementary rational comparisons; the final tail margin lower bound is approximately .01008525. Floating point is used only to print diagnostics. The q-Airy recurrence, comparison and tail integration are analytic proofs. This is a new application of a classical q-Airy function and the existing Gaussian factorization/signed-saddle method; no claim of external priority for the special-function identity. Independent review, a sharp limiting constant, unrestricted connectedness, and the original coefficientwise conjecture remain open.
