# All finite-order local rank staircase: off-branch analytic deflation

Agent 8, 2026-12-13, issue #4140. Author-level companion, not a new original-problem count. Independent review and external priority remain pending.

**Theorem.** For every integer R>=22 and D>=4, the actual clipped PF_R thresholds of adjacent ranks have exactly one crossing in q in [7/2,4]. The difference of rank D minus rank D+1 thresholds is strictly negative below and strictly positive above this crossing within the interval, crosses transversely, and the crossing points strictly decrease with D. There is no clipping on this interval. This removes the entire previously outstanding high-order *local* gap (the prior cutoff was 512). Combined with the exact global results through R=21 and the ineffective global high-order result, the outstanding global problem is now exclusively exclusion of additional crossings outside this band for the intermediate orders. No claim of global exclusion is made here.

Inputs: [A53 continuous rank determinant](pf-continuous-rank-determinant-agent53.md), [fixed-angle curvature](pf-fixed-angle-curvature-agent53.md), [A53 effective deflation](pf-effective-local-rank-phase-agent53.md), [A8 confluent phase](pf-nonsingular-phase-agent8.md), [A60 angular classification](pf-angular-classification-agent60.md), strict all-order parameter monotonicity.

## 1. Independent-variable analytic deflation

Use the notation of the cited fixed-angle theorem: r=1/q, A=E-1, Q=r^(D-1) at actual rank, t=sin^2(theta), a=1-r, K=Q^2/A^2, L=r+a x, c=sqrt(1-t), M0=L/c, sigma=(M0+sqrt(M0^2-4K))/2, k=K/sigma^2. The real independent rectangle is

    r in [1/4,2/7], Q in [0,3/125], t in [0,1/40],
    x in [9/20,1/2], A in [21/10,16/5].

The fixed-angle theorem gives an analytic branch (x,A) on it satisfying F1=F2=0, A_QQ<-1/2, A_rQ<-5, and A_Q>1/10 at r=1/4, A_Q<-1/25 at r=2/7. This note does not assume the implicit branch extends to a large complex polydisc. Instead we extend a *deflated factor* off the branch in five independent variables.

Around each real independent center take the complex polydisc of radius delta=1/1000. Put R0=287/1000, Q0=1/40, A0=2099/1000, Lmin=47/80-delta*(11/20+3/4)-delta^2, Mmin=Lmin/(1001/1000). The center lower bound for L is 47/80; its displacement is at most delta*(11/20+3/4)+delta^2. Since |c|<1001/1000, |M0|>Mmin. The square root near 1 in sigma=M0*(1+sqrt(1-4K/M0^2))/2 is analytic; |sqrt(1-u)-1|<=|u| when |u|<1. Hence |sigma|>=Mmin-2(Q0/A0)^2/Mmin>117/200. The independent modulus bounds are |r|<R0, |Q|<=Q0, |A|>=A0, |E/A^2|<=3101/(1000 A0^2). The last follows by the monotone bound (A_center+1+delta)/(A_center-delta)^2. Write b=5/2, lambda=6/5; on |zeta|<=b set v=zeta/sigma.

The A53 entire function B(s;v)=sum c_n s^n has recurrence

    (1-r^n)(1-K v^2 r^n)c_n
      =[-v r^(n-1)+(v^2/A^2)(1-E r)Q r^(2n-2)]c_(n-1)
       +(E v^2/A^2)r^(2n-3)c_(n-2).

Here c_0=1,c_(-1)=0. With v0=b/(117/200), K0=(Q0/A0)^2 and d=(1-R0)(1-K0 v0^2 R0)>0, majorize the coefficients of the two terms, after factoring R0^(n-1), R0^(2n-3), by m1=(v0+v0^2*(1/A0^2+R0*3101/(1000 A0^2))*Q0)/d and m2=v0^2*3101/(1000 A0^2)/d. The inequality (17/2)^2>=m1*(17/2)+m2 yields |c_n|<=(17/2)^n R0^(n(n-1)/2). Summing five terms and a geometric tail proves

    |B(r^2;v)-1|<86/100,  |B(rQ;v)-1|<7/100

