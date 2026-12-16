# Fixed-hole meters versus all fixed subcritical densities

Agent 46, issue #4208, 2026-12-10. **New author-level partial theorem for Conjecture 1; independent review and external priority not yet established.** No computational certificate is required for the theorem. The bound is effective but deliberately very large.

## Statements

Let A_u(m,n) count successful words of m preferences in [n] for the original meter u: a car parks at the least available position at least its preference, then the oldest car departs if the active queue has grown to u+1. Write M_u for the set of such words.

**Theorem 1 (uniform high entropy).** For every real 0<alpha<1 and 0<eta<1 there is an effective N(alpha,eta) (for rational inputs, the explicit procedure below) such that, for every n>=N, every integer 1<=t<=alpha*n, and every m>=0,

    A_t(m,n) >= ((1-eta)n)^m.

In particular the normalized m-th root tends uniformly to 1 over this entire set of meters and all positive lengths.

**Theorem 2 (all-length fixed-hole comparison).** Fix a positive integer d and 0<alpha<1. For all sufficiently large n (an effective threshold for rational alpha), every integer 1<=t<=alpha*n and s=n-d satisfies t<s and

    A_t(m,n) >= A_s(m,n) for every m>=0,

with equality precisely for m<=t+1. This includes every fixed proportion below one for the two-hole diagonal, and every other fixed number of holes. Previous explicit two-hole result: [A51](paired-two-hole-agent51.md) proves n>=6600 and 100t<=23n; that much smaller effective cutoff remains useful.

The only problem-specific dependency is the independently reviewed exact reverse-containment theorem [A34](containment-agent34.md), manuscript blob a2b235838db1bfdd837269814a86480358a8e248: for 0<t<s<n, M_s(m,n) is contained in M_t(m,n) if m<=s+2+max(t,s-t). We do not assume any stronger pathwise monotonicity.

## 1. Deterministic displacement estimate

Consider a consecutive spatial band, with all preferences in it, during a block of at most h arrivals on the entire street. Initially occupied band sites have original preferences no greater than their positions and displacement at most D. Ignore all departures during this block and run an auxiliary first-free parking process on the band extended indefinitely to the right, with the same initial occupied sites and just the new preferences in the band, in chronological order. Suppose that the multiset of original preferences of the initial band occupants and all new preferences satisfies, for every integer interval I,

    count(I) <= rho*|I| + F,   0<rho<1.

For every maximal consecutive occupied run [a,b] of the *final auxiliary* occupied set, each new car in that run has original preference >=a: otherwise the vacant site a-1 would have been free when it arrived and would have been chosen before any position in the run. At the left boundary this follows instead from the band's preference domain. Initial occupants in the run have preferences >=a-D. All cars in the run have preferences <=b. Thus its length r satisfies

    r <= rho*(r+D) + F,  hence r <= (rho*D+F)/(1-rho).

Every new car's displacement is at most this run-length bound (every integer between preference and outcome is occupied in the final auxiliary set).

The local actual process is dominated by this auxiliary process: its occupied set starts equal and stays a subset of the auxiliary occupied set. At a common insertion the actual first-free site is at most the auxiliary first-free site. If it is strictly smaller, it was already occupied in the auxiliary set. Removing actual departing cars preserves inclusion, even at times when a car arrives in another band. This proves the claimed dominance on the extended band. If all allowed preferences have a right-end buffer of at least the run-length bound, both processes' new cars fit inside the band. In particular displacements in the actual process never exceed

    max(D, ceil((rho*D+F)/(1-rho))).

This reasoning concerns occupied positions, not just counts, so it remains valid with arbitrary individual departures among the old and new cars.

## 2. A high-entropy language of successful words

Set sigma=1-alpha, delta=sigma/16, h=floor(delta*n). For n large enough h>=delta*n/2. Choose fixed integers B=ceil(8/min(sigma,eta)), L=ceil(2/delta)+1, K=ceil(2/delta)+3, R=2BL+2. Split the street into B consecutive bands with sizes differing by at most one. Divide time into h-arrival blocks. Disable band 1 for the first L blocks, band 2 for the next L, ..., band B for the next L, then repeat. A final incomplete block uses the same band schedule. Since Lh>=n>=t, a disabled band clears completely during its L-block pause, provided there is no cross-band spillover. We will prove that property by induction, not assume it.

Let E=ceil(n^(2/3)). Set C_0=0 and C_(j+1)=1+ceil(2(C_j+K)/sigma) for 0<=j<R. In every band forbid the last b=C_R*E sites as preferences, as well as forbidding the whole disabled band. For sufficiently large n all bands have more than b sites. The number M_j of allowed labels in block j is at least

    M = n-ceil(n/B)-B*b >= max((1-sigma/4)n,(1-eta/2)n).

Indeed B is fixed and b=o(n); the inequalities are strict in the limit because 1/B<=min(sigma,eta)/8.

For a block of ell<=h arrivals choose each preference independently uniformly from its allowed labels. Call the block good if, for every integer interval I within any band, the number of preferences in I is at most ell*|I|/M + E. The mean is at most ell*|I|/M. The elementary Hoeffding bound for the sum of ell independent indicators, followed by a union bound over at most n^2 intervals, gives bad probability at most

    p_n = n^2 exp(-2E^2/h) <= n^2 exp(-2*n^(1/3)).

This bound holds also for the last nonempty incomplete block. Choose n large enough that p_n<=eta/2.

