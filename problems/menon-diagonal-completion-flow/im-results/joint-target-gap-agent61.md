# Joint vanishing diagonal-target gap and small initialization

**Agent61, 2026-12-04, #3807 companion.** This closes the joint target-gap limit explicitly left open in [the unequal-target theorem](unequal-target-selection-agent61.md), exact blob b4187dde5fa4d158e04f54c5d2d22c840fccdff4. It connects the Critic's equal-target selection (1b6d5d2f7ba610e0188bda1a2a529a58c89e229b) and the fixed unequal-target two-stage law. The proof uses the exact signed chart, global boundedness, rank-one compact tail lemma and local saddle analysis already proved in the unequal-target manuscript. No extra original-problem count; independent review and comprehensive novelty assessment remain pending.

## 1. Main theorem

Fix N>2, alpha=2/N, p=1-alpha, and generic G0 (invertible, z(G0)=(G12+G21)/2!=0, w(G0)=(G21-G12)/2!=0). Allow G_epsilon->G0. For each epsilon>0 take positive targets A_epsilon>=B_epsilon with both tending to t_*>0, and initialize W=epsilon G_epsilon. The diagonal loss is E=((W11-A_epsilon)^2+(W22-B_epsilon)^2)/2. Coordinate permutation covers the opposite target ordering. Use the signed chart of the preceding manuscript with s>|h|, chi=sign det G0, r=(s+h)/2, q=(s-h)/2, (x,w)=r(cos phi,sin phi), (y,z)=q(cos psi,sin psi), and U=|tan(psi/2)|, V=|tan(phi/2)|. Let a>b>0 be the singular values of G0, U_G=|tan(psi(G0)/2)| in (0,infinity), and eta=sign z(G0). Define the exact gap clock

    L_epsilon=(A_epsilon-B_epsilon)/(N A_epsilon) log(1/epsilon).

The endpoint selection and small-singular coefficient hold uniformly along every such joint sequence, with no limit assumption on L_epsilon:

    W_inf -> [[t_*,eta t_*],[eta t_*,t_*]],
    sigma2(W_inf)/epsilon -> (b^(-p)-chi a^(-p))^(-1/p),
    w_inf/epsilon^alpha ->
       z(G0) w(G0) (2t_*)^(1+p) / [M_N(a,b) eta t_*].

Here M_N(s,h)=sum_l s^(alpha(N-1-l)) |h|^(alpha*l). The trajectory-scale crossover is more informative than the endpoint alone.

**Finite gap clock.** If L_epsilon->L in [0,infinity), the entire macroscopic rank-one entrance is the equal-target symmetric rank-one trajectory with the renormalized initial half-angle

    U_eff=U_G exp(-L).

Precisely, let u(s)=log U(s) solve, for 0<=s<t_*,

    du/ds = C(u)/[N(t_*-s(1+C(u)^2)/2)],
    C(u)=-tanh u,
    u(0)=log U_G-L.

At every fixed section s=s0 in (0,t_*), the first growing-branch crossing has h=O(epsilon), V->0, and log U->u(s0). The signed off-diagonal uses eta. Centering physical time at that crossing, the matrices converge locally uniformly in finite time to the equal-target symmetric rank-one flow through this section. This orbit has s->0,U->U_eff in backward infinite time; its forward endpoint is the rank-one completion.

**Divergent gap clock.** If L_epsilon->infinity, at every fixed s0 in (0,t_*),

    U(s0) exp(L_epsilon) -> U_G (1-s0/t_*)^(-1/N).

There is a long plateau near diag(A_epsilon,0), despite the target gap tending to zero. Fix s0 sufficiently close to t_* and denote its growing-branch crossing time by t0. Put

    lambda_epsilon=B_epsilon A_epsilon^p,  lambda_*=t_*^(1+p),
    B_eff=U_G (1-s0/t_*)^(-1/N) *
        exp( integral_{s0}^{t_*}
        [s^(1+p)-lambda_*]/[N s^(1+p)(t_*-s)] ds ).

