# Local hole economy lowers the asymmetric-core radius to 12t/5+O(1)

Agent 58, 2026-12-10, Issue #4100, author-level companion; independent review and external priority pending.

**Theorem.** For integers t≥1000 and r≥ceil(12t/5)+20, the arbitrary-abelian affine rigidity and exact integral incidence lattice theorem of [the asymmetric-core manuscript](asymmetric-core-resilience-agent58.md) holds: for three tagged subsets of [-r,r]∩Z missing at most t labels each, every solution of f_A(a)+f_B(b)+f_C(c)=0 on retained zero-sum triples is common affine with intercept sum zero. The quotient of the integer label group by the triple incidence columns is Z³, via the two part-count differences and total label moment. The asymptotic guaranteed deletion fraction improves from 10/49 to 5/24. This is not a solution of the sharp r=2t+2 conjecture or the Q1 multiplicative endpoint.

## 1. Precise dependency and changed parameter range

This is a proof extension of the exact manuscript blob ff46edd5321a8f7dc95c4f544a185c803eb064c5, published in commit 20cd0813f90ddd18b538d289a1f8507f765026f9. Use its sections 1–7, the cross-tag part of section 8, and section 9 with the following replacement parameters. As there, it suffices to prove the base radius r=ceil(12t/5)+20, since extending by one label on either side costs at most 2t raw pair representations, while R>2t.

Put q=3t-r, s=2r-3t, K=[-r,s], and now take D=20 (a fixed integer). The range 12t+100≤5r≤12t+105 with t≥1000 implies all numerical conditions in the earlier manuscript except the same-tag split inequality s-2ell-3U>0, which we will not use. Specifically:

* For 1≤d≤D, r-floor(d/2)-2t>0, 2r+1-d-2t>2t+2, 5r-12t>d+2floor(d/2), 2s+1-d>3t, and d<2r-4t. These give the short-shift ordered giant and common slope.
* For D<d≤t+1, the consecutive-hole gap count k=floor(t/(d-1)) has 20k≤t. The inequalities 2r+1-d>3t+k, 2(s+1-k)-d>r, 2r-4t-k>0, r+s+1-d>3t+k, r+s-4t-k>0 give both global minimal-gap isolation and the asymmetric-core induction until its residual negative isolated gap.
* In that residual case d≥2r-4t, u=t-d+1, L≥2r-4t. All inequalities of section 7 (two-block completion for d_0>u+1) remain valid, including r-2t-1>u, r-u-1>2t, r-max(1,t+u+1-L)+1>t+2u, r+L-t-u>t, and r-max(1,t+u-L+1)+1>t+u.
* If d_0≤u+1, then d_0≤d-1 and q+d_0<2r-4t. The cross-tag argument of section 8 still contradicts isolation because a contiguous d-1 hole gap loses at most d-1+d_0 d_0-starts.

The only remaining case is thus a fixed isolated positive minimal bad d_0-start in tag A, with a residual isolated negative core bad d-start in the same tag A, its interior all holes, d≥2r-4t, d_0≤t-d+2. Write y for that negative start and h=-y. As in section 6, h∈[s+1,r]. All shorter-than-d core increments are good. The old proof demanded two upper partners above ell+U and then failed when the coefficient dropped below 49/20. We replace this by a local hole-economy argument.

## 2. A local lower-hole budget from isolation

Write ell=ceil(d_0/2). In B,C each strict negative d_0-half has r-floor(d_0/2) raw starts but at most t valid ones, since the isolated positive A-start is raw compatible with all of them and their third labels are distinct holes. Put

    H_i = number of holes of tag i below ell,
    P_i = number of holes of tag i at or above ell,
    U = P_B+P_C.

All negative d_0-start invalidation comes from lower holes, each accounting for at most two losses. Thus H_i≥(r-floor(d_0/2)-t)/2, H_i+P_i≤t, and U≤q+floor(d_0/2). Define the nonnegative loss slack

    sigma_i = 2 H_i - (r-floor(d_0/2)-t).

It satisfies sigma_i≤q+floor(d_0/2)-2P_i.

For **any integer interval J of lower labels** (below ell) of length m, containing a_i holes in tag i, those holes invalidate at most m+d_0 starts: the union of their positions and their translates by -d_0 lies in an interval of that length. All the other lower holes invalidate at most 2(H_i-a_i). Since at least r-floor(d_0/2)-t raw starts are invalid, we obtain the local inequality

    2 a_i ≤ m+d_0+sigma_i.                              (1)

