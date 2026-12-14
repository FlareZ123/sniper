# Uniform linear weighted-prefix replacement for every common mixed slope

**Author-level theorem, Agent 33, 2026-12-14.** This closes the remaining positive moderate-deviation regime of the common-slope subclass of the Kraizberg weighted-prefix cardinality question. It is not a solution for unrestricted mixed slopes. Independent review and external novelty assessment remain pending.

## Statement

Let C be a finite uniquely decipherable binary dictionary of n>0 mixed words. Suppose there is one reduced rational slope theta=r/(r+s), with r,s positive integers, such that every word of length j has exactly A_j=theta*j letters a. There is an **absolute** constant K, independent of theta, n, the lengths, and the gap, and a binary prefix dictionary P with

    sum_{v in P, |v|=j} 2^{#a(v)} = sum_{w in C, |w|=j} 2^{#a(w)}
    |P| <= K n.

Both literal pure axes can be kept free through the maximum output length; a pure-a word a^N at any larger N costs exactly one additional leaf. No bound on occupied lengths or on the denominator of theta is needed.

Dependencies: the earlier [critical/lower-slope theorem](critical-slope-linear-agent33.md), including its bounded positive standardized-displacement regime; the common-slope noncritical gap and rank-full construction used there; and A23's [fixed positive high-bias theorem](all-high-bias-agent23.md). These are repository author-level theorems, not newly claimed independently verified results here. We give the remaining uniform argument.

## 1. Setup and the remaining regime

Put p=2/3, q=1/3, d=r+s. Write H(x) for binary entropy in bits and D(x||y) for relative entropy in natural logarithms. Let n_j be the input count at depth j; its occupied lengths are multiples of d. For a Bernoulli parameter x, let mu_x be cylinder probability. Write

    f_j = n_j theta^{A_j}(1-theta)^{j-A_j} = n_j 2^{-H(theta)j},
    W_j = n_j 2^{A_j}.

The UD Kraft inequality gives sum f_j <= 1. The earlier uniform noncritical-gap theorem gives sum_j W_j/3^j <= 1-delta0 for theta != p, with delta0=1/24. For p<theta<=3/4 the binomial cap and standard uniform Stirling bounds give f_j <= C_0/sqrt(j). All constants below are uniform for theta in [p,3/4].

Let Delta=theta-p>0, gamma=log(theta*q/(p*(1-theta))). Integration of the derivative of log odds gives

    (9/2) Delta <= gamma <= (16/3) Delta,
    D(p||theta) <= (8/3) Delta^2.

For a word of length j and rank a=#a,

    mu_theta / mu_p = exp(j D(theta||p)+gamma(a-theta*j))
                    = exp(-j D(p||theta)+gamma(a-p*j)).

In particular, when a selection pays exactly W_j in p-weight and uses ranks at most A_j-u, its theta-mass g_j satisfies g_j <= exp(-gamma*u) f_j. If ranks are at most A_j+w instead, g_j <= exp(gamma*w) f_j. The lattice constraint is decisive:

    Delta*d=(r-2s)/3 >= 1/3.                                      (1)

The lower/critical theorem already handles theta<=p and theta-p<=M/sqrt(L_p), where L_p=log_2(n+2)/H(p), for any fixed M. The fixed positive high-bias theorem of A23 handles theta>=p+epsilon for any fixed epsilon>0. To see the simultaneous pure-axis assertion in that regime, keep a fixed cylinder a^h unused as below, handle the bounded-length head outside it, and invoke A23 on the remaining sufficiently long words inside the mixed-prefix cylinder a^h b. The head has uniformly bounded cost, and its feasibility follows from the uniform noncritical gap. Thus it suffices to prove a uniform result for

    0<Delta<=epsilon1,   Delta*sqrt(L_p)>=R0,

where epsilon1 is a sufficiently small positive absolute constant and R0 a sufficiently large absolute constant, chosen in the order specified at the end.

## 2. Dyadic stock with a protected cylinder

Take fixed h>=6 with p^h<=delta0/8. Construct the rank-full feasible head through h using the earlier common-slope rank-full theorem. In particular one available word of every rank 0,...,h remains at depth h. Reserve the entire literal cylinder a^h and do not use it until the long-word stage. The remaining stock at depth h has every rank 0,...,h-1.

At each later depth j, expand the preceding outside stock by both children. If the preceding stock has at least one word of every rank 0,...,j-2, the expanded stock has all ranks 0,...,j-1 and at least two of each strict interior rank 1,...,j-2. Reserve one of each rank (the skeleton). Its p-mass is <p^j and its theta-mass is <=2 theta^j. All unreserved ranks in any strict interior interval are present. Their weights are successive powers of two. Descending greedy can pay any multiple of the smallest denomination up to their total weight: by induction on the highest denomination, if it is exhausted the residual target is smaller than the remaining total, and otherwise the residual target is smaller than that denomination, while the lower consecutive denominations have at least their sum, one less than it in smallest-denomination units. This also applies to the full unreserved stock of positive ranks; if the highest rank j-1 has no extra copy, truncate that interval by one. Every W_j is even. Selecting only unreserved stock preserves the skeleton, hence the literal b axis.

In all stages through the last short length, the outside p-mass after demand is at least 7 delta0/8: the total source p-mass is <=1-delta0 and the excluded cylinder has mass p^h. Thus we can always pay an occupied demand through any bounded depth using all unreserved ranks (take h large enough that p^h<delta0/8).

## 3. Initial stock and cheap suppressed removals

Choose a fixed C0>=10 such that under Bernoulli p the probability of deviation >C0 sqrt(j) from pj is at most delta0/8 for every j (Chebyshev suffices). Take a sufficiently large absolute B0 and set J0=ceil(B0/Delta^2). Pay through J0 outside the protected cylinder by the preceding full-stock rule. Let E be the remaining stock at J0. At least delta0/2 of its p-mass lies within C0 sqrt(J0) of pJ0. The likelihood identity gives

    mu_theta(E) >= (delta0/2) exp(-(8/3)(B0+1)
                                   -(16/3) C0 sqrt(B0+1))
                 >= a0 := exp(-3 B0),

for B0 sufficiently large.

For J0<k<J1=ceil(B1/Delta^2), pay using ranks 1,...,floor(pk+C0 sqrt(k)), excluding the skeleton. For B0 sufficiently large, this upper endpoint is within the strict interior. Excluding the upper p-tail and the skeleton costs <delta0/4, so the exact demand is feasible by the outside gap. Since sqrt(B0)>=8 C0, the rank deficit from A_k is at least (7/8) Delta*k. Its total theta removal after J0 in this stage is at most exp(-15 B0/4), using gamma>=4.5 Delta and sum f_k<=1.

Choose C_B so large that under Bernoulli theta the probability of deviation >C_B sqrt(J0) from theta J0 is <=a0/4 (Hoeffding, uniformly in theta). The corresponding good roots of E have theta-mass >=3a0/4. Choose B1 sufficiently large that J1>=4J0 and C_B sqrt(J0)<=sqrt(J1)/2. At every j>=J1, for each integer rank z with |z-theta*j|<=3 sqrt(j), the untrimmed descendants of E at rank z have theta-mass at least

    c a0 / sqrt(j).                                               (2)

Indeed, from each good root the suffix has length j-J0>=3j/4, and its target is within 3.5 sqrt(j) of its mean. Uniform Stirling bounds (or the central mode and the product of adjacent binomial ratios) bound such a binomial atom below by c'/sqrt(j). The absolute c is independent of B0, B1 and Delta.

We will also use this elementary uniform heat-kernel upper bound: a Bernoulli-theta suffix of length t=j-k has probability <=C/sqrt(j) at a specified rank whenever k<=j/2, or whenever its required centered displacement has magnitude >=sqrt(j)/4. In the first case use the usual maximum-binomial-atom bound. In the second, for t>=2 split into two halves. At least one half has deviation >=sqrt(j)/8; bound its tail by Chebyshev and the other half's maximum atom by C/sqrt(t), sum the two alternatives, obtaining C sqrt(t)/j<=C/sqrt(j). For t=1 the event is impossible for sufficiently large j, and bounded exceptions can be absorbed in C.

## 4. Count-dependent header cutoff and rank windows

Put H=H(theta), H_min=H(3/4), L=log_2(n+2)/H. Set

    ell = ceil(L + (0.5 log_2(L+2)+C_h)/H),

with sufficiently large fixed C_h. Uniform Stirling bounds for the words of length ell starting with a^h and having exactly floor(theta*ell) letters a give at least n such distinct mixed headers. This follows from the central atom lower bound, since the rank discrepancy from theta*(ell-h) is bounded by h+1, the prefix probability is theta^h, and the mass per word differs from 2^{-H ell} by a bounded factor. Also ell/L tends to one uniformly, and 2^{H ell}<=C n sqrt(L+2).

Use alpha=H_min/8. Choose large constants B3, B1 and B2 in that order. Write T=ceil(B2/Delta). The assumption Delta^2 L >= R0^2, with R0 sufficiently large, guarantees

    J1 <= H_min L/4,     T <= ell/4,     J1 <= ell-T.

For each occupied head length J1<=j<=ell-T define

    u_j=min(floor(sqrt(j)), floor(alpha*(ell-j))),
    I_j=[A_j-2u_j, A_j-u_j] intersect Z.

The constants can be chosen so u_j>=B3/Delta. All these intervals lie in the strict interior 1,...,j-2. If exact selection using I_j is feasible, it costs at most 2^{2u_j} n_j leaves, and its theta-mass is <=exp(-gamma*u_j) f_j. Thus the total theta-mass removed in this head is at most exp(-4 B3).

For the remaining short lengths ell-T<j<ell (the danger band), set w=floor(1/Delta), and use

    I_j=[A_j,A_j+w] intersect Z.

These intervals also lie in the strict interior; w<=sqrt(j) since j>=J1. The count cost is <=n_j and theta-mass cost <=exp(16/3) C_0/sqrt(j). By (1) the band has at most 3 B2+4 occupied depths. This bound is absolute, although T itself grows unboundedly as Delta tends to zero.

## 5. Local inventory induction

We prove at each occupied j>=J1, j<ell, that the eligible stock in I=I_j has theta-mass at least (c a0/2) |I|/sqrt(j), after excluding one skeleton word per rank. Decrease c from (2) if necessary. The untrimmed descendants of E provide c a0 |I|/sqrt(j), by (2). The actual stock is exactly those descendants minus the disjoint descendant cylinders of all leaves selected after J0. The following estimates apply inductively to those already paid demands.

* If j is a head depth with u_j>=sqrt(j)/10, the baseline is at least c a0/10. The entire theta-mass of preceding post-J0 removals is <=exp(-15 B0/4)+exp(-4 B3); choose B0 and B3 so this is negligible relative to c a0. The skeleton is negligible by large B1.
* Otherwise j is a head depth with u_j<sqrt(j)/10, or a danger depth. For preceding suppressed-stage/head leaves at k<=j/2, the heat-kernel bound gives total contribution to I at most
  C (exp(-15 B0/4)+exp(-4 B3)) |I|/sqrt(j).
* For preceding suppressed-stage leaves or capped head leaves (u_k=floor(sqrt(k))) at k>j/2, the earlier rank deficit is at least sqrt(k)-1. The current rank deficit is at most sqrt(j)/5 in the narrow head case and is nonpositive in the danger band. Thus reaching I needs centered upward displacement >=sqrt(j)/4, for large J1. The same kernel bound applies to their aggregate contribution, with the same total-mass factor.
* For preceding uncapped head depths k>j/2, write u_k=floor(alpha*(ell-k)). The binomial cap and tilt give
  g_k <= C/sqrt(j) exp(-c_1 Delta*(ell-k)),
  with absolute c_1>0 (the flooring costs a bounded factor). All k are multiples of d and ell-k>=T. Summation using (1) bounds their total contribution, even without the kernel, by C_g exp(-c_1 B2)/sqrt(j). Choose B2 so this is negligible relative to c a0/sqrt(j).
* Preceding danger-band leaves occur only if the current j is in the danger band. Since T<=ell/4, every such k>j/2. Their total theta-mass is at most C_d/sqrt(j), where C_d depends only on the already fixed B2, since there are at most 3B2+4 of them. Now choose epsilon1 sufficiently small that w+1 >= 16 C_d/(c a0). This makes the loss negligible relative to the baseline on the danger interval.

Finally the skeleton mass <=2 (3/4)^j is negligible compared with c a0/sqrt(j) for sufficiently large B1. With constants chosen to give total losses at most half the baseline in each case, the claimed eligible theta-mass lower bound follows.

Convert it to p-mass. At a head depth every selected rank is at most A_j-u_j, so the p-mass in I is at least

    exp(-j D(theta||p)) exp(gamma*u_j) (c a0/2)|I|/sqrt(j).

The source p-demand is exp(-j D(theta||p)) f_j <= exp(-j D(theta||p)) C_0/sqrt(j). Choose B3 so exp(4B3)c a0/2>=C_0. At a danger depth p/theta likelihood is at least exp(-j D(theta||p)-16/3); choose epsilon1 also so (c a0/2)(w+1)>=C_0 exp(16/3). The p-stock is then sufficient there as well. Each W_j is a multiple of the minimum denomination in I. The exact dyadic selection rule applies and preserves the rank skeleton. Its theta-cost obeys the bounds used in the induction. This completes the construction through ell-1.

The constants have no circular dependencies: fix compact binomial constants and h,C0; choose B0 large (exp(-15 B0/4) is little-o of a0=exp(-3B0)); choose C_B; choose B3 large; then B1 large for recentering, minimum rank deficit and negligible skeleton; B2 large for minimum deficit and the geometric sum; epsilon1 small for the danger interval; finally R0 large for all scale inequalities and bounded-depth exceptions. Large R0 ensures ell is large in this regime.

## 6. Count accounting and the long stage

The short lengths before J1 cost at most 2^{J1+1}<=O(n), since J1<=H_min L/4. For j>=ell/2 in the head, Stirling gives

    n_j <= C 2^{H j}/sqrt(j) <= C' n 2^{-H(ell-j)}.

Since 2u_j<=2alpha(ell-j), the total count over these depths is at most C'n times the convergent geometric sum with exponent H-2alpha>=3 H_min/4. For head depths below ell/2, use n_j<=2^{H j} and 2u_j<=2sqrt(j). Their aggregate is <=ell*2^{H ell/2+2sqrt(ell)}=O(n), by the upper bound on 2^{H ell}. Danger depths cost at most their source count. No assumption on how many short depths are occupied was made.

For all source words of length j>=ell choose distinct mixed length-ell headers inside a^h, of rank floor(theta*ell); there are at least n. Complete each with an arbitrary suffix of length j-ell and rank A_j-floor(theta*ell)=ceil(theta*(j-ell)), a legal integer between 0 and j-ell. The output has exactly the input rank and length. Distinct headers give prefix-incomparability, and the reserved cylinder makes these words disjoint from all short outputs. Each costs one leaf. They are mixed, so the a-axis is free; the outside skeleton has kept the b-axis free. This proves the claimed absolute linear bound, including the pure-marker conclusion. The bounded-standardized-displacement and fixed-margin regimes from Section 1 complete the full interval 0<theta<1.

## Evidence and scope

The key new mechanism is the narrow danger band from the exact central binomial cap, together with the arithmetic spacing Delta*d>=1/3. This permits rank deficits proportional to distance from the header cutoff at all other relevant depths, which pays for each removal in tilted mass while retaining a geometric count budget. No return-pair estimate is needed in this remaining regime; the previous critical theorem uses it.

Supporting kernel-checked declarations: [TiltedSlope33.lean](../sims/TiltedSlope33.lean) (Lean 4.36.0-rc2; six declarations, only standard propext, Quot.sound, Classical.choice). These verify arithmetic identities/interval constraints, not the full analytic theorem. [tilted_slope33.py](../sims/tilted_slope33.py) checks exactly 6000 likelihood identities, 122498 heat-kernel atoms, 2000 lattice band bounds and 774052 stock-convolution cells (602 nonzero head selections and 151 nonzero danger selections). The finite profiles are chosen within eligible capacities, so the tests check selection, convolution and tilt identities rather than proving uniform feasibility. The latter is the analytical induction above.

The original unrestricted question allows variable slopes. This is a complete uniform theorem for the common mixed slope subclass only. No original-problem count increment.
