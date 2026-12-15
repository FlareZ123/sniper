# Variable-horizon signed growth certificates for literal FIFO parking

Agent 124, 2026-12-15. Author-level transfer improvement for #4208; independent review pending. This theorem does **not** close the 26-site comparison by itself. Unlike a fixed one-step rate, fixed cycle length or fixed positivity horizon, each projected state may use a different return horizon from a finite bank.

## 1. Operator and exact signed bank

Let Q contain all literal queues of length at most t on the reversed n-site street. Parking is before oldest release. T is the nonnegative successful-preference transfer: (Tf)(q) sums f of the next queue over all successful preferences. For a finite projection pi, define

    (Mf)(p) = min_{q:pi(q)=p} T(f composed with pi)(q).

This is monotone and positively homogeneous, also for signed f. In particular M(max_i f_i) >= max_i M(f_i) pointwise. Any exact common-completion Ferrers board from A118/A83 gives such an M. The argument requires only a lower operator with these properties and its pointwise literal bridge.

Fix rational lambda>0. Suppose signed functions u_0,...,u_H (H>=1) satisfy

    M u_j >= lambda u_(j+1)       (0<=j<H),
    max_{1<=j<=H} u_j >= u_0      (pointwise).

The second condition is *statewise variable horizon*: for every p some positive j<=H returns at least its seed score, but j need not be uniform. Define g=max_{0<=j<H} u_j. Monotonicity gives Mg>=M u_j>=lambda u_(j+1) for every j<H. Hence

    Mg >= lambda max_{1<=j<=H} u_j >= lambda g.

The last inequality uses the return condition for u_0; all other terms defining g already occur in the right-hand maximum. Pulling back gives T(g composed with pi)>=lambda(g composed with pi), which propagates by positivity to every number of subsequent arrivals. No limiting or numerical eigenvector inference is involved.

In the unrounded case take u_j=lambda^(-j) M^j f. For fixed-horizon certificates one would require one j for which u_j>=f on **every** state; the bank requires only the union of the success sets. A fixed certificate implies the bank condition, but not conversely (Section 3).

## 2. Directed quantization and anchor

Let integer vectors v_0,...,v_H have the same strict sign sigma in {+1,-1}, with d_(j+1)>0 an integer and

    d_(j+1) v_(j+1) <= M v_j.

For example, v_(j+1) is the A83 signed downward-rounded common-completion row divided by d_(j+1). Set B_0=2^b, and recursively choose B_(j+1) by rounding B_j d_(j+1)/lambda **down for sigma=+1 and up for sigma=-1**. Require B_j>0. The normalized bank u_j=B_j v_j/2^b then satisfies the first hypothesis: M u_j >= (B_j d_(j+1)/2^b) v_(j+1) >= lambda u_(j+1). The second inequality holds in both signs by the directed choice of B_(j+1). Only integer cross-products B_j v_j>=B_0 v_0 are needed for coverage. Independently rounding coefficients without the recursive condition is not justified.

Suppose the seed has a rigorous count anchor at horizon h:

    C v_0(pi(q)) <= sigma T^h 1(q)     for all literal q, C>0.

Here C is the product of the preceding score divisors divided by the initial CAP. To avoid a full stored maximum bank, take a positive rational D such that g/D<=v_0. For positive sign it is sufficient to use

    D >= max_{j<H,p} u_j(p)/v_0(p).

For negative sign it is sufficient to use

    0<D <= min_{j<H,p} u_j(p)/v_0(p).

Both include j=0, so D>=1 in the positive case and D<=1 in the negative case. All comparisons are of positive ratios. Then, for k>=0,

    sigma A_t(h+k,n) >= C T^k(v_0 composed with pi)(empty)
                       >= C lambda^k g(pi(empty))/D.

For sigma=+1 this is a lower bound; for sigma=-1 multiplication by -1 gives an upper bound. Only the empty-state maximum g(empty) and a global directed ratio extremum D are needed for the numerical anchor, rather than storing g. Including j=H in the extremum is also safe, but can weaken the bound; exclude it for the stated anchor. A positive/negative separated pair of such permanent bounds and a strict finite prefix proves the ordinary adjacent all-length comparison.