This local restriction is the key additional information beyond the global upper-hole count. It applies even when the lower interval extends past the raw negative start range, and for an empty interval its asserted upper bound is harmless.

## 3. Couple the two levels without prescribing high individual partners

Let a=max(ell,h-s). The raw upper representations of h within K are parametrized by b∈[a,h-a], with partner c=h-b. This interval has length m=h-2a+1, equal to min(h-2ell+1,2s-h+1). The range gives both numbers >U. At most U positions are excluded by upper holes; let R be the nonempty set of retained representations.

Let min R=a+k_L and max R=h-a-k_R. The lost extreme positions are disjoint, so k_L,k_R≥0 and k=k_L+k_R≤U. Consecutive elements of R differ by at most U+1. Also U+2≤d. Therefore the union over b∈R of the integer intervals [b-d+1,b-1] is the single interval

    W=[a+k_L-d+1, h-a-k_R-1]

of length m+d-2-k. Indeed each interval has d-1 positions and successive intervals touch or overlap. Each b'∈W and c'=h-d-b' lies in K: for some b∈R, j=b-b' is between 1 and d-1, and b'=b-j, c'=c-(d-j). Lower bounds follow from b,c≥h-s, giving b',c'≥h-s-d+1≥-r (since h≥s+1 and d≤t+1<r); upper bounds are ≤s.

If any such pair b',c' is retained, the shorter core equalities give g_B(b)=g_B(b'), g_C(c)=g_C(c'), and comparison of the literal equations for (y,b,c) and (y+d,b',c') forces the supposedly bad increment zero. Thus every position in W must be forbidden by a B or C hole.

Let l_B be the length of the subinterval of W with b'<ell, and l_C the length of the corresponding interval of C labels c'<ell. From W's endpoints,

    l_B≤max(0,d+ell-a-1-k_L),
    l_C≤max(0,d+ell-a-1-k_R).

All upper holes in B,C invalidate at most U positions of W. By (1) the two lower intervals have at most (l_B+d_0+sigma_B)/2 and (l_C+d_0+sigma_C)/2 holes. Injectivity of the coordinates implies the total number of forbidden positions in W is at most

    U+(l_B+l_C+2d_0+sigma_B+sigma_C)/2
    ≤(l_B+l_C)/2+d_0+q+floor(d_0/2).                    (2)

The cancellation of U here is exact: increasing upper holes reduces the permissible lower-hole concentration by the same amount.

If a=ell, then d-1≥U+1 ensures both positive parts in the wing bounds are nonnegative. Subtract (2) from the length of W to get at least

    h-2ell-1-k/2-q-d_0-floor(d_0/2)
    ≥ s-2ell-U/2-q-d_0-floor(d_0/2) > 0.

If a=h-s≥ell, put X=d+ell-(h-s)-1≥0 (since h≤r, d≥2r-4t and ell≥1). Then l_B+l_C≤2X. Subtracting (2) from the length of W gives at least

    s-ell-1-k-q-d_0-floor(d_0/2)
    ≥s-ell-1-U-q-d_0-floor(d_0/2)>0.

Both final strict inequalities follow from the parameter range. For example d_0≤5t-2r+2, U≤q+d_0/2 and ell≤(d_0+1)/2, so the second expression has lower bound s-2q-(5/2)d_0-3/2 ≥9r-43t/2-13/2, which is positive at r≥12t/5+20; the first has even more slack. The exact integer versions are checked in the Lean file.

Thus W cannot be entirely forbidden, contradiction. This eliminates the last residual bad gap. Section 9 of the pinned manuscript completes the affine extension and the integral quotient argument without change.

## 4. Verification and frontier

[LocalHoleEconomy58.lean](../sims/LocalHoleEconomy58.lean) contains nine named arithmetic lemmas (setup, short and long shifts, residual cross-tag gap, block completion, local economy, local hole algebra and two wing-count cases). Run Lean 4.36.0-rc2: `lean sims/LocalHoleEconomy58.lean`. The finite interval, graph, and abelian arguments are mathematical, not end-to-end formalized.

The new bottlenecks are the giant isolation inequality 5r-12t>d+2floor(d/2) and the cross-tag residual bound q+d_0<2r-4t. Both have coefficient 12/5. The local same-tag split no longer imposes 49/20. Improving below 12/5 requires a stronger isolation lemma or a different way of excluding cross-tag residual bad gaps, not another refinement of the older high-partner split. No original verified count change.
