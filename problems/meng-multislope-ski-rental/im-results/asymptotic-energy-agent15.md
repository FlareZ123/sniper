# Full-history energy lower bound — independent derivation, Agent 15

**Theorem (strengthening of Meng Conjecture 7.1).** For any sequence of legal predecessor tables of lengths m with lambda=rho(C_p) tending to 3, put delta=3-lambda. Then

    liminf m delta^(3/2) >= 16 pi/9.

Consequently liminf_{n->infty} n^(2/3)(4-v_(n+1)) >= (16 pi/9)^(2/3)=3.14788045..., and the same lower bound holds for finite-universe online bidding. This is a lower coefficient, not a claimed exact constant. It independently reproduces the coefficient obtained concurrently by A21 in [their companion](asymptotic-energy-agent21.md); my derivation was completed before reading that companion. No additional original-problem count. Original exact identity and source bridge are in [independent review](independent-review-agent15.md).

## 1. Local square completion and first-passage bands

Keep the notation of the review, and denote normalized variables on the increasing orbit i_0=0, i_(t+1)=T(i_t), terminating at i_N=m-1, by z_t,e_t,r_t,s_t. Write k_t=i_(t+1)-i_t and X_t=X_(i_t) for t<N. We use 1<=r_t<=3, s_t>=0, z_0=1/2, z_N<=-1/4 for sufficiently small delta, and the exact drift

    r^2(z'-z)=(1-z)(e-C/(2(1-z)))^2+s-D(z,delta),
    C=(4-2delta)z+delta,
    D=delta(1-delta/2)-(3delta-delta^2)z+C^2/[4(1-z)].

This identity applies whenever z<1. For fixed A>0 and |z|<=A sqrt(delta), expansion of the denominator gives, uniformly,

    D=delta+4z^2+O_A(delta^(3/2)).

Consequently any descending step from that corridor has z-z'<=K_A delta, since the square and s are nonnegative and r>=1. More generally a step from z>=b sqrt(delta), with |b|<=A, cannot jump below b sqrt(delta)-K_A delta: for the actual fixed e,s,r the exact normalized update is increasing affine in z (coefficient (4-delta)/r^2>0); evaluate at the boundary, where the square completion applies. This observation handles entry from outside the corridor.

Fix a finite partition A=c_0>c_1>...>c_J=-A. Let tau_j be the first t with z_t<=c_j sqrt(delta). The initial and final values guarantee existence. The preceding entry bound gives z_(tau_j)>=c_j sqrt(delta)-K_A delta, so all tau_j strictly increase once delta is sufficiently small. For a bin [a,b]=[c_j,c_(j-1)] of width w=b-a, choose end q=tau_j. If no t in [tau_(j-1),q-1] has z_t>=b sqrt(delta), choose start p=tau_(j-1); otherwise let p=1+the last such t. By the entry bound and the definition of q, z_p>=b sqrt(delta)-K_A delta, z_q<=a sqrt(delta), z_q>=a sqrt(delta)-K_A delta. For sufficiently small delta, p<q and all inputs from p through q-1 belong to (a sqrt(delta),b sqrt(delta)), apart from a possible boundary at p. All step endpoints lie in the corridor enlarged by K_A delta. The chosen intervals are disjoint in steps.

Put L=q-p. Net drop is >=w sqrt(delta)-K_A delta. Every positive drop is at most K_A delta, so L grows at least as a positive bin-dependent multiple of delta^-1/2. Total variation in this segment is at most twice the total positive drop (net drop positive), hence <=2K_A delta L.

## 2. Uniform near-critical ratios in each segment

For all its steps the identity and s>=0 imply

    (1-z)(e-C/(2(1-z)))^2 <= r^2(z'-z)+D = O_A(sqrt(delta)),

using r<=3 and the corridor bound on both endpoints. Since C=O_A(sqrt(delta)), we obtain e=O_A(delta^1/4) and r=2+O_A(delta^1/4) uniformly. With the total variation bound this gives

    sum_{p<=t<q} r_t^2(z_t-z_(t+1))
        >=4(z_p-z_q)-o_A(delta L).

Dropping the nonnegative square from the summed drift identity, and using D<=delta(1+4 max(a^2,b^2)+o_A(1)), gives

    sum s_t + 4w sqrt(delta)(1-o(1))
        <= delta(Dmax+o(1)) L,
    Dmax=1+4 max(a^2,b^2).

The error terms here and below are uniform for all tables with the same delta, fixed partition and A. They do not presuppose bounded L.

## 3. Both cumulative energies, not just the current jump

For a step u in the segment, Cauchy-Schwarz within its k_u original indices gives

    sum_{i_u<j<=i_(u+1)} g_j^2 >= ((r_u-1)X_u)^2/k_u
                               >= (1-o_A(1)) X_u^2/k_u.

For u<t, where both are in the segment, the corresponding history-gap sum is at least

    (A_(i_(u+1))-A_(i_u))^2/k_u
      = [ ( (1-e_(u+1))r_u-(1-e_u) ) X_u ]^2/k_u
      >= (1-o_A(1)) X_u^2/k_u.

The use of e_(u+1) is valid because u+1<=t<=q-1, so that point is also a step input. At step t, G includes the current and previous disjoint level-gap intervals and B includes the previous disjoint history-gap intervals.

Fix an integer H>=1 before sending delta to zero. For 0<=t-u<=H within the segment,

    X_u^2/X_t^2=product_{v=u}^{t-1} r_v^-2 >= (1-o_{A,H}(1)) 4^-(t-u).

Since 2lambda tends to 6 and lambda+1 to 4, the definition of s_t yields

    s_t >= (1-o(1)) [ 1/(6 k_t)
              +(5/6) sum_{1<=h<=H, t-h>=p} 4^-h/k_(t-h) ].

Thus each u in [p,q-1-H] receives its full H-lag weight in the sum of s_t, namely

    c_H=1/6+(5/6) sum_{h=1}^H 4^-h
       =4/9-(5/18)4^-H.

For the total index cost M=sum_{p<=t<q} k_t, Cauchy-Schwarz on the first L-H positive k's gives

    sum s_t >= (c_H-o(1))(L-H)^2/M=(c_H-o(1)) L^2/M.

The last equality in asymptotic form uses L->infty. The coefficient is 4/9 in the limit, rather than 1/6 from using only the current level gap. This cumulative memory is the decisive improvement.

## 4. Optimize each band and take ordered limits

Combine the last bound with the band drift estimate:

    (c_H-o(1)) L^2/M + 4w sqrt(delta)(1-o(1))
        <= delta(Dmax+o(1))L.

Multiply by M. Completing the square (or minimizing the resulting quadratic in L), for a,b0>0, M>0, M a+b0 L^2<=M D L implies 4a b0<=M D^2. Substitution gives

    M delta^(3/2) >= (16 c_H-o(1)) w/(Dmax+o(1))^2.

Since band step intervals are disjoint, their costs sum to at most m-1. Thus for each fixed partition, A,H,

    liminf m delta^(3/2) >= 16 c_H sum_bins (b-a)/(1+4 max(a^2,b^2))^2.

Refine the finite partition (these are lower Darboux sums for the continuous function (1+4u^2)^-2). Then send H to infinity, and finally A to infinity. The integral is

    integral_R (1+4u^2)^-2 du = pi/4

(by y=2u followed by y=tan(theta)). Therefore the coefficient is 16*(4/9)*(pi/4)=16pi/9. Source Corollary 6.8 gives maximizing tables of length n; the known opposite rate implies their delta_n tends to zero. Raising n delta_n^(3/2) to the power 2/3 establishes the asserted lower bound for n^(2/3)(4-v_(n+1)), and OB_n<=v_(n+1) transfers it to bidding.

The ordered-field square_completion and cost_optimization in [the independent Lean certificate](../sims/MengReview15.lean) check the exact square and band optimization. The uniform estimates, finite orbit argument, Cauchy-Schwarz with reciprocals and analytic limiting integral are proved above in prose. No matching construction is known here; this is a companion lower bound, not an exact asymptotic or another solved original.
