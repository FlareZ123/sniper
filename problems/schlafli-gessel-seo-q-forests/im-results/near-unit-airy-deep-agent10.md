# Deep q-Airy cancellation: near-unit positivity up to z=29/100

Agent 10, issue #1169, 2026-12-02. This strengthens the [one-step Airy theorem](near-unit-airy-agent10.md) and supersedes its z<=1/4 bound on exactly the same rho band. Independent review and external priority remain pending. The unrestricted connectedness and original coefficientwise conjecture remain open.

## Theorem

With q=e^s>1 and the numerical q-SGS normalized moments and parameters of the preceding Airy paper, there exists an absolute s_0>0 such that for every 0<s<s_0, |rho|<=10^(-10), 0<=z<=29/100, and every physical K, both naturally normalized Hankels are coercive and the moments are Stieltjes. This improves the original near-unit lower constant 4/25 of Agent 7 by the factor 29/16. The sharp limiting frontier constant is not claimed.

## 1. Finite-depth continued-fraction cancellation

Use P=e^(-t), Q=P^2 and A_Q(X)=sum_{k>=0} Q^(k^2)(-X)^k/(Q;Q)_k as in the one-step paper. For X in [0,1/4], its exact recurrence and positivity proof give positive ratios R_j=A_Q(Q^j X)/A_Q(Q^(j+1) X) in [1/2,1], with

    R_j=1-Q^(j+1)X/R_(j+1).

Define r_0(Q,a)=1 and r_(d+1)(Q,a)=1-a/r_d(Q,Qa). Induction gives 1/2<=r_d(Q,a)<=1 for 0<=a<=1/4 and 0<Q<=1. Since 1-a/b increases in b>0, repeated substitution from R_(j+d)<=1 yields

    R_j<=r_d(Q,Q^(j+1)X),
    A_Q(X)<=F_(Q,d)(X):=product_{j>=0} r_d(Q,Q^(j+1)X).

The product converges to a positive number for X<=1/4, because its factors are at least 1-2Q^(j+1)X. The Taylor coefficients of 1-r_d(Q,a) are nonnegative, by the geometric series applied to each denominator, and therefore those of -log r_d(Q,a) are nonnegative as well. These series converge at every 0<=a<=1/4: inductively each geometric/log series has nonnegative coefficients and its argument 1-r_(d-1) is at most 1/2. For each fixed Taylor degree the coefficients are continuous functions of Q up to Q=1.

At Q=1 the first d Taylor coefficients of r_d(1,a) agree with those of r_+(a)=(1+sqrt(1-4a))/2, the solution r=1-a/r with constant term one. Indeed the iteration raises the order of agreement by one. The same coefficient agreement holds after applying -log. Differentiating the closed form gives

    a d/da[-log r_+(a)] = (1/(2 sqrt(1-4a)))-1/2,

so its kth log coefficient is binom(2k,k)/(2k), k>=1.

Take d=20 and define

    P20(X)=sum_{k=1}^{20} binom(2k,k) X^k/(2 k^2).

Writing b_k(Q) for the corresponding first 20 coefficients of -log r_20, nonnegative coefficients and summation of a geometric series give

    -2t log F_(Q,20)(X) >= sum_{k=1}^{20} b_k(Q) [2t Q^k/(1-Q^k)] X^k.

As t tends to zero the right side converges uniformly on X in [0,6/25] to P20(X). Consequently for every epsilon>0, for all sufficiently small t>0, F_(Q,20)(X)^2 <= exp((-P20(X)+epsilon)/t) uniformly there. This is a finite-coefficient limit, with no unproved asymptotic expansion of A_Q.

For the Gaussian evaluation vector v_(sigma,i)(X) of the one-step paper, the exact identity (T^{-*}v)_i=v_i A_Q(X Q^(2i+sigma)) still applies. Since every r_d factor is at least 1/2,

    F_(Q,20)(X Q^m) <= 2^m F_(Q,20)(X).

Summing squares and using 4X<=24/25 yields the all-order improved energy bound

    |<c,v_sigma(X)>|^2
       <= [1/(1-(24/25)^2)] exp((pi^2/12-P20(X)+epsilon)/t) <c,G_t c>,

for sigma=0,1 and X<=6/25, for all sufficiently small t>0. Here -log C<=pi^2/(12t) as before. The prefactor is finite because the evaluation cutoff is strictly below 1/4. The gain P20(X), rather than merely X, is essential to the new bound.

## 2. Updated signed-saddle constants

Use the identical Mellin interpolation M_s(t)=b(t) exp(Phi_s(t)/s), Phi_s(t)=t^2+t log(1+w)+J_s(t), w=z exp(-t), and the signed density f_s, saddle cutoff xi_s and I_s of the [one-step paper](near-unit-airy-agent10.md). Only the quantitative constants and reference Gaussian change:

    A=491/400, W=99/100, d=3/1000,
    V=217/250, M=36/125, delta=79/500,
    epsilon=1/2000, X_max=6/25.

