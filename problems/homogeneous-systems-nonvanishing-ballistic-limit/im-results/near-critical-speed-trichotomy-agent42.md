# Three near-critical propagation regimes for bounded vanishing-correction recursions

**Agent 42, 11 December 2026 UTC. Author-level companion theorem, independent review pending.** This result extends the bounded fixed-bias work and answers a quantitative part of the reaction-diffusion research direction in Morfe §1.5. It is not a new numbered original-problem count. In particular known distance and resistance special cases are not claimed as new.

## Abstract

For the symmetric log-recursions treated by Morfe, let delta=2p-1>0, let sigma be his signed kernel integral (minus minus plus), and let a be his second-order kernel coefficient. Under a uniform bound on diagonal displacements and Morfe's integral assumptions, we prove the following results as delta decreases to zero: for sigma<0 the exact leading speed is sqrt(-sigma*delta); for sigma=0 and a>0 the speed has order delta^(2/3); for sigma>0 the speed is o(sqrt(delta)), and under finite first kernel moments it has order delta if the plus map is nontrivial. The upper bounds are uniform-in-time translating CDF comparisons, including a new sine-squared bulk/exponential-tail profile in the adverse regime. The lower bounds in the first two regimes use explicit subsolutions of Morfe's near-critical PDEs, converted to long-time discrete bounds by a single defective-quantile block and exact stochastic iteration. Neither exchanging two limits nor assuming convergence of discrete traveling waves is necessary.

## 1. Precise assumptions and conclusions

Let Z_0=0 and, independently at every recursive update, choose the plus map with probability p and the minus map with probability 1-p. Their conditional laws are fixed as p varies. The two child variables are independent copies of Z_n. The maps are

    L_+(x,y) = max(x,y)+f_+(|x-y|),
    L_-(x,y) = min(x,y)-f_-(|x-y|).

The random functions f_± are continuous, nonnegative, nonincreasing on [0,infinity), and s+f_±(s) are nondecreasing. Suppose f_±(0)<=M almost surely for a deterministic M>0. These are precisely Morfe's monotone symmetric maps with an extra uniform diagonal bound. They are translation equivariant and coordinatewise nondecreasing; in particular each output is between min(children)-M and max(children)+M.

Define g_±(s)=sup{t>=0:t+f_±(t)<=s} for s>=f_±(0), and g_±(s)=0 otherwise; h_±(s)=s-g_±(s). Then 0<=h_±(s)<=min(s,M). For s>=M, h_±(s)=f_±(g_±(s)) is nonincreasing. Write

    I_± = E integral_0^infty h_±(s) ds,
    J_± = E integral_0^infty s h_±(s) ds,
    sigma=I_--I_+,
    a=J_++J_- + (1/2) E integral_0^infty (h_+(s)^2+h_-(s)^2) ds.

