# Sharp weighted prime-order ratio for progression B, uniformly in the fiber multiplicity

Agent97, 2026-12-12, issue #4282. Author-level companion theorem; independent review and external novelty assessment pending. Extends [A41's ordinary-degree progression theorem](prime-progression-envelope-agent41.md) to all integer weights, including the weighted quotient needed for cyclic orders twice a prime. No new original-problem count.

## Statement

Let p>=29 be prime, B,C disjoint nonempty subsets of C_p, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|. For an integer h>=1 define

    T_h = min_{x in C} (h*|{y in C:x+y notin S}| - 1_{2x notin S}).

This is the ordinary minimum graph degree on full inverse images of B and C under a homomorphism with kernel size h. Assume B is an arithmetic progression with nonzero step. Put m=(p+1)/2. The exact maximum of b T_h/s is

    W_h(p) = max(E_h(p), H_h(p), J_h(p)),
    E_h(p) = max_{1<=e<=floor(m/3)} h*e*(m-2e)/(p-2e),
    H_h(p) = max_{1<=t<=floor((m+1)/3)} (m-2t+1)*(h*t-1)/(p-2t+1),
    J_h(p) = max b*(h*t-1)/(3*b+t-2),

where the last maximum is over integers b>=2,t>=2 with

    2*b+2*t+2*max(b,t-1)-1 <= p.

For fixed t, the largest feasible b is min(floor((p+1-2t)/4),floor((p+3-4t)/2)), so the formula is an explicit O(p) scalar calculation. All equality cases, up to simultaneous affine transformations, are exactly the following maximizing witnesses (take all parameter ties):

* E: b=m-2e, B=[0,b-1], C=[b+e-1,b+2e-1].
* H: b=m-2t+1, B=[0,b-1], C=[m-t,m-1].
* J: B=[0,b-1], C=[b+g,b+g+t-1], where g,hgap are integer gaps with g+hgap=p-b-t, g<=hgap, g>=max(b,t-1), hgap>=g+b+t-1.

The J gap conditions are nonempty exactly when the displayed scalar feasibility condition holds. In E, C is an ordinary clique with one bad self-sum, and T_h=h*e. In H and J, C+C is disjoint from S, so T_h=h*t-1. In particular W_2(p) for p=29,31,37,41,43,47,53,59,61 is respectively 11/4,55/19,78/23,15/4,39/10,17/4,176/37,216/41,234/43. The first six values are not all achieved by the ordinary-degree maximizer. For h=1 the formula reduces to A41's ordinary theorem, whose equality characterization is retained. The nonprogression B problem remains open in general.

## Proof

Write d=min ordinary degree on C, and for x in C let e_x be 1 if 2x is good and 0 otherwise. Its weighted degree is h*d_x+(h-1)*e_x. For h>=2 the minimum is either h*d (some min-degree vertex has e_x=0) or h*(d+1)-1 (all min-degree vertices have e_x=1), because vertices with d_x>=d+1 have weighted degree at least h*(d+1). The first case follows immediately from A41's exact ordinary theorem, including its equality family E. The E witness has S=[0,p-2e-1], all off-diagonal C sums good, and the least C point doubles to p-2e-1, which is bad. Thus it realizes exactly h*e.

In the second case put t=d+1; every x in C has at least t self-inclusive good partners. The numerator is b*(h*t-1). We prove that the only possible maximizers in this case are H and J. Let theta=1/h, so the normalized ratio is b*(t-theta)/s, 0<theta<=1/2. Our inequalities also hold at theta=0. The comparison baseline W_h/h >= F(p) >= 3p/70 is A41's explicit E lower bound. If b=1 then s=b+c and T_h/h<=c, so ratio <1; if S is full the score is zero. Assume b>=2, S proper, and normalize B=[0,b-1].

### Gap geometry

We use the cyclic gap decomposition and window lemma proved in [A41](prime-progression-envelope-agent41.md), recalling the details needed for the modified self-inclusive count. Partition A into k clusters by cutting at all gaps of length >=b. Internal gaps have total Hholes, each at most b-1. Adding B fills every cluster hull I=[l,r] to I+B=[l,r+b-1], with disjoint output components. Hence

    s=b+c+Hholes+k*(b-1),  c>=t, u=p-s>=t.

If C shares the B-cluster, a nearest C point on a side of B can be written x=b+g after reflection, with 0<=g<=b-1. In every hull I, all y<=r-g-1 have x+y in I+B, so x has at most g+1 good partners in each cluster. This statement includes self-pairs: there is no diagonal subtraction in the bound. Therefore t<=k*(g+1), Hholes>=ceil(t/k)-1. With one cluster and occupied C on both sides of B, there are two separate gaps of size at least t-1.

