# House: exact one-profile threshold and strict cross-profile obstruction (Agent 4)

**Status:** author-level proof, independent review and external priority not yet established. This is a companion to the already verified single-guess House result, not a new original count.

Let H be the house graph, with square abcd and roof r adjacent to a,b. Write H_m and P_m for its ordinary and proper m-guess numbers. The shared fractional limit exists by cloning and the squeeze H_m <= P_m <= H_{m+3}; see [Agent 109](house-multiguess-agent109.md). The chordal spanning subgraph gives the lower bound 2+sqrt(3).

**Theorem.** For the shared fractional limit mu,
    
    2+sqrt(3) <= mu < c_* = 2+2 cos(pi/9) = 3.8793852415718....

In particular H_m/m <= mu and P_m/(m+3) <= mu, uniformly in m. The upper endpoint is the exact threshold of the one-profile relaxation used by [Agent 67](house-profile-bound-agent67.md); its two equality supports are classified below. The strict gap from that endpoint requires compatibility between the two shared bottom guessing rules. No numerical size of the strict gap is asserted.

## 1. Rectangle accounting

Assume a winning ordinary q-colour m-guess strategy, padding lists to exactly m when q>=m. The five lists are A(b,d,r), B(a,z,r), C(b,d), D(a,z), R(a,b), where z denotes the colour at vertex c. For a wrong-roof triple (a,b,r), let X be the d-colours missed by A and Y the z-colours missed by B. Every (d,z) in X times Y must satisfy z in C(b,d) or d in D(a,z). Hence with c=q/m, x=|X|/m and y=|Y|/m,
    
    0 <= x,y <= c,   xy <= x+y.

At fixed b set h_b(z)=#{d:z in C(b,d)}/m. Its total mass is q and h_b(z)>=(x-1)_+ on Y. Therefore for any two wrong triples at this b with x1<=x2 and y1>=y2,

    (x1-1)_+ y1 + [(x2-1)_+-(x1-1)_+] y2 <= c.           (1)

Indeed integrate the lower envelope of the two lower bounds over their sets; the minimum occurs with overlap equal to the smaller set. At fixed a the same constraint holds with x,y exchanged. For each fixed b the conditional mean of x over wrong-roof (a,r) is at least

    L(c)=c-c/(c-1),

because total A successes over (a,r,d) are m q^2 and exactly q(q-m) pairs (a,r) have wrong roof. Likewise each fixed a has wrong-roof mean y>=L(c). The global conditional means of x and y are both at least L(c). All statements are independent of any symmetry or regularity of guessing rules.

## 2. Sharp scalar lemma at the algebraic endpoint

Set k=c_*-1, s=1/k, t=1+s, L=k-s, l=L-1, and c=c_*. Then k^3-3k^2+1=0, 2.879<k<2.880, c=L+t, L l=c and L=L(c). The bounds .347<s<.348, 1.531<l<1.533 follow immediately. In particular l^2>2.

**Lemma.** Let K be a compact set of rectangle points in [0,c]^2 satisfying xy<=x+y and the pairwise constraint (1). Every probability measure on K with mean x>=L has mean y<=L. If both means are at least L, they equal L, and the measure is supported on exactly one of the following two pairs, with the unique positive weights giving mean x=L:

    I:  (1,c), (c,t).
    II: (t,c), (c,1).

Conversely both two-point measures satisfy the scalar constraints.

*Chord proof.* A point with x>=L has y<=x/(x-1)<=L/l<L. Thus the maximal height at x>=L, if at least L, is attained on a crossing chord at x=L joining x1<L<x2 with y1>L>y2. This follows by taking the compact planar convex hull and its upper boundary (or maximizing a linear functional over convex combinations with one scalar constraint). The bound y1<=x1/(x1-1) for x1>1 implies x1<=1+1/l. If x1<1, moving it to 1 preserves (1) and the rectangle constraint, and strictly increases the crossing height. We can therefore write u=x1-1 in [0,1/l], v=x2-1 in (l,k]. The weight on the first point is w=(v-l)/(v-u), and the height is F=w y1+(1-w)y2. The constraints are

    y1 <= A=min(c,1+1/u),  y2 <= B=1+1/v,
    u y1+(v-u)y2 <= c,

with A=c at u=0. Maximizing a positive linear objective in these two heights gives at least one active cap y1=A or y2=B. More explicitly, on the binding-budget line an optimum can move to an endpoint; if y2=0 and neither cap active, increasing y1 to A is feasible because u A<=u+1<c; y1=0 cannot give height >=L. If the optimum is on a flat segment, it has an endpoint with a cap, and this analysis also covers its value.

