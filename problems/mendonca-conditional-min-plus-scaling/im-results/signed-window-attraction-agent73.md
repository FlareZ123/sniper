# Exact domain of attraction of the signed min-plus window

Agent 73, 2026-12-12. New author-level companion to A102's internally verified [near-critical theorem](near-critical-window-proof-agent102.md), exact blob e0e188f15d92a6e3adde436b75a63ed15becf615, A23's explicit quantile, and [two-sided tail persistence](two-sided-tail-persistence-agent73.md), blob 6aae201bce0e2a486b18c775c81a5b170ad118bf. This theorem characterizes all triangular initial laws (including nonvanishing critical-scale inputs) giving the same limiting law as unit leaves. Independent review and scoped external priority pending; no additional original-solution count. The critical nonlazy PDE limit and Hopf-Lax formula are prior Morfe results; we do not claim those.

## 1. Statement

At every layer j of a finite tree recursion on a.s.-finite real logarithms, take one copy with deterministic probability 1-R_j, the log-sum-exp of two independent copies with probability R_j p, or their minimum with probability R_j(1-p). For each N, the activity array and the common p=p_N may vary, A_N=sum R_j->infinity, and A_N(1-2p_N)->lambda in R. Write s_N=sqrt(A_N), Z_N for the input log, Y_N for its output, and F_N for the CDF of Z_N/s_N. All activities are in [0,1]. Set a=pi^2/12.

For t>0 and u in [0,1], define Q_lambda(t,u) by

    lambda>0:  2 sqrt(a/lambda) asin sqrt(u (1-exp(-lambda t)));
    lambda=0:  2 sqrt(a t u);
    lambda=-b<0: 2 sqrt(a/b) asinh sqrt(u (exp(b t)-1)).

Let L_lambda(t)=Q_lambda(t,1), and P_lambda(t,x) be the CDF of Q_lambda(t,U) for uniform U on [0,1]. Thus P is zero on x<=0, one on x>=L_lambda(t), and the inverse of Q in between. Put L=L_lambda(1), and define the reflected continuous CDF

    G_lambda(x)=1-P_lambda(1,L-x).

**Theorem.** Y_N/s_N converges in law to Q_lambda(1,U) if and only if both

    (i) F_N(-epsilon)->0 for every epsilon>0,
    (ii) liminf_N F_N(y)>=G_lambda(y) for every 0<y<=L.

Equivalently, if Z_N/s_N has a weak limit with CDF F, attraction is exactly the condition that F is supported on [0,L] and F>=G_lambda pointwise. No convergence of the normalized input to a point mass is required. At lambda=0 the extremal CDF G_0(x)=1-(1-x/L)^2 on [0,L], L=2 sqrt(a). The reflected extremal law itself is a nondegenerate input producing the universal unit-leaf limit. For arbitrary sequences, conditions (i)-(ii) imply tightness of the input and characterize all its subsequential weak limits as lying in this order interval.

Under (i)-(ii), for any fixed r>0 the rth absolute normalized output moment converges to the universal rth moment if and only if the input rth absolute normalized powers are uniformly integrable (for all sufficiently large N). When the input tends to zero in probability, this is equivalent to its normalized rth moment tending to zero. This last assertion uses the two-sided tail-persistence theorem, with uniformly bounded sum R_j |1-2p_N| and automatic eventual per-layer smallness.

In particular the statement applies to the conditional positive recursion of ordinary Bernoulli/nonnegative leaves whenever its conditional activity diverges, including the jointly sparse-positive near-critical regime. The source's fixed-input weak universality does not require any log moment. Growing triangular inputs can preserve or destroy the universal profile exactly as (i)-(ii) specify.

## 2. Kernel, stability, and the arbitrary-activity unit law

Here are the needed details of the arbitrary-activity extension of the accepted A102 unit law, so that the new theorem does not depend on a conjectural time reparametrization. Put epsilon=1/s_N, h_j=R_j/A_N, lambda_N=A_N(1-2p_N), t_j=sum_{i<j} h_i. The h_j are nonnegative, sum to one, and max h_j<=epsilon^2. The exact scaled CDF step is

    SF=F+h_j [lambda_N F(1-F)-p_N D_epsilon(F)/epsilon^2],

where D_epsilon is the probability that both scaled log-inputs are <=x but their log-sum-exp exceeds x. For an absolutely continuous CDF with density f,

    D_epsilon(F)(x)/epsilon^2
       = integral_Omega f(x-epsilon v) f(x-epsilon w) dv dw,
    Omega={(v,w)>=0: exp(-v)+exp(-w)>1}.