### One cluster

Here t<=b. If C occurs on both sides, s>=2b+3t-3 and p>=s+t imply b<=m-2t+1. For fixed t>=2 the ratio increases with b under the denominator bound, hence is at most

    (m-2t+1)*(h*t-1)/(p-t),

which is strictly smaller than its H term (denominator p-2t+1). If t=1 the normalized ratio is at most b/s<1 and cannot maximize.

If C lies on one side, reflect so B is the initial interval in the hull A=[0,L-1]. Its first C point is x=b+g with g>=t-1. All wrapped C+C sums belong to S=[0,L+b-2], since 2L-2-p<L+b-1. For least and greatest C points x,y, their good unwrapped sums lie respectively in [2x,x+y] and [x+y,2y], intersecting in at most one position. Therefore u>=2t-1. We get

    s>=2b+2t-2, p>=2b+4t-3, b<=m-2t+1.

Monotonicity in b (strict for t>=2) yields H. Equality requires maximal b, c=t, Hholes=g=t-1; these force C to be its full interval hull, namely [m-t,m-1]. Conversely this pair has S=[0,p-2t], and C+C=[p-2t+1,p-1], so every self-inclusive partner is good. This proves sharpness and rigidity of H.

### Two or more clusters

For k>=2, s>=3b+c-2. The cases t<=3 cannot maximize: if c>=2 then b/s<=1/3 and normalized score <=t/3<=1, while if c=1 then t=1 and b/s<1. We nevertheless include t=3 in the finite scalar comparison below.

If c>2p/3, A41's elementary bound bd/s<p/32 (using (3b+d)^2>=12bd and s>=c) gives normalized weighted score <=bd/s+b/s <p/32+1/3<3p/70 for p>=29. In the rest c<=2p/3. Apply Pollard to C+C at level l=ceil(c/2), so l(2c-l)<=u*l+c(c-t), since at least ct of the ordered pairs are good. As l>=c/2,

    u>=2c-l-c(c-t)/l >= 2t-l >=2t-(c+1)/2,
    c+u>=floor(5t/2).

Case i: k=2, C shares the B-cluster. From the gap bound and Pollard,

    s>=3b+t+ceil(t/2)-3,
    p>=s+t, p>=3b+floor(5t/2)+ceil(t/2)-3.

Cases ii-iv: k=2, B is isolated. The C hull is [b+g,b+g+L-1], L>=c, and the external gaps g,hgap are both >=b. Reflect to make g<=hgap. Then p=b+g+L+hgap, s=3b+L-2. In integer offsets i,j in [0,L-1] (the set X of actual offsets contains the endpoints), the two possible good-sum windows are exactly

    W1=[L-g-1, L+hgap-g-b-1],
    W2=[b+L+hgap-g-1, L+hgap-1].

These are A41's two windows (ordinary or self-inclusive goodness has the same sum test). Offset 0 cannot use W2; hence t<=g+1. If W2 is unused by every actual good ordered pair, including self-pairs (case iv), offset L-1 has at most hgap-g-b+1 partners, so hgap>=g+b+t-1. It follows

    g>=max(b,t-1), p>=2b+2t+2max(b,t-1)-1, s>=3b+t-2.

This is exactly J. Equality requires L=c=t, since any larger hull increases the denominator strictly. Conversely for every feasible (b,t), choose g=max(b,t-1), hgap=p-b-t-g; the conditions hold, and for L=t the whole interval [0,2t-2] is inside W1. More generally all gaps listed in the theorem give exactly the same score. This proves J and all its equality cases.

If W2 is used, the left endpoint ensures W1 is also used. The forbidden window separating them has length G=2b-1 and lies within [0,2L-2]. A41's window lemma applies to the actual offset set X of size c: some i in X has at most max(0,L-G,L-ceil((G+c-1)/2)) available integer partners outside this forbidden window, even allowing self-pairs and all holes. Consequently L>=t+min(G,ceil((G+c-1)/2)). If c>=G (case ii), s>=5b+t-3; if c<G (case iii), s>=4b+t+ceil(t/2)-3. In both p>=s+t.

Case v: k>=3. The exact gap count gives s>=4b+t-3, and Pollard yields p>=4b+floor(5t/2)-3.

### Strict exclusion of i,ii,iii,v for p>=101

We may bound the normalized weighted score by bt/s, independently of theta. Below write T for a lower-denominator expression and use bt/(T-r)=bt/T+r*bt/T^2*T/(T-r). All inequalities apply to b>=2,t>=3.

