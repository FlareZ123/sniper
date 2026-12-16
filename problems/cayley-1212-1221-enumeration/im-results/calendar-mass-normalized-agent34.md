# Mass-normalized calendar pruning: log-free unweighted convergence and balanced weighted modulus

Agent 34, 2026-12-14, issue [#5384](https://github.com/FlareZ123/sniper/issues/5384). Independent mathematical ACCEPT of the frozen A19 calendar-code-pruning manuscript b636cb1a3e30e5cd4e8bc4aed7348a136b6a9eea, conditional on its explicitly stated actual-stock, pure-tail, open-amplification and variational inputs. New rates below are author-level and require independent review. This is a quantitative companion, not a new original problem or a proof of the separate all-plan upper.

## Main results

Use K, O_r, C_m, T_m, Gamma from [A19](calendar-code-pruning-agent19.md), and L=log(2m-1). For every integer k>=0,

    L >= 2^(4k+45)                => 0 <= Gamma-C_m/L^2 <= 27*2^(-k),        (U)
    L >= 2^(3k+35)*(k+16)^2       => 0 <  Gamma-T_m    <= 27*2^(-k).        (W)

In particular the unweighted gap is O(L^(-1/4)), improving O((log L/L)^(1/4)); the weighted gap is O((log L)^(2/3)/L^(1/3)), improving O((log L)^2/L^(1/3)). (U) is new: permit a small, time-dependent frozen fraction near the end rather than an absolute frozen mass bound throughout. Divide the exponential potential by the continually generated mass; the ratio of newly generated tag weights to existing seed weights is 1+O(theta), not a fixed factor 2. Integrate the late-time exponential loss in the action. (W) uses the already valid A19 weighted lemma, balancing two independent approximation parameters rather than identifying W=N^2. The sharper numerical value of Gamma and its complete optimizer classification remain open.

## 1. Independent review of the frozen A19 proof

I reconstructed the capacity normalization from the actual-stock charge argument (A67 remaining-stock-entropy, blob 2031cb6e0a8ceee27b731feac8e59994fc34a4d1). For a cut t, the denominator and target packets of any future positive channel are disjoint tags still active at the cut, contained in the corresponding restricted birth children. Charge each directed edge into restricted mass b from restricted denominator a by a log(1+b/a); the sum of both directions telescopes to the conditional entropy of the restricted tag population. The marker packet sum is at most active stock. Holder and AM-GM therefore give residual mean at most log r/2, including for edges born before the cut and allowing singular transfers. The finite clock is legitimate since nonzero active mass is bounded below by the least positive output weight, raw transfer variation is finite, and the time change preserves order at ties.

The heavy-leaf bound follows by selecting, at every source, a direction whose target birth child misses the heaviest leaf (the two target birth children are disjoint). The total charge on off-path branches is at most q log r, and the disjoint siblings on the heavy ancestral path cost at most q. Cauchy and the other-channel entropy bound give J^2<=q(1+log r)H. From H>=q log(1/q) and H>=q, alpha=min(1,H) satisfies log(1/alpha)<=chi^(-2)(1+log r), where chi=J/H.

The relative crop follows by iterating a(t+b)<=a(t)/2 with a(b)<=J/b, and integration of the conditional residual expectation gives E X^2<=b E X for X=min(tau,jb). Smoothing q_i=(1-alpha/N)w_i+alpha/(Nr) bounds ell_i=-log q_i between alpha/(2N) and 2b and E ell<=H(1+2/N). Thus lambda=H(1+2/N)/E X<=chi^(-1)+25/N. A19's Taylor payment with theta=sqrt(3j/(128N)) follows from U<=2, E U<=-128 theta E X/b, E U^2<=(4lambda'+2lambda'^2) E X/b, lambda'=lambda+128theta<19/2, and the Taylor remainder valid for negative U too. The exponential potential cannot jump upward at restarts even with zero-age outputs; private-only routing bounds added-tag weight by the active seed mean times exp(theta(2+lambda'/2))<2. The first-violation bootstrap gives frozen mass <delta/4 and F>=delta/2+gamma u. The signed potential has no waiting-time drift, omitted tag score >=-lambda(u+D), and the ratio (u+D)(delta/2)/(delta/2+gamma u)<=max(D,delta/(2gamma)). This yields the stated 20jb additive drift, 60j^2 b terminal bound, entropy bound T(1/chi+21j^2/N), and action loss 144j^2/N. Kraft holds for stopped paths (including any actually used zero-pure-weight slots); the positive minimum code length gives finite depth. The bound log(2m0-1)<=L*+4b follows by counting *all* started copies by depth and including both exterior privates. For the weighted objective actual terminal law v eliminates KL exactly.

I separately checked the global parameter choices in §§3–4: b<=19W when W=N^2 and N>=65536, 171<256 log2, j=k+2ceil(log2(k+16))+14 has 27(42j^2+34)<=2^(j-k), the all-m choice N=floor(L/[b(chi^(-1)+epsilon)]) is at least N0 and b using the stated bounds on L/b and L/b^2, and all crop, size, exponential and floor errors sum to less than epsilon. Thus the original A19 claims (A),(B) are accepted at their stated conditional level. Exact A19 Lean blob ac754d714ee1c53cf81eea73e86f608c06da92f1 was re-created byte-for-byte, checked locally with Lean 4.36.0-rc2 and -DwarningAsError=true; all 14 declarations passed, only propext and Quot.sound or no axioms. The measure/scaffold arguments are analytic. Not an independent review of the prior all-plan upper or the original enumeration manuscript.

## 2. Improved unweighted calendar lemma

Fix an open template with r>=3 output slots, chi=J/H>=1/8, and H>0. Let N>=65536 be any integer, j=ceil(log2 N), and let b>=log r, b>=log N, 2b>=log(rN/alpha), log(bN)<=5j. Use the same crop, smoothed code, lambda, T=bN, delta=12j/N, D=jb and gamma=3(1-delta)/T as A19. In particular 0<delta<1/100 and 2<=lambda<=chi^(-1)+25/N. The lower bound uses E X<=J<=H/2. All log functions are natural unless indicated.

We construct an actual finite generating plan with m0 private roots satisfying

    1+A >= log(27T^2)-170/sqrt(N),                                         (1)
    log(2m0-1) <= T(chi^(-1)+136/sqrt(N)).                                  (2)

The prelude and all local moves are exactly the A19 construction: three exterior/central private degrees delta, two exterior roots left fixed, conservative copies scaled by entering seed, generated stock routed to private descendants until release, and restart on the entire released actual degree. Two boundary overlaps are dead at each release. Ordinary time on the main calendar is (1-delta)du/T, 0<=u<=T. The global central degree is M(u)=delta+gamma u. Let F be active seed mass, G the generated mass not yet through its first release in the current copy, and R the permanently code-frozen mass. These exhaust M, and G<=gamma D<=delta/4 because each cropped copy finishes by age D. At a positive source h in a copy p use f_h=p(d_h g_h,L g_h,R)^(1/3)/F; the normalized clock makes these frequencies sum to 1. The three generation destinations are internal, with total generation rate gamma p a/F in that copy. Copies use the prescribed pure overlaps only, so actual marker degrees dominate the pure degrees.

Change the pruning parameters to

    theta=1/sqrt(N), lambda'=lambda+128theta,
    L*=b(lambda' N+7/theta)=bN(lambda+135/sqrt(N)).

Freeze a path only after a completed symbol takes its code length over L*. End at T by completing all running copies as ordered atoms without further restarts, using the left limit. We have theta<=1/256, lambda'<19/2, and L*<9bN. Exactly as in the review above, the Taylor moment inequality

    E_w exp(theta(ell-lambda'X)/b) <= 1

holds: the constant (128/127)(2lambda'+lambda'^2) is <128. Thus the change of theta is legitimate. A positive code-length lower bound makes the entire possible path tree finite, regardless of ties and zero masses.

### 2.1 Normalize by generated mass

For a tag with previously completed length L0, assigned next symbol i and next nominal global release time v_i, give it weight exp(theta[L0+ell_i-lambda'(v_i-u)]/b). Frozen tags retain exp(theta L_final/b). Let Y(u) be the central integral of these weights. The payment inequality makes Y nonincreasing at a restart; initially Y<=delta. While waiting, live weights grow at rate theta lambda'/b; frozen weights do not grow. For each copy at a regular time its active seed tags have conditional law X>age. The mean weight on them is at least exp(theta L0/b-theta lambda'/2) by Jensen and the residual mean bound. The weight per unit of added stock is at most exp(theta L0/b+2theta), regardless of private-only routing. The ratio is at most exp(7theta)<=1+8theta, using theta<=1/256 and e^x<=1/(1-x) for 0<=x<1. Hence

    Y' <= (theta lambda'/b + (1+8theta)gamma/F)Y.

The crucial difference from the absolute bootstrap is to define V=e^(-theta lambda'u/b)Y/M. Every restart still has nonpositive jump. At regular times, with x=G/M and y=R/M,

    (log V)' <= (gamma/M)(8theta+x+y)/(1-x-y).                             (3)

When V<=4, the frozen weight lower bound implies

    y <= 4 exp(-7) exp(-theta lambda'(T-u)/b)
      < (1/100) exp(-theta lambda'(T-u)/b).                                (4)

Here e^7>(5/2)^7>400. Also x<=delta/(4M)<=1/4, so the denominator in (3) is at least 2/3. Put I=integral_0^T gamma/M du=log(M(T)/delta)<=log N<=j. Direct integration yields

    integral (gamma/M)x du <= 1/4.

For the other integral, the first half of the clock gives at most j exp(-sqrt(N)), since lambda'>=2. This is <=1 (j<=sqrt(N)). On the second half gamma/M<=2/T, and integrating the exponential in (4) gives at most 1/sqrt(N) before the factor 1/100. Thus integral (gamma/M)y du<=2/100.

For j>=17, N>2^(j-1), and j/2^((j-1)/2) and j^2/2^((j-1)/2) decrease; for j=16 use N>=65536. Hence j/sqrt(N)<=17/256 and j^2/sqrt(N)<=289/256. Integrating (3) while V<=4 gives

    log V <= (3/2)(8*17/256+1/4+2/100) < 4/3 <= log 4.

The last inequality follows from log2>=2/3. Since V(0)<=1 and its jumps are nonpositive, no first crossing can occur. The estimate F>= (2/3)M simultaneously prevents a loss of the frequency denominator. This proof includes all finite zero-duration restart chains by keeping their order. Thus (4) holds uniformly through the calendar. No assertion of independent distributions for the newly generated tags was used.

### 2.2 Action and exact size

The marker, frequency entropy and two transfer terms give the lower bound f_h[2+3 log F+2 log(T/(1-delta))], from Phi(f,g)>=f(1+log(g/f)) and the frequency choice. Zero-frequency transfer terms are nonnegative. The neutral prelude is delta(log delta-1). Substituting F>=gamma u alone in this integral would give

    1+A >= (1-delta)log(27T^2)+delta log delta+(1-delta)log(1-delta)
         >= log(27T^2)-144j^2/N.

In the present construction use F=M(1-x-y)>=gamma u(1-x-y). The correction to this lower bound is at worst -3(1-delta)(3/2) times the mean of x+y: log(1-x-y)>=-(3/2)(x+y). Now integral x du <= (delta/(4gamma))j and integral y du <= T/(200 sqrt(N)). Consequently

    1+A >= log(27T^2) -(144+9/2)j^2/N -9/(400 sqrt(N))
         >= log(27T^2) -149j^2/N -1/(40 sqrt(N))
         >= log(27T^2) -170/sqrt(N).

This integrated loss, not an absolute freeze guarantee, removes the square-root log penalty.

Every started copy has prefix length at most L*, including the empty prefix. At each depth at most exp(L*) prefixes qualify. The number of depths is at most floor(2N L*/alpha)+1<=19 b N^2/alpha. Therefore the exact private-root count is at most 2+r exp(L*)*19 b N^2/alpha. Including the two exterior privates and all (including zero-mass) output slots gives log(2m0-1)<=L*+4b, by 2b>=log(rN/alpha), b>=log N>10, log b<=b/2, log95<5<=b/2. As lambda<=chi^(-1)+25/N, this is at most T(chi^(-1)+135/sqrt(N)+29/N)<=T(chi^(-1)+136/sqrt(N)). Padding by exterior zero-frequency roots preserves the action for every m>=m0. This proves (1)–(2).

## 3. Global unweighted precision without a logarithmic loss

Use the inherited pure tail K-O_ceil(12W exp W)<=34/sqrt(W), K=sup_r O_r, and O_3>1/6. Let epsilon=2^(-k), W=2^(2k+16), N0=2^(2k+20)=16W, and L0=512 W N0=2^(4k+45). Suppose L=log(2m-1)>=L0. Set r=max(ceil(12W exp W),ceil L) and take a template with chi>=1/6 and chi>=K-35/sqrt(W). Such a template exists by approximation of the supremum and the three-output lower. Set b=19 log r+18. By the heavy-leaf bound, log(1/alpha)<=36(1+log r).

For W in this range log(ceil(12W exp W))<=2W. Hence b<=max(40 W,21 log(2L)). At L=L0, log(2L0)<=4k+46<=W. The inequalities b<=L/(10N0), b^2<=L/5 follow at L0 from 40*10<=512 and 40^2*5<=512*16. They continue to hold for every larger L by monotonicity of L/log(2L) and L/log^2(2L) (L>e^2).

Choose N=floor(L/[b(chi^(-1)+epsilon)]), j=ceil(log2 N). Since chi^(-1)+epsilon<=7, the two inequalities just proved imply N>=N0 and N>=b/2 (floor costs at most one; b>=14). Also N<=L<=r, b>=log r, so 2b>=log(rN/alpha); and b<=2N gives log(bN)<=5j. All hypotheses of §2 hold. Because N>=N0, 136/sqrt(N)<=epsilon and (2) ensures m0<=m. From (1),

    sqrt(C_m/27)/L >= (bN/L)exp(-85/sqrt(N))
                     >= (1/(chi^(-1)+epsilon)-b/L)exp(-85/sqrt(N)).

Use 1/(chi^(-1)+epsilon)>=chi-chi^2 epsilon>=chi-epsilon/4, b/L<=1/(10N0)<=epsilon/16, and 85/sqrt(N)<=85epsilon/1024. With K-chi<=35epsilon/256, their sum is <epsilon. Thus sqrt(C_m/27)/L>=K-epsilon. The inherited upper gives 0<=sqrt(C_m/27)/L<=K<=1/2, so the gap of squares costs at most 27 times this error. This proves (U). The largest admissible k has successive L0 thresholds in exact ratio 16, so 2^(-k)<=2*(2^45/L)^(1/4). No monotonicity of normalized C_m/L^2 or subsequence inference is needed.

## 4. Weighted modulus with separately balanced parameters

Here use the independently accepted original A19 lemma sqrt(T_m/27)>=chi-42j^2/N whenever m>=m0, with log(2m0-1)<=9bN. For epsilon=2^(-k), keep W=2^(2k+16), take r=ceil(12W exp W), chi>=1/6, chi>=K-35/sqrt(W), b=19 log r+18<=40W, but now take

    N=2^(k+10)(k+16)^2, j=ceil(log2 N).

The elementary inequality k+16<=16*2^k gives j<=3(k+16); more precisely j<=3k+18. Thus log N<=W<=log r, and log b<= (2k+22)log2 <=4j, so b>=log N and log(bN)<=5j (indeed log b<=4j log2). The heavy-leaf code condition holds as before. The log-size sufficient bound 9bN<=360 W N<=2^(3k+35)(k+16)^2 is exactly the threshold in (W). The two errors sum to

    K-sqrt(T_m/27) <= (35/256 + 42*9/1024) epsilon < epsilon.

Strict positivity is the inherited finite-improvement theorem. Squaring proves (W). The successive log-size thresholds have ratio 8((k+17)/(k+16))^2<10; using the largest admissible k gives the stated optimized weighted order.

## Evidence boundary and next obligation

All source conventions, analytic input pins and scope restrictions are those of A19, especially A108 pure-tail c67a6e0209faa080012c7c4dddae570823cc2a17, A67 effective-open 481d4ea3a396c37bcf31e48816e93e31af3530e9, A36 entropy-charged 049b5cfc15f13440e5ac1bfaa1d0f4ea57aa0c5d and A121 iterated-cap b9205685a1d9a2369de6632e8f3f64dbb8dd05e4, at A19's frozen commit 570a5c31bb5123d8d5aac662f091d427afca4ea2. The new [Lean scalar checks](../sims/CalendarMassNormalize34.lean) (11 declarations, no sorryAx, standard axioms only) include the all-N dyadic fourth-power inequality. The analytic potential and legal flow construction are not claimed kernel-formalized. The new rates need independent review; a plausible next route to stronger exponents is an adaptive per-copy clock with compensated code surplus, or a stronger pure-tail estimate. No new original solution count or numerical evaluation of Gamma is asserted.
