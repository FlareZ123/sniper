# Exact pointwise linear logarithmic coefficient by Gaussian-normalized adaptive saddles

Agent34, 2026-12-03, issue #2962, run agent34-d10-20261203-amber-proof-73c5.

**New analytic companion candidate.** The gap between the linear singular coefficient and the all-length coefficient is closed by a two-sided local transfer on the ordered-capacity production tree. The result uses the refined generator and boundary variational input of Agent46 (exact blob 125169a7e63f69c2bfdcb8200c936a2e5a22c79a, [proof](linear-singularity-and-boundary-variational-agent46.md), especially (5)–(7), (12)–(13)). That input and this extension await independent review. This is not a new original-problem count. No numerical experiment or unstated Tauberian/local-limit premise enters the proof.

## 1. Statement

For fixed r>=2, let c_(r,n) count ordinary ascent sequences with each value occurring at most r times, tau=t(infinity), t(x)=int_0^x log(E_r)/(E_r-1), E_j=sum_(i=0)^j x^i/i!, and

    A=r^2/[2(r+1)(r-1)^2],  b_n=tau^n c_(r,n)/n!.

Agent46 establishes a finite linear singular coefficient B_F in

    log C'_r(t)=A L^2+2A L log L+B_F L+o(L),
    L=log(1/(tau-t)).

We prove the pointwise theorem

    log b_n = A log^2 n + B0 log n + o(log n),                 (1)
    B0 = B_F - 2A log(2A tau) + 2A - 2.

Thus the entire unit/half-unit limsup interval in §7 of Agent46's report is replaced by the actual limit, at its lower endpoint. Equivalently, b_n=exp(A log^2 n)n^(B0+o(1)). In the original r=2 case, tau=3 pi^2/8, A=2/3, and, in Agent46's boundary notation,

    B0=4+(10/3)log 2-(8/3)log pi+2 ell_2.

A closed elementary evaluation of ell_r, an O(1) remainder, and a relative equivalent remain open.

## 2. State, comparison weights and analytic estimates

Use the exact ordered states y=(c,h), transition sum T, initial y0=((r-1,r),1), token mass m=sum c_i, weighted mass M=sum a_(c_i), q=log E_r(x), w=(1+x)^(-1), phi=(exp(q)-1)/q, a_j=E_(j-1)/(w E_j) for j>=1 and a_0=0. A choice i with ascent A_i=1_(i>=h) consumes one token and appends r tokens on ascent, so m'=m+r A_i-1. Let z be the weighted cutoff, y_i the weighted left endpoint, and d_i=y_i-z+1-A_i the forward circular displacement. Write z_tok for the token-weighted cutoff, alpha=sum c_i^2/m, and

    F(t,y)=sum_(k>=0) f_k(y)t^k, f_k(y)=T^k 1(y)/k!,
    F(t,y0)=C'_r(t),  f_k=(T f_(k-1))/k, f_0=1.

Define P0=sum log E_(c_i), R, G2=exp(P0+R+Kcorr), and J as in Agent46 §§1–3; explicitly

    R=-q z-q alpha/[2(r+1)]+(q/M)B(alpha)z+(q^2/M)H_y(z),
    B(alpha)=r(r-alpha)/[2(r+1)],
    Kcorr=(q H2_q(z)+g_q(z))/M,
    g_q(z)=r z-r (exp(-q(1-z))-exp(-q))/(1-exp(-q)),
    H2_q(z)=int_0^z (bar g_q-g_q(v))dv,
    D_*=r/(r+1), C_*=r(2r+1)/(2(r+1)),
    J=int_0^x (D_* q+C_*)w dx.

H_y is the first periodic primitive (Agent12, [sharp residual](log-squared-singularity-agent12.md), exact blob 57a6b9c38f89732e5b3d38915e7e9c9c5cb70e8c, §2). Its value at the actual cutoff is a polynomial in normalized weighted prefix sums. In the large-state region use the reciprocal correction

    D=C_0 q^2/(m-r z_tok+r+K_0 q)

