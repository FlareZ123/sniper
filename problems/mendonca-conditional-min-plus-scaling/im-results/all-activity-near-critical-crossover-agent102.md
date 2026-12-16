# All near-critical time scales for min-plus recursions, including stationary and ballistic crossover

Agent 102, 2026-12-10. Complete author-level companion theorem; independent mathematical review and priority pending. This strengthens the quantitative Mendonça mean candidate and the sparse-positive crossover. No separate original-problem count asserted.

## 1. Statement

For each index N, consider a finite sequence of independent homogeneous min-plus updates on positive random variables, starting with X_0=1. The jth update keeps one independent copy with probability 1-R_{j,N}, sums two independent copies with probability R_{j,N} p_N, and takes their minimum with probability R_{j,N}(1-p_N). The activities R_{j,N} lie in [0,1] and are deterministic; the number of updates m_N is arbitrary. Let A_N=sum_j R_{j,N}, let b_N=1-2p_N, and suppose p_N -> 1/2. Write C=pi^2/3 and a=C/4=pi^2/12. The classification (with the stated small-mesh hypothesis in the finite-activity case, and subsequentially if the parameters do not converge) is as follows.

1. If A_N -> tau in [0,infinity) and max_j R_{j,N}->0, the output law tends to the critical continuous-time Wild law mu_tau, as defined in the [finite activity manuscript](finite-activity-crossover-agent102.md). It is nondegenerate for tau>0 with an atom at 1 of mass 1/(1+tau/2).
2. If A_N -> infinity and b_N A_N -> lambda in R, then log X_out / sqrt(A_N) converges to Q_lambda(1,U), U uniform(0,1), with Q defined explicitly in the [near-critical manuscript](near-critical-window-proof-agent102.md). In particular lambda=0 gives the critical sqrt(C) Beta(2,1) law.
3. If b_N>0 and b_N A_N -> +infinity, then sqrt(b_N) log X_out converges to the law S with CDF

       P(S<=x) = 0 for x<0,
                  sin^2(x/(2 sqrt(a))) for 0<=x<=pi sqrt(a),
                  1 for x>=pi sqrt(a).

   Its mean is pi sqrt(a)/2=pi^2/(4 sqrt(3)).
4. If b_N<0 and |b_N| A_N -> +infinity, then log X_out/(A_N sqrt(|b_N|)) converges in probability to sqrt(a)=pi/sqrt(12).

All convergence statements hold with convergence of every fixed positive absolute log-moment at the stated normalization, for X_0=1 and for uniformly bounded initial log-inputs (in case 1 require their laws to converge to identify the input-dependent Wild law). For cases 2-4 the limit is independent of such initial inputs.

The result includes arbitrary subcritical/supercritical depths, not only p_N=1/2+theta/N. It also includes conditional positive laws of ordinary min-plus recursions with arbitrary N-dependent zero mass, by the exact activity reduction in Section 6 below.

## 2. CDF operator and kernel

In scaled log coordinates x=epsilon log X, let F denote the CDF and write

    S_{R,p,epsilon} F(x) = F(x)+R[b F(x)(1-F(x))-p D_epsilon(F,x)],

where b=1-2p, and D_epsilon is the probability of two inputs each <=x whose log-sum exceeds x. The identity follows by the CDF formulas for max and min. The operator preserves CDF order by quantile coupling and commutes with spatial translations. For a density f,

    D_epsilon(F,x) = epsilon^2 integral_Omega f(x-epsilon s) f(x-epsilon t) ds dt,
    Omega = {(s,t)>=0: exp(-s)+exp(-t)>1}.

The kernel area A0=pi^2/6=2a, its first moments are finite, and

    J(z) = integral_Omega exp(z(s+t)) ds dt

is finite for every z<1. Indeed, for s>=log 2, the allowed t has length <=2 exp(-s) and t<=log 2; use the analogous region with s,t interchanged and the bounded square. Thus J(z)->A0 as z->0 by dominated convergence. If f(x-y)<=exp(B y) f(x) for y>=0, the exact upper bound is

    D_epsilon(F,x) <= epsilon^2 J(epsilon B) f(x)^2.

## 3. Finite effective time (cases 1 and 2)