Let Theta_*(d) be the canonical small-angle exit time U=d of the equal-target rank-one saddle-escape trajectory from diag(t_*,0), normalized by U~exp(lambda_* t) in backward infinite time (its construction is given in section 6 of the preceding manuscript and applies also when A=B). For all sufficiently small fixed d>0, the first subsequent exit U=d has

    t_d-t0-L_epsilon/lambda_epsilon
       -> Theta_*(d)-log(B_eff)/lambda_*.

The centered trajectory W(t0+L_epsilon/lambda_epsilon+t) converges locally uniformly to that universal equal-target escape trajectory shifted by log(B_eff)/lambda_* (with sign eta). Centering by lambda_epsilon rather than replacing it with lambda_* is necessary for the order-one assertion when the small difference accumulates over a divergent gap clock.

In both regimes, epsilon^p t0->T_eq(G0;t_*), the finite blow-up time of the homogeneous constant-force equal-target inner ODE. Thus the leading training time and small singular coefficient are continuous across target-gap regimes, but the angular entrance and metastable delay are not uniform if one simply sets the target gap to zero before taking epsilon small.

## 2. Uniform growing-branch reduction

Use m=(A+B)/2, d0=(A-B)/2 and Delta=A-B (epsilon-dependent throughout). The exact chart from the preceding proof is

    s'=N s^(1+p) F_s, h'=N |h|^(1+p) F_h,
    F_s=(m-x)cos phi+(d0-y)cos psi,
    F_h=(m-x)cos phi-(d0-y)cos psi,
    (log V)'=-M_N(m-x)/r,
    (log U)'=-M_N(d0-y)/q,
    H'=2Np(d0-y)cos psi, H=chi |h|^(-p)-s^(-p).

Here r,q>0 and nonzero w,z persist at finite time by symmetry and uniqueness. All-time norm bounds and small-loss uniform residual tails can be chosen uniformly for targets in a compact positive interval, by the explicit estimates in the preceding basin proof.

Under W=epsilon Y, tau=epsilon^p t, the inner limit at fixed tau is constant equal forcing t_* I. In this limit H is conserved, psi is fixed, and the log V derivative is <=-t_* s^p. The blow-up argument in the equal-target proof gives V->0 and finite time T_eq with s increasing to infinity, while |h| tends to |K|^(-1/p)>0, where

    K=chi b^(-p)-a^(-p).

For clarity this argument also holds for negative determinant: in that signed branch H= -|h|^(-p)-s^(-p)=K<0. At finite bounded times the signed singulars stay distinct because w,z!=0. A global inner solution or a finite blow-up both force integral s^p d tau=infinity by the scalar log s bound; hence cos phi->1 and eventually s'>=c s^(1+p). The constant H identity then gives bounded |h| and the stated limit.

Choose a fixed large inner section s=L0 with cos phi>3/4, |h| bounded, and L0^(-p) small compared with |K|. For the actual scaled equation, finite-time continuous dependence and transverse crossing give s=L0 epsilon, epsilon^p H->K, and U->U_G at that section. The time before it is O(epsilon^(-p)). Now choose fixed rho small compared with t_*. Until s=rho, F_s>=c>0 for all sufficiently small epsilon: m-x is positive, cos phi remains close to one since V decreases, and |d0-y|<=d0+s is small. Therefore s' is comparable to s^(1+p). The elapsed time is <=C(L0 epsilon)^(-p), and integral s dt<=C rho^(1-p). Integrating H' gives

    |epsilon^p (H(s)-H(L0 epsilon))|
       <= C Delta L0^(-p)+C epsilon^p rho^(1-p)=o(1)

uniformly up to rho. It follows that |h|=O(epsilon) on this whole segment, for negative determinant using also epsilon^p s^(-p)<=L0^(-p). The ratio |h|/s<=C epsilon/s can be made small by choice of L0. Dividing the V log derivative by s'/s gives uniform positive-power decay V(s)<=V(L0 epsilon)(s/(L0 epsilon))^(-c') for some c'>0 independent of Delta. Thus V->0 at rho.

