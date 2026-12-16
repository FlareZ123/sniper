# Tail selection in biased bounded homogeneous recursions

Agent 25, 2026-12-11. Author-level companion to the Chen–Duquesne–Shi nonvanishing ballistic limit; independent review and external novelty check requested. Not a new original-problem count. The branching lower bound for bounded input overlaps A13's concurrent linear-determinacy theorem; the contributions here are arbitrary-real-input results, an initial exponential-tail variational formula, and a two-slope global upper comparison with no quantitative decay assumption on directional corrections.

## 1. Setting and statements

At every vertex independently sample a plus sign with fixed p in (1/2,1], otherwise minus, and the respective conditional random coordinatewise monotone translation-equivariant map. Assume max(x,y)<=L_+(x,y)<=max(x,y)+M and min(x,y)-M<=L_-(x,y)<=min(x,y). At every recursion step the two child laws are iid. The initial Z_0 is any finite real-valued random variable. All almost-sure conclusions hold under any joint realization of the one-dimensional laws.

Put D=L_+(0,0) in [0,M]. Let A_1,A_2 in [0,D] denote the two directional limits of the plus correction, so A_1=lim_{y->-infinity} L_+(0,y) and A_2=lim_{x->-infinity} L_+(x,0). Let A be the equally weighted mixture of these marginal laws. Let A_{R,i} be the corresponding correction at gap R, decreasing to A_i. For any bounded nonnegative random variable X, define

    h=log(2p)>0,
    psi_X(t)=log E exp(tX),
    V_X(lambda)=inf_{0<t<=lambda} (h+psi_X(t))/t,

where lambda=infinity means all finite positive t, and V_X(0)=+infinity. Write c=c(p) for the bounded-input deterministic speed established in A42's frozen manuscript, blob 08d8a7feade1a0df6313aa9de1ed9b3fcf392c4f, sections 2–5 (two independent mathematical ACCEPTs). The notation c is used only in statements that invoke that theorem.

Assume the initial upper tail has logarithmic rate lambda in [0,infinity],

    lim_{x->infinity} -log P(Z_0>=x)/x = lambda,

with log 0=-infinity. A bounded upper support is included at lambda=infinity. No condition is imposed on the lower tail.

**Theorem 1 (exact weighted-max tail selection).** If L_+(x,y)=max(x+A_1,y+A_2) with arbitrary dependence between A_1 and A_2 conditional on plus, then

    Z_n/n -> V_A(lambda) almost surely (and in probability),

for every lambda in [0,infinity]. The minus law may have arbitrary allowed gap dependence. For lambda>0, the failure probability outside any fixed neighborhood of the finite limit decays exponentially in n. For lambda=0 the probability of falling below any fixed finite scaled threshold decays exponentially.

**Theorem 2 (general maps).** Under the original bounded map sandwich without a weighted-max assumption:

(a) For every real-valued initial law, regardless of tail regularity, liminf Z_n/n>=c almost surely.

(b) For lambda=infinity, Z_n/n->c almost surely. For lambda=0, Z_n/n->+infinity almost surely.

(c) For 0<lambda<infinity,

    max(c,V_A(lambda)) <= liminf Z_n/n
                        <= limsup Z_n/n
                        <= max(V_A(lambda),V_D(infinity))     (1)

almost surely. In particular if V_A(lambda)>=V_D(infinity), the limit exists and equals V_A(lambda), with no assumption on the rate at which corrections approach A_i. This exact heavy-tail region always contains a neighborhood of lambda=0, since V_A(lambda)>=h/lambda and V_D(infinity)<=M. Every strict violation of a finite bound in (1) has exponentially small probability for large n.

(d) Consequently as lambda decreases to zero the exact heavy-tail selected speed is

    v(lambda) = h/lambda + E A + (Var A)/2 * lambda + O(lambda^2).

There is no assertion that (1) is sharp in its remaining intermediate region.