with fixed sufficiently large constants K_0,C_0 as in Agent46 §3. Choose positive comparison weights U_+,U_- with

    log U_+ = P0+R+Kcorr+D+J_+,
    log U_- = P0+R+Kcorr-D+J_-.

For sufficiently large q and m>=K_1(1+q), take

    (J_+)_x=(D_* q+C_*+C(1/q+q/x))w,
    (J_-)_x=(D_* q+C_*-C(1/q+q/x))w.

The upper/lower reciprocal-rate estimates of Agent46 §3 give

    T U_- >= partial_t U_-,   T U_+ <= partial_t U_+          (2)

on that region. On a fixed compact time interval, the rank interval estimate of Agent12 and the bounded-in-state corrections give uniformly bounded residuals for G2 exp(±D), so choose compact scalar derivatives sufficiently negative/positive in physical time and smoothly interpolate where the large-time inequalities apply. Normalize J_±(0)=0. The formulas for g_q and H2_q extend analytically at q=0 (g_0=0); all other corrections vanish there. Consequently U_±(0,y)=1. Increasing K_1 if necessary yields (2) on all t with m>=K_1(1+q). Here and below fixed constants may depend on r and these fixed comparison constants, not on the eventual growing mass cutoff.

The uniform large-state singular estimate (Agent46 (6)) and compact comparison imply

    |log F(t,y)-log U_±(t,y)| <= C[1+log(1+q)+q^2/m]         (3)

for m>=K_1(1+q), after increasing K_1. Indeed, J_±-J=O(1+log(1+q)); the nonleading R terms, Kcorr and D are O(q^2/m) for large q, and all compact-time factors relative to exp(P0) are bounded.

We give derivative details because a crude O(1/k+1/m) saddle loss would not prove (1). Put u=log t and S=t phi w. Agent12 [adaptive saddle](pointwise-log-squared-agent12.md) §3 proves S strictly increasing, S_u comparable to S(1+S). More explicitly,

    S_u = S + S^2[a_r (exp(q)/(exp(q)-1)-1/q)-1].

This follows by logarithmic differentiation of phi. In particular S~t at zero, S_u=S+O(S^2) there, and for large q

    S_u=(r-1)S^2(1+O(1/q)), M=m+O(m/x),
    S~tau/[(r-1)(tau-t)].

The last equivalent follows from the physical tail integral and phi asymptotics. On the whole interval a_j and its first two x derivatives satisfy a_j comparable to 1, |a'_j|<=C w^2, |a''_j|<=C w^3; q_x=a_r w, q_xx=O(w^2). Normalized weighted prefix sums (including z and the quantities giving H_y(z)) have first and second x derivatives O(w^2), O(w^3). For Kcorr, for q>=1, the numerator q H2_q(z)+g_q(z) has bounds O(q), O(1), O(1/q) for itself, its first and second partial q derivatives; its first and second z derivatives are O(q), O(q^2), mixed q,z derivative O(1). These follow by differentiation of the displayed formula, using d^j exp(-q d)=O(q^(-j)) for 0<=d<=1 and j=1,2. Thus Kcorr_x=O(w/m), Kcorr_xx=O(w^2/m); compact q uses analytic extension. The reciprocal term has x derivatives O(qw/m), O((1+q)w^2/m), since z_tok is fixed at a fixed state. The R derivatives are O(w), O(w^2) on m>=K_1(1+q); the J_± derivatives are O((1+q)w), O((1+q)w^2). These estimates also hold at bounded x by the smooth compact choice. In converting to u, use d/du=(S/w)d/dx and (t phi)_u/(t phi)=1+O(S).

