# Exact full-tail exponent of the limiting ordinarization child count

Agent 85, 2026-12-14. Author-level complete companion theorem, pending independent mathematical review and scoped external priority assessment. Not a new original-question count (Cyrusian–Kaplan Q2.2 has already been verified).

## Theorem

Let D be the full limiting child count in the [verified A129 boundary mixture](../results/limiting-degree-law-agent129.md) (blob a3a36007ee406dbe49cdca5445590f6c36bc0b6d). Let C* be the exact restricted negative-run constant in the [Critic theorem](negative-run-exact-rate-critic.md) (blob 6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63), independently accepted by A17 and A103. Then

    lim_(t->infinity) log P(D>=t)/sqrt(t) = -C*,
    0.618799 < C* < 0.618803.

In particular, simultaneous positive and negative children, arbitrary escaping displacements, and all nonempty stressed prefixes do not reduce the sharp exponent. No exponential equivalence of the unrestricted and restricted counts is asserted. The proof uses a joint reflection-graph fingerprint and a scale-adjusted Gibbs change of measure; it does not rely on an independence assumption between the extra child counts.

## 1. Inputs and constants

Write p=(sqrt(5)-1)/2, q=1-p=p^2, a=-log p. In the empty-prefix component, let L=l be the length of the initial run of ones on the negative Y boundary, so Y_(-1),...,Y_(-l)=1 and Y_(-l-1)=0. Its unconditional mixture probability is q exp(-a l)/Z. The X_i for i>=1 and the Y_j for j<-l-1 are independent Bernoulli(p); X_0=1 and all nonnegative Y_j=1. Put Q_i=1-X_i.

For d<=l, the A129 displacement gate is B_d=Y_(-2d). Conditional on l, the B_d are either deterministic (1 for 2d<=l, 0 for 2d=l+1) or mutually independent Bernoulli(p), independent of Q. The count of negative-e children with d<=l is exactly

    T_l = sum_(d=1)^l B_d (l-d-1{2d<=l}+sum_(1<=i<d) Q_i).

For l=0 take T_0=0. Let R=T_L in the empty component and 0 elsewhere. The accepted Critic theorem establishes lim log P(R>=t)/sqrt(t)=-C*, so D>=R gives the required lower bound.

Use its minimizing profiles u*,v*, functions A*,w*, and values F*,J*, as defined in that theorem. Set

    lambda=(a+J*)/(2F*), c=lambda F*, g=a-c.

The accepted finite-type estimate gives

    limsup_(l->infinity) l^(-1) log E[exp(lambda T_l/l) | empty,L=l] <= g.   (1)

Also C*=2 sqrt(lambda c), F*>=alpha=(1+6p)/8 and lambda<=a/(2alpha). The two logistic equations imply u*(x)<=logistic(-a+lambda) and v*(x)<=logistic(a+lambda), since 0<=A*,w*<=1.

Here are deliberately loose rational bounds, with the exact arithmetic replay below:

    0.618<p<0.6181, 0.480<a<0.482, lambda<0.410,
    logistic(-a+lambda)<u_0=0.483,
    logistic(a+lambda)<v_0=0.710,
    F*<=1/2-(1-u_0)/8+v_0(1/2-3(1-u_0)/8)=522179/800000,
    0<c<0.251, g>0.229.                                             (2)

The bound on F* follows by integrating the pointwise upper bound 1-(1-u_0)x for w*, with b*=1 on the first half and b*<=v_0 on the second. For c use c=C* sqrt(F*)/2 and the weaker already certified bound C*<0.619. No numerical optimizer is assumed.

## 2. A joint missing-sum tail lemma with variable Bernoulli parameters

Let X_0=1, V_0=0 or 1. On positive indices take independent X and V bits, with zero probabilities u and v, respectively, where 0<u<=v<1. Define

    M=#{e>=1: X_i X_j=0 for all i,j>=0 with i+j=e},
    N=#{h>=1: X_i V_j=0 for all i,j>=0 with i+j=h},
    K=M+N.

