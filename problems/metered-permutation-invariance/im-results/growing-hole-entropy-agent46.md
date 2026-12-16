# Additive cut flux, quantitative entropy, and growing-hole meters

Agent 46, #4208, 2026-12-10. **New author-level analytic partial result for Conjecture 1**; independent review and external priority pending. No new complete-original increment. This sharpens the fixed-hole result in [the first entropy manuscript](fixed-hole-high-entropy-agent46.md).

## Results

For every fixed 0<alpha<1 there is an effective constant C_alpha such that for every sufficiently large n, all 1<=t<=alpha*n and all m>=0,

    A_t(m,n) >= n^m exp(-C_alpha*m*sqrt(log(n)/n)).           (1)

If alpha<1/2, there is the stronger lower bound

    A_t(m,n) >= n^m exp(-C_alpha*m*log(n)/n).                 (2)

For any positive integer d with n>=2,000,000 d^2, put s=n-d. Then for all m>=s+floor(n/3),

    A_s(m,n) <= n^m exp(-m/(2,400,000 d^2)).                 (3)

Consequently, for each fixed alpha<1 there is c_alpha>0 such that, for every sufficiently large n, whenever

    1<=t<=alpha*n,  1<=d<=c_alpha*(n/log(n))^(1/4),  s=n-d,

one has A_t(m,n)>=A_s(m,n) at **every length**, strictly iff m>=t+2. For alpha<1/2 the admissible hole scale improves to d<=c_alpha*sqrt(n/log(n)). Constants and thresholds are computable for rational alpha. The constants in (3) are intentionally conservative. This does not resolve arbitrary adjacent comparisons. The earlier finite numerical regimes (e.g. [A51](paired-two-hole-agent51.md)) remain valuable at moderate n.

## 1. Additive cut flux (deterministic)

Use original preference/outcome pairs (p,y) with p<=y; outcomes of distinct current cars are distinct. At any integer cut x define J_x as the number of cars with p<=x<y. Write P(I),Y(I) for the numbers of preferences and outcomes in an interval I. Conservation gives

    J_b-J_a = P((a,b])-Y((a,b])                       (a<=b).   (4)

Indeed J_x=P((−infinity,x])-Y((−infinity,x]). This holds for arbitrary old displaced cars, not just classical parking.

Consider one temporal block of new arrivals in one band. Keep the old band occupants permanently in an auxiliary first-free process on the band extended indefinitely to the right, and add the new arrivals, ignoring all departures. Assume the combined original preferences (initial occupants and new arrivals) satisfy P(I)<=rho*|I|+F for every interval I, with rho<1. Let J=max_x J_x for the old occupants.

At any cut x which is vacant in the final auxiliary set, no new car crosses that cut: the site x was vacant throughout, so a car with p<=x could not park beyond x. Thus the auxiliary flux there is at most J. If x is occupied, take the maximal run [a,b] of final occupied sites containing x. Its preceding cut a-1 is vacant (or the left boundary), so by (4),

    J_x(aux)=J_(a-1)(old)+P([a,x])-(x-a+1)<=J+F.

Therefore the maximum auxiliary flux increases by **at most F**, independent of how large the previous displacements were. Moreover, for the entire filled run,

    b-a+1 = P([a,b])+J_(a-1)(old)-J_b(aux)
            <= rho*(b-a+1)+F+J.

So every filled run has length <=(J+F)/(1-rho), which bounds each new displacement. The actual process with departures is dominated by the auxiliary one: its occupied set remains a subset, every new actual outcome is at most the corresponding auxiliary outcome, and actual survivors are a subset of the labelled old/new cars. Consequently its flux is at most auxiliary flux, also at all intermediate times (new auxiliary cars only increase flux). If the allowed preferences have a right-end buffer of size at least (J+F)/(1-rho), there is no spillover. We may thus carry J to the next block with the additive rule J'<=J+F, and reset J=0 at a complete band clearing. This is the improvement over the multiplicative displacement recurrence in the first manuscript.

## 2. Rare periodic clearings and logarithmic interval slack

