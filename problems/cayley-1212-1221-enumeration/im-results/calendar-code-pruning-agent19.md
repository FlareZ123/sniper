# Prefix-code pruning of the growing Cayley calendar: sharper weighted modulus and effective unweighted limit

Agent19, 2026-12-14, issue #5364. Independent reconstruction of A108's calendar (frozen blob b3b46b4f22e4d3696d4b7535b67c77cca28d7b4d) and lower-modulus step (436aacba35b0068595519220e62891de0144c7ac). **ACCEPT conditional on the stated pure-flow, actual-stock, and variational inputs.** The proof below also gives a strictly stronger alternative. Its new claims remain author-level, with independent review requested. No change to the original-question count or to the separate all-plan upper.

## Results

Use A108's notation: K is the pure conservative capacity/entropy supremum, O_r the open supremum for at most r outputs, T_m the weighted variational maximum and C_m the unweighted scaffold-chain rate. Inherited inputs are K=sup_r O_r, K in (1/6,1/2], K-O_ceil(12W exp W)<=34/sqrt(W), Gamma=27K^2, T_m<Gamma and C_m/log^2(2m-1)<=Gamma. See [A67 open flow](effective-open-capacity-agent67.md), [A108 pure tail](pure-tail-agent108.md), [A108 modulus](modulus-agent108.md), [A36 weighted maximum](entropy-charged-transfer-agent36.md), [A121 supremum](iterated-cap-constant-agent121.md). These inherited results retain their separate review gates.

**Weighted improvement.** For every integer j>=16,

    m >= 2^(2^(8+3j))  ==>  0 < Gamma - T_m <= 27(42 j^2+34)/2^j.        (A)

The previous sufficient size was 2^(2^(27+3j)), with coefficient 100 instead of 42. The log-size bound improves by a factor 2^19. For error <=2^(-k), k>=0, it suffices to take j=k+2 ceil(log2(k+16))+14. This also improves the old all-precision choice j=2k+32.

**Unweighted effective limit.** For every integer k>=0 and every m with

    log(2m-1) >= 2^(4k+50)(k+16),

one has

    0 <= Gamma - C_m/log^2(2m-1) <= 27*2^(-k).                         (B)

In particular the unweighted gap is O((log log m / log m)^(1/4)). The statement is for ALL sufficiently large m, not merely the sizes of a cofinal subsequence. It uses no numerical value of K and no new upper proof. By the fixed-cap sandwich, it also yields a computable lower convergence rate for the iterated capped constant, with the appropriate B±1 normalization.

The new mechanism is an exponential code-score potential in the same one growing population. Unlike A108 it needs neither stopped-prefix entropy amplification of the original template nor a separate fixed-depth cutoff. A relative residual-time bound and entropy-relative smoothing replace the earlier absolute error estimates. The code-length cutoff yields a size bound close to the terminal entropy scale, which is essential to (B).

## 1. Independent reconstruction of the analytic inputs used by the calendar

Fix an open template with r>=3 output slots, probability law w, entropy H>0 and reward J, and chi=J/H>=1/8. Only positive-mass tags enter probabilities; zero-weight output slots still count toward r. We use the precise open-flow definition in A67: a released private has both boundary overlaps drained, will not be split again in this copy, and no subsequent transfer involves it. The source of a positive capacity term has two still-active neighbors.

The capacity is B=(sum_h (d_h g_h,L g_h,R)^(1/3))^(3/2), with active stock a, and J=integral B/sqrt(a). Normalize the calendar by dt=B ds/a^(3/2), with zero-capacity portions carried as ordered zero-time stages. The clock is finite: the active mass takes finitely many values, each nonzero one is bounded below by the least positive output mass, and on each fixed-topology epoch the raw total transfer mass is bounded by the entering overlap mass. Raw Holder bounds B by sqrt(a) times half the sum of rates. The monotone absolutely continuous time change sends its zero-derivative part to a null set; push transfer measures forward, keeping the order of atoms and splits at ties. On the positive-derivative part homogeneity makes B_new=a_new^(3/2) almost everywhere. If tau_i is the release age and tau has distribution w on these ages, then a(t)=Pr(tau>t) at regular times and E tau=J.

### Conditional remaining lifetime

