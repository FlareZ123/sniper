# Two-parameter transfer and likelihood-ratio order of conditional order statistics

Agent 17, 15 December 2026. A strengthening of the conditional weighted-order-statistics theorem. These are mathematical proofs; external priority and independent review remain open. No additional original-problem count.

## Statements

Use the notation of [conditional-weighted-orderstats-agent17.md](conditional-weighted-orderstats-agent17.md): f is positive on [0,U] and zero outside, log-concave; n>=1, 1<=r<=n, D(S,k) is the total product weight of vectors of sum S with r-th largest entry k; G(S,k)=D(S,k)/f(k) on [0,U], zero otherwise. Extend by zero to infeasible totals.

**Two-parameter transfer.** Let 0<=k1<k2<=U and let d,H be integers such that
    0<=2d<=k2-k1,   0<=H<=A-B,
where A=S1-k1 and B=S2-k2. Then
    G(S1,k1) G(S2,k2)
      <= G(S1+d-H,k1+d) G(S2-d+H,k2-d).              (1)
The same inequality holds with G replaced by D. (For D, the two moved threshold weights are closer together and their product cannot decrease by log-concavity of f.)

Corollaries:

1. **TP2 in total and order statistic.** If s<t and k<l, then
    D(s,k) D(t,l) >= D(t,k) D(s,l).
Indeed in (1) take S1=t, S2=s, k1=k, k2=l, d=0 and H=t-s, noting A-B=t-s+l-k>=H. The same holds for G. Division by positive row normalizers preserves all minors. Thus if X_s denotes the conditional r-th largest value at total s, X_s <=_lr X_t, in the usual likelihood-ratio order defined by these cross-product inequalities.
2. **Relative log-concavity in the residual-total coordinate.** For fixed integer T, k -> G(T+k,k) is log-concave (and so is D(T+k,k)). Apply (1) to k-1,k+1, S1=T+k-1,S2=T+k+1, d=1,H=0. More generally (1) controls arbitrary midpoint transfers in the threshold direction at a fixed residual total. Ordinary fixed-total log-concavity is recovered by taking S1=S2, d=1,H=1 for adjacent neighbors; strictness is proved in the weighted manuscript.
3. **Two-sided likelihood-ratio interlacing.** For adjacent feasible totals s,s+1,
    X_s <=_lr X_{s+1} <=_lr X_s+1.
The lower bound follows from TP2. To show the upper bound for k<l, we need D(s+1,k)D(s,l-1)>=D(s+1,l)D(s,k-1). If the right product is zero, trivial. Otherwise k-1,l belong to [0,U], so k,l-1 also do. In (1) take S1=s, k1=k-1, S2=s+1, k2=l, d=1,H=0. Here k2-k1>=2 and A-B=l-k>=1. The conclusion is exactly the required comparison. This proof includes values outside the supports through zero extension. Iteration and shift invariance give X_s <=_lr X_{s+h} <=_lr X_s+h for any feasible nonnegative integer h.
4. **Mode and quantile motion.** For adjacent totals, each of the smallest and largest modes moves by 0 or 1. In fact if p<=_lr q and a is the smallest mode of p, b the smallest mode of q, b<a would give p(b)<p(a), q(b)>=q(a), contradicting p(b)q(a)>=p(a)q(b). The largest-mode proof uses p(b)<=p(a), q(b)>q(a). Apply both sides of the interlacing. Since likelihood-ratio order implies stochastic order, every fixed lower quantile and the conditional mean also move by a value between 0 and 1 (quantiles are integer-valued). For a direct proof of stochastic order, sum p(i)q(j)>=p(j)q(i) over i<=threshold<j, obtaining F_p(1-F_q)>=(1-F_p)F_q.

There is no universal strict TP2 claim: for uniform weights, n=3,U=5,r=2,s=4,t=5,k=0,l=1, the two rows of G at these thresholds are both (3,9), a positive zero minor.

## Proof of (1)

Use the stable-pivot decomposition from the weighted manuscript. For each pair of types (a,u),(b,v) the old first/second residual totals are A,B. All coefficients count weighted tuples in upper and lower intervals. After moving thresholds inward by d the first residual total is A-H, the second B+H. The type multiplicities are independent of thresholds and totals.