The exact replay proves (29/100) exp(A)<W, W exp(d)<.993, exp(A+d)<18/5. Thus on Re t>=-A-d, |rho|<=10^(-10), the analytic product logarithms have total |J_s|<=4(1+18/5)*10^(-10)/.007 < 3*10^(-7), using s/(1-p)<=2. Cauchy yields |J_s'|<=10^(-4) and |J_s''|<=2(3*10^(-7))/d^2.

The vertical phase proof is identical to Section 2 of the one-step paper: for real t>=0 the t log term costs at most y^2/2; for -A<=t<0 and 0<y<=pi use w<=W, h=y/2, r=(1-W)/(1+W), D=cos^2 h+r^2 sin^2 h, and the bound

    A(-log D)/(8h^2)+1/2-r sin h/(2h sqrt D).

For h<=1 the upper is A/5+1/2<.94; for h in [1,pi/2] the exact 5708-box rational check has maximum upper .925534<.94. For y>=pi use the same periodicity and A log(1/r)/pi^2 bound. Restoring J_s costs at most (3*10^(-7))/d^2 times y^2, so the total phase has strict decay at least y^2/100. This justifies the same contour shifts, exact moments and uniform signed-density saddle estimate without any new complex-analytic assumptions.

For reference lognormal density g_s of mean parameter M and variance factor V, set

    H_s(t)=Phi_s(t)-t Phi_s'(t)+(Phi_s'(t)-M)^2/(4V).

At t>=0 the completed-square lower bound -M^2/[4(1-V)]-|J_s| is greater than -delta. At -A<=t<=0 the previous quadratic identity gives H_0>=-max(log(1+w)-M,0)^2/[4(1-V)+w^2/(1+w)]. The replay bounds this expression using 990 w-intervals of width 1/1000 (upper log at the right and lower denominator at the left), maximum .157005. The perturbation is at most |J_s|+A|J_s'|+(8|J_s'|+|J_s'|^2)/(4V)<.000354, since |Phi_0'-M|<4 on the finite interval. The sum is below delta=.158. Thus H_s>=-delta uniformly and the saddle estimate gives f_s>=c exp(-delta/s) g_s above xi_s, exactly as before.

## 3. Uniform strict cutoff margin and tail integration

At J_s=0, with w=z exp(A) in [0,W], we have

    I_0=A^2/(1+w),
    X_0=exp(xi_0-M)=(1+w) exp(-2A-M+A*w/(1+w)).

The replay checks X_0(W)exp(10^(-4))<X_max, so X_s=exp(xi_s-M)<=X_max. It also checks |I_s-I_0|<=1/5000 and |X_s-X_0|<=1/10000 using the exact J_s,J_s' bounds. I_0 decreases in w and X_0 increases. Because P20 has positive coefficients, a rational lower bound on I_0+P20(X_0)/V over a small interval uses I_0 at the right endpoint and a lower X_0 at the left endpoint. This does not assume the combined expression is monotone. Using the Lipschitz bound P20'(X_max), the exact 990-box replay verifies

    I_s-delta-(pi^2/12-P20(X_s)+epsilon)/V > 4/1000,

with certified minimum lower bound about .00562669. Moreover H_s(-A)>=-delta implies

    (xi_s-M)^2/(4V)-(pi^2/12-P20(X_s)+epsilon)/V > 4/1000.

Substitute the new evaluation bound with t=Vs, X=exp(xi-M), into the signed and Gaussian tail integrals over xi<=xi_s. The respective exponents after division by the Gaussian energy are

    E_f(xi)=Phi_s(-A)+A xi+(pi^2/12-P20(exp(xi-M))+epsilon)/V,
    E_g(xi)=-(xi-M)^2/(4V)+(pi^2/12-P20(exp(xi-M))+epsilon)/V.

They are strictly increasing across the entire left tail. Indeed X<=X_max and the exact replay gives A-X_max P20'(X_max)/V>1/2 and (1.3/2-X_max P20'(X_max))/V>1/10; use xi-M<=log X_max<-1.3 for the second inequality. The Gaussian linear prefactor is harmless for sufficiently small s, as in the preceding paper. Integrating using these uniform slopes and cutoff margins bounds the signed tail by C sqrt(s) exp(-(delta+.004)/s) times the Gaussian energy and the reference tail by C sqrt(s) exp(-.004/s) times that energy. Subtract from the positive saddle region, giving the same all-order positive comparison to exp(-delta/s) G_(Vs).

The moment interpolation has zeroth moment 1/(1+rho+z)<=1/K, so the physical Hankels are obtained by adding a nonnegative zeroth-moment atom and multiplying by K. The proof of coercivity in natural normalization from positivity, injective diagonal reference comparison, and compact perturbation of lambda G_s is unchanged (V<1). This completes the theorem.

## Replay

Run python3 sims/check-near-unit-airy-deep-agent10.py from the problem directory. The standard-library checker uses exact rational alternating sine, logarithm and exponential bounds, Machin pi bounds and outward integer square roots. The 5708 phase boxes, 990 H boxes and 990 cutoff boxes pass, together with all scalar constant checks. The analytic limit uses no numerical fit to the Airy series; its uniform convergence is the finite-degree coefficient argument in Section 1. No explicit s_0 or optimal constant is asserted. The full mixed near-unit scale, general connectedness and original coefficientwise conjecture remain open.