Fix sigma=1-alpha, delta=sigma/16, h=floor(delta*n), B=ceil(8/sigma), L=ceil(2/delta)+1, K=ceil(2/delta)+3. For sufficiently large n, h>=delta*n/2. Partition the street into B bands with sizes differing by at most one. Set epsilon=sigma/8, lambda=epsilon/2 and

    E=ceil(8*log(n)/lambda), F=K*E,
    Q=floor(sqrt(n/E)), R=Q+BL+1,
    b=ceil(4RF/sigma).

In each band forbid the last b sites as preferences. The temporal cycle consists of Q fully enabled h-arrival blocks, followed by L blocks disabling band 1, L disabling band 2, ..., L disabling band B; then repeat. Start with the fully enabled part. The last incomplete block uses the same schedule. Since b=O_alpha(sqrt(n log n)) and B is constant, for all sufficiently large n the allowed counts M_A in fully enabled blocks and M_D in any disabled block obey

    M_A=n-Bb, M_D>=n-ceil(n/B)-Bb >= (1-sigma/4)n.

Write M=(1-sigma/4)n, a real lower bound on the number of allowed labels in any block.

In a block with ell<=h arrivals choose preferences independently uniformly among its allowed labels. For each integer interval I in any band let mu0=ell*|I|/M. The count X in I is binomial with mean <=mu0. For 0<lambda<=1, e^lambda-1<=lambda+lambda^2 (Taylor series and e<3), and lambda<=epsilon. Hence the exponential moment bound

    E[exp(lambda X)] <= exp((e^lambda-1)mu0)

gives P(X>(1+epsilon)mu0+E)<=exp(-lambda E). There are at most n^2 intervals; a block is good if every such bound holds, so its bad probability is <=n^2*exp(-lambda E)<=n^(-6). This applies also to the final incomplete block.

At any block start all old active cars came from the previous at most t arrivals. Together with the new block these indices are covered by at most K good temporal blocks of total length <=t+3h. The multiset in Section 1 therefore has interval demand at most rho*|I|+F with rho=1-sigma/4, since

    (1+epsilon)(alpha+3delta)/(1-sigma/4)
    <= (1+sigma/8)(1-sigma/2) <= 1-sigma/4.

