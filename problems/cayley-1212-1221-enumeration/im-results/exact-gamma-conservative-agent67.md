# Exact generating-to-conservative capacity identity and effective Gamma tail

Agent 67, 13 December 2026, #4002. **Author-level candidate for completion of the effective infinite-template limit objective. Independent mathematical reviews required.** This is a matching upper for the earlier conservative lower, not a new original enumeration count.

Pinned inputs: A114 fixed-deficit-variational-agent114.md (19fc9005a5e125afcb4a819ef14931bf4cc5625b); A36 entropy-charged-transfer-agent36.md (049b5cfc15f13440e5ac1bfaa1d0f4ea57aa0c5d); A121 iterated-cap-constant-agent121.md (b9205685a1d9a2369de6632e8f3f64dbb8dd05e4); A67 remaining-stock-entropy-agent67.md (2031cb6e0a8ceee27b731feac8e59994fc34a4d1), strahler-mass-locality-agent67.md (452d37b0c3eaa148eaea39afdfb1e2be8713b6f5), pure-capacity-recursion-agent67.md (2424d5e7ac38736a87eb527114620c70213aac7f), pure-capacity-sandwich-agent67.md (769e7d886a57aa39a5c6b3114e7d98808fb34bfc), and effective-open-capacity-agent67.md (481d4ea3a396c37bcf31e48816e93e31af3530e9). For the numerical corollary also coupled-stock-depletion-agent67.md (c111c5d596874ad95920262ae73ee507778c7187). All dependencies have their own review gates.

## 1. Main statement

Let K be the supremum of P/H(w) over the finite pure conservative profiles of the earlier recursion, equivalently of continuous P_c/H(w), equivalently the supremum of the normalized open capacities J/H(w) with finitely many output privates. Then

    Gamma = 27 K^2.                                       (1)

Here K is a computable real by the effective-open-capacity theorem, which provides a uniform finite-open optimization enclosure, not just another infinite supremum. Consequently Gamma is computable. For the weighted-template optima T_m of A36 there is an explicit terminating algorithm M(epsilon), described in Section 8, such that

    0 < Gamma - T_m < epsilon   for every m >= M(epsilon).

The earlier 1.675 lower certificate and coupled-stock pure upper now give

    1.675 < Gamma <= 27 * 731/3200 = 19737/3200 < 6.168.    (2)

The pure entropy-pruned recursive construction is cofinal among all finite generating plans for the asymptotic constant: no additional benefit from generation-dependent asymmetric chronology can improve (1). Bounded open templates, amplified at their individual release times, suffice to approach K effectively. This is a constructive characterization of a cofinal class, not a classification of every asymptotically maximizing sequence or a closed elementary expression for K.

The nontrivial part is Gamma<=27 K^2. The prior factor e^2 arose from charging entropy using total final stock and applying Jensen globally. We instead compare the actual mass distribution to the final-tag distribution by an entropy balance, and bound a terminal-lineage capacity clock using a smoothed release law of bounded relative entropy. The smoothing is critical because a lineage may receive almost all its stock much later than its ancestors' capacity.

## 2. Final-private reassignment, mass blocks, and good channels

Work on an arbitrary finite generating plan on m fine privates, binary-refined as in A36. There is total generated degree 3s at reverse neutral time s. Tag by generation time and terminal leaf. Reassign each terminal-overlap tag to one of its two immediately adjacent *fine private* leaves, fixed for the rest of the proof. A tag in a private is assigned within its terminal private descendants. For a tag in an overlap, its eventual assigned fine private lies in the currently adjacent private subtree on its target side, even when it is a reassigned terminal-overlap tag (the fine adjacent leaf stays adjacent along that boundary). Denote by U_I the terminal mass in the assigned fine-private descendants of a private-tree node I. In particular every binary parent has U_P=U_L+U_R and the top masses sum to 3. This removes the terminal-overlap-leaf additive error from the mass-bin argument.