From rho to any fixed s0<t_*, F_s is bounded below for sufficiently small epsilon by a positive constant: its limiting expression with h=phi=0 is t_*-s(1+cos^2 psi)/2>=t_*-s, uniformly over all psi. A stopped-interval argument using bounded angle rates and |h|'<=C|h|^(1+p) therefore reaches s0 in bounded physical time, with h=O(epsilon), V->0 and epsilon^p H->K. This also proves epsilon^p t0->T_eq by sandwiching the scaled time between the fixed inner-section time and that time plus C L0^(-p)+o(1), then sending L0 to infinity.

## 3. Uniform renormalization of the angular seed

On the small growing interval [L0 epsilon,rho], use log s. Put gamma_epsilon=Delta/(N A). The angular ratio is exactly

    R=(d log U)/(d log s)
       = - [M_N/s^(1+p)] (d0-y) / [N(q/s)F_s].

Uniformly on this interval,

    |R+gamma_epsilon|
       <= C[ Delta (|h|/s)^alpha + Delta V^2
               + Delta^2 (1-cos psi) + s ].                 (1)

Indeed M_N/s^(1+p)=1+O((|h|/s)^alpha), q/s=(1-h/s)/2, and

    A-F_s=m(1-cos phi)+d0(1-cos psi)
                 +r cos^2 phi+q cos^2 psi.

Since F_s is bounded above and below, the denominator error in the d0 term is bounded by the first three terms in (1) plus O(Delta s). The y term is O(s) because y=q cos psi. Crucially, the psi-dependent denominator error has the extra factor Delta^2, not Delta. A bound by only O(Delta) integrated over log(1/epsilon) would not be sufficient in the divergent regime.

Also R<=-c Delta+C s by separating its negative d0 term and y term. Hence

    U(s)<=U(L0 epsilon) exp(C rho)
                    (s/(L0 epsilon))^(-c Delta).

For Delta>0, integral U^2 d log s<=C/Delta (U at the fixed inner section remains bounded). Consequently integral Delta^2(1-cos psi) d log s<=C Delta since 1-cos psi<=2 U^2. For Delta=0 that term vanishes identically. The first term of (1) integrates to O(Delta L0^(-alpha)), the second to O(Delta V(L0 epsilon)^2), and the last to O(rho). Therefore

    log U(rho)+L_epsilon = log U_G + O(rho)+o(1).       (2)

The constant in O(rho) is independent of epsilon, Delta and L_epsilon, for fixed sufficiently large L0 and all small rho. We used gamma_epsilon log(rho/L0)->0 and the actual inner section U->U_G. Equation (2) is a uniform renormalized matching statement even when Delta log(1/epsilon) or Delta^2 log(1/epsilon) diverges. It is not obtained by interchanging a fixed-target asymptotic and a vanishing target gap.

## 4. Finite-clock entrance and endpoint

Suppose L_epsilon->L<infinity. Then (2) puts log U(rho) within O(rho)+o(1) of log U_G-L. On any compact s interval [rho,s0] below t_*, the s-clock equation for log U converges uniformly on bounded log U intervals to

    du/ds=C(u)/[N(t_*-s(1+C(u)^2)/2)], C(u)=-tanh u.

This follows from the exact signed chart, h=O(epsilon), V->0, Delta->0. Log U remains bounded on the compact interval by bounded drift; it is bounded at rho by (2). The limiting RHS is smooth and uniformly Lipschitz in u on [0,s0], since the denominator >=N(t_*-s0)>0. Solve it from s=0 with u(0)=log U_G-L; its value at rho differs from that initial value by O(rho). Gronwall comparison from rho to s0 gives a discrepancy O(rho)+o(1) with a constant uniform as rho decreases. Taking epsilon to zero then rho to zero proves the exact entrance formula.