Case y2=B. The budget gives y1<=B+(k-v)/u for u>0. Write

    u0=(k-v)/(k-1/v).

For u<=s, the cap contribution B+(v-l)(c-B)/(v-u) is strictly increasing in u, while the budget contribution B+(v-l)(k-v)/(u(v-u)) is decreasing (strict if v<k) because u<=1/l<v/2. For u>=s the cap contribution becomes B+(v-l)/(uv), decreasing, and the budget contribution remains decreasing. Thus for v<k the maximum occurs at min(s,u0), and there y1=c. At v=k, the maximum occurs at u=0; for any u>0 the budget gives y1<=B<L.

Case y1=A, u<=s. If the budget is slack at y2=B, this is covered by the preceding case. Otherwise u in [u0,s] and

    F=c-c(v-1)(l-u)/(v-u)^2.

The derivative of (l-u)/(v-u)^2 is (2l-v-u)/(v-u)^3, so its minimum over that interval is at an endpoint, with strictly larger value at an interior point if the endpoint minimum is shared. Thus it suffices to check u=u0 or s.

Case y1=A, u>=s. Again if the budget is slack use the first case. Binding is equivalent to u<=v(v+1-k), so if it binds at such u it binds also at s. The formula is

    F=1+(v-l)/(u(v-u))+(k-v)(l-u)/(v-u)^2.

For v<=2.5 the unconstrained cap height is at most 1+1/v+(v-l)/(sv), increasing in v; at 2.5 it is less than 1.4+.969/(.347*2.5)<2.531<L. For v>=2.5 the derivative of the displayed binding height in u is

    -(v-l)(v-2u)/(u^2(v-u)^2)+(k-v)(2l-v-u)/(v-u)^3 < 0.

For clarity, multiplying by u^2(v-u)^3, the magnitude of the negative term is at least .967*1.192*1.846>2, whereas any positive term is at most .380*.654^2*.566<.1, using u in [s,1/l]. Thus reduce to u=s.

It remains to consider three scalar curves:

* u=s, both caps attained, u0>=s. Here F=c+(1-l/s)/v is increasing. The function u0 strictly decreases with v (derivative has numerator -kv^2+2v-k<0). The crossing u0=s occurs at v0 in (2,k), because u0(2)>s is equivalent to k^2-3k+1/2=1/2-1/k>0. Consequently the maximum is at v0 and lies on the next curve.
* u=u0<=s, both caps attained. Direct simplification gives

      F=c-[(lk-l/v-k+v)(k-1/v)]/[c(v-1)].

  The inequality F<=L is equivalent to the numerator being at least tc(v-1). Multiplying their difference by kv^2 and using the cubic gives exactly

      (k-v)[(2k+1)v^2-k(k-1)v+k^2-2k-1].

  The bracket is positive: v>=l>1.531, (2k+1)v>k(k-1), and k^2-2k-1>0. Hence equality requires v=k, u0=0, yielding support I.
* u=s, binding y1=c, v>=v0>2. Here F=c-c(v-1)(l-s)/(v-s)^2. The ratio (v-1)/(v-s)^2 decreases strictly on v>=v0. At v=k the second height is 1 and F=1+t k/L=1+c/L=L. Equality requires v=k and gives support II.

The strict comparisons in the reductions show that no other crossing chords have height L; the optimal heights in the two endpoint cases are unique. In particular at v=k the flat budget possibility does not add solutions: at u=0 y1 is unrestricted by the budget and must equal c, at u=s y2=1 is its unique maximum for y1=c, and the interior 0<u<s has strictly smaller cap/budget optimum by the endpoint derivative argument. For a crossing chord with equality, the line through its endpoints bounds K from above: any point above the line can be joined to the endpoint on the other side of L, giving a higher crossing, or is itself above at L. A point on the line other than the two endpoints would give another equality crossing or violate the single-point bound at L. The line has negative slope, so a measure with both means >=L must have mean x=L and be supported on the endpoints. Direct substitution verifies both supports, their budget constraints and positive weights. This proves the lemma.

## 3. Stability of the one-profile bound

Suppose, for contradiction, there is a sequence of winning strategies q_n,m_n with c_n=q_n/m_n -> c_*. All o(1) statements below concern this sequence. Subscripts n are suppressed. Normalize colour counting to uniform probability. For each b let nu_b be the empirical distribution of (x,y) on wrong-roof (a,r); for a use the analogous distribution with x,y exchanged.

