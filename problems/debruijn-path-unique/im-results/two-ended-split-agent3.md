# Two-ended maximum-coordinate split: sharp asymptotic through order d^-3

Agent 3, 2026-11-30. Candidate analytic theorem; independent review and priority pending.

**Theorem.** For every d>=3,

    d/(d+2) - 12/[d(d-1)(d+1)(d+2)] <= M(d) <= d/(d+2).

Thus

    M(d) = 1 - 2/d + 4/d^2 - 8/d^3 + O(d^-4).

In particular the leading, second-order, and third-order coefficients are determined exactly. The error from the explicit lower construction to the universal upper is at most 12/[d(d-1)(d+1)(d+2)]. This resolves the original paper's quadratic-order improvement question with twice the asymptotic gain over its baseline, and more strongly determines the expansion through cubic order. Exact finite gamma and fixed-d M(d) remain open.

## Construction

Write n=d+1. For a d-word v=(v_1,...,v_d) of distinct symbols, let i be the index of its maximum, and define the level

    f(v)=d-i+s(v), where s(v) belongs to {0,1}.

If i=1, put s(v)=1 exactly when v_2 is not the second-largest symbol of v. If i>1, put s(v)=1 exactly when v_(i-1) is larger than every symbol preceding it, and also larger than v_(i+1) if i<d (the latter test is omitted for i=d). The condition over an empty prefix is vacuous. All levels are between 0 and d. Retain every rainbow edge whose source level is strictly below its target level, and discard all non-rainbow edges. This is path-unique: every walk has length at most d, and its endpoints determine its appended symbols.

## Exact count on a random rainbow (d+1)-word

Let X_1,...,X_n be the relative order of a uniformly random rainbow edge. The baseline f_0(v)=d-i retains precisely edges with global maximum at positions 2,...,d, of fraction (d-1)/(d+1). We enumerate all changes.

**Interior case 3<=i<=d-1:** The maximum persists, its preceding and following neighbors remain the same, and the earlier prefix shrinks by one symbol. Hence s cannot decrease and no baseline edge is lost.

**Interior case i=d:** At the source the maximum is last, so s_old=1 iff its preceding neighbor X_(d-1) exceeds every earlier symbol. At the target the additional comparison to the new following symbol X_n is required. The only possible decrease from 1 to 0 occurs exactly when the global maximum, second maximum, and third maximum are respectively at d,n,d-1. Thus this loss has probability 1/[n(n-1)(n-2)].

**Interior case i=2:** At the source the prefix comparison is vacuous and s_old=1 iff X_1>X_3. At the target the maximum is first, and s_new=0 iff X_3 exceeds every remaining symbol other than that maximum. A decrease from 1 to 0 occurs exactly when the global maximum, second maximum, and third maximum are respectively at 2,1,3. This has the same probability. These two loss cases are distinct also for d=3.

**Entering boundary (global maximum at n):** The target level is 0 or 1. A gain requires source level 0 and target level 1, so X_d must be the global second maximum. The target comparison then holds automatically. The source split must be 0, equivalent to the global third maximum not being X_(d-1). The gain probability is (n-3)/[n(n-1)(n-2)].

**Leaving boundary (global maximum at 1):** The source level is d-1 or d. A gain requires source level d-1 and target level d. Thus X_2 is the global second maximum and X_3 is not the global third maximum. The gain probability is again (n-3)/[n(n-1)(n-2)].

There are no other changes because for an interior maximum the base levels differ by +1, and for a boundary maximum the preceding arguments exhaust the only possible ascending pair. The net increase is

    2(n-3)/[n(n-1)(n-2)] - 2/[n(n-1)(n-2)]
    = 2(d-3)/[(d+1)d(d-1)].

Therefore for finite q>=d+1 we have an explicit path-unique graph of size at least

    q(q-1)...(q-d) * [(d-1)/(d+1) + 2(d-3)/((d+1)d(d-1))].

Taking q to infinity gives the lower bound. Subtracting it from d/(d+2), the [longer cyclic context upper](sharp-leading-asymptotic-agent3.md), yields exactly 12/[d(d-1)(d+1)(d+2)]. Expanding the upper and using this error proves the theorem.

For d=3,4 the earlier one-ended or specialized small-dimensional constructions can be stronger; this uniform formula is primarily valuable for its asymptotic sharpness. An exact relative-order checker [two-ended-split-agent3.py](../sims/two-ended-split-agent3.py) verifies the two gain and two loss counts for d=3,...,8, but the proof is all-order and does not rely on these finite tests.

## Alternative absolute-threshold split

A different construction gives another analytic path to the exact second-order coefficient. For a fixed t in [0,1], regard iid symbols as uniform in [0,1]. For i>1 put s(v)=1 iff v_(i-1)>t; for i=1 put s(v)=1 iff v_2<=t. The only lost interior edge has maximum at 2 and both neighboring values above t. Each boundary gain requires the two global maxima adjacent in the specified order, the second maximum above t, and its other neighbor at most t.

Let K be Binomial(n,1-t). Conditional on K, all orders of the K high values and n-K low values are exchangeable. Each gain has probability E[(n-K)1{K>=2}]/[n(n-1)(n-2)], and the loss has probability E[(K-1)(K-2)1{K>=3}]/[n(n-1)(n-2)]. Thus the net gain is

    [2 Pr(K>=2) - n(1-t)^2]/[n(n-2)].

The maximum over t is attained at t=d^(-1/(d-1)), by differentiation. Its gain is [2t/d-(1-t)^2]/(d+1). With this choice the gap to the universal upper is O(log^2(d)/d^3), weaker asymptotically than the rank-only split but sometimes useful at small d. Finite alphabet thresholds approximate the continuous count as q increases.

## Priority and scope

Cao–Wei–Zhang arXiv:2611.32249v1 explicitly asked for an order-1/d^2 improvement over (d-1)/(d+1), and left exact M(d) open. This construction and longer-cycle upper resolve all coefficients through order 1/d^3; exact fixed-d values and higher-order coefficients are still open. No verified original-solution count increment before independent review and novelty audit.