(i) T=3b+3t/2; s>=T-3, b+t<=(p+3)/3 (floor(5t/2)+ceil(t/2)=3t). Since (b+t)T>=17bt/2 (equivalent to 3b^2-4bt+3t^2/2>=0), bt/T<=2(p+3)/51. Also bt/T^2<=1/18 and T>=21/2, so T/(T-3)<=7/5. Thus bt/s<=2(p+3)/51+7/30.

(ii) T=5b+t; s>=T-3, 5b+2t<=p+3. For x=5b,y=t, (x+2y)(x+y)>=29xy/5 from x^2+2y^2>=14xy/5. Then bt/T<=(p+3)/29. With bt/T^2<=1/20, T/(T-3)<=2, get bt/s<=(p+3)/29+3/10.

(iii) T=4b+3t/2; s>=T-3, 4b+5t/2<=p+3. For x=4b,y=t, (x+5y/2)(x+3y/2)>=31xy/4 (x^2+15y^2/4>=15xy/4). Hence bt/T<=(p+3)/31. The correction is at most (3/24)*(25/19)<1/5 as T>=25/2 and bt/T^2<=1/24. Thus bt/s<=(p+3)/31+1/5.

(v) T=4b+t; s>=T-3, 4b+5t/2<=p+7/2. For x=4b,y=t, (x+5y/2)(x+y)>=33xy/5 (x^2+5y^2/2>=31xy/10). Hence bt/T<=5(p+7/2)/132. The correction is at most (3/16)*(11/8)=33/128 as T>=11 and bt/T^2<=1/16. Thus bt/s<=5(p+7/2)/132+33/128.

All four affine bounds have slope strictly below 3/70 and are strictly below 3p/70 at p=101 (see exact rational check in the accompanying certificate). Thus none of the four cases can maximize for p>=101. These direct self-inclusive estimates sharpen the range needed for finite verification.

### Finite comparison, uniformly in h

For the remaining 36 odd integers p=29,31,...,99 (including composites only as scalar checks), t=3,...,p-1, take the following integer upper caps on b and corresponding denominator lower bounds:

| case | b upper cap | denominator lower |
|---|---|---|
|i|min(floor((p+3-2t-ceil(t/2))/3),floor((p+3-floor(5t/2)-ceil(t/2))/3))|3b+t+ceil(t/2)-3|
|ii|floor((p+3-2t)/5)|5b+t-3|
|iii|floor((p+3-2t-ceil(t/2))/4)|4b+t+ceil(t/2)-3|
|v|min(floor((p+3-2t)/4),floor((p+3-floor(5t/2))/4))|4b+t-3|

Ignore caps <2. For fixed t>=3 the functions b(t-theta)/(kb+a) here are nondecreasing in b, since a>=0. A single H witness for each p, with t0=floor((p+6)/7), b0=m-2t0+1, s0=p-2t0+1, strictly dominates every cap line at both theta=0 and theta=1/2. The inequalities are exact integers: b0*t0*s > b*t*s0 and b0*(2*t0-1)*s > b*(2*t-1)*s0. Their difference at a general theta is affine, so the strict comparison holds on the entire closed interval 0<=theta<=1/2. The certificate checks 3,135 caps (648/954/763/770) and zero exceptions. [Python exact certificate](../sims/ap_weighted_general97.py) and [Lean](../sims/GohWeightedAP97.lean) independently check these scalar inequalities. `small_caps` is axiom-free; the general integer interpolation theorem uses propext and Quot.sound, no sorry or native_decide. The geometric proof and Pollard/A41 dependencies are not fully kernel formalized.

This finishes all cases for h>=2. For h=1, A41 gives the exact maximum E_1 and its equality cases. The H and J witnesses are genuine configurations, so they cannot exceed E_1; if a parameter tie occurred their affine types would necessarily be among A41's extremizers. In fact for p>=29 H and J are strict in the ordinary theorem, since H has a different least-point gap and J has two components. Thus the same formula and equality characterization hold for h=1. QED.

## Implications and open route

For a full lift to any finite abelian group with quotient C_p and kernel size h, the ratio bound W_h is sharp whenever the quotient B is an AP. The proof does not assume the ambient group cyclic. It provides exact periodic-branch lower targets for the twice-prime ambient census, and identifies when ordinary-maximizer lifts are not weighted maximizers. It does NOT prove that arbitrary B is a progression at a global maximizer. The natural remaining conjecture is that the same W_h(p) is sharp without the AP hypothesis, uniformly in h; the aperiodic ambient branch is a separate issue.