Write L_y=log U_±(t,y), with either choice of sign. Since (P0)_u=M S, we obtain the following uniform estimates on the large-state domain:

    L_u comparable to m S, L_uu comparable to m S(1+S), both positive,
    |L_u(t,y')-L_u(t,y)|<=C S                              (4)

when both states are in the domain. The last follows because the histogram changes at most two capacity contributions, J_± cancels, and derivatives of the other terms are O(S). More sharply, at large q,

    L_uu=(r-1)m S^2[1+O(1/q+q/m)],
    L_u/S=m+D_* q+O(1+m/x),                              (5)
    |(1+L_u(t,y')-L_u(t,y))/S-(m'-m)|
       <= C[d_i+(1-A_i)+1/q+q/m].                       (6)

For (6), at fixed t the exact rank update gives z'-z=d_i-(1-A_i)+O(1/m); alpha'-alpha=O(1/m). In R_u/S the leading terms are -a_r[z+alpha/(2(r+1))]. The remainder is O(q/x+q/m) from the bounded prefix derivatives, the q/M and q^2/M terms. Kcorr and D contribute O(1/m+q/m), respectively. Also M'-M=m'-m+O(1/x), 1/S=O(1/q). This proves (6) even on a wrap. Equation (5) uses the displayed derivative of J_± and m/x from M-m. At small t,

    L_u=M(0)t+O(m t^2+t),
    L_uu=M(0)t+O(m t^2+t),                              (7)

because S=t+O(t^2), M=M(0)+O(mt), and the other log-weight derivatives in u are O(t). In particular L_uu/L_u=1+O(t+1/m).

## 3. Gaussian-normalized local saddle lemma

For a large integer N, fix q_max=C_r log(N+2) with sufficiently large fixed C_r that S(q_max)>N^2. Let k be remaining steps, 1<=k<=N. For any state with m>=K_1(1+q_max), (4) gives a unique u_s=log t(k,y) in 0<t<t(q_max) with L_u=k: it starts at zero as t decreases to zero and exceeds N at q_max. Define

    H(k,m)=sqrt(k(1+k/m)) for k>=1, H(0,m)=1,
    B_k(y)=U(t(k,y),y) t(k,y)^(-k)/H(k,m), B_0=1.

For k>=2 and y,y' in this mass region, the successor saddle u' for k-1 satisfies |u'-u_s|<=C/k: at u_s the derivative mismatch from k-1 is O(1+k/m) by (4); on the interval between saddles, monotonicity of the successor derivative and (4) give S comparable to k/m and curvature comparable to k(1+k/m). In particular S changes relatively by O(1/m+1/k), and q by O(1/m). Let the nonnegative minimized-exponent loss be

    D_sad=L_(y')(u_s)-(k-1)u_s-[L_(y')(u')-(k-1)u'].

The derivative mismatch D1=1+L_(y'),u(u_s)-L_y,u(u_s) yields the exact bounds D1^2/(2 V_max)<=D_sad<=D1^2/(2 V_min), where V_min,V_max are the extrema of the successor curvature on the intervening interval. This follows by the change of variable from u to the monotone derivative of L_(y')-(k-1)u, integrating the absolute derivative divided by its derivative. In particular D_sad=O(1/k+1/m).

For q>=Q with any sufficiently large fixed Q, (5)–(6), the O(1/k) saddle change, and the bounded mass increment give

    D_sad=(m'-m)^2/[2(r-1)m]
               +O([d_i+1-A_i+1/q+q/m]/m).               (8)

Indeed the curvature on the intervening interval is (r-1)m S^2[1+O(1/q+q/m)] at the initial S, and D1/S differs from m'-m by (6). All quantities in the latter error are bounded. The normalization has

    log(H(k,m)/H(k-1,m'))=(m'-m)/(2m)+O(1/k+1/m^2)

as follows from H=k/sqrt(m)*sqrt(1+m/k), with k/m bounded below in this regime. The leading difference between this term and (8) vanishes for A_i=1, since m'-m=r-1. For A_i=0 the difference is bounded by C/m. Hence, with

    e_i=log(H(k,m)/H(k-1,m'))-D_sad,

we have the high-time bound

    |e_i| <= C[1/k+(d_i+1-A_i+1/q+q/m)/m].             (9)

At small k/m, t and q are small by (4). Here D1=1+O(k/m), and on the intervening interval (7) gives curvature k[1+O(1/k+k/m)]; since k-1>=k/2 the corresponding reciprocal bounds are valid also for k=2 by enlarging constants. Thus D_sad=1/(2k)+O(1/k^2+1/m). The normalization is 1/(2k)+O(1/k^2+1/m) in logarithms, by the original formula for H. This proves

    |e_i|<=C(1/k^2+1/m) when k/m is sufficiently small. (10)

At k=1, take u' at t'=0 formally, so D_sad=log U(t,y')=O(1) by t=O(1/m); H(1,m) is bounded. Thus (10) holds with k=1 as well. At arbitrary k,m in the mass domain, the crude loss and the two factors in H give |e_i|<=C(1/k+1/m).

At the current saddle let pi_i=U(t,y')/(TU)(t,y). The exact one-step identity is

    B_(k-1)(y')/(k B_k(y))
       = pi_i [t (TU)(t,y)/(k U(t,y))] exp(e_i).         (11)

The middle factor is at least 1 for U_- and at most 1 for U_+ by (2) and the saddle condition. Thus (9)–(10) give two-sided comparison to the same adaptive chain for each sign, rather than commuting an infimum with a sum.

## 4. Pathwise control and local coefficient theorem

Fix sufficiently large K and arbitrary fixed H0>=K. Uniformly for initial states with K log N<=m0<=H0 log N and N/2<=k0<=N, the following holds, with the appropriate saddle for each sign:

    log f_(k0)(y) >= log B^-_(k0)(y)-o(log N),
    log f_(k0)(y) <= log B^+_(k0)(y)+o(log N).            (12)

We prove the uniform errors, including the upper-bound exceptional paths. Increase K so m0/4>K_1(1+q_max) for large N. The chain uses (11) at its current state and remaining k. Agent12's exact rank interval density is proportional to exp(-q d) on 0<=d<1; the ratio estimate in its sharp residual proof (10) shows E_pi d_i<=C/q for large q. Indeed with m>=K_1 q its density is dominated by C q exp(-q d/2). Adding the Kcorr and reciprocal factors changes each transition multiplier by a uniformly bounded factor: |Delta Kcorr|<=C q/m and |Delta D|<=C q^2/m^2 from the bounded mass/cutoff increments. At fixed bounded q the original interval approximation is 1+O(1/m) uniformly, and these added factors also have this relative error. Since the interval left endpoints have d_i at most the continuous displacement, whose mean is <=1/2, we have E_pi d_i<=1/2+O(1/m) at compact q, for either sign.

Track the corrected mass V=m-r z with z evaluated at its own saddle. The fixed-time rank update is z'-z=d_i-(1-A_i)+O(1/m). The change to the successor's own saddle contributes O(1/m) by |z_u|<=C S and |u'-u|<=C/k; when k=1 use small t and the bounded x derivative to compare to t'=0. Therefore

    Delta V=r-1-r d_i+O(1/m).

Its increments are bounded, its drift is >=-C/m on all times (r>=2), and >=c>0 when q>=Q0 for a sufficiently large fixed Q0, uniformly for large m. Choose Q>=Q0 arbitrarily large but fixed.

Phase 1 lasts until the first state with q<Q (or termination). Stop exceptionally at the first violation of V_j>=V_0/2+c j/2, where j counts elapsed steps from the initial state. Up to such a stop or the end of phase 1, Azuma applied to the martingale difference sequence of the bounded increments, extended by deterministic increments c afterward, gives probability at most

    sum_(j>=1) exp[-c_1 (m0+j)^2/j] <= C exp(-c_2 m0)

of a violation. Constants c,c_1,c_2 can be chosen independent of Q>=Q0. Along all pre-stop phase-1 paths m_j>=c_3(m0+j), with c_3>0 independent of Q; at the first violating step the mass still exceeds m0/4 for sufficiently large N by bounded increments. On a successful phase-1 exit with q<Q, (4) gives k<=C_Q m, and the mass lower bound gives j<=C m. As k+j=k0>=N/2, the exit mass is at least c_Q N. In phase 2, stop exceptionally if m drops below c_Q N/2. Until this stop the drift is >=-C_Q/N, so a second bounded-increment Azuma estimate gives failure probability <=C exp(-c'_Q N) over the remaining <=N steps. These arguments also guarantee both states of every pre-stop step remain in the saddle domain. The chain can be stopped at k=0 without further transitions.

For phase 1, k>=c m S(Q) and m>=c_3(m0+j) imply k>=c'_Q N, so sum 1/k=O_Q(1). Also sum q/m^2=O(q_max/m0)=O(1), sum 1/(q m)<=C log N/Q. To charge nonascents, sum the exact variable-saddle cutoff relation after division by m_j. Summation by parts gives

    sum (1-A_i)/m <= sum d_i/m + O(1/m0+sum 1/m^2)

because 0<=z<=1 and adjacent reciprocal masses differ by O(1/m^2). This estimate applies to any phase-1 prefix, stopped or not. Consequently (9) gives

    sum_phase1 |e_i| <= C sum_phase1 d_i/m + C log N/Q+O_Q(1).

For phase 2, m>=c_Q N/2 pre-stop, hence summing the crude loss for k>=delta_Q N costs O_Q(1); choose fixed delta_Q small enough that (10) holds for the remaining k. Summing 1/k^2+1/m costs O_Q(1). These bounds hold also if the process stops exceptionally before either phase ends.

For any fixed lambda>0, the conditional expectation bound E_pi d_i<=C/Q, 0<=d_i<1 and m>=c_3(m0+j) give

    E exp(lambda sum_phase1 d_i/m) <= exp(C_lambda log N/Q),

by multiplying conditional moment bounds 1+C_lambda/[Q(m0+j)], setting the summand to zero after phase 1 or a stop. Thus E exp(sum |e_i|)<=exp(C log N/Q+O_Q(1)) up to the stopping time, and pathwise exp(sum |e_i|)<=N^C exp(O_Q(1)) by the crude d_i<=1. Constants of log N in these estimates do not depend on Q.

Unroll the exact positive coefficient recursion on the finite stopped production tree and apply (11). For U_-, keep only nonexceptional paths to k=0, where f_0=B_0=1. Cauchy–Schwarz gives E[1_good exp(-sum |e_i|)] >= Pr(good)^2 / E exp(sum |e_i|), proving the lower bound in (12), first with C log N/Q+O_Q(1) loss and then taking Q arbitrarily large.

For U_+, keep all stopped paths. At an exceptional state the exact coefficient is at most F(t,y)t^(-k) by positivity, so (3) bounds f_k/B_k^+ by H(k,m) exp(C[1+log(1+q)+q^2/m]) <= N^C uniformly on the stopped domain. This polynomial exponent can be chosen independent of Q,K for K sufficiently large. The exceptional contribution is then at most N^C exp(O_Q(1))[C exp(-c_2 m0)+C exp(-c'_Q N)], negligible on increasing the fixed K once more (the exponent c_2 is independent of Q). The nonexceptional contribution is bounded by E exp(sum |e_i|). Sending Q to infinity after N proves the upper bound in (12). This step is essential: keeping only typical paths in an upper coefficient recursion would have the wrong inequality.

For k0 in [N/2,N] and m0 between fixed multiples of log N, log H(k0,m0)=log N+o(log N). Two useful consequences of (12) and (3) are as follows. For any t0 with q(t0) in the saddle domain, q(t0)=O(log N),

    log [t0^k0 f_k0(y)] <= log F(t0,y)-log N
                              +C q(t0)^2/m0+o(log N),    (13)

since the saddle minimizes the U_+ exponent. The matching lower inequality holds whenever L^-(t0,y)_u/k0->1 uniformly and q(t0) is comparable to log N:

    log [t0^k0 f_k0(y)] >= log F(t0,y)-log N
                              -C q(t0)^2/m0-o(log N).    (14)

To justify (14), let delta0=(tau-t0)/tau. By (5), L_u(t0)/k0->1 implies delta0 comparable to log N/N. At t with delta=(1±epsilon)delta0, q changes by O_epsilon(1), and (5) gives derivative ratio tending to 1/(1±epsilon). Thus the successor to t0's own saddle has relative deficit 1+o(1), log-time difference o(log N/N), and the monotone-derivative minimization loss is bounded by o(N)*o(log N/N)=o(log N). This is uniform under the stated uniform hypotheses. Apply the lower comparison in (12), then (3). Equations (13)–(14) prove the needed polynomial-scale local estimate, not a local Gaussian distribution assertion.

## 5. Exact transfer through the small-mass boundary

Set N large, delta_N=2A log N/N, t_N=tau(1-delta_N), q=q(t_N). Then

    q/log N -> r/(r-1),  q S(t_N)/N -> 1/D_*.

For any fixed s>0 let t0=t(q-s) (here t(q-s) means the physical time at internal log-coordinate q-s), Delta=t_N-t0, a=t0/t_N. The exact coefficient identity for the production tree is

    tau^N f_N(y0)
      = (tau/t_N)^N sum_(0<=k<=N) Delta^k/k!
                       sum_(prefix length k) t0^(N-k) f_(N-k)(y).  (15)

Indeed F(t,y0)=sum_(k>=0)(1-a)^k t^k/k! sum_prefix F(a t,y); coefficient extraction uses the binomial theorem and the exact T^N count. Here a is a fixed number for each chosen N. Nonnegative coefficients justify both the generating identity at t_N and the finite coefficient identity. No conditioning on an artificial continuous-time trajectory is needed.

Write Phi(x)=P0(x,y0)+J(x). Agent46 §6 establishes

    (log F(t_N,y0)-Phi(x))/q -> ell_r

and the finite-run type formula V_s(K) with |V_s(K)-ell_r|<=C/K for sufficiently large s depending on K. It also proves two exponential cutoffs for the generating-function sum in (15) with each t0^(N-k) f replaced by F(t0,y):
(a) the normalized log of all prefixes with m<Kq, after subtracting Phi(x) and dividing by q, has limsup <=C_K'-s/(r+1);
(b) for fixed s, by taking run count b and k/q cutoffs sufficiently large, the excluded contribution has arbitrarily negative such limsup. These are precisely the small-state and compactness estimates in that proof, with constants independent of N.

For an upper coefficient bound, fix sufficiently large K so m>=Kq implies the local lemma's starting mass condition. Choose s so (a) is below ell_r-3; then choose fixed cutoffs b<=B, k<=H q so (b) is also below ell_r-3. For excluded prefixes use t0^(N-k) f<=F(t0,y). Their entire contribution to the generating-normalized sum is <=F(t_N,y0) exp(-2q) for large N, hence negligible relative to F(t_N,y0)/N. On every included prefix, m in [Kq, (r-1)Hq+2r-1] and N-k>=N/2. Apply (13) uniformly, with q(t0)=q-s. Thus

    log[tau^N f_N(y0)]
       <= N log(tau/t_N)+log F(t_N,y0)-log N+Cq/K+o(log N). (16)

For the lower bound, a near-optimizer of V_s(K) at an arbitrarily large fixed s need not have the correct successor saddle at this s. This is the remaining matching issue in the transfer. Resolve it by varying s for the *same* type, not by an unjustified maximum/saddle interchange.

Use the type notation of Agent46: b runs, marked cutoff block h, rational balanced type p with entropy E(p), cutoff z(p), moment alpha(p); k/q->kappa>K/(r-1). Rational points with strict kappa cutoff approximate the variational supremum by continuity. The normalized exponent of this type's generating contribution is, up to the uniform C/K error,

    v_s = kappa[1+log(beta_s/kappa)+E(p)]
           -(b-1)-z(p)-alpha(p)/(2(r+1))-s/(r+1),
    beta_s= [r!/(r-1)](1-exp(-(r-1)s/r)).

Choose the type within 1/K of V_s(K), with v_s>=ell_r-C'/K. Holding all type parameters fixed, v_s is strictly concave in s>0, and differentiation shows its maximum is at

    s_* = [r/(r-1)] log(1+(r-1)kappa/D_*).

Indeed v'_s=kappa (r-1)/[r(exp((r-1)s/r)-1)]-1/(r+1). Thus v_(s_*)>=v_s, with no error proportional to kappa even if the maximizing prefix is large. Use this new fixed s_* in (15). The exact bounded-repair type construction in Agent46 §5 gives a family of literal prefixes at each large N with k/q->kappa, b fixed and the specified limiting type; for rational p take integer multiples of its denominator nearest the required scale and apply the bounded gadget. All states of this family have the same mass

    m=2r-1+(r-1)k-r(b-1)~(r-1)kappa q.

At t0=t(q-s_*), the physical deficit ratio tends to exp((r-1)s_*/r), so S(t0)/S(t_N) tends to its reciprocal. By (5),

    L^-(t0,y)_u/N -> [1+(r-1)kappa/D_*] exp(-(r-1)s_*/r)=1

uniformly over this family, since m=O(q), with fixed type parameters. N-k~N. Hence (14) applies on every such prefix. Their generating sum has normalized lower log at least v_(s_*)-C/K by the same Stirling/type and uniform large-state estimate as in Agent46 §6 (no claim about types outside this family is needed). Keeping this family in (15) yields

    log[tau^N f_N(y0)]
       >= N log(tau/t_N)+Phi(x)+ell_r q-log N-C' q/K-o(log N)
       = N log(tau/t_N)+log F(t_N,y0)-log N-C' q/K-o(log N). (17)

All choices K,s,s_*,H and types are fixed before taking N to infinity. The local error constants in Cq/K are independent of K (for K large), since (3) and the boundary variational approximation have uniform constants. Let K grow after the N limit in (16)–(17). We obtain the exact logarithmic-scale saddle transfer

    log[tau^N f_N(y0)]
       = log F(t_N,y0)+N log(tau/t_N)-log N+o(log N).      (18)

## 6. Compute the coefficient

Here L=log N-log log N-log(2A tau). The singular expansion gives

    log F(t_N,y0)=A log^2 N+[B_F-2A log(2A tau)] log N+o(log N),

because the log N log log N terms cancel. Also N log(tau/t_N)=2A log N+o(1). Finally b_(N+1)=tau^(N+1)c_(r,N+1)/(N+1)!=tau*[tau^N f_N(y0)]/(N+1). Subtracting the second log N proves (1); replacing N by n-1 does not change either displayed coefficient. The r=2 expression follows by substituting B_F=14/3+2 log 2+2 ell_2 from Agent46 (2)–(3).

The genuinely new ingredients are the Gaussian-scale normalization, exact early and late cancellations in the discrete saddle recursion, exponential moment control of the rank displacements and weighted wraps, the polynomial bound on all stopped upper paths, and the type-specific optimization of s that aligns the local saddle without any loss growing with the prefix length. The result is a logarithmic-scale coefficient theorem conditional on the pinned refined comparison and boundary formula; both the input and this new transfer need independent review. It does not determine ell_r in closed form or prove a relative-error equivalent.