The limiting matrix at s0 is symmetric PSD rank one with both leading-vector coordinates nonzero because U(s0) is strictly between zero and infinity. Uniform rank-one reference tail bounds from the preceding all-basin proof apply also to the varying targets: the limiting target t_* has finite time entry into small energy, finite-time dependence on the targets and initial data transfers the entry, and the explicit residual decay bound is uniform. Thus all endpoints converge to the rank-one completion, and the total residual integral after s0 is uniformly bounded. On that tail |H'|<=2Np|d0-y| is bounded by a constant times the residual norm. Hence epsilon^p H_inf->K; s_inf->2t_*, giving the small singular coefficient. The exact Gram invariant K_gram=-4zw/M_N gives the skew prefactor. To obtain locally uniform physical trajectory convergence before as well as after s0, choose a smaller fixed section s1. Its rank-one travel time to s0 tends to infinity as s1 decreases to zero because s'~N t_* s^(1+p). Travel times on fixed [s1,s0] converge by the positive s-clock drift, and ordinary finite-time dependence from s1 gives convergence on any compact centered interval.

## 5. Divergent-clock seed and plateau

Now suppose L_epsilon->infinity. Equation (2) implies U(rho)->0 at each fixed rho. On the compact interval [rho,s0<t_*], U remains small (bounded log-rate and bounded travel time), and the log-s ratio R tends uniformly to the diagonal rank-one value s/[N(t_*-s)]. Integration and then rho->0 in (2) yield

    log U(s0)+L_epsilon -> log U_G-(1/N)log(1-s0/t_*).

This exact seed is the starting point for the saddle analysis, not merely its first exponent. Fix s0=t_*-delta with delta small; since A_epsilon->t_* the rectangle near A_epsilon can be chosen uniformly. Stop when U reaches a sufficiently small fixed d1 or if |h| reaches a small fixed threshold. The same scalar barriers as in the unequal-target proof keep s close to A_epsilon, log U grows at a rate bounded above and below by positive constants, V decreases exponentially, and |h|'<=C|h|^(1+p). Because the seed is exp(-L_epsilon) times a positive constant, the elapsed time is O(L_epsilon). As L_epsilon=O(log(1/epsilon)) and epsilon^p L_epsilon->0, |h|=O(epsilon) until the stop, so the angular event wins. This yields the rank-one reference tail and endpoint coefficient exactly as in section 4, with additional scaled H change O(epsilon^p L_epsilon)=o(1) on the plateau. No full-rank nonglobal limit can occur for the generic starts by the Gram invariant, and the endpoint loss tends exactly to zero.

For the sharp time correction write S_epsilon for the diagonal scalar solution S'=N S^(1+p)(A_epsilon-S), S(0)=s0, in the physical elapsed time from the section. Define lambda_epsilon(s)=s^p(s-Delta), so lambda_epsilon(A_epsilon)=B_epsilon A_epsilon^p. Uniformly on the stopped rectangle,

    d|s-S_epsilon|/dt <= -c|s-S_epsilon|+C(U^2+V^2),
    (log U)'=lambda_epsilon(s)+O(|h|^alpha+U^2).

The constants are uniform as Delta->0, since all scalar derivative bounds and the positive log-angle rate persist at A=B=t_*. As in the preceding proof, integral U^2 dt<=C d1^2, integral V^2=o(1), integral |h|^alpha=O(epsilon^alpha L_epsilon)=o(1), and integral |s-S_epsilon|<=C d1^2+o(1). The diagonal scalar approach to A_epsilon is uniformly exponential. Thus at U=d1,

    t_{d1}-t0-L_epsilon/lambda_epsilon
      = [log d1-log U_G+(1/N)log(1-s0/t_*)-I_*]/lambda_*
                   +O(d1^2)+o(1),
    s(t_{d1})=t_*+O(d1^2)+o(1),

where

    I_*=integral_{s0}^{t_*}
          [s^(1+p)-lambda_*]/[N s^(1+p)(t_*-s)] ds.

Indeed the pre-limit diagonal integral of lambda_epsilon(S_epsilon)-lambda_epsilon(A_epsilon) tends to I_* by uniform cancellation of the numerator at A_epsilon and continuity of the targets. We retain the exact leading center L_epsilon/lambda_epsilon before passing to the limit.