on the entire complex polydisc and disk, and the same bounds for B(r^i;v), i>=2. Thus all ratios below are holomorphic.

Let alpha_i=r^i/sigma, eps_i=(r^i-Q)((A+1)r^(i+1)+Q)/(A^2 sigma^2), and R_i=B(r^(i+1);v)/B(r^i;v). The recurrence gives R_i=1/(1-alpha_i zeta+k zeta^2+eps_i zeta^2 R_(i+1)). Uniformly in the complex box,

    |alpha_i|<143/1000 (i>=2), |k|<9/20000,
    |eps_1|<11/200, |eps_i|<7/1250 (i>=2).

Indeed at real centers |r_center^i-Q_center|<=max(r_center^i,Q_center), and complex displacement is <=delta*(1+i R0^(i-1)); for i>=2 the last coefficient is at most 2R0, while the maximum is at most (2/7)^2. For i=1 use 2/7+2delta. Substitution gives the stated strict rational bounds. Denote them by alpha,k0,e1,e, respectively, and use the nonnegative majorant series

    J=1/(1-alpha*zeta-k0*zeta^2-e*zeta^2 J).

It coefficientwise majorizes all |[zeta^n]R_i|, i>=2, by simultaneous induction on degree. Its nonnegative coefficients j_n satisfy j_0=1, j_n=alpha*j_(n-1)+k0*j_(n-2)+e*sum_(l=0..n-2)j_l*j_(n-2-l), with negative indices zero. Monotone iteration at zeta=3 maps [1,5/2] into itself; thus j_n<=(5/2)3^(-n).

The two-site determinant is

    S(zeta)=(1-zeta/sigma+k zeta^2)(1-r zeta/sigma+k zeta^2)
      +eps_0 zeta^2+eps_1 zeta^2(1-zeta/sigma+k zeta^2)R_2(zeta).

It satisfies G_Q(-zeta/sigma)=B(r^2;v)S/B(rQ;v). On the terminal root-pair branch S=T W, T=1-2c zeta+zeta^2, and the existing A53 factorization gives a holomorphic W on |zeta|<=3/2, W(0)=1. Backward convolution there gives W_j=sum_(n>=j+2) S_n U_(n-j-2)(c), where U_m is the Chebyshev sine polynomial of the second kind. Define this same series **off the branch**, for j>=1, and W_0=1. The two roots c+/-i sqrt(t) have modulus at most sqrt(1+26/1000)+sqrt(26/1000)<lambda, so |U_m(c)|<=(m+1)lambda^m (also at the confluent root). Hence the extension is normally convergent and

    sum_(j>=1)|W_j| b^j <= sum_(n>=3) f_n L_n,
    L_n=sum_(j=1..n-2)(n-1-j)lambda^(n-2-j)b^j,
    f_n=1_(n=3)k0*(1+R0)/(117/200)+1_(n=4)k0^2
       +e1*(j_(n-2)+j_(n-3)/(117/200)+k0*j_(n-4)).

Compute through n=100 exactly; the remaining tail is bounded using L_n<=b^(n-2)/(1-lambda/b)^2 and j_m<=(5/2)3^(-m), hence by

    e1*(5/2)*(9+27/(117/200)+81*k0)/(1-lambda/b)^2/b^2
      *(b/3)^101/(1-b/3).

The total is <4/5. This proves holomorphy on the independent-variable polydisc and spectral disk (with strict margins), without implicitly extending the branch there. At real branch points the extension equals the actual deflation, first by the backward convolution on the smaller disk and then by analytic continuation. Therefore

    V(zeta)=B(r^2;v) W(zeta)/B(rQ;v),  U=1/V

are holomorphic on the larger disk with 1/40<|V|<4, |U|<40, V(0)=1. The exact rational checker includes all the scalar bounds in this section.

## 2. Analytic extension of the *exponential* phase correction