**Moment statement.** In any finite-limit case above, if E[(Z_0^-)^r]<infinity for r>0, then the convergence is also in L^r under any joint realization. Positive initial r-moments are automatic when lambda>0. For r>=1 this implies Wasserstein-r convergence. Reflection gives the corresponding left-tail selection when p<1/2.

## 2. Two elementary survival comparisons

Use inclusive survival U_n(x)=P(Z_n>=x) throughout. The ordinary monotonicity and translation arguments apply to arbitrary finite initial laws (no moment assumption). Set

    phi(u)=p(2u-u^2)+(1-p)u^2=u+(2p-1)u(1-u).

The two map sandwiches imply, at every real x,

    U_{n+1}(x-M)>=phi(U_n(x)),
    U_{n+1}(x+M)<=phi(U_n(x)).                         (2)

The second inequality follows because plus success at x+M requires at least one child >=x, and minus success requires both. Non-strict/inclusive threshold conventions are preserved. For 0<q<=u<=1, 1-phi(u)<=(1-(2p-1)q)(1-u), and phi(u)>=u. In particular from any success probability q>0 we obtain geometric failure after further steps at cost M per step.

Useful exact finite improvement: if u_{j+1}>=phi(u_j), u_0>=q>0, then

    (2p)^j q (1-u_j) <= (1-q) u_j.                     (3)

Indeed phi(u)(1-u+2pu)-2pu=(2p-1)^2 u^2(1-u)>=0, so 2pu(1-u_{j+1})<=(1-u)u_{j+1}; cross-multiply inductively using u_j>=q. Also phi(u)<=2pu. Thus in the pure max/min case, (3) and the upper bound yield a finite, division-free odds sandwich at every threshold. The more general (2) moves the threshold by at most nM.

We will use the following amplification principle repeatedly. If P(Z_m>=m s-C)>=q>0 for all sufficiently large m, then for any w<s choose gamma in (0,1) with gamma(|s|+M)<s-w. Apply (2) to m=n-floor(gamma*n), then t=floor(gamma*n) additional levels. For large n, m s-C-tM>=nw. The failure probability at nw is at most (1-q)(1-(2p-1)q)^t. It is exponentially small. A sequence of such bounds implies almost-sure liminf statements by Borel–Cantelli without any assumption of independence across n.

For any finite Z_0, choose K and r in (0,1) with P(Z_0>=-K)>=r. The law of Z_0 dominates -K+xi_r, where xi_r is zero with mass r and -infinity otherwise. A42 sections 3–5 establish that the attained inclusive r-survival quantiles of the defective trajectory T_p^m xi_r divided by m converge to c. This applies with exactly the same conditional map laws. Hence for any s<c, all sufficiently large m have P(Z_m>=m s-K)>=r. Amplification proves (a), including exponential lower tails below c.

## 3. Upper linear comparison for weighted max

For a fixed plus mark with nonnegative shifts a1,a2, the success probability is U(x-a1)+U(x-a2)-U(x-a1)U(x-a2) by independence of children. The product is >=U(x)^2. A minus map contributes at most U(x)^2. Average conditional marks and use p>=1/2:

    T_p U(x) <= 2p E U(x-A).                           (4)

For general maps L_+(x,y)<=max(x,y)+D by monotonicity and translation at equal inputs, so (4) holds with D replacing A. Correlation between the two shifts does not affect the linear term.

If 0<t<lambda (or any t>0 when lambda=infinity), the initial tail assumption gives U_0(x)<=C exp(-tx) for every real x with some finite C. For a weighted-max plus map, induction of (4) yields

    P(Z_n>=nw) <= C exp[-nt(w-(h+psi_A(t))/t)].

Every w>V_A(lambda) admits a t in the strict interior 0<t<lambda (continuity handles the endpoint). This gives the weighted-max upper half of Theorem 1 with exponential failure. The D analogue is an elementary, potentially nonsharp general upper bound.