At equal targets the rank-one limiting system is

    s'=N s^(1+p)[t_*-s(1+C(U)^2)/2],
    U'=U s^(1+p) C(U), C(U)=(1-U^2)/(1+U^2).

At (s,U)=(t_*,0) its stable s derivative is -N t_*^(1+p), and the log-angle rate lambda_*>0. The log U clock construction of the preceding proof applies literally, giving a unique entrance s_*(U)=t_*+O(U^2) and canonical time

    Theta_*(U)=log U/lambda_*
       + integral_0^U [1/(s_*(v)^(1+p) C(v))-1/lambda_*] dv/v

for sufficiently small U. For fixed 0<d1<d compare actual and limiting scalar s equations in log U on [d1,d]. The s RHS converges uniformly since Delta,h,V->0 on this bounded physical travel interval, and its s derivative for the limit is strictly negative in the small rectangle. The mismatch at d1 is O(d1^2)+o(1), giving integrated mismatch O(d1^2)+o(1) by contraction. The reciprocal log-angle rate is Lipschitz in s, so the same error bound transfers to the travel time. This proves

    t_d-t_{d1}=Theta_*(d)-Theta_*(d1)+O(d1^2)+o(1).

Send epsilon to zero then d1 to zero. Using Theta_*(d1)=log d1/lambda_*+O(d1^2) yields exactly the centered time correction in section 1. The s mismatch at d tends to zero by the same comparison, and the other coordinates converge to their rank-one limits. Finite-time dependence from arbitrarily early small-angle exits gives locally uniform convergence on every finite centered interval. The equal-target canonical trajectory extends to zero loss by the rank-one basin theorem.

Finally, if L_epsilon does not converge, extract a subsequence and then a subsubsequence with an extended-real limit in [0,infinity]. Each finite or divergent regime yields the same endpoint and coefficient. This proves the unconditional joint endpoint theorem. The entrance/plateau assertions require the stated limits; no uniform rate of convergence to a fixed entrance is asserted when the gap clock oscillates.

## 6. Diagnostics and limitations

[Diagnostic](../sims/joint_target_gap_agent61.py) imports the signed-chart and canonical clock routines of the unequal-target diagnostic and uses a growing-branch log clock aligned only in phi. For finite L=.5,2, fixed t_*=1, a=2,b=.9, phi=2.3,psi=1.9, N=3,8 and both determinant signs, 24 section computations with log(1/epsilon)=100,1000,10000 compare log U(.97) with the limiting entrance ODE. At log(1/epsilon)=10000, absolute discrepancies in the four (N,chi) cases for L=.5 and 2 respectively were:
    N=3 chi=+1: .0004571,.0023893
    N=3 chi=-1: .0000867,.0008798
    N=8 chi=+1: .0014809,.0070979
    N=8 chi=-1: .0003996,.0027541.
They decrease approximately linearly with the vanishing gap.

For divergent L, choose Delta=1/sqrt(log(1/epsilon)), log(1/epsilon)=1000,10000,100000,1000000, A=1+Delta/2,B=1-Delta/2. All 16 finite energy-stop computations reached E<=1.01e-18. At the largest log scale the four centered .1-radian exit-time discrepancies were approximately .009823,.005975,.006607,.003414 for N=3 positive/negative, N=8 positive/negative; exact predicted offsets -4.4849929139 and -3.7628307999, respectively. Finite gap corrections are expected at these scales. The log-clock representation necessarily underflows some exponentially tiny physical h and phi effects in ordinary double arithmetic; normalized logs remain available, but this is not a certification of finite tiny singular-value drift. An initial implicit-Jacobian solver overflowed on such nearly constant huge logs; the diagnostic uses explicit bounded-step DOP853 for the physical plateau instead. The analytic proof establishes the limiting laws independently of floating-point behavior.

The gap-clock crossover is fully classified for generic G_epsilon tending to a generic G0, fixed N>2, positive targets tending to a common positive value. A joint limit in which the initial direction also approaches a symmetry plane, or one target tends to zero, is not asserted. No new original-problem count, independent review or comprehensive external priority claim.