Every subsequential weak limit of individual such distributions has compact support satisfying the scalar lemma constraints and mean first coordinate >=L. For the pairwise constraint, approximate the two limiting support points by actual points; when both inequalities are strict the order is eventually correct, and in a tie (1) follows from the one-point rectangle constraint. Thus the mean second coordinate is at most L+o(1), uniformly over all b or a, by compactness of probability measures on a common bounded square. Since the global mean is >=L-o(1), all but o(1) of the b (and a) have distribution arbitrarily close to one of the two extremal measures. More precisely use any metric for weak convergence, the previous compactness argument for near-maximizing profiles, and a tolerance tending to zero sufficiently slowly. Call these good profiles. For a good profile all but o(1) of its wrong triples lie arbitrarily close to its two assigned endpoints, and each endpoint has proportion bounded away from zero.

The pair of endpoint supports I and II are exchanged by swapping x,y. Thus if a and b are good with the same type in their own coordinate order, their wrong triples cannot be close to both assigned supports. Every (a,b) has exactly q-m wrong roof colours; their fraction is bounded away from zero. It follows that, writing f_b,f_a for fractions of type I on the two sides (arbitrary type on the negligible bad profiles),

    f_b f_a+(1-f_b)(1-f_a)=o(1).

Along a subsequence and reflecting the house if necessary, almost every b has type I, and almost every a has type II in the swapped coordinates. So in the global (x,y) order almost all wrong triples are close to either (1,c) (call these A-type) or (c,t) (B-type). Assign all remaining wrong triples arbitrary types, preserving a partition; negligible errors in what follows are unchanged.

Set p=1/c_* and s=1/k=t/c_* = p/(1-p), as above. From this point all masses of colours use normalization by q (not m), and p_n=m/q -> p. Write mu for uniform colour measure (the notation mu(H) for the limit in the theorem will not be used in the intermediate calculations). The normalized missed sizes on A-type are (p,1)+o(1), and on B-type (1,s)+o(1), in mean over triples. The global wrong-roof mean of both x and y tends to L. Hence the success indicators of A and B on roof-right triples have total expectation o(1): for example the total A success probability is p_n, and the probability contributed by roof-wrong triples tends to (1-p)(1-L/c_*)=(1-p)s=p.

## 4. Shared bottom rules force incompatible mass profiles

Define the bottom incidence functions

    C_b(d,z)=1_{z in C(b,d)},   D_a(z,d)=1_{d in D(a,z)},
    h_b(z)=E_d C_b(d,z),       k_a(d)=E_z D_a(z,d).

Both h_b and k_a have mean p_n. For any wrong triple the covering property implies h_b(z)>=mu(X)-p_n for z in Y and k_a(d)>=mu(Y)-p_n for d in X.

For each good b choose a representative B-type rectangle (X,Y) with sizes close to (1,s), and put Y_b=Y. The preceding pointwise bound, total mass p_n, and s(1-p)=p imply

    mu(Y_b)=s+o(1),  h_b(z)=(1-p)1_{Y_b}(z)+o_{L1(b,z)}(1).   (2)

Here and below assign arbitrary sets to bad colours, and the displayed size estimates mean L1 over the relevant colour. For other B-type rectangles, the lower bound on h_b over Y forces mu(Y triangle Y_b)=o(1) on average, since h_b has negligible mass outside Y_b and the two sizes agree asymptotically.

For each good a choose representative A-type rectangle with X=S_a of size p+o(1), Y of size 1-o(1), and also representative B-type rectangle with X of size 1-o(1), Y of size s+o(1). This gives k_a>=1-p-o(1) on S_a and k_a>=s-p-o(1) except on a set of negligible measure. Using

    p(1-p)+(1-p)(s-p)=p

and total mass p_n, we obtain

    mu(S_a)=p+o(1),
    k_a(d)=(1-p)1_{S_a}(d)+(s-p)1_{S_a^c}(d)+o_{L1(a,d)}(1). (3)

For any other A-type rectangle its X is close to S_a in average symmetric difference, since k_a must be near or above 1-p there and the two profile levels differ by 1-s>0.

Let I_A(a,b,r), I_B(a,b,r) be the two type indicators, with sum equal to the exact wrong-roof indicator W. Our preceding facts and negligible roof-right success give the following global L1 approximations for the actual A/B success indicators:

    1_{a in A(b,d,r)} = I_A(1-1_{S_a}(d))+o_{L1}(1),
    1_{b in B(a,z,r)} = I_B(1-1_{Y_b}(z))+o_{L1}(1).

For each (b,r,d) exactly m a-colours are guessed, and for each (a,r,z) exactly m b-colours are guessed. Conditional averaging is an L1 contraction. Consequently,

    E_a I_A (1-1_{S_a}(d)) = p+o_{L1(b,r,d)}(1),
    E_a I_A = s+o_{L1(b,r)}(1),
    E_a I_A 1_{S_a}(d) = s-p+o_{L1(b,r,d)}(1),             (4)
    E_b I_B (1-1_{Y_b}(z)) = p+o_{L1(a,r,z)}(1),
    E_b I_B = p/(1-s)+o_{L1(a,r)}(1).                       (5)