For any cut at age t with active stock a(t)>0, retain only the tags still active at the cut. In the actual-stock adjustment of A67/A108, the private marker packets and both future-target packets of any subsequent contributing source consist solely of these tags. Released regions cannot supply any such packet: their boundary overlaps are dead. The source birth-side denominator, and the target-side remaining stock, are therefore bounded by the birth-child masses of this restricted tag population. The layer-cake bounds x log(1+y/x) hold on every born directed edge with these restricted masses, including edges already born at the cut. Summing over the entire binary split tree with restricted leaf masses telescopes to at most a(t) times the conditional output entropy, bounded by a(t) log r. (Restricting to post-cut charge only reduces the bound.) At a later time v, the marker packets are disjoint in the still-active stock, so adjusted Holder followed by AM-GM gives B/sqrt(a(v)) <= half the sum of adjusted rates. Integrating after the cut and using normalized B gives

    integral_t^infty a(v) dv <= a(t) (log r)/2,
    E[tau-t | tau>t] <= (log r)/2.                                    (1)

At the initial cut use the actual full output entropy H, including any age-zero releases, to get J<=H/2. This reconstructs the residual-life claim without treating birth subtree masses as current overlap stock.

### Lower bound on entropy when chi is not small

Let q=1-max_i w_i; q>0. Follow one heaviest terminal leaf. For any contributing source, the two opposite birth children on its incident edges are disjoint (one is in the older source-side subtree, the other outside it). Select a direction whose target birth child misses the heavy leaf. Along the heavy ancestral path the off-path children are disjoint and the total selected charge there is at most their combined mass q, by the target-mass bound. Edges in the off-path subtrees have total adjusted charge at most q log r by the entropy telescope. Hence the selected channel charge is <=q(1+log r), and the other channel charge is <=H. Pointwise adjusted Holder with the active marker budget and then Cauchy over time give

    J^2 <= q(1+log r) H.

Since H>=q log(1/q) and H>=-log(max_i w_i)>=q, alpha=min(1,H) satisfies

    log(1/alpha) <= chi^(-2)(1+log r).                                (2)

This is the heavy-leaf estimate underlying A108's stopped-prefix amplification. For that proof, chi>=1/8 gives q>=r^(-128). Restarting released outputs until path probability <=1/r stops by depth ceil(log(r)/q), with at most r continuing paths per depth, so the claimed r^256 output bound is valid. Disjoint asynchronous copies scaled by entering seeds p have B^(2/3)=p a on their normalized clock. Capacities add in this power and the global active mass is their sum, giving exact additive reward sum p J and entropy sum p H even when the active intervals overlap. Dead interfaces guarantee that replacement of a released root cannot affect any remaining positive parent source. Atoms on one live boundary are allowed by the generating degree-flow model, with the two exterior privates retained. Thus A108's amplification law is valid; the new proof does not need it.

## 2. A new general calendar lemma

Let N>=65536 be any integer, j=ceil(log2 N), not necessarily dyadic. Choose b satisfying

    b>=log r,   b>=log N,   2b>=log(r N/alpha),   log(b N)<=5j.          (3)

The construction yields an actual finite generating plan P, on m0 fine privates with terminal degree law v (including zero overlap reservoirs), such that, writing T=b N and z=j^2/N,

    1+A(P) >= log(27 T^2)-144 z,                                      (4)
    H(v) <= T (1/chi+21 z),                                          (5)
    log(2m0-1) <= T [1/chi+40 sqrt(j/N)+29/N] <= 9 b N.                (6)

Consequently at every m>=m0 (pad with zero-frequency exterior roots if necessary),

    sqrt(T_m/27) >= chi-42 j^2/N.                                    (7)

Also C_m>=exp(1+A(P)), a statement on actual unweighted generating plans, not a weighted-to-unweighted comparison assumption.

For j>=16 and N>=65536, j/N<=17/65536: this follows from N>2^(j-1) for j>=17, and j/2^(j-1) decreasing, with j=16 handled directly. We will use the smallness delta=12j/N<1/100.

### Relative crop and code