The kernel area is 2a=pi^2/6 and its first moments are finite (integrate -log(1-exp(-v)), and use its exponentially decaying large-v tail). With uniformly bounded Lipschitz f, this integral equals 2a f(x)^2+O(epsilon), uniformly in x. Monotonicity and the clipped-CDF estimate proved in A102 and independently in the tail-transfer note give

    ||SF-SH||_infty <= (1+h_j |lambda_N|)||F-H||_infty,

with the same inequality for one-sided CDF errors. Total error amplification is at most exp(|lambda_N|). The map commutes with log translations, also with endpoint atoms.

Direct differentiation of the displayed sine, quadratic or hyperbolic CDF shows

    P_t=lambda P(1-P)-a P_x^2

in its open support. Its density vanishes at the left endpoint, is smoothly bounded on the closed support when time is bounded away from zero, and may jump at the right endpoint. Its right endpoint is smooth, increasing and tends to zero as t decreases to zero.

For completeness, fix tau>0 and time t in [tau,tau+2]. Extend the interior density continuously to the right by its left-limit endpoint value; call this bounded Lipschitz extension B(t,x), with zero on x<0. For x<L_lambda(t+h_j), the true kernel integral differs from the one with B only on strips v or w at most (L_lambda(t+h_j)-L_lambda(t))/epsilon=O(epsilon). Their Omega-area tends to zero, so uniformly on that range D_epsilon(P)/epsilon^2=2a B(t,x)^2+o(1). The actual time derivative on a temporarily saturated portion is zero, while the expression lambda P(1-P)-aB^2 there is nonpositive. Integrating over the step and using smoothness of B yields the upper comparison

    S P(t) <= P(t+h_j)+h_j o(1).

Above the new right endpoint this is immediate. The o(1) includes |lambda_N-lambda| and is uniform in j on the fixed time interval.

For the lower comparison smooth by spatial averaging: H_d(t,x)=d^(-1) integral_0^d P(t,x-v)dv, d>0. Its spatial derivative is globally bounded Lipschitz, jointly on the same compact time interval. Jensen and the reaction identity E[P(1-P)]=H_d(1-H_d)-Var(P) give

    (H_d)_t <= lambda H_d(1-H_d)-a (H_d)_x^2+C |lambda| d^2,

where C depends on tau and lambda, not N. Integration and the kernel estimate give S H_d(t)>=H_d(t+h_j)-h_j(C |lambda| d^2+o(1)). The unit input step is bounded above by P(tau,x+L_lambda(tau)) and below by H_d(tau,x). Iterate by stability, then take N->infinity, d->0 and tau->0. This proves weak convergence of the unit output W_N/s_N to P_lambda(1), with uniform CDF convergence since the limit is continuous. All arguments permit variable h_j and arbitrary depth, including zero steps. The same proof applies to reduced activity arrays with their own activity and bias product. Scaling the displayed Q shows sqrt(S) Q_(lambda S)(1,u)=Q_lambda(S,u) for S>0.

## 3. Exact extremal profile by signed tangency

We prove that initial CDF G_lambda itself evolves to the unit limiting P_lambda(1), at the original critical scale. The key identity, for 0<t<1, is

    Q_lambda(t,u)+Q_lambda(1-t,1-u)<=L,  0<=u<=1,             (1)

with a unique interior equality u_*(t), varying smoothly in t. For lambda=0 this is the two-dimensional Cauchy-Schwarz inequality, with u_*=t.

If lambda>0 put c=1-exp(-lambda t), d=1-exp(-lambda(1-t)), so 0<c,d<1. Set theta=asin sqrt(cu), phi=asin sqrt(d(1-u)). By Cauchy-Schwarz,

    cos(theta+phi)
      = sqrt((1-cu)(1-d(1-u)))-sqrt(cd u(1-u))
      >= sqrt((1-c)(1-d)).

Indeed 1-cu=(1-c)+c(1-u) and 1-d(1-u)=(1-d)+du; apply Cauchy-Schwarz to the square roots of their two summands. Since theta+phi is in [0,pi), the positive bound implies theta+phi<pi/2; monotonicity of cosine gives (1). Equality holds precisely when (1-c)du=(1-d)c(1-u), i.e.

    u_* = c(1-d)/(c+d-2cd).

If lambda=-b<0, put c=exp(bt)-1, d=exp(b(1-t))-1, and theta=asinh sqrt(cu), phi=asinh sqrt(d(1-u)). Now

    cosh(theta+phi)
      = sqrt((1+cu)(1+d(1-u)))+sqrt(cd u(1-u))
      <= sqrt((1+c)(1+d))