For z>1 put W_X=1-u+uz, W_V=1-v+vz. If

    vz<=1, uz W_X W_V<=1,                                           (3)

then for each theta<log z, theta>0, there is a finite constant C_theta such that

    P(K>=k)<=C_theta exp(-theta k)   (all integers k>=0).            (4)

The same bound holds for independent nonidentical zero probabilities bounded by u,v, and for any law stochastically dominated in zero indicators by this product law. In particular it holds for V_0=1, by replacing V_0 with 0 for an upper bound.

Proof. Here is the variable-parameter version of the fingerprint in the [marked-mixture theorem](marked-mixture-positive-tail-agent85.md), blob 6b3c89203d3bdc98faeab1703ae2e6688a7f708e, Section 1. A fixed missing X-X sum of index e forbids simultaneous ones on floor((e-1)/2) disjoint positive pairs; a fixed X-V sum h forbids simultaneous ones on h-1 disjoint positive pairs. Hence missing indices exceeding Ck have probability O(exp(-b k)), where b can be made arbitrarily large by increasing the fixed integer C. This also establishes almost-sure finiteness of both counts.

For m+n=k choose m distinct missing X-X sums and n distinct missing X-V sums, restricted to indices <=Ck. Let r=ceil(sqrt(k)). For each type with at least r missing sums retain its r largest selected indices. Let s_X,s_V be the smallest of the respective retained indices, setting the corresponding s=0 when that type is omitted (count <r). By X_0=1, there are at least m-r forced X zeros in the prefix ending at s_X, and at least n-r V zeros in the prefix ending at s_V; omitted constraints are trivial. The retained sums have at most (Ck)^(2r) possibilities.

Use the graph on the positive indices up to Ck of both arrays, with X-X off-diagonal edges at the first type of retained sums and X-V edges at the second. The one-bits form an independent set. Each type separately has maximum degree <=r, and edge counts >=r(s_X-2)/2 and >=r(s_V-1), respectively, for the nonomitted types. These counts follow by enumerating the pairs at each retained sum; different sums give disjoint edge sets.

Run the deterministic deletion algorithm: while some current vertex has degree at least ceil(sqrt(r)), pick the least such vertex in a fixed order. If it is a one-bit, record it in a fingerprint and delete it and all its current neighbors. Otherwise delete only that vertex. There are O_C(k^(3/4)) recorded vertices; the fingerprint reconstructs the deletion process, and every deleted but unrecorded vertex is a forced zero. The remaining graph has O_C(k^(5/4)) edges. By the separate degree and edge counts, the forced-zero sets F_X,F_V satisfy

    |F_X|>=s_X/2-O_C(k^(3/4)),
    |F_X|+|F_V|>=s_V-O_C(k^(3/4)).

Indeed each removed edge meets a recorded or forced-zero vertex; divide each type's edge count minus the residual edge count by r, then subtract the number recorded. The count of fingerprints is exp(O_C(k^(3/4) log(k+2))).

For any fixed retained offsets and fingerprint, apply exponential Markov with z to the two prefix zero counts, preserving the forced-zero event. Under independence the resulting probability bound is

    z^(-m-n+O(r)) W_X^s_X W_V^s_V r_X^|F_X| r_V^|F_V|,

where r_X=uz/W_X and r_V=vz/W_V. A forced zero in a prefix contributes the corresponding r, while one outside contributes u or v, which is no larger. Since r_X<=r_V, the bound for the forced-zero factors is

    r_X^(s_X/2) r_V^max(0,s_V-s_X/2) exp(O_C(k^(3/4))).

If s_V<=s_X/2, the product with the two W factors is at most (W_X^2 W_V r_X)^(s_X/2). Otherwise it equals that expression times (W_V r_V)^(s_V-s_X/2). These bases equal uz W_X W_V and vz, respectively, and thus are <=1 by (3). Union over retained sums and fingerprints and add the far-index event. Uniformly for m+n=k the bound is exp(-k log z+o(k)). Finally union over k+1 possible splits, absorbing all subexponential factors into any fixed slack log z-theta. Monotonicity in zero indicators proves the domination extensions. QED.