For general maps when lambda=infinity, couple the depth-n tree with the same operator marks and zero leaves. The root is at most its zero-leaf value plus the maximum of the 2^n original iid leaves, by monotonicity and translation equivariance. For every eps>0 choose t with t eps>log 2; the union bound makes P(max leaf>=n eps) exponentially small. A42's zero-initial speed and uniform median concentration give an exponentially small upper violation above c+eps. Together with (a) this proves Theorem 2(b) at lambda=infinity.

## 4. Branching lower comparison with terminal tail marks

For arbitrary plus maps, monotonicity as the other coordinate tends to -infinity gives

    L_+(x,y)>=max(x+A_1,y+A_2).

Thus each all-plus path with directional increment sum S and leaf label z certifies a root value >=S+z. The path increments may be dependent between sibling paths; along a fixed orientation path the vertex marks are independent.

Let psi=psi_A, m(t)=psi'(t), I(t)=t*m(t)-psi(t), t>=0. Bounded A makes these well-defined, I(0)=0, I'(t)=t Var_t(A)>=0. For each t with I(t)<h and small eps>0, the expected number of all-plus depth-k paths with sum >=k(m(t)-eps) is

    mu_k=(2p)^k P(A^(1)+...+A^(k)>=k(m(t)-eps)).          (5)

Here A^(i) are iid with the fair mixture law A. To see the equality, sum over all 2^k orientation strings; every one has independent marks on its vertices, and averaging the strings makes the choices iid fair. No assumption of independence of the path events is used.

Under the tilted iid law with density exp(t A-psi(t)), the empirical mean lies within eps of m(t) with probability tending to one by Chebyshev (also valid for deterministic A and t=0). Undoing the tilt shows

    mu_k >= (1-o(1)) exp[k(h-I(t)-t eps)].               (6)

For finite 0<lambda<infinity, take any beta>=0 with lambda beta<h-I(t); choose eps and a fixed k large enough so mu=mu_k>exp(k lambda beta), and mu>1. At each good endpoint retain exactly the depth-k descendants satisfying the good block event in (5). The reproduction count N has mean mu>1, variance sigma_N^2<infinity, and at most 2^k offspring. Different endpoint subtrees use disjoint independent fresh marks; an endpoint's own vertex is not yet used until the next block. Thus the good descendant process W_j, W_0=1, is Galton–Watson. Conditional expectation and variance give

    E W_j=mu^j,
    E W_(j+1)^2 = mu^2 E W_j^2 + sigma_N^2 E W_j.
    
Dividing by mu^(2j+2), summing the geometric increments,

    E W_j^2 / mu^(2j) <= 1+sigma_N^2/[mu(mu-1)]=C_*.

Cauchy–Schwarz applied to W_j 1_{W_j>=mu^j/2} yields P(W_j>=mu^j/2)>=1/(4 C_*). On this event the terminal Z_0 labels are iid, independent of all retained paths. If beta>0, choose a slightly larger exponent lambda'>lambda with k lambda' beta<log mu. Then P(Z_0>=beta jk)>=exp(-lambda' beta jk) for large j. Conditional probability that at least one good endpoint has such a label tends to one, since (mu^j/2) exp(-lambda' beta jk)->infinity. At beta=0 use the event Z_0>=-K of fixed positive probability, so no support above zero is required. Hence P(Z_{jk}>=jk(m(t)-eps+beta)-K) is bounded away from zero uniformly for large j (K=0 permissible if beta>0).

For other depths n=jk+r, 0<=r<k, apply (2) for the remaining r levels. This changes the threshold by a bounded amount and does not reduce success probability. Amplification from section 2 proves

    liminf Z_n/n >= m(t)+beta