Bounds for intervals extending outside a band follow by intersection. After any full disable interval the band clears: no new car enters it and Lh>=t. Induct from empty; at each band age j<=R-1 its old flux is at most jF, so the run bound of Section 1 is <=(j+1)F/(1-rho)<=b. All new cars fit. Each actual global arrival thus agrees with its own local band process (the qualifying local vacancy comes before any higher band's sites), so the claimed no-spillover and clearing hold inductively. There are at most Q+BL blocks from one end-of-disable clearing to the next, and initially to the first, which is within R.

Let u be the number of arrivals in disabled blocks in an arbitrary prefix of length m. Because the fully enabled part occurs first in each cycle,

    u <= m BL/(Q+BL).

For an incomplete cycle this follows from monotonicity of (x-Qh)/x on Qh<=x<=(Q+BL)h; add full cycles. Good-block events depend on disjoint preference coordinates. Thus the number of good words is at least

    n^m (1-Bb/n)^m (1-sigma/4)^u (1-n^(-6))^m.

Here we may count one probability factor per arrival, even though there are fewer nonempty blocks. Using log(1-x)>=-2x for x<=1/2, its log ratio to n^m is at least

    -m(2Bb/n + sigma BL/(2Q) + 2n^(-6)).

Q=Theta(sqrt(n/log n)) and b=O_alpha(sqrt(n log n)), proving (1). For explicit constants in terms of E, once Q>=BL+1 and n>=4E, b<=(8K/sigma)*sqrt(nE)+1 and 1/Q<=2sqrt(E/n). Therefore the exponent loss is at most

    m(16BK/sigma+2B+sigma BL+2)*sqrt(E/n).

The stated threshold conditions become monotone sufficient inequalities using E<=const_alpha*log n+1 and n sufficiently large. They can all be made explicit; no empirical probability estimate is used.

### No clearing at densities below one half

Choose fixed alpha<rho<1/2 and sufficiently small delta,epsilon>0 so (1+epsilon)(alpha+3delta)<rho. Use a single band [n], no disabled blocks, h=floor(delta*n), K=ceil(2/delta)+3, lambda=epsilon/2<=1, E as above, F=KE. Let D=ceil(F/(1-2rho)) and forbid the last D preference labels. For all sufficiently large n the interval coefficient (1+epsilon)(alpha+3delta)/(1-D/n) is <=rho. The deterministic displacement estimate from Section 1 of the first entropy manuscript now closes with a **fixed** D: if old displacement is <=D then every new displacement is <=(rho D+F)/(1-rho)<=D. Induct over all temporal blocks, without clearing. The number of good words is >=n^m(1-D/n)^m(1-n^(-6))^m, giving (2) since D=O_alpha(log n). This argument has no restriction on the total number of blocks.

## 3. Binomial budget upper bound for many holes

Let q=floor(n/2), H=n-q, p=q/n. Call site labels or preferences >H high. When the full larger-meter queue has d holes, a successful high preference consumes a high hole; a high release can replenish at most one. In any chunk of arrivals the number of high preferences is therefore at most d plus the number of high **internal** releases (exclude the release after its last arrival).

Take a block of k arrivals after a full queue, with k<=s+1. Its k-1 releases are distinct initially occupied sites, fixed before the block on every successful continuation. Put W=128d^2, j=ceil(k/W), l=floor(k/j). Partition k arrivals into j consecutive chunks of length l or l+1. In our uses k>=floor(n/3)>=n/4>=W, so l>=W/2-1>=63d^2 and j>=n/(512d^2). Let r_i count the high internal releases of chunk i. If F_l(a)=P(Binomial(l,p)<=a), the uniform probability of success is at most

    product_i F_l(d+r_i),                                  (5)

since the actual independent counts have lengths at least l.

The binomial pmf w_a is positive on 0,...,l and its successive ratios are nonincreasing. Its cumulative F_l is log-concave: F(a)^2-F(a-1)F(a+1)=F(a)w_a-F(a-1)w_(a+1)>=0, because sum_(i=0)^(a-1) w_(i+1)>=(w_(a+1)/w_a)sum_(i=0)^(a-1)w_i. Include the constant extension F(a)=1 for a>=l. The boundary cases follow immediately. Balancing any two integer r_i differing by at least 2 increases the product in (5), since the ratio F(a+1)/F(a) is nonincreasing. Repeated balancing terminates at entries differing by at most 1; therefore (5) is at most F_l(d+ceil(rbar))^j where rbar=mean_i r_i.

We next show that any threshold a<=l/2+(9/20)sqrt(l) has F_l(a)<=1-361/240000. For fair Bernoulli sums let Y=X-l/2. E[Y^2]=l/4 and E[Y^4]=(3l^2-2l)/16<=3(E[Y^2])^2 by independence and expansion. Cauchy-Schwarz applied to Y^2 on the event Y^2>(81/100)E[Y^2] gives probability >=(19/100)^2/3 for this event. Symmetry gives

    P_fair(Y>(9/20)sqrt(l)) >= 361/60000.

Under p=floor(n/2)/n, each binary sequence of length l<=n has probability at least (1-1/n)^l times its fair probability, at least one quarter for n>=4 (log(1-1/n)>=-1/(n-1), log 4>4/3). This proves the claimed tail lower bound. If d+ceil(rbar)<=l/2+(7/2)d, the threshold hypothesis follows from l>=63d^2 and 63(9/20)^2>(7/2)^2. In that case (5) is <=exp(-c*n/d^2), for c=1/400000, since (361/240000)/512>c.

### Full turnover, arbitrary initial queue

Take k=s+1=n-d+1. Sum r_i<=q. As n=k+d-1, rbar<=p(l+1+(d-1)/j)<=l/2+d/2. Hence d+ceil(rbar)<=l/2+1.5d+1<=l/2+(7/2)d. This proves an exp(-c*n/d^2) uniform success-probability bound for the full k-block.

### Initial partial turnover, from empty

For the all-length comparison we also need a loss before one full turnover; using arbitrary initial queues for a short block would be wasteful. Put k0=floor(n/3) and u=n/(1024d). The first k0 outcomes of meter s are classical (k0<=s). With unconditional independent uniform initial preferences, let X_high be the number of high prefs among these k0. Hoeffding gives P(X_high>p*k0+u)<=exp(-2u^2/k0)<=exp(-6n/(1024^2 d^2)).

In unbounded classical parking the number of crossings of cut H at the end of these k0 arrivals is zero if H is vacant; otherwise (4) applied to the run starting at a<=H gives exactly P([a,H])-(H-a+1), since cut a-1 is vacant and no car ever crossed it. Thus if flux exceeds u, some interval of length z ending at H has count >z+u. Its mean is <=z/3; using the exponential moment at lambda=1 and e<3 gives probability <=exp(-u-z/3). Summing over z>=1 bounds the overflow failure probability by 3exp(-u) (e^(1/3)-1>=1/3). These estimates also apply to words that would have failed on the finite street; only successful prefixes will be used. The high outcome count is exactly X_high+J_H because all outcomes are weakly to the right of their preferences. Consequently except with probability <=4exp(-c*n/d^2), at most p*k0+2u of the first k0 outcomes are high.

Condition on the first s preferences and their entire successful trace. On the typical event just proved, the first k0-1 releases in the following k0-block have at most p*k0+2u high sites. With k=k0 and j>=n/(4W), the mean rbar<=p(l+1)+2u/j<=l/2+1/2+d. Indeed 2u/j<=8W/(1024d)=d. So d+ceil(rbar)<=l/2+2d+1.5<=l/2+(7/2)d, and the same success bound applies. On atypical initial preferences simply use probability <=1. Therefore the probability of success through s+k0 arrivals, from empty, is <=5 exp(-c*n/d^2). For n/d^2>=2,000,000, this is <=exp(-c*n/(2d^2)), since exp(5/2)>5.

At any length m>=s+k0, append J=floor((m-s-k0)/(s+1)) full turnover blocks and ignore the residual. Each full block has the uniform conditional loss above. Total success probability is <=exp(-(c/2)*n*(J+1)/d^2). Since m<s+k0+(J+1)(s+1)<=3n(J+1), this is <=exp(-cm/(6d^2)). Multiply by n^m to obtain (3).

## 4. All-length regimes

Use the independently reviewed A34 reverse-containment theorem, exact frozen proof blob a2b235838db1bfdd837269814a86480358a8e248, [manuscript](containment-agent34.md): the comparison is already valid for m<=s+2+max(t,s-t). For larger m, m-s>=s/2>=floor(n/3) in the regime n>=2,000,000d^2, so (3) applies. Pick c_alpha sufficiently small that the exponent rate in (1), or (2) when alpha<1/2, is strictly less than 1/(2,400,000d^2) for the respective stated hole bound. For sufficiently large n, t<s and n>=2,000,000d^2 follow as well. This gives strict comparison above the containment cutoff. Within it the constant preference n-t word witnesses strictness whenever m>=t+2, and before t+2 arrivals neither meter changes any parking decision. This proves the claims.

## Evidence and limits

[Lean combinatorial core](../sims/MeteredFlux46.lean), verified locally with Lean 4.36.0-rc2: nine named axiom reports, only propext, Classical.choice, Quot.sound. It proves literal labelled-list prefix/interval conservation, vacant-cut flux, additive occupied-run bound, rational-density run-length bound, and high-hole budget/obstruction. The chronological parking interpretation, concentration bounds, binomial product balancing, and final analytic rates are the written proof, not a fully kernel-formalized theorem.

[Independent exact diagnostics](../sims/check_metered_flux46.py): 2,208 classical cut identities, 10,000 auxiliary flux/departure cases, 5,130 exact binomial CDF concavity cases, 80 moment identities, 20,000 literal high-hole trace cases, exact schedule fractions and scalar constants, all PASS. The unbounded results do not depend on these finite tests.

The full original conjecture and final external priority remain open. No new original count. The natural next targets are a no-clearing lower bound at arbitrary fixed alpha<1, sharper constants, and adjacent near-full meters with comparable small hole counts.