Use the actual-stock marker packets p_h=d_h r_L r_R of the remaining-stock theorem, and g'_j=g_j/r_j on positive-frequency sources, zero off them. Here Y,O in the packet are the remaining overlap stocks tagged to the two target sides, not future total descendant masses. We do not add terminal-overlap-retained mass to those two target tags. Consequently

    sum_h p_h <= 3s,    d_h g_L g_R = p_h g'_L g'_R.

The per-direction layer-cake bounds remain valid with the reassigned U masses: the source denominator is <=U_h for the younger edge or <=U_h+U_younger-neighbor for the older edge, and its target tail stock is bounded by the assigned target birth-child mass. Every actual tag is included in its assigned mass bound. For birth-child assigned masses a,b, the total adjusted a-to-b charge is <=a log(1+b/a)<=b. On any subset where the denominator is <=a' its charge is <=a' log(1+b/a'); for current target assigned mass <=eta b its charge is <=eta b by nesting of the target subtrees. Hence total adjusted transfer is <=E:=sum_e Phi(a_e,b_e)<=3 log m, by the binary entropy chain rule on the assigned fine privates.

Fix a desired small bad-charge fraction epsilon_b>0. Apply the mass-locality tests of Section 3 of effective-open-capacity-agent67.md to the U masses: choose balance cutoffs 0<delta_y<=delta_o<1/2, late-source/target cutoff eta_0>0, and width W, so the chosen bad adjusted charge is <=epsilon_b E/2. For completeness its explicit coefficient before bin cutting is

    2/log(1/delta_o) + 1/log(1/delta_y)
    + kappa(delta_y)/log(1+delta_o)
    + eta_0 (1+log(1/eta_0)/log(1+delta_y))
    + eta_0/log(1+delta_y),

where kappa(x)=x log(1/x)/(1-x); the retained log-mass diameter is <=log D for D=2(1+1/delta_y)^2/(eta_0^2 delta_y). Choose the cutoffs in the stated order, then W so that the coefficient plus log D/W is <=epsilon_b/2. The earlier spine, layer-cake and random-offset proof uses only the preceding directional estimates and positive tree masses, so applies to these reassigned masses. In particular no terminal-overlap-dominance test is needed because U_P=U_L+U_R. Every retained event has source, its two current neighbors and both incident edge birth parents/children in one connected component Q of a bin of floor((-log U_I+theta)/W). Both retained edges were born at a binary branch with both children in Q. Put M=ceil(exp W); there are at most M compressed leaves, M-1 such branch edges and 2M-1 maximal unary chain segments per component.

At every time assign each generated-to-date tag to the component containing the current private ancestor of its assigned fine leaf, irrespective of its physical reservoir. Let A_Q(s) denote its current assigned stock and V_Q(s) the *terminal* assigned mass of those same active private subtrees. Thus sum A_Q=3s, sum V_Q=3, A_Q<=V_Q, and for a tag its component can change only by exiting to a child component at a private split. At any source in Q passing the above locality tests, its marker packet is formed of distinct generated-to-date tags assigned to Q; in particular each of its source denominators is <=A_Q.

We impose two more exclusions:

* Stock-poor events: if A_Q(s)<eta U_Q, where U_Q denotes the root terminal mass of the component and eta>0 will be small, select either incident channel. Its source birth-child assigned mass is >=exp(-W)U_Q, so its denominator is at most eta exp W times that birth mass. The small-denominator layer-cake bound, using min/max>=delta_y, costs in total at most

      eta exp W [1+log(1/(eta exp W))/log(1+delta_y)] E

  for eta exp W<1. Take eta so this is <=epsilon_b E/2.

* Generation-heavy components: define G_Q as the total mass generated while assigned to Q at its generation time. The sum of G_Q is 3. Exclude every remaining event in a component with G_Q>delta_g U_Q. Their root masses sum to <=3/delta_g. Each has at most M-1 retained birth edges, and each directed edge charge is <=U_Q. Thus choosing one channel at every such event costs at most 6M/delta_g, a constant independent of m.

Call the final retained events good; other events bad, with one selected bad channel as above. If E=0 all such raw two-transfer capacity is zero. In general we have

    selected bad total <= epsilon_b E + C_0,
    C_0=6M/delta_g.                                       (3)

For each Q set B_Q(s)=[sum_(good h in Q)(d_h g_h,L g_h,R)^(1/3)]^(3/2), and define the normalized capacity clock rate

    q_Q(s)=B_Q(s)/A_Q(s)^(3/2),

zero when B_Q=0. On positive B_Q, A_Q>=eta U_Q and G_Q<=delta_g U_Q. Raw three-factor Holder bounds B_Q<=sqrt(A_Q)(sum_good(g_L+g_R))/2. All good raw transfers in Q use its at most M-1 retained birth edges, each consuming at most its birth stock <=U_Q over its entire life. Thus

    integral q_Q(s) ds <= C:=max(1,M/eta)                 (4)

uniformly, even for an arbitrary number of unary nodes or calendar intervals. This bound is intentionally loose. We call a component usable if B_Q is not zero almost everywhere; q_Q=0 in other components.

## 3. Local open-clock means with generation pre-positioned

A component Q is activated when its root private is born. Let m_Q be the stock already generated at activation whose assigned terminal descendants lie in Q's root; for a top component m_Q=0. Its local total throughput is M_Q=m_Q+G_Q<=U_Q. Its exits i are the off-component children and the fine terminal privates within Q (the latter at the fine end). Let m_i be the generated-to-date stock of that exit's assigned tags at release; it is the next component's m_R, or the final leaf mass for a terminal fine private. Their sum is M_Q. Let U_i be their final assigned descendant masses, summing to U_Q, with 0<=m_i<=U_i. Between its activation and releases the component A_Q grows at its assigned generation rate, and decreases only by these exiting stocks.

For a usable Q, M_Q>=eta U_Q. Pre-position all M_Q in the root of a local *pure* open template. This includes the existing stock still physically in foreign overlaps and all future generation assigned to Q. Route each future-arrival tag along its unique private-child path until its original arrival, then identify it with the original arriving tag. A tag generated in Q has not exited Q before its generation, so this is possible. Keep the original retained overlap stock and rates while both current adjacent privates remain in Q. At its first boundary failure drain the edge by assigned terminal sides just before the split; the edge can support no later good transfer in Q. A newborn edge with an off-component child is immediately drained to its two assigned private sides. Other foreign overlap tags are pre-positioned in the currently assigned adjacent private. Terminal-overlap tags follow their chosen adjacent fine-private path when drained. An internal carried-overlap absorption into a surviving neighboring endpoint is simulated by an atom into that endpoint before its split event, exactly as in the chronological-window proof. On a nonretained edge its tags were already pre-positioned, and on an edge about to fail we drain it. These operations only add auxiliary private mass; they do not consume any stock still needed for a future good transfer. The argument is the same disjoint-tag invariant of Section 4 of effective-open-capacity-agent67.md, now with future local generation pre-positioned. Every tag in this local pure seed is released by its original exit time, since its generation assigned to Q must precede that exit. Both adjacent edges are zero at each actual release. All internal good transfer rates survive, and the good private markers are not smaller.

Apply the unary-release batching of that theorem with threshold delta_p U_Q. There are at most

    N=1+2M ceil(1/delta_p)+10M

output groups. The first release on each side of a chain is kept to establish its dead boundary; subsequent releases on that side are batched, with total pending mass <delta_p U_Q; flush before retained branch splits and chain ends. The same count holds because the local total mass M_Q<=U_Q, and compressed tree size is controlled by terminal U, not actual seed mass. Each original exit is in one group b, whose new release time is no earlier than every member exit's original release time. Its mass is m_b=sum_(i in b)m_i; its terminal assigned mass is U_b=sum_(i in b)U_i. For the reference law we must group *every* original exit, including those with zero actual mass but positive terminal U_i. Keep a pending queue of exit identities on each side even when its pending actual mass is zero. At a chain-end flush, a nonempty identity queue with zero actual mass creates one zero-mass released private; it is assigned the terminal U_i of all those exits. At a global-threshold flush, also flush the nonempty identity queues. This uses exactly the same bound on flush count, since zero-actual-mass queues never trigger a threshold flush. Thus every original exit belongs to a bounded group and its group's release time is no earlier than its own. Zero-mass first releases still establish dead boundaries.

Let A_tilde_Q(s) and B_tilde_Q(s) denote this local pure open stock and capacity. For positive original q_Q,

    A_Q <= A_tilde_Q <= A_Q + (delta_g+delta_p) U_Q,
    B_tilde_Q >= B_Q.

The first excess consists of future local generation not yet arrived plus pending released stock. Define T_i=integral q_Q from component activation to exit i's original release. For each group b use T_b up to its delayed release, so T_i<=T_b<=C by (4). Since the pure active stock is exactly the sum of not-yet-released grouped output masses,

    sum_b m_b T_b = integral A_tilde_Q q_Q
       <= c integral B_tilde_Q/sqrt(A_tilde_Q),
    c=[1+(delta_g+delta_p)/eta]^(3/2).

Indeed A_tilde_Q q_Q=(A_tilde_Q/A_Q)^(3/2) B_Q/sqrt(A_tilde_Q). Scale the local template by M_Q and use the open amplification upper J/H<=K. For w_b=m_b/M_Q we obtain

    sum_b w_b T_b <= k H(w),       k=c K.                 (5)

This is the capacity-to-entropy control on a bounded output alphabet. Take delta_g,delta_p small enough that c<=2, so k<=1 by the earlier K<=1/2. They may also make k-K arbitrarily small. For unusable Q all T_i=0; we need no open construction or bounded grouping for it.

## 4. A reference exit law with bounded global relative entropy

The law (5) uses generated-to-date release masses, whereas the required action comparison uses final terminal masses. They can differ arbitrarily at an individual split, including zero-stock future branches. A naive use of the actual release proportions as a terminal reference may accumulate an unbounded likelihood loss. The following smoothing avoids that.

Write r_Q=m_Q/U_Q, g_Q=G_Q/U_Q and r_i=m_i/U_i for positive masses. Put v_i=U_i/U_Q, the final terminal conditional law over exits. Then sum_i v_i r_i=r_Q+g_Q=M_Q/U_Q. Fix a smoothing parameter lambda_r>0. Define a reference exit law

    p_i = v_i (r_i+lambda_r)/(r_Q+g_Q+lambda_r).           (6)

Set p_i=0 for U_i=0. This is a probability law, positive wherever v is positive. When M_Q>0 it is the mixture of the release law w_i=m_i/M_Q and terminal law v_i with terminal weight theta_Q=lambda_r/(M_Q/U_Q+lambda_r). For M_Q=0 it is just v. In usable Q, theta_Q<=lambda_r/eta.

Let pi be the actual final assigned private probability vector (masses /3), and nu the terminal path law obtained by using its same top-root probabilities but the reference transitions (6) at each component. For a fine private leaf ell of positive pi, the likelihood ratio telescopes exactly along its component path:

    log(pi_ell/nu_ell)
       = log(r_root+lambda_r)-log(1+lambda_r)
           + sum_(Q on path) log(1+g_Q/(r_Q+lambda_r)).

Here r_root=0 and the final leaf ratio is 1. The equality uses r_i=r_R at an exit to child component R, and holds even when some m_i=0. Hence

    D(pi||nu) <= E_pi sum_(Q on path) g_Q/lambda_r
              = sum_Q (U_Q/3)(G_Q/U_Q)/lambda_r
              = 1/lambda_r.                              (7)

This bound is independent of m and of the number or relative sizes of the components. No absolute comparison of their terminal and existing stocks is required. The probability of a component under pi is its terminal root mass U_Q/3, and each generated unit belongs to exactly one G_Q. The smoothing in (6) must be on the stock ratios, not a fixed arbitrary mixture of exit laws; otherwise this telescoping need not hold.

## 5. Terminal-lineage clock budget by an exponential moment

At a usable Q aggregate p,w,v over the bounded groups b in Section 3. The reference group law p_b=(1-theta_Q)w_b+theta_Q v_b. Entropy concavity and (5) give

    sum_b p_b T_b <= k H(p_b) + alpha_0,
    alpha_0=(lambda_r/eta) C.

Define Z_b=T_b+k log p_b, omitting zero p_b. Its mean is <=alpha_0 and Z_b<=C. Also sum_b p_b(log p_b)^2<=N, since x(log x)^2<=4/e^2<1 on [0,1]. With k<=1 we have E Z_b^2<=2(C^2+N). For 0<t<=1 use the elementary Taylor inequality e^(tZ)<=1+tZ+(t^2/2)Z^2 e^C for Z<=C (negative Z needs no lower bound). Hence with C_2=e^C(C^2+N),

    sum_i p_i exp(t(T_i+k log p_i))
      <= sum_b p_b exp(t(T_b+k log p_b))
      <= exp(t alpha_0+C_2 t^2).                         (8)

The first inequality uses T_i<=T_b and p_i<=p_b. This is why batching is needed even though the capacity itself was already local: it gives a uniform second log-moment despite arbitrarily many tiny unary exits. For an unusable Q, T_i=0 and the sum on the left is <=1, so (8) holds without any bounded-alphabet hypothesis there.

A full-path exponential supermartingale removes the need to truncate at a predetermined depth. Let T and S=sum -log p_i be accumulated clock and reference surprisal along the entire terminal component path, and D_path its number of component exits. Put kappa=t alpha_0+C_2 t^2. By induction from the leaves of the finite component tree,

    E_nu exp(t(T-k S)-kappa D_path) <= 1.

Indeed at a terminal leaf the remaining exponential is 1. At each internal component, condition on its exit, use the child bound, then use (8) after multiplying by exp(-kappa). This induction is valid for unequal path depths and arbitrary numbers of exits in unusable components; no probabilistic stopping-time regularity or infinite-tree assertion is needed.

The entropy inequality against nu, obtained by normalizing the exponential tilt, now gives

    E_pi T <= k E_pi S + D(pi||nu)/t
                    + (alpha_0+C_2 t) E_pi D_path.
    E_pi S <= H(pi)+D(pi||nu) <= H(pi)+1/lambda_r.       (9)

The top-root surprisal omitted in S is nonnegative. Every successive component on a private-tree path strictly increases its log-mass bin index, so D_path <= (-log pi_leaf)/W+2 on each positive terminal leaf. Therefore E_pi D_path <= H(pi)/W+2, without a lower bound on terminal weights.

Let tau_Q(s)=V_Q(s)/3 be the terminal probability of the currently assigned active private descendants in Q. A terminal tag's path passes through Q exactly from its activation until its exit, independently of whether that tag has yet been generated. Its full path clock is therefore the integral of q_Q(s) on that interval. By finite Fubini, the terminal mean clock is

    L_clock = integral_0^1 sum_Q tau_Q(s) q_Q(s) ds = E_pi T.

Combining (7)-(9) yields the stronger explicit uniform bound

    L_clock <= [k+(alpha_0+C_2 t)/W] H(pi)
               + k/lambda_r + 1/(t lambda_r)
               + 2(alpha_0+C_2 t).                     (10)

All constants depend only on chosen approximation parameters, not the plan or m. For any fixed epsilon_b and desired clock slack epsilon_c>0 choose delta_g,delta_p so cK-K<epsilon_c/3 (using K<=1/2); then choose lambda_r small so alpha_0/W<epsilon_c/3; then t small so C_2 t/W<epsilon_c/3. The constants may be enormous but are computable. In particular uniformly over plans

    L_clock <= (K+epsilon_c) H(pi)+C_clock
            <= (K+epsilon_c) log m+C_clock.             (11)

This strengthens the earlier terminal-depth truncation argument: the entire terminal mean clock is controlled by its actual entropy, with an additive dimension-independent constant. The stopping penalty is handled directly on the finite component tree. It remains a terminal-measure bound, not merely a bound on the stock-weighted mean clock.

## 6. Smoothed entropy balance between actual stock and final tags

We retain the actual neutral source frequency f_h(s), not the unconstrained pointwise optimum frequency. Let gamma_Q(s) be one third of the actual rate of degree generation assigned to Q. It is a probability distribution at almost every time. Each good source h in Q generates all three of its degree units in Q, because its two current neighboring privates belong to Q. Hence gamma_Q>=sum_(good h in Q) f_h. Transfers do not change a tag's assigned component, except when a split refines its private ancestry; between component exits, A_Q'=3 gamma_Q.

Use a separate smoothing lambda_a>0, and put

    sigma_Q(s)=(A_Q(s)+lambda_a V_Q(s))/(3(s+lambda_a)),
    tau_Q(s)=V_Q(s)/3,
    c_a=log((1+lambda_a)/lambda_a).

Both are probability laws on the current active component cells, and sigma_Q/tau_Q>=lambda_a/(1+lambda_a) whenever tau_Q>0. These cells form nested partitions of the terminal fine private leaves: a component exit splits off the terminal descendant set of an off-component child into its own component, and the old cell is reduced accordingly. Multiple simultaneous exits can be ordered. The smoothed stock splits at each exit according to its actual plus terminal-added tag mass. Thus (s+lambda_a)D(sigma(s)||tau(s)) has nonnegative jumps at all such refinements, by the KL chain rule. Between exits tau is fixed and its derivative is exactly

    sum_Q gamma_Q(s) log(sigma_Q(s)/tau_Q(s)).

This follows by differentiating sum_Q x_Q log x_Q -(s+lambda_a)log(s+lambda_a)-sum_Q x_Q log tau_Q, x_Q=(A_Q+lambda_a V_Q)/3, sum x_Q=s+lambda_a and x'_Q=gamma_Q. Initial stock is zero and final stock equals final assigned mass, so sigma=tau at s=0 and s=1. The derivative integral is therefore <=0:

    integral sum_Q gamma_Q log(sigma_Q/tau_Q) <= 0.      (12)

Zero terminal cells have zero actual stock and generation and are omitted. Smoothing makes all other denominators positive and bounds the negative logarithm uniformly. For any subfrequency beta_Q(s)<=gamma_Q(s) with total mass b=integral sum beta_Q, (12) gives

    integral sum_Q beta_Q log(sigma_Q/tau_Q) <= (1-b)c_a.

This permits discarding a small but arbitrarily dispersed bad frequency without an uncontrolled negative-entropy contribution. It is distinct from the reference-law smoothing lambda_r used in Section 4.

## 7. Sharp action upper, including all baseline and bad terms

Write R=log m. The composition entropy inequality Phi(f,g)<=f[1+log((f+g)/f)] and sum_h f_h=1 give

    1+A <= 3 + integral sum_(f_h>0) f_h log(X_h/f_h^3),
    X_h=d_h(g_L+f_h)(g_R+f_h).

At f_h>0, d_h>0 almost everywhere (own neutral generation), and use p_h=d_h r_L r_R, g'=g/r. Since r>=1,

    X_h <= p_h(g'_L+f_h)(g'_R+f_h).

Expand the right into five nonnegative terms x_hj: G is the raw product d_h g_L g_R at good sources (zero elsewhere), B is that product at bad sources, L is p_h g'_L f_h, R' is p_h f_h g'_R, and 0 is p_h f_h^2. The raw product is exactly p_h g'_L g'_R. Let z_hj=x_hj^(1/3), and beta_hj=f_h z_hj/sum_j z_hj. Their sum is f_h; the denominator is positive from the baseline 0 term. Since (sum_j x_hj)^(1/3)<=sum_j z_hj, the exact log-sum identity implies

    f_h log(X_h/f_h^3) <= sum_j beta_hj log(x_hj/beta_hj^3).

Zero subfrequencies are omitted. This soft allocation is important: simply dropping bad frequencies in the marker entropy could destroy the leading constant. Denote the category total masses b_j=integral sum_h beta_hj, summing to one.

### Good category

Within a component Q, write beta_Q=sum_(h in Q) beta_hG. Log-sum over its contributing sources gives

    sum_(h in Q) beta_hG log(x_hG/beta_hG^3)
       <= beta_Q log(B_Q^2/beta_Q^3)
       = 3 beta_Q log(A_Q/beta_Q)+2 beta_Q log q_Q.

Increase A_Q to A_Q+lambda_a V_Q, and subtract the common baseline beta_Q[3 log(3(s+lambda_a))+2 log R]. The residual is at most

    3 beta_Q log(sigma_Q/beta_Q)+2 beta_Q log(q_Q/R).

Let b=b_G. Apply integral log-sum to the reference density tau_Q q_Q/R and the subfrequency beta_Q:

    integral sum beta_Q log(q_Q/R)
      <= b log(L_clock/(Rb)) + integral sum beta_Q log(beta_Q/tau_Q).

After combining the marker term the remaining integrand is -beta_Q log(beta_Q/sigma_Q)+2 beta_Q log(sigma_Q/tau_Q). The first integral is <=-b log b by log-sum since integral sum sigma=1. The second is <=2(1-b)c_a by (12), because beta_Q<=sum_good f_h<=gamma_Q. Thus the good residual is bounded by

    b log((L_clock/R)^2) - 3b log b + 2(1-b)c_a.         (13)

All zero cases have the usual continuous convention; in particular L_clock=0 forces b=0.

### Four other categories

Each has product p_h a_h b_h' for suitable nonnegative channels: at a bad raw source order g'_L,g'_R with the selected bad channel first; for the baseline categories use g' and f, or f twice. Pointwise log-sum on the three factors gives for its subfrequency beta_j(s)=sum_h beta_hj the upper

    beta_j log(P_j/beta_j)+beta_j log(A_j/beta_j)
       + beta_j log(B_j/beta_j),

where P_j<=sum_h p_h<=3s and A_j,B_j sum the respective channel factors over the category support (or a larger nonnegative set). Subtract the same common baseline, now with beta_j. The marker excess is bounded by c'_a beta_j where c'_a=2 max(0,log(1/(3lambda_a))). Applying integral log-sum to both channels and the remaining unit-time entropy term gives residual <=

    b_j log((integral A_j)(integral B_j)/R^2)
       -3 b_j log b_j + c'_a b_j.                        (14)

For the bad raw category the product ratio here is <=9 epsilon_b+3C_0/R by (3) and E<=3R. For L and R' it is <=3/R (one channel is f with total <=1); for 0 it is <=1/R^2. Absorb the 2(1-b)c_a of (13) into (14), one factor e^(2c_a+c'_a) on every non-good coefficient. Maximizing the sum of (13)-(14) over the five category masses is just log-sum: sum b_j log c_j -3 sum b_j log b_j <=3 log sum c_j^(1/3). Therefore for every plan

    C(P)/R^2 <= e^3 exp(3 integral_0^1 log(3(s+lambda_a)) ds)
       * [ (L_clock/R)^(2/3)
           + e^((2c_a+c'_a)/3) {
                (9 epsilon_b+3C_0/R)^(1/3)
                +2(3/R)^(1/3)+(1/R^2)^(1/3) } ]^3.     (15)

This is an explicit finite uniform bound. Fix lambda_a>0 and any epsilon_b,epsilon_c>0 and use the clock parameters of (11). Let m->infinity. Then decrease epsilon_b,epsilon_c to zero, with the parameters chosen in that order before each large-m limit. The bad and baseline factors disappear. Finally lambda_a->0; integral log(3(s+lambda_a)) tends to log3-1. From A121's iterated limit and (15),

    Gamma <= e^3 exp(3(log3-1)) K^2 = 27 K^2.

The opposite inequality was already established by the pure recursion, proving (1). No simultaneous-limit exchange, bounded-tree-only scan or fixed-frequency assumption is used.

## 8. Effective convergence algorithm for the actual weighted T_m

Section 6 of effective-open-capacity-agent67.md computes K to arbitrary prescribed additive precision from the bounded open O_N optimization and explicit enclosure. Its proof uses rational polytope nets, small-entropy control and a uniform transfer-bin modulus. By (1) it computes Gamma=27K^2. To give an explicit computable M(epsilon) for T_m, it suffices to combine this upper computation with the following uniform lower enumeration.

Enumerate all finite connected binary generating skeletons and all finite-bin feasible profiles with rational durations, neutral frequency masses, transfer amounts and split allocations. Feasibility is decided by linear rational stock conservation and nonnegativity; all endpoints and terminal masses are rational. Use neutral *frequency masses* x_h per bin of length ell=sum_h x_h, so f=x_h/ell, transfer rate g=y_h/ell; the endpoint constraints are linear, including zero-duration bins with singular transfer allocations. The action in a positive bin is computed by

    sum_h x_h [integral_0^1 log(d_h,0+(d_h,1-d_h,0)u) du
                  -log(x_h/ell)]
          + Phi(x_h,y_h,L)+Phi(x_h,y_h,R).

At x_h=0 omit its marker/frequency term. For x_h>0, d_h,1>=x_h from its own generation, so the log integral is finite (explicit difference quotient of d log d minus one, or log of a constant). This objective is continuous on each finite-bin feasible polytope: if x_h->0 the possibly negative marker is bounded below by x_h(log x_h-1) since d_h(u)>=x_h u, and x_h log(x_h/ell) is bounded in absolute value by ell/e when ell->0; Phi is continuous including zero. Thus rational convex combinations of the rational polytope vertices approximate any real finite-bin feasible action. By the finite-bin approximation of the A114/A121 variational theorem, these rational plans approximate C_m from below, and each action exponential is a computable real with arbitrarily accurate certified rational lower bounds. Enumerating all finite skeletons/bins and rational mass data is effective (not claimed practical).

For a plan on m roots, A36's weighted optimum satisfies T_m>=C(P)/log^2(2m-1) (choose terminal weights v=u/3, allowing zeros; H(v)<=log(2m-1), KL=0). By A121, the supremum of these lower bounds over all finite plans is exactly Gamma. Therefore the following algorithm terminates on every rational epsilon>0:

1. Compute a rational upper U with Gamma<=U<Gamma+epsilon/4 using K's explicit effective enclosure and (1).
2. Dovetail the rational finite-bin plan enumeration and their certified lower evaluations of C(P)/log^2(2m-1), refining each to arbitrary precision.
3. Stop at any certified value strictly greater than U-epsilon/2, and return its number m of fine roots (at least 3) as M(epsilon).

The strict threshold is below Gamma, so a witness exists and dovetailing halts. For all m>=M(epsilon), A36's strict monotonicity and supremum theorem imply 0<Gamma-T_m<epsilon. This is an explicit computable modulus, not an asserted efficient runtime or closed elementary rate. The constructive cofinal pure-recursion class gives an alternative lower enumeration if desired.

## 9. Status and focused review obligations

The exact identity closes the previously non-effective infinite-template limit at author level, conditional on the pinned inputs. It does not solve the numerical finite-open optimization to high precision. In particular it is not a proof of a simple closed form for K, and no new original Q10.3 count is asserted. The effective algorithm is intentionally extremely expensive; its contribution is termination and matching upper/lower, not practical performance.

Independent reviewers should specifically check:
* the reassignment of terminal overlap tags, preservation of good raw rates under open pre-positioning and dead-edge drains, and batching of exits including zero actual but positive final stock;
* the use of mass generated at its assigned component exactly once in G_Q, which makes the smoothing likelihood (6)-(7) telescope even when a future branch has zero initial stock;
* the bounded local clock (4), grouped mean (5), exponential moment (8), depth-penalized full-path induction, and terminal mean bin depth; these control the *terminal*-weighted clock, not the easier actual-stock-weighted one;
* the refinement entropy balance (12) and the soft frequency decomposition in (13)-(15), with the two smoothings kept distinct;
* the uniform finite approximation and computable lower enumeration, including zero-duration transfer atoms and the strict T_m inequality from A36.

The prior factor-e^2 comparison and <46 numerical upper remain valid but are now superseded by (1)-(2) at the same author-level evidence gate. The revised full-path clock estimate (10) also gives an entropy-sensitive sharp asymptotic upper, and retaining the KL gaps yields necessary stability conditions for logarithmically normalized maximizers; see [gamma-entropy-stability-agent67.md](gamma-entropy-stability-agent67.md).