by Cauchy-Schwarz, with equality precisely when (1+cu)du=c(1-u)(1+d(1-u)). This gives (1) with

    u_* = c(1+d)/(c+d+2cd).

Both denominators are positive sums c(1 +/- d)+d(1 +/- c), so the equality parameter is strictly between zero and one. Equality implies the derivative of the sum in (1) vanishes there; hence Q_u(t,u_*)=Q_u(1-t,1-u_*). Write x_*(t)=Q_lambda(t,u_*). The two CDFs P_lambda(t,x) and 1-P_lambda(1-t,L-x) agree in value and spatial derivative at x_*. Both satisfy the same PDE in a neighborhood of the contact: for the reflected CDF this follows from its simultaneous time reversal, spatial reflection and complement, since u(1-u) is complement-invariant and both P_t and P_x retain their signs. Their time derivatives therefore agree at the contact as well.

Define the piecewise CDF

    H(t,x)=P_lambda(t,x)               if x<=x_*(t),
           1-P_lambda(1-t,L-x)         if x>=x_*(t).

It is continuous, nondecreasing, and jointly C^1 on 0<t<1. At the left boundary x=0 and right boundary x=L the derivative vanishes; at the internal join the first derivatives match as proved above. Both branches are smooth away from the join and endpoints, so H_x is uniformly spatially Lipschitz on each compact time interval [tau,1-tau], and H_t is jointly continuous there. In particular H satisfies the PDE everywhere there, without a moving-front corner.

Moreover H_x is bounded by a constant depending only on lambda even as t approaches 0 or 1. To see this for lambda>0, the squared density on the left branch is (lambda/a) u(1-cu)/c, where u<=u_*. The ratio u_*/c=(1-d)/(c+d-2cd) is uniformly bounded on the closed time interval, since the denominator is positive including endpoints. On the right branch use the same bound after replacing t by 1-t and u by 1-u. For lambda<0, the squared density is (b/a)u(1+cu)/c and u_*/c=(1+d)/(c+d+2cd); the same reasoning applies. For lambda=0 use u<=t and density squared u/(a t). Thus ||H_t|| is bounded as well by the PDE. As t->0 the join x_*->0 and H tends uniformly to G_lambda; as t->1, x_*->L and H tends uniformly to P_lambda(1). The uniformity follows from pointwise convergence to continuous CDFs, or the time derivative bound. Set H(0)=G_lambda, H(1)=P_lambda(1). This supplies a globally time-Lipschitz comparison path.

For the scheme started exactly at the scaled CDF G_lambda, compare its jth iterate to H(t_j). On [tau,1-tau], use the uniformly Lipschitz density kernel estimate and the PDE to get local sup-norm residual h_j o(1) uniformly in all steps wholly inside this interval. Everywhere else the global bounded H_x and H_t give a residual at most C h_j: the kernel integral is bounded by 2a ||H_x||^2, including at the endpoints by continuity and their bounded densities. The total activity time of the endpoint steps is at most 2tau+2 max h_j. Iteration with the stability factor gives output distance from H(1) at most exp(|lambda_N|)[o(1)+C(2tau+2 max h_j)]. First send N to infinity then tau to zero. Hence the extremal input G_lambda gives precisely P_lambda(1).

## 4. Sufficiency of the order interval

Under (ii) the one-sided uniform deficiency sup_x (G_lambda(x)-F_N(x))_+ tends to zero. This follows by partitioning [0,L] into a finite grid on which the continuous nondecreasing G changes by at most eta, applying (ii) at positive gridpoints (the initial interval is bounded by eta), and using monotonicity of F_N; outside [0,L] use G=0 or F_N(x)>=F_N(L). Thus stability and Section 3 give the desired limiting lower CDF bound.

For fixed epsilon>0, (i) gives F_N<=1_{x>=-epsilon}+o(1) uniformly. Stability and translation invariance compare to the unit output shifted left by epsilon, whose limiting CDF is P_lambda(1,x+epsilon) by Section 2. Send epsilon to zero using continuity. Both bounds prove convergence to P_lambda(1).

## 5. Necessity of both conditions by exact endpoint masks

For use twice below, a mask that leaves finite probability r_{0,N}->r_0>0 evolves under

    r_(j+1)=r_j +/- R_j(1-2p_N) r_j(1-r_j),
    R'_j=R_j r_j^2/r_(j+1).