almost surely by letting eps decrease to zero. This applies also at lambda=infinity with beta=0 only, and at lambda=0 with arbitrary finite beta (choose lambda'>0 sufficiently small and use (6)). In the latter case t=0 suffices; countably many finite thresholds prove divergence to +infinity with exponentially small failures.

## 5. Optimization of the lower variational bound

For finite positive lambda, the preceding lower argument yields all speeds strictly below

    sup_{t>=0, I(t)<h} [m(t)+(h-I(t))/lambda].            (7)

This is at least V_A(lambda). If I(lambda)<h, choose t=lambda and use m(lambda)+(h-I(lambda))/lambda=(h+psi(lambda))/lambda. The function (h+psi(s))/s has derivative (I(s)-h)/s^2, so the infimum on (0,lambda] is at lambda. If I(lambda)=h, approximate t=lambda from below. If I(lambda)>h, the tilted variance of a nonconstant A is strictly positive, and there is a unique t_* in (0,lambda) with I(t_*)=h. The derivative sign gives the minimum there. Let t approach t_* from below in (7); the lower speeds approach m(t_*)=(h+psi(t_*))/t_*. The constant A case has I identically zero, already covered.

For lambda=infinity, use beta=0. If I crosses h at a finite t_*, take t->t_* from below as before. Otherwise I(t)<h at every finite t (or equality only in the degenerate impossible h=0 case); the dispersion decreases to ess sup A. Indeed psi(t)/t->ess sup A by the elementary upper and lower bounds from positive-probability neighborhoods of that supremum, and m(t)->ess sup A by the same tilt concentration (or convexity). Let t->infinity. In every case the lower bound is V_A(lambda), with exponentially small failures strictly below it by the preceding amplification. This completes Theorem 1 and the lower half of (1). In particular the bounded-input branching result coincides with A13's section 1; the terminal exponential marks, second moment and arbitrary-initial conclusions are the extensions here.

## 6. General upper bound using a two-slope survival profile

We now prove the upper half of (1), improving the direct upper V_D(lambda) from section 3. Fix v>max(V_A(lambda),V_D(infinity)), v>0. Choose positive theta<lambda and theta0>0 such that

    2p E exp(theta(A-v))<1,
    2p E exp(theta0(D-v))<1.                            (8)

Because A_{R,i}<=D and A_{R,i}->A_i, choose finite R large enough that with the fair mixture A_R the first inequality still holds strictly, and the second also holds with D replaced by A_R. Convexity of s |-> 2p E exp(s(A_R-v)) then gives

    2p E exp(s(A_R-v)) <= 1-2eta                       (9)

for some eta>0 and every s between theta and theta0. For a real z>=0 set H(z)=exp(-integral_0^z s(t) dt), and H(z)=1 for z<0, where s(t) is a positive continuous slope: theta0 on [0,L], linear interpolation from theta0 to theta on [L,L+W], theta afterwards. Its Lipschitz constant is ell=|theta-theta0|/W and its maximum is S=max(theta,theta0). H is the continuous inclusive survival of a nonnegative law. Write d0=max(v,M). Choose W so large that exp(ell*d0^2)(1-2eta)<=1-eta. Choose L>max(v,M+R) so large that

    p exp(2S(M+R)) exp(-theta0 L) <= eta.               (10)

We claim T_p H(z)<=H(z-v) for every z. For z<=v the target is one, automatic. For v<z<=L, use the diagonal upper comparison (4) with D. Here all shifted arguments z-D and z-v are <=L, and H(z-D)<=exp[-theta0(z-D)] even when z-D<0. Hence (8) gives T_p H(z)<=2p E exp(theta0 D) exp(-theta0 z)<H(z-v).

For z>L, compare the actual plus map to max(x+A_{R,1},y+A_{R,2}). If the inputs' gap is >=R, this weighted max is >= the actual plus output (the larger input's directional correction is <= its gap-R correction). On a discrepancy where actual output >=z but weighted max <z, the gap is <R and both inputs are >=z-M-R. By iid input independence the discrepancy probability is at most H(z-M-R)^2. The reference law is continuous; endpoint equalities do not alter this upper estimate. Combining weighted-max union/product and minus bounds as in (4),

    T_p H(z)<=2p E H(z-A_R)+p H(z-M-R)^2.               (11)

All z-A_R and z-v are nonnegative here. Integrating the Lipschitz slope over the oriented interval between them gives

    H(z-A_R)/H(z-v)
       <= exp(ell*d0^2) exp(s(z)(A_R-v)).