For case 1, the Euler estimate of the finite-activity manuscript applies under max_j R_{j,N}->0. This hypothesis is essential: a finite total activity may consist of finitely many nonvanishing steps, which need not give the Wild law. For arbitrary finite activity without the small-mesh condition no single law is asserted. Section 6 proves the small-mesh property for bounded-activity conditional sequences with diverging depth. The moment envelope E[K]<=exp(A_N) for the random unary/binary tree proves uniform integrability of log-moments for bounded log-leaves even without small mesh.

For case 2 take epsilon=A_N^(-1/2), h_j=R_{j,N}/A_N. Then sum h_j=1, max h_j->0. The exact increment is

    S F-F = h_j [ (b_N A_N)F(1-F)-p_N D_epsilon(F)/epsilon^2 ].

The finite-time comparison proof in the near-critical manuscript applies with lambda=lim b_N A_N. To see the needed changes explicitly, the moving corner travels O(h_j), so the bad kernel strip has width O(h_j/epsilon)=O(epsilon), uniformly j. The mollified lower profile has uniformly Lipschitz density on every positive time strip. Both consistency estimates thus give o(h_j) uniformly, plus O(h_j |b_N A_N-lambda|). The clipped-CDF Lipschitz factor is 1+R_j |b_N| (proved in that manuscript); their product is at most exp(|b_N| A_N), bounded in this regime. Summing errors proves the same limit for this nonuniform mesh. The finite-time upper-moment envelope there likewise uses cumulative activity: a Gamma CDF with scale proportional to sqrt(1+s) exp(8 |b_N|s) is a subsolution for all R<=1 and small |b_N|. With |b_N| A_N bounded, it gives uniform integrability after normalization sqrt(A_N). This is also obtained directly from the stated Gamma estimate by taking its exponent coefficient beta/N=|b_N|; the proof uses only the one-step activity R and its sum, not the original number of steps.

## 4. Subcritical stationary barrier and all long subcritical windows

Put delta=b_N>0, epsilon=sqrt(delta). Fix any k with 0<k<1/sqrt(a), and eta in (0,1/2). Define an absolutely continuous CDF G with left support endpoint 0 by solving

    f=G' = k sqrt(G(1-G))       until G=1-eta,
           B(1-G)              thereafter,
    B=k sqrt((1-eta)/eta).

Explicitly G(x)=sin^2(k x/2) for 0<=x<=x_*=(2/k)arcsin sqrt(1-eta), and 1-G(x)=eta exp(-B(x-x_*)) above x_*. It vanishes on x<0. Both pieces match in value and density. Globally,

    f^2 <= k^2 G(1-G),     f(x-y)<=exp(By) f(x) for y>=0.

For the latter inequality, on (0,x_*) the log derivative of f is k(1-2G)/(2 sqrt(G(1-G))) >= -B (if G<=1/2 it is nonnegative; otherwise the absolute negative part increases to at most B). Above x_* it equals -B. Integrate along intervals in positive support; if the left argument is outside support the inequality is trivial.

Consequently, using Section 2,

    p_N D_epsilon(G,x) <= delta p_N J(epsilon B) k^2 G(x)(1-G(x))
                       <= delta G(x)(1-G(x))

for all sufficiently small delta, since p_N J(epsilon B) -> a and ak^2<1. Hence S_{R,p,epsilon}G>=G for every R in [0,1]. As G<=F_0 (the unit step at 0), induction gives F_j>=G at all depths and all activity sequences. In particular with one fixed k,eta this bounds the upper tail of sqrt(delta) log X by a fixed exponential, uniformly for small delta, any depth and activities.

In the other direction, the output from X_0=1 is stochastically nondecreasing in the number of updates, even when R varies. Let T be the all-binary update on probability laws. T is monotone and T mu_0>=mu_0 in stochastic order (sum/min of ones). If T mu>=mu, then mu<=mu'=(1-R)mu+R Tmu<=Tmu, and Tmu'>=Tmu>=mu'; induction proves the assertion. 

If delta A_N->infinity, fix t>0 and stop at the first cumulative activity with delta sum R>=t. The overshoot is at most delta; the stopped sequence satisfies case 2 with lambda=t. At scale sqrt(delta), its CDF tends to the near-critical profile P_1(t,x) with quantile Q_1(t,u); this follows also from the exact scaling Q_lambda(1,u)=lambda^(-1/2)Q_1(lambda,u) for lambda>0 by substituting k=sqrt(lambda)K in the integral formula. The final CDF is at most the stopped CDF. As t->infinity, Q_1(t,u) -> 2 sqrt(a) arcsin sqrt(u) for every 0<u<=1: in the integral formula k(t,u)->0, and dominated convergence with integrable bound 1/sqrt(v(1-v)) applies. Thus limsup F_out(x)<=F_S(x) at every x. The lower barrier above gives liminf F_out(x)>=G_{k,eta}(x); taking k up to 1/sqrt(a) and eta down to zero yields F_S(x). The limit is continuous at both endpoints. The fixed exponential envelope proves all positive moment convergence.