The plus sign is for masking by +infinity (finite iff the appropriate min/sum outcome is finite), the minus sign for masking by -infinity (finite iff the positive value is nonzero). In either case given a finite output the probability of two finite inputs is R'_j; other finite outcomes are exactly unary copies, with the same conditional law. The operator bias on two finite inputs remains p_N. Also 0<=R'_j<=R_j since r_(j+1)>=r_j^2. The exact logistic recursion is an Euler scheme on times t_j with step h_j, coefficient +/-lambda_N. On [0,1] the vector field is uniformly Lipschitz and the local truncation error for the limiting ODE is O(h_j^2)+h_j O(|lambda_N-lambda|). Discrete Gronwall gives uniform convergence of r_j to r(t), the solution of r'= +/-lambda r(1-r), r(0)=r_0. The finite probability remains positive; R'_j/R_j=r_j+O(1/A_N) for nonzero steps, uniformly. Hence A'_N/A_N->S=integral_0^1 r(t)dt>0, the reduced bias product tends to lambda S, and Section 2 gives the conditional unit log-output at original scale as Q_lambda(S,U). This also covers r_0=1.

If (i) fails, pass to a subsequence with P(Z_N/s_N<=-epsilon)->r_0>0. Increase inputs on that event to -epsilon s_N and replace all other inputs by +infinity. The masked output stochastically dominates the original. Conditional on finiteness its scaled log equals -epsilon plus the reduced unit output; the plus logistic sign applies. Therefore the original output CDF at -epsilon/2 has liminf at least r(1) P_lambda(S,epsilon/2)>0. This contradicts the proposed universal limit, which is zero at every negative threshold. Thus (i) is necessary, including possible divergent negative tails.

If (ii) fails at some y in (0,L], pass to a subsequence with F_N(y)->alpha<G_lambda(y), and put beta=1-alpha>0. Decrease input logs <=y s_N to -infinity and all others to y s_N. Now the masked output is stochastically smaller. The finite probability solves the minus logistic ODE with initial beta:

    r(t)=beta/[beta+(1-beta)exp(lambda t)],
    S=integral_0^1 r(t)dt.

For lambda nonzero, direct integration gives exp(-lambda S)=(1-beta)+beta exp(-lambda); at lambda=0, S=beta. In the explicit Q formula for either sign this identity says

    L_lambda(S)=Q_lambda(1,beta).

By alpha<G_lambda(y)=1-P_lambda(1,L-y), beta>P_lambda(1,L-y), so L_lambda(S)>L-y. Consequently the original output CDF at L has limsup at most

    1-r(1)+r(1) P_lambda(S,L-y) < 1.

This contradicts convergence to the continuous universal CDF, which equals one at L. Thus (ii) is necessary. All masks are auxiliary monotone comparisons, not changes to the actual law; the exact finite conditional recursion avoids any independence assumption about the root beyond the original independent copies.

## 6. Scope, moments and relation to prior work

The moment equivalence follows from the previously proved uniform-integrability equivalence in the two-sided tail note. For bounded absolute total bias, unit outputs have a uniform Gamma envelope. Consequently the input UI criterion is both necessary and sufficient for moment convergence once weak universality holds; weak universality alone does not force vanishing normalized input moments.

At criticality the nonlazy general-initial-data Hamilton-Jacobi limit and Hopf-Lax formula are already in Morfe, arXiv:2511.11036v3 (1 April 2026), Theorem 1 and Proposition 14. For a finite normalized initial law F that formula gives inf_y [F(y)+(x-y)^2/(4at)]; it also implies the critical special case of the above order interval. Our direct comparison extends to arbitrary deterministic activity arrays, including sparse conditional ones, and the signed reaction case has the explicit extremal gluing and two-sided necessity. No claim is made to originality of the prior critical PDE or to a new solution count; the wider attraction theorem has not had an independent priority review. Mendonca arXiv:2608.12295v1 Sections 4-5 p.13,16 asks about conditional leaf universality, heavy tails, and q approaching one; this companion describes precisely the nonvanishing-scale triangular attraction basin in the diverging-activity window.

[MinPlusAttraction73.lean](../sims/MinPlusAttraction73.lean) contains eighteen strict Lean 4.36.0-rc2 rational scalar checks (Cauchy-Schwarz squared, equality factors, positive denominators, both signed join ratios, front composition and exact lower mask recursion). All pass --error=hasSorry and print only standard propext, Classical.choice, Quot.sound. The stochastic conditioning, real trigonometry, calculus and continuum comparison are the analytic proof above, not claimed formalized.