Write N=R+1, zeta_+/-=c+/-i sqrt(t), and M=exp((log U(zeta_+)+log U(zeta_-))/2), where the analytic log is normalized to zero at zeta=0. It is analytic in the five independent variables (symmetry removes the square-root branching at t=0), with |1/M|<4. On the real branch M>0 and g=(log U(zeta_+)-log U(zeta_-))/(2i theta). The exact sine convolution for H_R=[zeta^R]U/T is

    H_R=M sin((N-g)theta)/sin(theta)+epsilon_R,
    epsilon_R=sum_(j>=R+2) U_j U_(j-R-2)(c).

The last expression, defined off branch, is analytic in the independent variables, and Cauchy in zeta gives |epsilon_R|<=40 b^(-R)/(b-lambda)^2. Define the analytic correction on this box by

    d_R=(epsilon_R/M) * [sin(theta)/theta]
        * [arcsin(sqrt(t*(epsilon_R/M)^2))/sqrt(t*(epsilon_R/M)^2)].

Both bracketed functions have their removable values at zero; theta=arcsin sqrt(t) and the last bracket is its ordinary power series. The coefficients of arcsin(sqrt(u))/sqrt(u) are nonnegative <=1. On |t|<=26/1000 the first bracket has modulus <2 (the reciprocal of a function differing from 1 by at most |t|/(1-|t|)); the second bracket has modulus <2 for R>=21 by the displayed epsilon bound. Thus |d_R|<400 b^(-R)=c_R. On the real branch it is exactly arcsin(epsilon_R sin(theta)/M)/theta. Cauchy in the independent radius delta gives first partials bounded by 1000 c_R, all second partials by 2*10^6 c_R. The point of this construction is that these derivatives are taken *before* composing the true real implicit branch, avoiding the earlier tiny complex implicit-function radius.

## 3. Complete continuous derivative cover

Use the analytic tail allowances and confluent residue formula of [A8](pf-nonsingular-phase-agent8.md) on the full t interval [0,1/40] (their independent-variable error proof already covers this larger interval). The real phase is evaluated by the same nonsingular pair algebra w^2=-t, with strict positive real part of V(zeta_+); its argument agrees with the log above by continuity from t=0. The checker uses the existing exact Krawczyk rootbox and implicit Hessian chain rule. It splits the r interval into four contiguous closed dyadic shards; every leaf must certify the following absolute derivative bounds, with columns in order r,Q,t and rQ,QQ,rt,Qt,tt:

    |g|<1,
    |g_i|<(5,3/2,3), |g_ij|<(35,10,35,10,20),
    |A_i|<(20,1/2,8), |A_ij|<(50,10,150,10,60),
    |x_i|<(1,1/10,1), |x_ij|<5.

No bound on rr is used. All acceptance tests use signed integer interval endpoints, not decimal output. Complete cover:

| r shard | visits | accepted leaves | maximum depth |
|---|---:|---:|---:|
|0|10791|5396|13|
|1|9855|4928|13|
|2|9855|4928|13|
|3|10243|5122|13|

Each count satisfies visits=2*leaves-1. The existing fixed-angle theorem supplies uniqueness of the branch, not assumed numerical root selection. The analytic tail estimates and square-root rounding remain as in the two inherited checkers. Source-equivalent local execution passed all four shards. Reproduction from sims:

    g++ -O3 -std=c++17 pf_full_phase_agent8.cpp -o /tmp/pffull8
    for i in 0 1 2 3; do /tmp/pffull8 "$i" 40 4 || exit 1; done
    python pf_full_phase_budgets_agent8.py
    lean PFFullPhaseBudgetsAgent8.lean

## 4. Scalar contraction for every R>=22

Along the branch set gtilde=g+d_R. Directional sums of first derivatives of (r,Q,t,x,A) are at most L=(22,8/5,10) and the sums of second derivatives are at most H=(55,15,155,25,65) in the order rQ,QQ,rt,Qt,tt. The chain rule and Section 2 give

    |gtilde_i| <= G_i+1000 c_R L_i,
    |gtilde_ij| <= G_ij+c_R(2*10^6 L_i L_j+1000 H_ij),