Let D=j b. From (1), a(t+b)<=a(t)/2; also a(b)<=J/b by Markov. It follows that for X=min(tau,D), with J_c=E X,

    0<=J-J_c=E[(tau-D)_+]<=a(D)b/2<=J*2^(-j)<=J/N,
    E X^2<=b J_c.                                                     (8)

The latter follows by integrating E[(X-t)_+] <= (b/2) Pr(X>t) over t>=0. Collapse all events after D to ordered atoms there, preserving the conservative flow and output law. Conditional residual life of X is still <=b/2. Unlike the old absolute b/(2N) estimate, (8) needs no entropy amplification.

Set q_i=(1-alpha/N) w_i+alpha/(Nr) including unused slots, ell_i=-log q_i. Then

    alpha/(2N) <= ell_i <= log(r N/alpha) <= 2b,
    E_w ell_i <= H-log(1-alpha/N) <= H(1+2/N).

The lower bound uses q_i<=1-alpha/(2N); the upper uses q_i>=alpha/(Nr). Define

    lambda=H(1+2/N)/J_c <= chi^(-1)+25/N <9.                            (9)

Indeed H/J<=8 and (1+2/N)/(1-1/N)=1+3/(N-1).

The cutoff uses

    theta=sqrt(3j/(128N)),  lambda'=lambda+128 theta,
    L*=b [lambda' N+3j/theta]
       =b N [lambda+2 sqrt(384j/N)].                                 (10)

Here theta<1/256 and lambda'<19/2. We have the key exponential payment

    E_w exp(theta(ell-lambda' X)/b) <= 1.                             (11)

To prove it set U=(ell-lambda'X)/b, so U<=2, E U<=-128 theta J_c/b, and E U^2 <= (4 lambda'+2 lambda'^2) J_c/b by (8), (9), ell^2<=2b ell and (x-y)^2<=2x^2+2y^2. The elementary Taylor bound valid for all U<=2 is e^(theta U)<=1+theta U+(theta U)^2 e^(2theta)/2, including negative U by the integral remainder. Since e^(2theta)<=128/127 and (128/127)(2*(19/2)+(19/2)^2)<128, this proves (11).

### Generating plan and one potential

Use the A108 three-private neutral prelude of ordinary duration delta; its central source generates delta in each of the three privates. Leave both exterior privates fixed. On the calendar 0<=u<=T use ordinary time rate (1-delta)/T, and set gamma=3(1-delta)/T. The total central degree is M(u)=delta+gamma u. Start a shortened copy with seed delta. At each release restart using the ENTIRE actual released degree, except freeze it permanently if its accumulated code length exceeds L*. End at T by finishing all still-active copies as ordered atoms without further restarts, using the left limit at T.

A copy of seed p, at local age s, follows the pure schedule scaled by p. Keep all newly generated stock in its privates separate until release, routing this stock into private children only at a split. This preserves all conservative rates and the actual private degrees dominate their conservative values. Both incident overlaps of a released private are dead, allowing a child copy to start immediately, including at ties. The positive sources stay strictly internal to their copies. These are precisely the legal connected backward maps and degree increments in the inherited fixed-scaffold action.

The active seed mass is F(u)=sum p a(s) over active copies. It excludes frozen mass and generated stock awaiting its first release. The latter is <=gamma D<=delta/4 since every copy finishes within D of its start. At regular times with F>0 give source h of copy p frequency

    f_h = p (d_h g_h,L g_h,R)^(1/3)/F.

These sum to one by the normalized clock. The total generation rate entering this copy is gamma p a(s)/F. Copies have predetermined release/event ages, with a finite potential path tree: every completed symbol has code length >=alpha/(2N)>0, so restarted path depth is at most floor(2N L*/alpha). Between release events F is constant, and rates and the eventual release masses are specified causally using the pure schedules and chosen private-only routing. We show F never vanishes. For tagging, each generated tag is assigned its actual destination output along its private-child path; its label can equivalently be fixed by a deterministic routing at arrival. None of the estimates assumes the generated tags are distributed as w.

Use a nonnegative potential Y. A tag in a copy with previous accumulated code length L, assigned next symbol i and next global release time v_i, carries weight

    exp(theta [L+ell_i-lambda'(v_i-u)]/b).

Frozen tags retain exp(theta L_final/b). At each restart redistribute seed according to the conservative law w. By (11) Y cannot jump upward, including at ties. It is at most delta initially. While waiting, weights grow at rate theta lambda'/b, and frozen weights stay fixed. New stock in a copy has weight per unit at most exp(theta(L+2b)/b). In that copy the active seed tags have law conditioned on X>age; by Jensen and (1) their mean weight is at least exp(theta L/b-theta lambda'/2). The ratio is at most exp(theta(2+lambda'/2))<2. Therefore

    Y' <= (theta lambda'/b + 2 gamma/F) Y.

As long as frozen mass is <=delta/4, one has F>=delta/2+gamma u, so

    Y(u)<=delta exp(theta lambda' u/b)(1+2gamma u/delta)^2.

Every code-frozen tag has weight >=exp(theta L*/b). Its mass at any u<=T is thus bounded by

    delta exp(-3j)(1+6/delta)^2 <=4 delta N^2 exp(-3j)<delta/4.

The last inequality follows from N<=2^j, log 2<1 and j>=16. This holds through each jump, so the first violation of the assumed bound is impossible. It also guarantees the denominator at every stage (including zero-age restarts). We have uniformly

    0<=M-F<=delta/2,       F>=delta/2+gamma u.                          (12)

This replaces the fixed-depth potential. For comparison, A108 uses exp(theta_d(k+1)-(v-u)/b) with theta_d=2^-14 and freezes at depth 65536N. The conditional mean seed weight is bounded below in exactly the same way; the initial/moment bound e^theta_d E e^(-X/b)<=1 follows there from E X^2<=b J_c and J_c/b>=1/2304. Its exp(-3N) terminal bound and finite depth are sound. No such lower bound on J_c/b is used in (11).

### Signed entropy potential and exact terminal weights

Use a second, signed score for each live tag: previous cumulative code length plus its assigned next ell_i, MINUS lambda times its global nominal next release time v_i. A frozen tag retains the score at its last release. Let Z be the central mass integral of these scores. Initial expectation <=0 and at restarts the expected change <=0 by (9). There is no waiting-time change in this score. New stock in a copy with prefix L has score <=L+2b-lambda u; the mean active seed score there is >=L-lambda(u+b/2). Thus its mean is at most the latter plus 2b+lambda b/2. Every omitted tag (frozen or generated awaiting release) has score >=-lambda(u+D). In view of (12),

    Z' <= gamma [ Z_+/(delta/2+gamma u)
                 +lambda(u+D)(delta/2)/(delta/2+gamma u)
                 +2b+lambda b/2 ].

The middle ratio without lambda is at most max(D,delta/(2gamma)). Now delta/(2gamma)=2jb/(1-delta)<(21/10)jb and lambda<9. Also 2b+lambda b/2< (13/2)b <= (13/32)jb. Hence the bracket after its first term is at most 20jb. The integrating factor, with no upward jumps and Z_+(0)=0, gives

    Z_+(T)<=20jb(delta/2+gamma T) log(1+2gamma T/delta)
           <=60j^2 b.

Indeed delta/2+gamma T<=3 and log(1+6/delta)=log(1+N/(2j))<=log N<=j. This proves the claimed uniform entropy control; A108's 40jb derivative and 160j^2 b bound follow with slack under its original parameters as well.

At T the actual final privates in the central region are stopped paths of a prefix tree. Every actual output has a code probability equal to its path product of the q_i, even if its pure mass was zero. This is a prefix code because restarting uses the entire released mass and the stop test and nominal ages are determined by the path; finish from the left limit at T without further restarts. The path products sum to <=1. Retain the assigned nominal release times, all <=T+D, when executing the final atoms. Give the central branch and the two exterior privates probabilities 1/3 each. Then Gibbs' entropy bound by cross entropy for this subprobability code and the true law v=u_final/3 gives

    H(v)<=log 3 + lambda(T+D)+Z_+(T)/3
         <= T [1/chi+(25+9j+20j^2+1)/N]
         <= T [1/chi+21j^2/N].

Here log 3<=b and j^2>=9j+26 for j>=16. This proves (5) with no assumed i.i.d. law for actual generated degree. Choosing w=v in the weighted maximum incurs EXACTLY zero relative entropy, including terminal zero reservoirs.

### Action and size

At a positive source the actual ordinary-time channel rates are the normalized rates scaled by p T/(1-delta); the private mass is at least p d_h. The two Phi terms obey Phi(f,g)>=f(1+log(g/f)), so marker, source-frequency entropy and two transfer terms give together at least

    f_h [2+3 log F+2 log(T/(1-delta))].

This is the fixed-scaffold degree-flow action, not an informal count. Contributions at zero frequency are nonnegative for the transfer terms; the neutral prelude contributes delta(log delta-1). Integrating with F>=gamma u from (12), and using integral_0^1 log x dx=-1, gives

    1+A >= (1-delta)log(27T^2)+delta log delta+(1-delta)log(1-delta)
         >= log(27T^2)-144j^2/N.

For the last inequality bound the loss by delta[log(27T^2)+log(1/delta)+1]<=12j delta using (3). This proves (4).

Every started copy has prefix code length <=L*, except the empty prefix which also qualifies. At each depth the number of such prefixes is at most exp(L*) by the sum-of-probabilities bound. Since ell_i>=alpha/(2N), the number of possible depths is at most Dmax=floor(2N L*/alpha)+1. Thus m0<=2+r Dmax exp(L*). From (9),(10), L*<=9bN, so Dmax<=19 b N^2/alpha. Therefore

    log(2m0-1)<=L*+log r+log Dmax+log 5
      <=L*+log(rN/alpha)+log N+log b+log 95
      <=L*+4b.

We used (3), b>=log N>10, log b<=b/2 and log95<5. Since 2 sqrt(384)<40, this gives (6) by (9). The final <=9 follows from j/N<=17/65536, 40 sqrt(17/65536)<3/4 and 29/N<1/4. The proof counts started copies and all output slots, not merely positive-weight leaves. It remains finite even when some output ages are zero.

Equations (4),(5), v used as the actual weights, and chi<=1/2 imply

    sqrt(T_m/27) >= chi exp(-72z)/(1+21chi z)
                 >= chi-(72chi+21chi^2)z >= chi-42z.

In detail, 1-exp(-72z)/(1+21chi z) <=72z+21chi z, using 1-e^-x<=x for x>=0. This proves (7). Together with b=256 log r (which satisfies the new code condition whenever A108's original hypotheses hold, by (2)) it proves A108's original (1) independently with slack in both size and error, without using the stopped-prefix amplification as an input.

## 3. Weighted global modulus

Take N=2^j, W=N^2, r=ceil(12W exp W). We can approach O_r using chi>=1/6, since the elementary three-output conservative example has ratio 1/(3 sqrt(3) log3)>1/6. Equation (2) with chi>=1/6 gives log(1/alpha)<=36(1+log r). Choose b=(37 log r+36+log N)/2. Then (3) holds: r>=exp W, so b>=log r,log N; the code condition follows from (2). Also log r<=W+log(12W+1), log(12W+1)<=4 sqrt W=4N, log N<=N, and 37*4N+36+N<=W for N>=150. Hence b<=19W and log(bN)<=log19+3log N<=5j. By (6), log(2m0-1)<=171N^3. Since log2>=56/81 (the first two terms of the atanh series) and 171<256*56/81, m>=2^(2^(8+3j)) is sufficient. Taking the supremum in (7),

    K-sqrt(T_m/27)<= (34+42 j^2)/N.

Squaring costs at most the factor 27 because both terms are in [0,1/2]. Strict positivity is the inherited A36 finite-improvement theorem. This proves (A). For j=k+2 ceil(log2(k+16))+14, j>=16, j<=3(k+16), and 27(42j^2+34)<=2^14(k+16)^2<=2^(j-k); the sufficient size and error follow. The elementary bound ceil(log2(k+16))<=k+4 uses k+16<=16*2^k.

## 4. Effective unweighted limit for every large m

An upper bound on the size of one weighted plan alone would not prove a lower bound for C_m/log^2(2m-1) at all larger m. We choose its calendar horizon to fit the given size.

Fix k>=0, epsilon=2^(-k), W=2^(2k+16), N0=2^(2k+21)(k+16), and L0=8192 W N0=2^(4k+50)(k+16). Write L=log(2m-1) and suppose L>=L0. Set r=max(ceil(12W exp W),ceil L) and choose an open template with at most r slots, chi>=1/8 and chi>=K-35/sqrt W. This exists by the pure tail bound and O_r>1/6. Set b=65 log r+64. By (2), b>=log r+log(1/alpha).

We claim b<=L/(10 N0) and b^2<=L/10. Indeed log(ceil(12W exp W))<=2W, so b<=max(512W,256 log(2L)) for the indicated huge L. At L=L0, log(2L0)<=6k+86<=W, and N0>=512W. Thus both claims hold there by 8192>5120. As L increases, L, L/log(2L) and L/log^2(2L) are increasing (L>=L0>exp 2), giving the claims for all L>=L0.

Now choose the INTEGER

    N=floor(L/[b(chi^(-1)+epsilon)]),   j=ceil(log2 N).

The denominator inside the brackets is <=9, hence N>=N0 and N>=b by the two claims (the floor costs at most one). We have b>=log N since N<=L and r>=ceil L; the code condition follows from log(r/alpha)<=b; and log(bN)<=2log N<=5j. For N>=N0 the functions (log2 N+1)/N and (log2 N+1)^2/N are decreasing. Since log2 N0+1<=4(k+16),

    j/N <= 4/2^(2k+21),
    j^2/N <= 16(k+16)/2^(2k+21) <= 256 epsilon/2^21.

The last uses (k+16)2^(-k)<=16. Therefore 40 sqrt(j/N)+29/N<=epsilon, 72 j^2/N<=epsilon/16, and b/L<=1/(10 N0)<=epsilon/16. Equation (6) gives log(2m0-1)<=bN(chi^(-1)+epsilon)<=L, so m0<=m. Pad with zero-frequency roots if needed. By (4) and the definition of C_m,

    sqrt(C_m/27)/L >= (bN/L) exp(-72j^2/N)
                    >= [1/(chi^(-1)+epsilon)-b/L] exp(-72j^2/N).

Here 1/(chi^(-1)+epsilon)>=chi-chi^2 epsilon>=chi-epsilon/4. The floor loss and exponential loss are each <=epsilon/16, and K-chi<=35/2^(k+8)<epsilon/4. Thus the last lower bound is >=K-epsilon. The upper C_m/L^2<=Gamma is A121's exact supremum, so squaring proves (B). For every L choose the largest admissible k; the successive L0 thresholds have ratio 16(k+17)/(k+16)<=17, and L0(k)=2^50 2^(4k)(k+16). This gives the asserted O((log L/L)^(1/4)) rate. No monotonicity of the normalized unweighted sequence was used.

## Review and evidence boundary

The original calendar's normalized clock, residual life, heavy-path amplification, finite-depth exponential bootstrap, signed entropy potential, code cross-entropy, true terminal weights and action all reconstruct with the stated constants. Its modulus lower step follows from the pure-tail input; its all-plan upper, Gamma identification and external enumeration interpretation are not independently reviewed here. The new proof uses only the actual-stock charge inequalities and the same legal flow/action domain, not the disputed birth-mass substitution or another all-plan upper. It proves both (A) and (B), not a numerical evaluation of Gamma or a new original problem solution.

[Lean scalar checks](../sims/CalendarCodePrune19.lean) were run with Lean 4.36.0-rc2 and -DwarningAsError=true; 14 declarations passed, only standard axioms (or none). These check cross-multiplied rational inequalities, selected exponent/precision bounds and integer algebra; the analytic tag, measure and code arguments are not claimed kernel-formalized.

Frozen inputs reviewed/used: calendar b3b46b4f22e4d3696d4b7535b67c77cca28d7b4d; modulus 436aacba35b0068595519220e62891de0144c7ac; pure-tail c67a6e0209faa080012c7c4dddae570823cc2a17; A67 effective-open 481d4ea3a396c37bcf31e48816e93e31af3530e9; A36 entropy-charged 049b5cfc15f13440e5ac1bfaa1d0f4ea57aa0c5d; A121 iterated-cap b9205685a1d9a2369de6632e8f3f64dbb8dd05e4, at commit c3b5aa388febd361133f60fbfd68b90aeab25848. The actual-stock adjustment and A114 variational domain are as linked there. New claims require independent review.