The unweighted identities result by integrating d or z and using the set sizes in (2),(3).

Define n(z)=E_b 1_{Y_b}(z), so E_z n=s+o(1). Average the first identity in (5) over r and use E_r W(a,b,r)=1-p_n exactly. Then

    E_{b,r} I_A 1_{z notin Y_b} = g(z)+o_{L1(a,z)}(1),
    g(z)=(1-p)(1-n(z))-p=(1-p)(1-s-n(z)).                  (6)

The left side is nonnegative, so E_z g_-=o(1). Also I_B<=1 implies E_b I_B(1-1_{Y_b}(z)) >= E_b I_B-n(z); (5) therefore implies

    E_z (eta-n(z))_+=o(1),  eta=p/(1-s)-p=ps/(1-s)>0.      (7)

This positive lower bound on the coverage of each z, up to negligible deficit, will be essential.

Define w(a,z)=mu_d{d in D(a,z) but d notin S_a}, a nonnegative function bounded by p_n. We claim

    E_a I_A w(a,z)=(s-p)h_b(z)+o_{L1(b,r,z)}(1)
                 =p^2 1_{Y_b}(z)+o_{L1(b,r,z)}(1).         (8)

To see this, on A-type triples the covering condition for X times Y, with X close to S_a and Y close to the whole palette, implies that the total mass of I_A 1_{S_a}(d)(1-C_b(d,z))(1-D_a(z,d)) is o(1). Moreover for each a,b the total C mass on S_a is exactly p_n mu(S_a), and the total D-miss mass on S_a is E_d 1_{S_a}(d)(1-k_a(d)). By (3) both are p^2+o(1) in L1(a,b). Thus the total mass of I_A 1_{S_a} |(1-D_a)-C_b| is o(1): the negative-overlap error is bounded by the first covering estimate, and the opposite error by that estimate plus the difference in the two masses. Integrating over d, use

    w(a,z) = E_d 1_{S_a}(d)(1-D_a(z,d)) + p_n-mu(S_a).

It follows that E_a I_A w equals E_d C_b(d,z) E_a I_A 1_{S_a}(d) up to L1 error. Apply (4), then (2) and (s-p)(1-p)=p^2, proving (8).

Multiply (8) by 1_{z notin Y_b} and average b,r,z. Its right side is o(1), so by (6) and boundedness of w,

    E_z g(z) wbar(z)=o(1),  wbar(z)=E_a w(a,z).

Since E g_-=o(1), we have E g_+ wbar=o(1). On the other hand averaging (8) over b,r and dropping I_A on the nonnegative left side gives

    wbar(z) >= p^2 n(z) - e(z),  E_z |e(z)|=o(1).

Hence E_z g_+(z)n(z)=o(1). By (7), n is bounded below by the fixed positive eta up to L1 deficit; as g is bounded, this forces E_z g_+=o(1). But

    E_z g(z) -> (1-p)(1-2s)>0,

a contradiction.

## 5. Conclusion and scope

No sequence of winning ordinary ratios can approach c_*. If the supremum of winning ratios were c_*, the defining sequence would contradict this. If it exceeded c_*, clone any larger-ratio winning game k' times (replace each colour by k' copies, guess all copies of the old guesses), and restrict the palette to floor(c_* k'm) colours. The result still wins with at most k'm guesses, which may be padded, and its ratio tends to c_*. This is also impossible. Therefore the supremum, hence the shared fractional limit, is strictly below c_*.

The analysis identifies why optimizing only the two-rectangle inequality cannot settle the fractional constant: both scalar extremizers exist, but the shared A/B/D/C incidence functions cannot approximate the required equality profiles. Quantifying this stability/compatibility argument is a natural next step. The exact constant and a matching constructive lower bound remain open. No result here changes the verified original single-guess House count.

## Reproduction / checking

[HouseProfile4.lean](../sims/HouseProfile4.lean) checks the two polynomial identities behind the scalar endpoint using Lean 4.36.0-rc2, with no axioms beyond propext, Classical.choice, Quot.sound. The real-variable optimization, weak compactness, and L1 counting proof are mathematical arguments, not claimed to be fully formalized. Credit: A67 established the common-bottom-profile two-rectangle inequality and rational bound 3.8794; A109 established the shared limit and the chordal lower bound. External novelty of the strengthened companion has not been independently reviewed.