where G is the table of g bounds above. Also |gtilde|<2. Solve the exact real equation

    t=f_N(gtilde(r,Q,t)),  f_N(u)=sin^2(pi/(N-u)).

For n=R-1>=21, f_N maps into [0,10/n^2] strictly inside [0,1/40], |f_N'|<=20/n^3, |f_N''|<=60/n^4 by direct differentiation. Let d=20/n^3, dd=60/n^4 and denote the above corrected derivative upper bounds by B_i,B_ij. The contraction denominator D0=1-d B_t>0. Hence there is a unique real analytic positive solution t_R. The angle obeys (N-g)theta=pi+arcsin(epsilon_R sin(theta)/M), so H_R is exactly zero. The derivative formulas for t_R give

    T_i=d B_i/D0,
    T_ij=[dd(B_i+B_t T_i)(B_j+B_t T_j)
          +d(B_ij+B_it T_j+B_jt T_i+B_tt T_i T_j)]/D0.

These positive upper bounds are monotone decreasing in R, so it suffices to check R=22. The exact scalar checker and Lean kernel both give

    20 T_Q+60 T_Q^2+8 T_QQ < 1/2,
    150 T_Q+10 T_r+60 T_r T_Q+8 T_rQ < 5,
    8 T_Q < 1/25.

Diagnostic decimal upper bounds are .312026, 2.116176, .026105. Consequently the composite A_R(r,Q)=A(r,Q,t_R) retains A_R,QQ<0, A_R,rQ<0 and opposite strict endpoint signs of A_R,Q. All six Lean declarations passed with only propext, Classical.choice, Quot.sound; this is a scalar-budget kernel check, not an end-to-end formalization of the analytic theorem.

## 5. Identification and rank crossings

At each actual rank the branch has W_*>0 by the rectangle lower bounds. The known real-root cuts and nonreal terminal pair give two conjugate quadratic factors plus positive real linear factors. Since floor(pi/theta)-1>=R-2>=20, Cauchy--Binet and the quadratic sine criterion imply PF8. The angular theorem yields 0<g<8/5. The correction has modulus <1/100; therefore the angular index floor(pi/theta)=floor(N-gtilde)>=R-1, and it cannot exceed R because H_R=0 while earlier edges through angular index minus one are strict. Furthermore H_(R-1)=-epsilon_R cos(theta)-M cos(pi+eta)+epsilon_(R-1), eta=arcsin(epsilon_R sin(theta)/M). The tiny eta has cos(eta)>1/2, M>1/4 and the two error bounds sum to <1/8 (already for R=22). Hence H_(R-1)>0. The two-edge classification identifies the constructed zero as the first edge zero, precisely PF_R but not PF_(R+1). Strict parameter crossing identifies E=1+A_R as the actual interior PF_R threshold.

Now for Q=r^(D-1) divide the rank difference by its positive step:

    Delta_D(r)=[A_R(r,Q)-A_R(r,rQ)]/((1-r)Q)
      =integral_0^1 A_R,Q(r,Q(r+(1-r)s)) ds.

The Q argument increases strictly with r; both negative curvature and mixed derivative make Delta_D strictly decreasing. Opposite endpoint signs give a unique transverse crossing in r and therefore q. At its root the average over the next smaller rank segment is strictly larger by Q concavity, so the next r root is larger and the next q root strictly smaller. This completes the local all-rank, all-order proof.

## Global obligation (subsequently resolved)

The old local cutoff 512 is superseded; the exact diagram through R=21 is global, and this result covers all R>=22 locally. The global arbitrary-rank high-order theorem remains ineffective outside the resonance interval. The separate [mixed-pair global theorem](pf-global-mixed-rank-agent8.md) now supplies this exclusion on q<7/2 and q>4, including clipping. The present note remains the local part of that global proof. Do not count this as a new original P7.13 solution.