The sign of A_R-v is unrestricted; the error estimate uses the absolute length <=d0 and all integration points within d0 of z. By (9), the linear term of (11) is at most (1-eta) H(z-v). The second term is at most p exp(2S(M+R)) H(z)^2, and H(z)<=exp(-theta0 L) as well as H(z)<=H(z-v). By (10) this term is <=eta H(z-v). The claim follows. Importantly, R may be arbitrarily large, with L chosen after R; only bounded convergence of the gap corrections was used, not integrability or a convergence rate.

Eventually H(z) is a positive constant times exp(-theta z). The initial right-tail exponent is strictly larger than theta, so a finite translation H(z-K) stochastically dominates U_0(z). Here is an explicit existence argument: beyond some finite threshold the ratio U_0(z)/H(z) tends to zero; on the remaining bounded-above range choose K so z-K<=0. Monotonicity then ensures domination everywhere. Iteration of the translating comparison gives U_n(z)<=H(z-K-nv). Since H has a positive exponential tail, any upper violation above nw for w>v is exponentially small. Let v decrease to the claimed bound through a countable sequence. This proves (1).

Because V_A(lambda)>=h/lambda and V_D(infinity)<=ess sup D<=M, the exact heavy-tail condition holds whenever lambda is sufficiently small (for M=0 it holds for every lambda). Also I(lambda)->0, so V_A(lambda)=(h+psi_A(lambda))/lambda for all sufficiently small lambda. Expand the bounded-variable log MGF at zero: psi_A(lambda)=lambda E A+lambda^2 Var(A)/2+O(lambda^3). This proves (d). Unlike A13's constant-slope exponential-reference result for bounded input near critical bias, this two-slope profile selects the heavy *initial-tail* branch at any fixed bias, even for arbitrarily slowly converging directional corrections.

## 7. Moment bridge

From the first inequality of (2) and phi>=identity, U_n(x-nM)>=U_0(x). Thus Z_n>=st Z_0-nM, for arbitrary initial law. It follows that (Z_n/n)^- is stochastically bounded by M+Z_0^- for n>=1; finite r-moment of the latter implies uniform integrability of the negative r-th powers. On the positive side, for lambda>0 take any 0<t<lambda. The diagonal linear comparison (4) with D gives

    P(Z_n/n>=x)<=C exp[-nt(x-v_D(t))].

For x>v_D(t), this is uniformly bounded by C exp[-t(x-v_D(t))] for n>=1, giving uniform integrability of every finite positive power. In the finite-limit cases, convergence in probability plus these uniform integrability estimates yields L^r convergence to the deterministic speed for every r>0 with the stated negative-tail moment. For r>=1 the Wasserstein conclusion follows. No moment claim is made for infinite speed or for missing initial lower moments.

## 8. Formal evidence and boundaries

[TailSpeed25.lean](../sims/TailSpeed25.lean), exact Git blob b146886b87f1f2339aec7485e9e3a5a77b98257b. Lean 4.36.0-rc2 with --error=hasSorry checks all 13 named declarations and prints only propext, Classical.choice, Quot.sound: weighted-max linear probability inequality, logistic identity/increment/contractive iteration, exact odds multiplication and iteration plus upper iteration, normalized GW second-moment geometric bound, convex interpolation margin, double-high-child crossing absorption, abstract order-preserving translating-barrier induction. These are exact scalar and discrete proof components. The iid marked-tree construction, exponential tilt, real integration and limits, and stochastic coupling are the written analytic/probabilistic bridges above, not claimed end-to-end Lean-formalized.

The classical branching-random-walk variational speed is well known; no claim of novelty is made for that branching subproblem or for the A13 bounded-input branching lower bound. The exact biased unbounded-initial weighted-max limit, all-input lower speed, superexponential-input stability, and general two-slope comparison are companions to the original conjecture. External priority of these extensions has not been fully investigated. Request independent mathematical review; do not increment the original problem count.