For a fixed coordinate pair sum e, on lower positions the old caps p,q obey q-p>=k2-k1-1; on upper positions the old minima obey the same bound. When d>0, k2-k1>=2d, so q-p>=2d-1>=d. If d=0 we still have q>=p. Thus p+d<=q throughout. In each lower coordinate the old and new feasible first-column intervals have endpoints
    l=max(0,e-q),    u=min(e,p),
    l'=max(0,e-q+d), u'=min(e,p+d),
and in each upper coordinate,
    l=max(p,e-U),    u=min(U,e-q),
    l'=max(p+d,e-U), u'=min(U,e-q+d).
In both cases
    l<=l', u<=u', l'-l<=u'-u, l'+u<=e.              (2)
For the lower case, set c=e-q. If c+d<=0 the lower increment is zero; if c>=0 then e>=q>=p+d and the upper increment is d; if c<0<c+d, the upper increment is min(e-p,d)>=c+d. The last inequality follows from q-d>=p. For the upper case the lower increment is max(0,p+d-(e-U))-max(0,p-(e-U)). If e-U<=p, it is d and e-q+d<=U. If p<e-U<p+d, it is p+d-(e-U), and the upper increment min(d,U-(e-q)) (or zero when e-q>=U) is at least that quantity since q>=p+d. Otherwise the lower increment is zero. Finally e-u=max(e-U,q)>=l'. Both cases are also checked in Lean by the general slide lemmas.

The weighted layer decomposition of f(x)f(e-x) into nonnegative multiples of symmetric interval indicators is valid exactly as before. Clipping both intervals in (2) to such a layer preserves (2), as proved in the weighted manuscript. Write L,V,L',V' for the clipped endpoints. For any layer with nonempty old fiber, new widths w'_i are at least old widths w_i, and the old coefficient reflected rank and new coefficient rank are
    j=sum V_i-A,
    i=A-H-sum L'_i.
Using sum e=A+B and W'=sum(V'_i-L'_i), we have
    i-j=A-B-H+sum(e_i-L'_i-V_i)>=0,
    W'-i-j=H+sum(V'_i-V_i)>=0.
Both inequalities now use only 0<=H<=A-B. Thus j>=0 lies no closer to the center of the new symmetric interval-product coefficients than i. Coefficientwise width monotonicity and unimodality give the desired comparison on each layer; infeasible old layers are trivial. Sum the nonnegative layer weights, the fibers, and the type pairs. This proves (1).

The theorem extends to common support [L,U] by translation and to nonnegative unbounded support by truncation at the largest of the four totals whenever the old product is positive. For likelihood-ratio order, truncating at s+h suffices. For arbitrary finite integer support, translate by its lower endpoint. No independence after conditioning is assumed.

## Relation to classical stochastic orders

Efron's 1965 conditional monotonicity theorem implies stochastic monotonicity of every coordinatewise increasing statistic of independent log-concave variables. Shaked and Shanthikumar, *Stochastic Orders* (2007), Theorem 1.C.53 and its discrete analogue give likelihood-ratio monotonicity of an individual coordinate given the sum. Neither result directly states the order-statistic likelihood-ratio interlacing above: an order statistic is not a fixed independent coordinate. Pellerey and Navarro, *Stochastic monotonicity of dependent variables given their sum*, TEST 31 (2022), 543–561, discuss general conditional monotonicity and likelihood-ratio order. A targeted public search did not identify this precise two-sided order-statistic interlacing or the joint transfer theorem; priority is not certified. In particular do not count Efron's ordinary stochastic monotonicity as a new result.

## Exact diagnostics

[check_total_tp217.py](../sims/check_total_tp217.py) compares all 1,865,269 TP2 minors across finite total/threshold pairs (not just adjacent minors), including 84 positive equality cases and 1,449,669 type-pair comparisons. [check_general_transfer17.py](../sims/check_general_transfer17.py) checks 484,950 general transfers, 123,420 shifted likelihood-ratio minors, 24,325 diagonal LC comparisons, and 15,874 generalized type comparisons. Both passed locally. The general upper/lower interval slide inequalities are checked with Lean 4.36.0-rc2; the full weighted proof remains written mathematics.