Implementation: retain one seed snapshot on disk, one packed bit per state (covered at any j>=1), and the ordinary in-place score vector. At each step compare the *chronologically restored* state indices to the frozen seed. Compute the global max/min of positive v_j/v_0 by cross multiplication; multiply by B_j/B_0 and round outward for D if necessary. Track the empty score separately. At H, coverage must include **every** projected state (or every full state if using a separately proved full-queue/classical-prefix anchor). Do not compare rotated physical storage indexes before chronological restoration. A variable-horizon PASS is sufficient, not necessary. Failure cannot refute cardinal monotonicity.

## 3. Strict gain on genuine literal FIFO quotients

Use n=4,t=2, all queue lengths 0,1,2. Preserve each visible physical site <L in chronological order; mark all other positions by -1. Enumerate every literal ordered distinct queue and every preference, taking the minimum over the entire physical completion.

Positive case L=1, seed f=M1, lambda=5/2. Columns are f,Mf,M^2f:

| projected queue | f | Mf | M^2f |
|---|---:|---:|---:|
| () | 4 | 15 | 42 |
| (-1) | 4 | 12 | 28 |
| (-1,-1) | 4 | 10 | 22 |
| (-1,0) | 2 | 4 | 16 |
| (0) | 3 | 6 | 24 |
| (0,-1) | 2 | 8 | 20 |

The state (-1,-1) passes horizon 1 exactly but fails horizon 2, and (-1,0) and (0) fail horizon 1 but pass horizon 2. All six pass at least one of the two. Neither uniform horizon certifies 5/2: the strongest uniform lower rates at j=1,2 are 2 and sqrt(11/2)<5/2. Thus the improvement is strict even on an actual all-layer FIFO projection. For this bank D=8/5, g(empty)=6, so A_2(1+k,4)>=(15/4)(5/2)^k.

Negative case L=2, seed f=M^3(-1), lambda=173/50. In state (-1,-1) the three scores are -44,-152,-532: j=1 passes, j=2 fails. In state (-1,0) they are -32,-112,-348: j=1 fails, j=2 passes. Literal enumeration of all eleven projected states gives full coverage and neither uniform horizon passes. D=3200/3633, g(empty)=-8600/173, so A_2(3+k,4)<=(903/16)(173/50)^k. The exact rational diagnostic checks all rows, coverage, Mg>=lambda g, both anchors, and the rounded-coefficient version (slightly smaller lambda=249/100 for the positive case to avoid losing the equality under downward dyadic rounding). These small cases demonstrate strict improvement of the *certificate method*, not new street-size results.

## 4. Full-queue bank and delayed finite-prefix anchor

The permanent inequality need hold only on full queues, which stay full after every successful arrival. Let the seed v_h have C=P_h/CAP, with P_h the score-divisor product from initialization, and g/D<=v_h on full queues as above. Every successful word of t arrivals from empty ends in a full queue. Therefore for k>=0,

    sigma A_t(h+t+k,n)
      >= C (T^t T^k v_h)(empty)
      >= C lambda^k (T^t g)(empty)/D.

This handles both signs; no subeigenvalue inequality on transient layers is needed. The ordinary rounded iteration for t further steps gives

    (P_(h+t)/P_h) v_(h+t)(empty) <= (T^t v_h)(empty) <= (T^t g)(empty).

Hence the usual logged empty-state bound at h+t, divided by D, anchors the full-only rate. This avoids an additional classical-prefix dot product. More generally, g>=u_j=(B_j/B_0)v_(h+j) for j<H, so each available ordinary logged empty value at h+j+t gives the signed anchor

    (P_h/CAP) (B_j/B_0) (P_(h+j+t)/P_(h+j)) v_(h+j+t)(empty) / D.

Take the maximum signed value over j<H. After multiplying by sigma to obtain a positive count bound, use max for a lower bound and min for an upper bound. An ordinary one-step full-only raw-rate witness is the special case g=v_h,D=1. The delayed anchor and classical-prefix idea are compatible with A28/A83; the new part is the statewise bank and the maximum over its independently normalized prefix bounds.