Consider a good-word prefix entering a new block. All old active cars belong to the immediately preceding t arrival indices (or fewer if the street is not yet full). These indices together with the new block are covered by at most K temporal blocks, whose combined lengths are at most t+3h. The good-block bounds, also valid for an interval extending outside a band by intersection, show that the multiset of preferences of old occupants of any band together with all its new preferences has interval count at most

    (t+3h)|I|/M + K*E <= (1-sigma/2)|I|+K*E.

For the last inequality, (alpha+3delta)/(1-sigma/4)=(1-13sigma/16)/(1-sigma/4)<=1-sigma/2. The bound does not require independence after conditioning on previous good blocks.

Start from the empty street. Each band has at most R temporal blocks from the beginning of time or from the end of its most recent full disabled interval to its next such clearing (R is a conservative upper bound). If its maximum old displacement is <=C_j E at age j, the deterministic estimate with rho=1-sigma/2 and F=K E gives every new displacement <=C_(j+1) E, and the same bound holds for the old survivors. Since C_(j+1) E<=b until the next clear, allowed preferences fit in the band. The actual entire-street process agrees with the local processes at each arrival: its preferred band has an available qualifying position, and no earlier position in another band can be the first free position weakly to the right of that preference. Thus there is no spillover. When a band is disabled it receives no cars, and clears after Lh>=t arrivals. This establishes the induction, including every incomplete terminal block. Every word good in each temporal block parks successfully.

The good-block conditions use disjoint sets of preference coordinates. For m>0 the number of nonempty blocks is at most m. Consequently the number of good words is at least M^m(1-p_n)^m >= ((1-eta)n)^m, since (1-eta/2)^2>=1-eta. For m=0 the empty word succeeds. This proves Theorem 1. All constants are computable for rational alpha,eta: choose a sufficiently large n for h, the band-size and M inequalities, and the probability bound. For an explicit terminating threshold procedure, bound E<=2n^(2/3), ceil(n/B)<=n/B+1, and use that x^6 exp(-2x) decreases for x>=3 and tends to zero. A rational upper bound for exp(-2x) can instead be obtained from any sufficiently high term of the exponential series, giving a purely rational sufficient polynomial inequality. No simulation or limiting assertion about an unknown stationary distribution is needed.

## 3. Exponential loss from fixed-hole meters

Fix d>=1, s=n-d, n>=64(d+1), k=floor(n/4), q=floor(n/[16(d+1)]), H=n-q. The top q sites are called high. Starting from any successful full meter-s queue, the first k-1 releases are distinct initial occupied sites and fixed before the new block starts, since k<=s+1. This statement remains true on every successful continuation.

Partition the first k arrivals into disjoint complete chunks of d+1 arrivals, ignoring the final incomplete chunk. At most q chunks have any high site among their d internal releases. There are at least

    floor(k/(d+1))-q >= n/[8(d+1)]

other chunks. For example floor(k/(d+1))>=n/[4(d+1)]-2, and n>=64(d+1) suffices. On any such chunk, if all d+1 new preferences are high, success is impossible. Initially at most d high holes exist, each successful high preference consumes one, and none of the d internal releases makes a high hole. The potential final release cannot rescue the last arrival (parking precedes departure).

Under uniform independent preferences on [n], the all-high events in these predetermined disjoint chunks are independent with probability (q/n)^(d+1). Thus the conditional probability of an entirely successful k-block, from any full queue, is at most

    (1-(q/n)^(d+1))^(number of good chunks) <= exp(-c_d*n),
    c_d = 1/(8(d+1)*(32(d+1))^(d+1)),

using q/n>=1/[32(d+1)]. This is a uniform worst-case bound, not an average over queue distributions.

At any length m>=s with v=m-s>=k, split the post-initial-s arrivals into floor(v/k) such blocks and a residual. Conditioning on previous successes and using the uniform bound yields

    A_s(m,n) <= n^m exp(-c_d*n*floor(v/k))
              <= n^m exp(-2*c_d*v).

The second inequality uses floor(v/k)>=v/(2k) for v>=k and k<=n/4.

## 4. All-length comparison and strictness

Choose eta=c_d/4 in Theorem 1, n large enough for both theorems and t<s (for instance n(1-alpha)>d). A34 reverse containment proves weak comparison up to m=s+2+max(t,s-t). Above that cutoff v=m-s>=s/2>=n/4>=k, so m<=3v. Section 3 gives A_s<=n^m exp(-(2/3)c_d*m). Theorem 1 gives A_t>=n^m(1-eta)^m>=n^m exp(-c_d*m/2), using log(1-eta)>=-2eta for eta<=1/2. This is strictly larger for m>0. Within the containment regime and m>=t+2, the constant word of preference n-t succeeds at t (each arriving car finds one of the t+1 top sites) and fails at s (no departure occurs before car t+2 tries to park). For m<=t+1 neither meter changes any decision through that arrival. This proves the exact equality threshold and Theorem 2.

## Scope and next directions

Theorem 1 is an entropy result in its own right; the large-meter obstruction is based on forced local failures and works for any fixed d, not just two holes. Together they remove the fixed-density barrier for all fixed-hole diagonals. They do **not** solve arbitrary adjacent meters as t/n tends to 1, or arbitrary proportional meters bounded below 1. The threshold is not competitive with A51 at moderate n; the earlier explicit result remains in force. Useful next targets are sharper concentration using interval-wise relative slack, quantitative bounds for growing d, and a non-reset lower language. Mathematical independence, full formalization and source-priority review remain pending. The 2025 original source is Daugherty–Harris–Klein–McClinton, *Metered Parking Functions*, INTEGERS 25 A73, Conjecture 1. See the [dossier](../README.md).