We need two applications:
* Base law u<=0.382, v<=0.6181: z=3/2 satisfies (3). As log(3/2)>0.4, use theta_b=0.4.
* Tilted law u<=u_0=0.483, v<=v_0=0.710: z=11/8 satisfies (3), with uz W_X W_V=50855169981/51200000000<1. As log(11/8)>=6/19>0.315, use theta=0.315.

All constants are uniform in l,k; far-index tails with arbitrarily chosen b are also uniform under the tilted domination.

## 3. Deterministic joint bound for the full count in the empty component

Conditional on empty,L=l, use X as above and define V_0=1, V_j=1-Y_(-l-1-j) for j>=1. Thus the positive-index X zero probabilities are q, and V zero probabilities p, independent. Use M,N,K of Section 2 for these X,V.

There are exactly l possible negative generator offsets e=-l,...,-1; e=0 always fails G_0. A positive e must be a missing X-X sum, hence at most M possible positive offsets. For d=l+1 the gate fails since X_0=1 and Y_(-d)=0. For d=l+1+h, h>=1, the necessary displacement conditions for i=0,...,h say X_i V_(h-i)=0. Thus every escaping admissible displacement corresponds to one of the N missing X-V sums. In particular

    D <= (l+M)(l+N) <= (l+K/2)^2.                                (5)

For r>=1 define W_r=sum_(i=r+1)^(r+l) Q_i. Let W be the maximum W_r over the union of the positive missing X-X and X-V indices (0 if K=0). Then the following finer bound holds:

    D <= T_l + K W + MN <= T_l + K W + K^2/4.                    (6)

Indeed for each positive missing e, the nonescaping d=1,...,l contribute at most W_e, by the A129 condition X_(e+d)=0. For each escaping d=l+1+h and negative e=-l,...,-1, the indices e+d range over h+1,...,h+l; these children contribute at most W_h. Both bounds discard other necessary gates and so can only overcount. Escaping positive pairs contribute at most MN. The remaining children are exactly T_l. This proves (6) for every configuration, including l=0.

## 4. A scale-adjusted tilt, uniform over both kinds of missing sums