This also gives the stationary min-plus law near criticality. For R=1 fixed and p<1/2, the iteration from unit leaves increases stochastically. For each sufficiently small positive delta the explicit G barrier bounds it above by a finite random variable, so it converges to a finite stationary law (continuity of sum and min under weak convergence). The same comparison with stopped finite times shows that its scaled log tends to S as delta->0, with all moments. In particular

    E log D_infinity(p) ~ pi^2/(4 sqrt(3(1-2p))).

No exchange of a finite-time weak limit and infinite time is presumed; the stationary lower CDF barrier is uniform in all depths.

## 5. Sharp ballistic barriers and all long supercritical windows

Now delta=-b_N=2p_N-1>0, epsilon=sqrt(delta), so the CDF decreases by R[delta F(1-F)+p_N D_epsilon]. Let c_-<sqrt(a)<c_+, with c_->0.

### 5.1. Lower speed (upper CDF)

Set k=1/sqrt(a) and H(x)=min(1,exp(kx)). For x<=0, the kernel sees only the exponential-density part, so exactly

    p_N D_epsilon(H,x) = delta a_epsilon k^2 H(x)^2,
    a_epsilon=p_N integral_Omega exp(-k epsilon(s+t)) ds dt -> a.

Hence the one-step decrement at x<=0 is at least R delta H(x) min(1,a_epsilon k^2). Because k c_-<1, this dominates H(x)-H(x-c_- delta R) for small delta, by 1-exp(-y)<=y.

For 0<x<c_- delta R, H=1. In the kernel the densities equal k exp(k(x-epsilon s)) and k exp(k(x-epsilon t)) if both s,t>x/epsilon; elsewhere one vanishes. The removed strips have width <=c_- epsilon; their kernel area tends uniformly to zero. Dominated convergence on Omega, using x<=c_-delta and bounded density k, gives p_N D_epsilon(H,x)/delta -> a k^2=1 uniformly in this interval. Thus the decrement is at least R delta k c_- for small delta, again enough to dominate 1-H(x-c_-delta R). For x>=c_-delta R the shifted H is 1 and the inequality holds trivially. We obtain the exact global translating inequality, simultaneously for all R in [0,1]:

    S_{R,p_N,epsilon} H(x) <= H(x-c_- delta R).

### 5.2. Upper speed (lower CDF)

Use G from Section 4 with k=1/sqrt(a), eta=1/4, B=k sqrt(3). Its positive density f satisfies throughout x>0

    G(1-G)/f + a f <= sqrt(a).

On the sine-squared part this ratio is 2 sqrt(a) sqrt(G(1-G)) <= sqrt(a). On the exponential tail it equals G/B+a B(1-G), affine in G, with endpoint values 2 sqrt(a) sqrt(eta(1-eta)) and 1/B, both <=sqrt(a). By the log-derivative bound from Section 4 and Section 2,

    [delta G(1-G)+p_N D_epsilon(G,x)]/delta
       <= G(1-G)+p_N J(epsilon B) f^2
       <= (sqrt(a)+o(1)) f(x),

uniformly in x>0. To prove the translating inequality S G>=G(x-c_+delta R), put v=c_+delta R. It is trivial for x<=v because G(x-v)=0. Choose a fixed x0>0 sufficiently small that on [0,x0] the sine density is nonnegative, increasing and concave, and the ratio of the displayed decrement to delta f is at most c_+/2 for all small delta. This is possible since G/f=O(x) and f=O(x) there. For v<x<=x0, concavity and f(0)=0 give f(x-y)>=(1-y/x) f(x) for 0<=y<=v, hence

    G(x)-G(x-v) >= (v/2) f(x).

This bounds the actual decrement R[delta G(1-G)+p_N D]. For x>x0, take delta small enough that v<x0/2. The log derivative of f is bounded above on [x0/2,infinity), by a finite constant C; integration gives f(x-y)>=exp(-C y) f(x) for 0<=y<=v (enlarge C to be nonnegative). Thus

    G(x)-G(x-v) >= v exp(-C v) f(x),