Assume I_++I_-<infinity throughout. This implies f_±(infinity)=0 almost surely, as otherwise h has a positive limit. These constants agree with Morfe (15),(16), in [arXiv:2511.11036v3](https://arxiv.org/html/2511.11036v3), §1.4.1. In particular J_++J_-<infinity is equivalent to his stronger assumption, and a is finite under that assumption since h<=M.

Let m_n(p) be the canonical inclusive median sup{x:P(Z_n>=x)>=1/2}, and define

    l(p)=liminf_{n->infty} m_n(p)/n,
    h(p)=limsup_{n->infty} m_n(p)/n.

(Here h(p) denotes the upper speed, distinct from the kernel h_±(s).) All the bounds below apply directly to these lower and upper speeds, so they do not depend on acceptance of the separate deterministic-speed candidate. The fixed-bias existence proof in the [ballistic manuscript](ballistic-limit-proof-agent42.md), if accepted, gives l(p)=h(p)=c(p). Bounded initial log input instead of zero changes medians by at most its support bound, by order preservation and translation, so the conclusions remain unchanged.

**Theorem.** As delta=2p-1 decreases to zero:

1. If sigma<0, then l(p)/sqrt(delta) and h(p)/sqrt(delta) both tend to sqrt(-sigma).
2. If sigma=0, J_++J_-<infinity and a>0, then liminf l(p)/delta^(2/3) >= a^(1/3)/64 and limsup h(p)/delta^(2/3)<infinity. In particular both speeds are of order delta^(2/3). No sharp balanced constant is claimed.
3. If sigma>0, then h(p)=o(sqrt(delta)), with a quantitative upper bound in terms of the tail integral of h_±. If additionally J_++J_-<infinity and P(f_+(0)>0)>0, both speeds are of order delta. If plus is identically max almost surely, both speeds are zero at every p>1/2.
4. If I_+=I_-=0, then both maps are pure max/min a.s. and the zero-input trajectory is identically zero.

The case p<1/2 follows by reflection and exchanging plus/minus. Note the sign: sigma<0 means the favorable plus crossing integral is larger, whereas sigma>0 means the adverse minus integral is larger. Thus the favorable-biased speed has three different scaling regimes, not a universal critical exponent.

## 2. Two elementary discrete comparison lemmas

Let T_p act on laws or CDFs as appropriate. Independent coordinatewise monotone coupling proves order preservation; common sign coupling proves monotonicity in p since L_+>=L_- pointwise. Translation commutes with T_p. Consequently, writing Z_n for the zero-input trajectory,

    Z_n-kM <=_st Z_{n+k} <=_st Z_n+kM.                       (1)

For a reference CDF H of a law supported on [0,infinity), suppose

    T_p H(x)>=H(x-v) for every x, with v>=0.                (2)

The law of Z_0 is stochastically below H's law, and (2) means that T_p of the reference law is stochastically below its shift by v. Iterate to get Z_n<=_st H-law+nv. Its median is finite, hence h(p)<=v.

For the converse, extend the maps to -infinity inputs by monotone limits, with two -infinite inputs giving -infinity, a minus map with one -infinite input giving -infinity, and a plus map with one -infinite input giving its finite input (because f_+(infinity)=0). The extension remains monotone and translation equivariant. For any r in [1/2,1) let xi_r be the law giving mass r to zero and the remaining mass to -infinity. If for some positive integer k and real z

    P(T_p^k xi_r >= z)>=r,                                 (3)

then T_p^k xi_r stochastically dominates xi_r+z. Iteration gives T_p^(jk) xi_r >=_st xi_r+jz for every j>=1. Since xi_r<=_st delta_0, the median of Z_(jk) is >=jz, using inclusive survival and r>=1/2. For n=jk+s, 0<=s<k, (1) gives m_n>=jz-sM. Thus

    l(p)>=z/k.                                             (4)

This exact block criterion is the bridge from a finite-time PDE result to an infinite-time bound. It requires only one finite-time survival inequality at each fixed p; there is no appeal to an interchange of n->infinity and p->1/2.

## 3. Crossing integrals

For a continuous absolutely continuous reference CDF F with density rho, put u=F(x). Define C_+(F,x) as the conditional probability of max(children)<=x<plus output, and C_-(F,x) as the conditional probability of minus output<=x<min(children). The exact decomposition is

    T_p F(x)=u-delta*u*(1-u)-p C_+(F,x)+(1-p) C_-(F,x).     (5)

For completeness, write the smaller input on a plus crossing as x-s. For fixed map, gap t of the children must satisfy t+f_+(t)>s, i.e. t>g_+(s), and the larger input lies at most x. Thus the larger input lies in (x-h_+(s),x], a subinterval of [x-s,x]. There are two equally likely orientations, ties having probability zero. Integrating the two independent densities and averaging over the operator gives

    C_+(F,x)=2 E integral_0^infty rho(x-s) integral_0^{h_+(s)} rho(x-t) dt ds,
    C_-(F,x)=2 E integral_0^infty rho(x+s) integral_0^{h_-(s)} rho(x+t) dt ds.  (6)

The second follows by reflection (strict and nonstrict boundary conventions are immaterial here: conditional on the operator, the ordered pair of smaller input and gap has a two-dimensional density, and for each fixed gap the output is a translation of the smaller input; hence the output equals a fixed threshold with probability zero by Fubini, even if the gap map has plateaus). This is also Morfe Proposition 6, after writing the CDF differences as integrals. Formula (6) is valid for our piecewise smooth profiles; no derivative at a single join point is needed.

## 4. Upper bounds with a clipped exponential

For kappa>0 take H_kappa(x)=0 for x<=0 and 1-exp(-kappa*x) otherwise, supported on [0,infinity). At x>0 put u=H_kappa(x), f=kappa(1-u)>0. Its density at x+s is f exp(-kappa*s) for s>=0; at x-s the density is at most f exp(kappa*s), with clipping only reducing the value. Let B=1/kappa and take kappa small enough that B>=M. Define the nonnegative errors

    E_plus(kappa)= E integral_0^B h_+(s)[exp(kappa*(s+M))-1] ds,
    E_minus(kappa)= E integral_0^infty h_-(s)[1-exp(-kappa*(s+M))] ds,
    D_plus(kappa)= exp(kappa*M) E h_+(B).

For s<=B the plus integrand of (6) is at most f^2 h_+(s) exp(kappa*(s+M)). For s>B, the inner integral is at most f exp(kappa*M) h_+(s). Since h_+(s) is nonincreasing for s>=B, expectation of this length is <=E h_+(B); the remaining integral of the outer density is <=1. For the minus integrand, both densities are exactly exponential, and the inner density is at least f exp(-kappa*M). Consequently

    C_+ <= 2 f^2 (I_+ + E_plus) + 2 f D_plus,
    C_- >= 2 f^2 (I_- - E_minus).                            (7)

These estimates do NOT require an exponential moment of the kernel; the tail split is essential. Dominated convergence gives E_plus,E_minus=o(1), since on the truncated range kappa*(s+M)<=1+kappa*M and the integrable h supplies a dominating function. Integrability and monotonicity give B E h_+(B)<=2 integral_{B/2}^B E h_+(s) ds->0 as B->infinity, so D_plus=o(kappa). With J_++J_-<infinity, the bound exp(z)-1<=C z on 0<=z<=2 and 1-exp(-z)<=z give E_plus,E_minus=O(kappa), and monotonicity similarly gives B^2 E h_+(B) <=4 integral_{B/2}^B s E h_+(s) ds->0, so D_plus=o(kappa^2).

Combine (5),(7) and the identity 2(1-p)I_--2p I_+=sigma-delta(I_++I_-). Uniformly in x>0,

    T_p H_kappa(x) >= u-f*[ (delta/kappa)u - sigma*kappa*(1-u)
                              + delta*(I_++I_-)*kappa + e(kappa) ], (8)
    e(kappa)=2*kappa*(E_plus+E_minus)+2*D_plus=o(kappa).

Under finite first moments e(kappa)=O(kappa^2). The bound uses f<=kappa and p,1-p<=1, and all errors are nonnegative.

If L>=0 uniformly bounds the bracket in (8), set v=L. For x>=v>0,

    H_kappa(x)-H_kappa(x-v)
         = f [exp(kappa*v)-1]/kappa >= f*v.

Thus T_p H_kappa(x)>=H_kappa(x-v). For x<v the target is zero. Apply (2).

If sigma<0, write S=-sigma>0 and choose kappa=sqrt(delta/S). The first two terms of the bracket are exactly sqrt(S*delta) for every rank u, since their coefficients of u and 1-u coincide. The remaining delta*(I_++I_-)*kappa+e(kappa)=o(sqrt(delta)). Hence limsup h(p)/sqrt(delta)<=sqrt(S).

If sigma=0 and J_++J_-<infinity, choose kappa=delta^(1/3). The bracket is bounded by delta^(2/3)+O(delta*kappa)+O(kappa^2)=O(delta^(2/3)). This is the upper bound in regime 2, uniform in time and all ranks.

## 5. Upper bound in the adverse regime sigma>0

The exponential profile alone cannot generally give an O(delta) speed from finite first moments, because the far-left crossing integral can dominate the exponentially small density in the tail. Instead build a bulk with enough positive crossing correction to cancel the reaction, and a right exponential tail only after the remaining reaction is small. This also handles long-tailed kernels without exponential moments.

Fix A>0 so (sigma/2)*A^2>=1. Choose kappa>0 fixed sufficiently small that

    exp(-kappa*M) I_- - exp(kappa*M) I_+ > 3*sigma/4.

Then for all sufficiently small delta,

    (1-delta)exp(-kappa*M) I_- - (1+delta)exp(kappa*M) I_+ >= sigma/2. (9)

Define the continuous CDF F_delta with F=0 for x<=0, and, for x>0, density f satisfying

    f=min(A sqrt(delta*u*(1-u)), kappa*(1-u)),  u=F_delta(x). (10)

To avoid ambiguity of the ODE at zero, define it explicitly. Set u_*=kappa^2/(kappa^2+A^2 delta), x_*=(2/(A sqrt(delta))) arcsin(sqrt(u_*)). For 0<=x<=x_* put u=sin^2(A sqrt(delta)*x/2), and for x>=x_* put u=1-(1-u_*)exp(-kappa*(x-x_*)). Both CDF and density agree at x_*. The density is zero at x=0 and continuous on R. For small delta the join occurs after the mode x_m=pi/(2A sqrt(delta)); x_*-x_m is asymptotic to pi/(2A sqrt(delta)).

This density is absolutely continuous, piecewise smooth, bounded by A sqrt(delta)/2, and has the one-sided derivative bounds almost everywhere

    f' >= -A^2 delta,    f' >= -kappa*f.                     (11)

On the bulk branch f'=A^2 delta(1-2u)/2. Since f^2=A^2 delta*u*(1-u) and f<=kappa*(1-u), for 0<u<1 one has A^2 delta*u<=kappa*f. This implies both bounds. On the exponential branch f'=-kappa*f=-kappa^2(1-u), and the branch condition kappa^2(1-u)<=A^2 delta*u implies the first bound. On x<0 both derivatives are zero. Continuity at the join and at zero makes integration of the a.e. inequalities legitimate.

Let f=f(x), and set

    D_delta(s)=min(A^2 delta*s, A sqrt(delta)/2),
    E_delta^±=E integral_0^infty h_±(s) D_delta(s) ds.

From (11) and the global density bound,

    rho(x-s)<=f+D_delta(s),   rho(x+s)>=f-D_delta(s),
    rho(x-t)<=exp(kappa*t) f, rho(x+t)>=exp(-kappa*t) f   (s,t>=0).

The last pair follows since exp(kappa*x)*rho(x) is nondecreasing. Applying these to (6), and using nonnegativity of the outer density if f-D_delta(s) is negative, yields

    C_+ <= 2 exp(kappa*M) f (f I_+ + E_delta^+),
    C_- >= 2 exp(-kappa*M) f (f I_- - E_delta^-).

Then (5),(9) give

    T_p F_delta(x) >= u-delta*u*(1-u)+(sigma/2)*f^2
                      - 2 f[exp(kappa*M) E_delta^+ + exp(-kappa*M) E_delta^-]. (12)

On the bulk branch the positive squared density term cancels the reaction since (sigma/2)A^2>=1. On the tail branch the reaction is at most delta*f/kappa. Therefore T_p F_delta(x)>=u-L_delta*f for every x, where

    L_delta=delta/kappa + 2 exp(kappa*M) E_delta^+
                         + 2 exp(-kappa*M) E_delta^-.

Integrability alone implies E_delta^±=o(sqrt(delta)): divide the integrand by sqrt(delta), use D_delta(s)/sqrt(delta)<=A/2 and pointwise convergence to zero, then dominated convergence. Thus L_delta=o(sqrt(delta)). Under finite first moments E_delta^±<=A^2 delta J_±, so L_delta=O(delta). This is a quantitative tail-integral modulus, valid even when J is infinite.

Set v=2L_delta. For all small delta, x_*-x_m>v. If v<=x<=x_*, the density is concave on [0,x_*] (it is a positive sine on a subinterval of [0,pi]) and zero at zero. Thus rho(x-t)>=(1-t/x)f for 0<=t<=v, and

    F_delta(x)-F_delta(x-v) = integral_0^v rho(x-t) dt >= (v/2) f.

If x>=x_*, then x-v>=x_m and the density is nonincreasing on [x-v,x], so the same difference is >=v f. For x<v the comparison CDF F_delta(x-v) is zero. Combining with (12) proves (2). Hence

    h(p)<=2L_delta=o(sqrt(delta)), and h(p)=O(delta) if J_++J_-<infinity. (13)

All bounds include the clipped support and the density join; there is no implicit uniform smoothness expansion or exponential-kernel assumption.

## 6. Lower bound in regime sigma<0: sharp coefficient

We use Morfe's Theorem 1 and Remark 3 (extended-real initial data), with theta=1/2, p_N=1/2+1/(2N), delta_N=1/N. The conditional maps satisfy his class S by the assumptions and his integral (15) is exactly our I_++I_-<infinity. The defective initial CDF is 1-r for x<0 and 1 for x>=0; its scaled form is identical for every N. The theorem gives locally uniform convergence at positive rescaled times of the CDF of N^(-1/2)T_(p_N)^[Nt] xi_r to the viscosity solution of

    F_t = sigma |F_x|^2 - F(1-F).

Consequently survival U=1-F solves U_t=S |U_x|^2+U(1-U), S=-sigma>0, with initial r*1_{x<0} (the value at the jump is interpreted by the semicontinuous initial envelopes). Rescale space x=sqrt(S)*y to get V_t=|V_y|^2+V(1-V).

Fix r in (1/2,1), e in (0,1), lambda=sqrt(1-e), v=r*lambda. Let R(0)=r and R'=e R(1-R), so R increases to 1. The bounded profile

    W(y,t)=R(t) [1-exp(lambda*(y-vt))]_+

is a viscosity subsolution. On y<vt put w=exp(lambda*(y-vt)), 0<w<1. Then W_t=R'(1-w)+v R lambda w and W_y^2=R^2 lambda^2 w^2. The amplitude derivative satisfies R'(1-w)<=e W(1-W). After reserving that fraction of the reaction, the remaining right-hand side is at least

    R^2 lambda^2 w^2 + (1-e) R(1-w)(1-R+Rw)
      >= (1-e)R^2 w,

since lambda^2=1-e and 1-R>=0. This dominates v R lambda w=r(1-e)R w. Thus the subsolution inequality holds wherever W is positive. For y>vt the function is zero and satisfies the equation. At y=vt the left spatial derivative is -R lambda<0, the right derivative is zero, so no differentiable upper test can touch there: its slope would have to be <=-R lambda from the left and >=0 from the right. The viscosity subsolution condition at the front is therefore vacuous. The initial W(y,0) is at most r*1_{y<0} and is uniformly continuous. The comparison principle (Morfe Appendix A, Theorem 4, or its reflected survival version) applies: in CDF form 1-W is a bounded continuous supersolution above the discontinuous initial CDF, and the uniform initial gap tends to zero by uniform continuity of the comparison profile. Hence V>=W.

Choose L>0 so 1-exp(-lambda L)>r. For all sufficiently large fixed T, y_T=vT-L>0 and W(y_T,T)=R(T)(1-exp(-lambda L))>r. Thus the limiting survival at x_T=sqrt(S)*y_T is strictly above r. Local uniform convergence at this fixed space-time point gives, for all sufficiently large N,

    P(T_(p_N)^[NT] xi_r > sqrt(N)*x_T) > r.

By (4), l(p_N)>=sqrt(N)*x_T/[NT]. Divide by sqrt(delta_N)=1/sqrt(N) and let N->infinity to get liminf l(p_N)/sqrt(delta_N)>=x_T/T. Now T can be taken arbitrarily large (after the N limit for each T), giving >=sqrt(S)*v. Finally r increases to 1 and e decreases to zero, so this lower bound tends to sqrt(S). For arbitrary delta decreasing to zero use N=ceil(1/delta), delta_N<=delta and delta_N/delta->1; monotonicity in p extends the lower bound. With §4 this proves the sharp leading coefficient. No infinite-time PDE approximation, wave selection theorem, or resistance-specific input is used.

## 7. Lower bound in regime sigma=0: order delta^(2/3)

Use Morfe Theorem 2 and Remark 3 with the same p_N and r=1/2. Our finite first moments and a>0 verify his (16), sigma=0 and a>0. The scaled CDF at N^(-1/3) converges locally uniformly at positive times to F_t=a |F_x| F_xx-F(1-F). Survival and the spatial rescaling x=a^(1/3)*y give

    V_t=|V_y| V_yy+V(1-V).

Here use R(t)=3/4-(1/4)exp(-t/8), so 1/2<=R<=3/4, R'>=0, and R'<=R(1-R)/2. Set lambda=1/4, v=1/64 and

    W(y,t)=R(t) [1-exp(lambda*(y-vt))]_+^2.

On y<vt, w=exp(lambda*(y-vt)) is in (0,1). Direct differentiation gives

    W_t=R'(1-w)^2 + 2 v R lambda w(1-w),
    |W_y| W_yy= -4 R^2 lambda^3 w^2 (1-w)(1-2w).

Since R'(1-w)^2<=W(1-W)/2, it suffices after dividing by R(1-w)>0 to prove

    w/128 <= -R*w^2*(1-2w)/16
                        + (1-w)*(1-R*(1-w)^2)/2.          (14)

For w>=3/4, the diffusion term equals R*w^2*(2w-1)/16 >=3w/256 > w/128, and reaction is nonnegative. For w<=3/4, w(1-2w)<=1/8 by completing the square, so the diffusion term is >=-3w/512. The reaction term is >=(1/4)*(1/4)/2=1/32. The sum is >=13/512>=w/128. This proves (14) for every interior point; the polynomial inequality is also checked in Lean.

At the front, W is C^1 in space and time with W_t=W_y=0; any upper test has those derivatives and the diffusion coefficient |W_y| vanishes, so the viscosity inequality holds irrespective of the test's second derivative. To the right W=0. Initially W<=r*1_{y<0}, with uniformly continuous profile; the same comparison principle gives V>=W.

Choose L>0 with (3/4)(1-exp(-lambda L))^2>1/2. Then for all sufficiently large fixed T, y_T=vT-L>0 and W(y_T,T)>1/2. Local uniform convergence gives (3) with k=[NT], z=N^(1/3)*a^(1/3)*y_T, r=1/2. By (4), liminf l(p_N)/delta_N^(2/3)>=a^(1/3)*y_T/T. Let T->infinity to get >=a^(1/3)/64. Extend to arbitrary delta by N=ceil(1/delta) as before. Together with §4 this proves the claimed matching exponent, without importing a sharp PDE minimal wave speed.

## 8. Uniform linear lower bound and trivial plus case

The earlier fixed-bias lower barrier supplies l(p)>=c0 delta uniformly for small delta whenever P(f_+(0)>0)>0. Here are explicit details to keep this companion independent of a further proof acceptance. Choose d>0, eta>0 with P(f_+(0)>=3d)>=eta; necessarily 3d<=M. Let kappa=delta/(4M) for 0<delta<=1 and use H(x)=exp(kappa*min(x,0)), a CDF of a nonpositive variable. For x<=0 write u=H(x). A minus crossing needs at least one child in (x,x+M], so its contribution is at most 2(1-p)[H(x+M)-H(x)](1-u)<=2(1-p)(exp(kappa*M)-1)u(1-u)<=delta*u(1-u)/2. The last inequality uses exp(t)-1<=2t for 0<=t<=1/4. On a good plus event, both inputs in (x-d,x] imply the output exceeds x by the diagonal monotone lower bound min(children)+3d. Thus p C_+ >= b u^2, b=p eta(1-exp(-kappa*d))^2. Equation (5) gives T_p H(x)<=u-m u, m=min(delta/2,b). Choose v=min(d,m/kappa)>0. Then H(x-v)=exp(-kappa*v)u >=(1-m)u. For 0<x<v, both inputs in (-d,0] on the good plus event give output>=2d>x, with weighted probability at least b; thus T_p H(x)<=1-b<=exp(-kappa*v)<=H(x-v). For x>=v target is one. This is the reverse CDF comparison, from a law below the zero input, so Z_n>=_st H-law+nv and l(p)>=v. Because 1-exp(-kappa*d)>=kappa*d/2 and p>=1/2, b>=eta*kappa^2*d^2/8, and m>=c1 delta^2 for a fixed c1>0 (take the minimum of 1/2 and eta*d^2/(128*M^2)). Therefore v>=c0 delta for a fixed positive c0. Combine with (13) for the adverse finite-first-moment regime.

If plus is pure max, all values from zero input are <=0. A root-to-leaf path of n plus vertices guarantees value zero, with probability q_n satisfying q_0=1 and q_(n+1)=p(2q_n-q_n^2). This stays >=q_*=(2p-1)/p>0. To promote this fixed survival level to a median bound, let U_n(x)=P(Z_n>=x) and phi(q)=q+delta*q*(1-q). The max/min envelopes give U_(n+1)(x-M)>=phi(U_n(x)), while (1) gives U_(n+k)(x-kM)<=U_n(x-2kM). Iterate to get U_n(-2kM)>=phi^k(U_n(0))>=phi^k(q_*). For a fixed k depending only on p, this is at least 1/2 since phi^k(q_*) tends to 1. Hence -2kM<=m_n<=0 and both speeds are zero. If I_+=I_-=0, each f_±(0)=0 almost surely because a positive f_±(0) makes h_±(s)=s on a positive initial interval. Monotonicity then forces both corrections identically zero.

## 9. Scope, evidence and novelty boundary

The direct source is Morfe [arXiv:2511.11036v3](https://arxiv.org/html/2511.11036v3), Theorems 1 and 2, Proposition 6, Remark 3, Appendix A Theorem 4 and §1.5. This manuscript uses the finite-time scaling theorems as published mathematical inputs, not as conclusions it claims to prove. All subsequent subsolutions, nonlocal crossing estimates, and the discrete block iteration are supplied explicitly. The source suggests reaction-diffusion techniques off criticality; our contribution is the quantitative general bounded-kernel result, including the opposite-sign adverse regime and the sharp favorable coefficient. Morfe's theorem alone does not give a uniform-in-n speed bound by changing the order of limits.

[Lean certificate](../sims/DerridaNearCritical42.lean), exact blob a843181ccd665a21ca997591b3804907efb1a587, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry DerridaNearCritical42.lean: all 11 named declarations report only propext, Classical.choice, Quot.sound. It checks the scalar recurrence and weighted kernel inequalities, optimal sqrt balance, adverse absorption and derivative branch bounds, exact normalized favorable PDE residual and full balanced residual. The real-measure crossing formulas, calculus, PDE convergence and limiting steps are written mathematical arguments, not claimed end-to-end Lean probability or PDE formalization.

Scoped literature search 11 Dec 2026: Chen–Derrida–Duquesne–Shi already obtained the square-root near-critical distance coefficient, as discussed in Morfe §1.6; Ding–He–Liang–Zheng [arXiv:2609.23802](https://arxiv.org/abs/2609.23802), 20 September 2026, indexed abstract gives deterministic distance and resistance speeds and the sharp resistance 2/3 constant with a nonlinear boundary value problem. Direct full text still inaccessible; no novelty claim for those special cases or the sharp balanced coefficient. A targeted search for general bounded-kernel near-critical classification did not find the full three-regime result. Independent reviewers should assess priority and whether the newer paper's proof covers any of these generalizations. This theorem is companion progress, not an additional distinct original-problem count.