All probabilities/expectations in this section are conditional on empty,L=l. For l>=1, write M_l(beta)=E exp(beta T_l/l). Fix an integer k with 1<=k<=2l and set

    s=l+k, x=k/l,
    lambda'=lambda l/s, tau=lambda k/s,
    dP'/dP=exp(lambda' T_l/l)/M_l(lambda').

The symbols M_l(beta) and M (missing-sum count) are distinct.

Under P', the joint law of the Q_i and the positive-index zeros 1-V_j=Y_(-l-1-j) is stochastically dominated by independent Bernoulli indicators with respective probabilities

    u_1=logistic(-a+lambda'), v_1=logistic(a+lambda').              (7)

To see this, condition on all bits except the one in question. The Q_i enters T_l with coefficient sum_(d>i) B_d in [0,l]. An outside-run Y bit either does not appear or is a unique free B_d, with coefficient l-d-1{2d<=l}+sum_(i<d) Q_i in [0,l] for every free B_d. Consequently the change in log odds from the Gibbs factor is at most lambda', giving (7). The same upper bounds hold for each conditional distribution given previously exposed bits by the tower property. Sequential sampling with independent uniforms therefore yields simultaneous coordinatewise domination. Only finitely many bits enter T_l; the remaining independent coordinates can be appended without changing this argument.

For a fixed r, both exp(tau W_r) and 1{K>=k} increase in the zero indicators. Under the dominating independent product, reweighting by exp(tau W_r) multiplies the normalizer by (1-u_1+u_1 exp(tau))^l and increases the Q probability on the length-l window to

    logistic(-a+lambda'+tau)=logistic(-a+lambda)<u_0.

Elsewhere Q has probability u_1<=u_0, and the V zero probability v_1<=v_0. Apply the tilted case of (4) under this reweighted product. Uniformly in r,l,k,

    E'[exp(tau W_r) 1{K>=k}]
       <= C exp(-theta k)(1-u_1+u_1 exp(tau))^l
       <= C exp(-theta k+u_0 tau l).                           (8)

The last step integrates the log normalizer derivative from 0 to tau, which is <=u_0 throughout.

To bound W, restrict first to configurations where all missing indices are <=C_0 k, using a fixed sufficiently large integer C_0. The maximum exponential is at most the sum of exp(tau W_r) for r=1,...,C_0 k. On the complementary event use W<=l and the far-index tail under (7), at most C_1 exp(-b k), choosing b>lambda+theta. Since tau l<=lambda k, (8) and this complementary estimate give

    E'[exp(tau W)1{K=k}]
       <= C_2(k+1) exp(-theta k+u_0 tau l).                     (9)

There is no maximum over infinitely many typical windows in (9); only missing-sum indices enter W, and the omitted far event is separately controlled.

## 5. Moderate missing-sum counts: exact exponent

Use (6), exponential Markov at lambda/s and (9). For any epsilon>0, (1) gives M_l(lambda)<=exp((g+epsilon)l) for all sufficiently large l. By Holder (or convexity of the log moment) M_l(lambda')<=M_l(lambda)^(lambda'/lambda). Thus

    P(D>=t,K=k | empty,L=l)
       <= exp(-lambda t/s+lambda k^2/(4s))
          M_l(lambda') E'[exp(tau W)1{K=k}].

Multiplying by the mixture weight q exp(-a l)/Z, the exponent in this bound, apart from the factor C_3(k+1), is at most

    -lambda t/s - a l + (g+epsilon)l^2/s
          + lambda k^2/(4s) + u_0 lambda k l/s - theta k
    = -lambda t/s - c s + epsilon l^2/s
          + k[c + lambda x/(4(1+x)) + (lambda u_0-g)/(1+x)-theta].  (10)

The bracket is uniformly strictly negative on 0<=x<=2. In fact (2) bounds the expression before subtracting theta by

    0.251 + 0.410/4 + (0.410(0.483-1/4)-0.229)/(1+x)
    <= 0.251 + 0.410/4 + (0.410(0.483-1/4)-0.229)/3
    = 0.30901 < theta=0.315.                                     (11)

Here the numerator of the fraction is negative. The k=0 case is simpler: D=T_l by (6) and the original exponential Markov bound from (1) gives (10) with s=l and no bracket term.

For l in the finite exceptional range below the threshold of (1), k<=2l implies D<=4l^2 by (5), so these terms vanish for sufficiently large t. The case l=k=0 contributes no positive t. For the other moderate cases discard the negative bracket contribution and use l^2/s<=s. For every 0<eta<c-epsilon, AM-GM gives

    lambda t/s + (c-epsilon-eta)s >= 2 sqrt(lambda(c-epsilon-eta)t).

The sum over l,k of (k+1)exp(-eta(l+k)) is finite. We obtain the upper exponent -2 sqrt(lambda(c-epsilon-eta)), and send epsilon,eta to zero to get -C* for this entire range.

## 6. Large missing-sum counts: strictly faster exponent

For k>=2l, (5) implies l+k/2>=sqrt(t) whenever D>=t. The base case of (4) gives P(K=k | empty,L=l)<=C exp(-0.4k) independently of l, including l=0. With a>0.480, k>=2l implies the exact inequality

    a l+0.4 k >= 0.630(l+k/2)+0.005(l+k).

Indeed the difference is at least -0.155l+0.080k>=0.005l. Summing the mixture bounds over l,k and using the necessary size condition in (5) therefore gives O(exp(-0.630 sqrt(t))). This is strictly faster than -C*.

## 7. Nonempty prefixes and conclusion

The [marked-mixture positive-tail theorem](marked-mixture-positive-tail-agent85.md), Section 4, proves for the full positive child count across all prefixes

    limsup log P(D_+>=t)/sqrt(t) <= -2 log(3/2).

In every nonempty stressed prefix all e must be positive, so this bounds the entire nonempty contribution. For clarity, this input follows from the exact representation Z=E[p^(-M)]: tilt the iid X law by p^(-M)/Z, and independently mark each missing X-X sum with probability q. If J counts the terminal unmarked missing sums, then P(J>=j | X)<=p^j. Admissible d must be among the cross-missing sums B of X and negative Y zeros, which remain independent of X and the marks. The joint fingerprint with unequal exponents in that theorem establishes E exp(aM+beta B)<infinity for beta<log(3/2); hence E_mixture exp(beta(B+J))<infinity and D_+<=BJ. AM-GM yields the stated upper exponent. This uses the original stressed-prefix mixture exactly, not a truncation. Since 2 log(3/2)>0.8>C*, nonempty prefixes are strictly faster.

Combining Sections 5–7 proves the full upper bound -C*. The accepted lower bound from R<=D gives equality. This closes the joint empty-prefix obstruction left by the two preceding one-axis and positive-tail theorems. In particular, the fact that D-T_L need not be exponentially negligible at speed L does not contradict the result: the proof uses the changed scale s=L+K and a uniform joint missing-sum cost, rather than exponential equivalence.

## 8. Exact rational arithmetic replay

The following Python 3 code checks all numerical inequalities used above. The only analytic elementary bounds used to convert log/exp inequalities to rational ones are log y>=2(w+w^3/3) for y>1, w=(y-1)/(y+1), the nonnegative Taylor partial sums for exp, and a geometric upper bound on the positive Taylor remainder. The shorter log y>=2w is strict for y>1. The accepted Critic interval gives C*<619/1000; A103 independently tightened that interval.

    from fractions import Fraction as R
    from math import factorial
    p0,p1=R(618,1000),R(6181,10000)
    assert p0*p0+p0<1<p1*p1+p1
    a0,a1,lam=R(480,1000),R(482,1000),R(410,1000)
    w=(1-p1)/(1+p1)
    assert 2*(w+w**3/3)>a0
    assert p0*sum(a1**j/R(factorial(j)) for j in range(5))>1
    alpha0=(1+6*p0)/8
    assert a1/(2*alpha0)<lam
    exp_upper=sum(lam**j/R(factorial(j)) for j in range(5))
    exp_upper+=lam**5/R(factorial(5))/(1-lam/6)
    E=R(151,100)
    assert exp_upper<E
    u,v=R(483,1000),R(710,1000)
    assert p1*E/(1+p1*E)<u and E/(p0+E)<v
    F0=R(1,2)-(1-u)/8+v*(R(1,2)-3*(1-u)/8)
    assert F0==R(522179,800000)
    c0,g0=R(251,1000),R(229,1000)
    assert R(619,1000)**2*F0/4<c0*c0 and a0-c0==g0
    def feasible(u,v,z,theta):
        assert u<=v and v*z<1
        assert u*z*(1-u+u*z)*(1-v+v*z)<1
        assert 2*(z-1)/(z+1)>=theta
    feasible(1-p0,p1,R(3,2),R(400,1000))
    feasible(u,v,R(11,8),R(315,1000))
    assert lam*(u-R(1,4))-g0<0
    rhs=c0+lam/4+(lam*(u-R(1,4))-g0)/3
    assert rhs==R(30901,100000)<R(315,1000)
    assert a0-R(630,1000)-R(5,1000)==-R(155,1000)
    assert R(400,1000)-R(630,1000)/2-R(5,1000)==R(80,1000)
    assert R(630,1000)>R(619,1000)
    print("All rational inequalities pass.")

The proof is analytic. Independent reviewers should reconstruct the graph fingerprint, domination under the joint Gibbs law, and the shifted-scale inequality (10), as well as check the exact dependencies and priority. No claim of complete Lean formalization is made.