which dominates the actual decrement since c_+>sqrt(a). We conclude, uniformly in R,

    S_{R,p_N,epsilon} G(x) >= G(x-c_+ delta R).

### 5.3. Consequences

Initially G<=F_0<=H. Order and translation equivariance, iterating the exact one-step bounds, give for every N and every activity sequence, once delta is small enough depending only on c_-,c_+,

    G(x-c_+ delta A_N) <= F_out(x) <= H(x-c_- delta A_N).

Equivalently the scaled log-output lies stochastically between c_- delta A_N - E (E exponential rate k) and c_+ delta A_N + W (W with CDF G, fixed exponential upper tail). When delta A_N->infinity, divide by delta A_N and let c_- up and c_+ down to sqrt(a). This proves the claimed convergence in probability and, by the upper exponential tail and nonnegative log-output, all fixed positive moments. The same barriers give for each fixed sufficiently small supercritical delta, all depths n with R=1, mean and quantile speeds bounded between c_-sqrt(delta) and c_+sqrt(delta) up to O(1/n). No theorem on existence of the fixed-p speed is required for the uniform joint-window result.

For bounded initial log-leaves, homogeneity and monotonicity compare with constant initial logs -K,+K; they translate the unscaled log-output by at most K in stochastic order. In cases 2-4 the normalizations make this shift vanish, and the moment envelopes remain valid.

## 6. Exact application to conditional positive roots

For ordinary min-plus with initial positivity r_0>0, the exact scalar recursion and conditional activity are

    r_(j+1)=r_j-b_N r_j(1-r_j),
    R_j=r_j^2/r_(j+1)=r_j/(1-b_N(1-r_j)).

Indeed, positive output with one positive child requires sum; with two positive children either operation applies. Dividing by r_(j+1) gives precisely the lazy recursion in Section 1 with unchanged binary mixing p_N. Hence for any N-dependent initial zero mass and any depth the conditional law is classified by A_N and b_N A_N as above. If A_N stays bounded while depth tends to infinity and p_N->1/2, then max R_j->0: if some r_j>=epsilon_0>0, the bound r_(j+1)/r_j in [1-|b_N|,1+|b_N|] forces a growing number of adjacent layers (in at least one direction, since depth tends to infinity) to have r_i>=epsilon_0/2, contradicting bounded total activity. More explicitly take min(floor(1/sqrt(|b_N|)), floor(depth/2)) adjacent layers, in the forward or backward direction available from j; their ratios tend uniformly to one. Thus case 1 really is the Wild law for these conditional sequences.

Writing q_j=1-r_j, the exact zero recursion gives q_(j+1)=q_j(1+b_N r_j). Whenever q_0>0,

    log(q_out/q_0)=sum log(1+b_N r_j),
    log(q_out/q_0)=b_N A_N (1+O(|b_N|))

with a relative error uniform in depth and q_0 (for b_N=0 use the exact zero equality, and A_N separately). The error bound follows from |log(1+b r)-b r|<=C b^2 r and R_j/r_j=1+O(|b|). In particular for fixed q_0 in (0,1) and subcritical delta->0 with delta*depth->infinity, q_out->1, so delta A_N->-log q_0: the conditional extinction-side law is the finite-time profile Q_1(-log q_0,U), not the all-positive stationary sine-squared law. For supercritical depth beyond the positivity-recovery window, the same activity identity identifies the effective ballistic time.

## 7. Priority boundary

Morfe arXiv:2511.11036v3 already proves fixed-data critical and near-critical weak PDE convergence. Chen--Derrida--Duquesne--Shi (2026) proved the annealed distance rate asymptotic above criticality. Ding--He--Liang--Zheng, arXiv:2609.23802 (September 2026), announce existence of deterministic fixed-p distance and resistance logarithmic speeds and equality of distance speed to the annealed rate; their abstract confirms the fixed-p coefficient is prior in that sense. This manuscript's distinct contributions are the uniform arbitrary-activity, arbitrary-depth crossover, explicit stationary distribution on the subcritical side and its moments, and uniform joint supercritical ballistic coefficient without interchanging limits. The September paper's full text could not be retrieved in the bounded current search, so priority of these exact joint regimes remains open to review. No additional original count is asserted.