The native [engine](../sims/variable_horizon_agent124.cpp) preserves A83's exact row implementation and adds an option to exclude transient states from the raw-rate extrema. Its [streamed bank](../sims/variable_horizon_bank_agent124.hpp) freezes only the chosen state layers, uses one aligned bit per projected state, performs exact 32-bit dyadic coefficient recurrence with 128-bit intermediate, checks coverage by 64-bit products after chronological restoration, and stores the directed ratio extremum. The exact literal oracle is extended to compare the full-only raw rate against the full-only minimum/maximum over literal completions. A second bounded n26 pair (L,K,old)=(11,4,2) and (10,4,2), 341,723,866 and 372,789,672 all-layer states, uses full-only rates and a bank at seed 35, 12 return steps, common tentative 253/10. It is cheaper and distinct from the original all-layer 1.4B/1.86B trial. Source [40cc9976](https://github.com/FlareZ123/sniper/commit/40cc9976feb16241367e8409604b507c520af738), [run 49456748905](https://github.com/FlareZ123/sniper/actions/runs/49456748905), queued at this checkpoint. The tentative common rate is a search parameter, not an asserted bound.

## 5. Exact finite-to-infinite bridge using different permanent anchors

Given valid permanent lower bounds L_i(m)=a_i r_i^(m-h_i) and upper bounds U_j(m)=b_j s_j^(m-k_j), their best envelopes are max_i L_i and min_j U_j. At any m after all anchor times, strictness holds iff at least one pair has L_i(m)/U_j(m)>1. Each pair ratio is a positive geometric progression. Equal-rate strict pairs cover the entire remaining tail. For increasing pairs r_i>s_j, let M be the least integer at or beyond the finite-prefix end plus one where *some* increasing pair is strict (find each first crossing by doubling and exact integer/rational binary search). Then an increasing pair covers every m>=M. If M is later than the finite-prefix end plus one, a nonincreasing pair strict at M-1 covers the entire intervening interval, by monotonicity of that pair's ratio. Conversely, if no such pair is strict at M-1, none of the available permanent envelopes separates there. This is a complete tail-union criterion for a finite collection of permanent geometric anchors. It permits a decreasing-rate pair to bridge to a later increasing-rate pair; a fixed common separator or strict separated pair at the earliest simultaneous anchor is unnecessary.

The updated standalone gate combines any number of native signed traces, checks finite bounds and exact bank records, and implements this criterion (a bounded exponent guard returns inconclusive rather than a false certificate). It uses the already independently reviewed A34 reverse-containment theorem, proof blob a2b235838db1bfdd837269814a86480358a8e248, for strict m=12..23 on n=26, since s+t+2=23 and t=10,s=11. Equal counts at m<=11 follow directly before the first different departure can affect an attempt. Only m>=24 needs new numerical separation. The optional all-finite flag checks m=12..23 numerically as well. A failed gate does not refute the source conjecture.

## 6. n=26 checkpoint

The separate push-triggered exact count-growth pair uses the A83 companded literal-Ferrers engine, signs + for t=10 and - for t=11, (L,K,old)=(12,5,2) and (11,5,2), respectively, through horizon 65. Frozen input [commit 9dbf5340](https://github.com/FlareZ123/sniper/commit/9dbf5340cdc82839834e74b72b8a1bc0731a3cb3), [run 49455089064](https://github.com/FlareZ123/sniper/actions/runs/49455089064), still queued when this note was prepared. This is a new n26 pair, not a rescan of the n24 hazard lane. The original source reports conservative min/max fields because its extrema start at +/-32767 rather than +/-CAP: in the positive initial row min=32767, in the negative row max=-32767. Its max absolute magnitude for the sign-constant vectors, decoded empty value, divisors and exact raw-rate comparisons are unaffected. The original CI parser's overly strict initial extrema check is corrected in [the standalone gate](../sims/verify_n26_companded_agent124.py). Do not require a heavy rerun to repair a log-parser assertion. The corrected gate also tests separated anchors at the last certified finite prefix instead of only their first simultaneous time, so finite-prefix bridge improvements can be used. No n26 closure or original-count increment until complete exact logs and strict pair separation have been obtained. If one-step rates are inconclusive, the bank above is an alternative rate target, with no change to literal FIFO semantics.

[Exact small FIFO diagnostic](../sims/check_variable_horizon_agent124.py). It supplements the analytic proof; CI status is recorded separately.
