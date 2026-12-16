# Sharp rank-density profiles and the exact balanced-rank asymmetric region

Agent 6, 2026-12-10. New complete author-level companion theorem; independent mathematical review and scoped priority pending. No new original-problem count. The preceding [unconstrained exponential profile](sharp-exponential-profile-agent6.md) is the zero-tilt special case; this result determines the sharp lower boundary of the full rank-density tradeoff. In particular balanced rank (n=2r) is not sufficient to recover the sharp self-dual asymmetric region.

## 1. Statements

For positive a,b and a nonempty loopless coloopless matroid M of size n and rank r, let

    J_2(M)=L_ab(M)=T_M(a,0) T_M(0,b)/B(M)^2,
    J_4(M)=sqrt(L_ab(M)L_ba(M)).

For d=2 or 4 and 0<=lambda<=1 define f_d(lambda) as the asymptotic minimum of log(J_d)/n along rank densities tending to lambda. The same f_d holds over every fixed finite field and over all matroids. In fact the minimum over matroids of exactly n elements and exactly r rank converges to f_d(lambda) along **every** sequence 1<=r<n, n->infinity, r/n->lambda. The function f_d is convex and continuous on [0,1].

Here is an exact scalar/finite-class prescription for it. Keep the caps, floors, S_h, and clamp w_d(t), z_d(t) from Sections 1–2 of the preceding exponential profile. Introduce a positive effective multiplicity H, not necessarily integral:

    R_d(h;H;a,b)=sup_{t>0} (1+H z_d(t))^d/prod_i(1+w_d,i(t)).

Let E_d(t,h) be the exceptional-family normalized product of d axes defined there. For each real s set

    beta_d(s) = min {
       min_{h>=1} R_d(h;h exp(s/2);a,b)^(-2/(dh)),
       exp(-s) min_{h>=1} R_d(h;h exp(-s/2);b,a)^(-2/(dh)),
       min_{t,h>=1} [E_d(t,h)^(2/d) exp(-s t)]^(1/(t+h))
    }.                                                        (1)

All discrete minima for each fixed s are attained and computably bounded. The clamp supremum is elementary as before, with h replaced by H in the root condition. Then

    J_d(M) >= beta_d(s)^n exp(s r)    for every s and every M,
    f_d(lambda) = sup_{s in R} [log beta_d(s)+s lambda].         (2)

The equality is exact; it is not just a collection of lower bounds. The endpoint rates exp(f_2(0)),exp(f_2(1)) are max(1,b),max(1,a); for d=4 both endpoints are sqrt(max(1,a)max(1,b)). The four-axis profile is symmetric about lambda=1/2, and its balanced rate equals the previous unrestricted self-dual rate eta.

### Explicit ordinary balanced-rank formula in the quadrant a,b>=2

By duality suppose 2<=a<=b. Write u=a-1,v=b-1 and

    A=sqrt(a/u),   R=sqrt(av/(bu)),
    c_* = R-1+sqrt((R-1)^2+R),
    c_0 = A-1+sqrt(A(A-1)),
    c = max(1,min(c_*,c_0)).

Define the three functions

    g_1(c)= ab c/[sqrt(uv)(1+c)^2],
    g_+(c)= sqrt(a) b c/[sqrt(v)(1+2c)],
    g_-(c)= a sqrt(b)/[sqrt(u)(c+2)].

Then the exact universal per-element balanced-rank rate is

    g_bal(a,b)=min(g_1(c),g_+(c),g_-(c)).                        (3)

Every loopless coloopless M with n=2r satisfies L_ab(M)>=g_bal^n, and the bound is asymptotically sharp on **connected** balanced-rank matroids over every fixed finite field. Thus the exact universal asymmetric region on this class is g_bal>=1, with no asymptotic qualifications on the lower bound. Unlike the self-dual region, the condition is not just (ab)^3>=81uv.

For example, at a=2,b=49/20, the strict self-dual cubic condition holds, yet for every fixed F_q there exists a connected balanced-rank F_q-matroid on 19798 elements with L_ab<1/25. This is a finite existence theorem, not an explicit matrix. It does not assert a partition into two bases: rank balance is weaker than that condition.

## 2. Rank-sensitive induction

Use the good parallel/series class reduction and scalar clamp lemma in the previous profile; their full proofs are there, including the circuit with one fat class exceptions. All arguments below use only the ordinary Tutte deletion/contraction identities for such a class and the NBC rank comparison. For a good parallel class of size h the two proper minors D,K are loopless coloopless with sizes n-h and ranks r,r-1, and B_M=p+h q for p=B_D,q=B_K. On the x-axes, T_M=T_D+T_K; on a y-axis at x, T_M=T_D+S_h(x)T_K.

Write B=beta_d(s), w=exp(s/2), and C=B^((n-h)/2)w^r. If Z is the geometric mean of the d axes of D, the induction bound gives Z>=Cp. The geometric mean of the axes of K is >=Cq/w. Consequently the scaled ratio product of the K axes to the D axes, with the appropriate S_h factors included, is at least S(Cq/(wZ))^d, where S=S_h(b) or S_h(a)S_h(b). Apply the scalar clamp lemma with effective multiplicity H=h w to z=Cq/(wZ). It gives a lower bound for the product of the d new axes of

    Z^d (1+h w z)^d/R_d = (Z+h Cq)^d/R_d
       >= C^d (p+h q)^d/R_d.

Taking the 2/d power after dividing by B_M^d proves J_d(M)>=B^(n-h)w^(2r)R_d^(-2/d)>=B^n w^(2r), by the first scalar constraint in (1). For a good series class apply the dual induction, using the tilt -s and base B exp(s); this gives exactly the second constraint, since the rank of the dual is n-r. For a one-fat circuit of rank t and corank h, the normalized product of its axes is E_d(t,h), so the third constraint gives the claim. Direct sums multiply J_d and add n,r. The empty case is 1. This proves the first assertion of (2) for arbitrary real s, without restrictions on its sign or on the desired rate relative to 1.

## 3. Sharpness of every supporting line

Fix h, s, and a clamp variable t>0. As in Section 4 of the preceding profile, take an h-parallel thickening N of a connected rank-r0 core on m elements over any fixed F_q with r0/m->theta=t/(1+t). The random-core basis/connectedness argument gives B_core>=binom(m,r0)/4 for large m. The thickening has size hm, rank r0. From the truncated independent/spanning binomial upper bounds on its axes, with u=x-1 for x>1, and nonnegative-coefficient bounds for x<=1, that proof gives

    limsup (log J_d(N)-s r0)/m
      <= (2/d) log prod_i(1+w_d,i(t)) -2 log(1+t)
           +2 theta log(t/[h exp(s/2) z_d(t)]).               (4)

For clarity the entropy calculation is unchanged: at an x-axis the exponent per core element is at most log(1+w_i)-theta log w_i, and at a y-axis add theta log S_h(x); subtract the base exponent H(theta)+theta log h from every factor and scale by 2/d. The additional rank tilt subtracts s theta. This yields (4).

The maximizing clamp satisfies t=h exp(s/2) z_d(t) if an interior root exists, so (4) becomes -(2/d)log R_d(h;h exp(s/2);a,b). If the maximum is at t->0 or t->infinity, use the same endpoint argument as the previous proof, with h replaced by h exp(s/2); take fixed interior t approaching the endpoint and then m sufficiently large. Divide by h, the size per core element. Thus every first scalar term in (1) is achieved as a limiting upper bound for the supporting-line intercept over every fixed field, with connected witnesses. Use dual thickenings for the second scalar term. The third term comes from an actual one-fat circuit and its repeated direct sums, representable over every field. The lower bound proved above shows that the infimum of (log J_d-sr)/n is precisely log beta_d(s), and the same intercept holds in the asymptotic limit.

For each fixed s the finite minima proof from the previous profile applies with minor literal changes: in its eventual formulas replace the effective h in the numerator and in the root by H=h exp(s/2), but keep the class size h in S_h and the exponent of a or b. All eventual regimes hold because H grows linearly and the positive finite floors grow exponentially. Each forward scalar rate still tends to max(1,b) for d=2, or sqrt(max(1,a)max(1,b)) for d=4, and is strictly below that limit for all sufficiently large h: the relevant numerator grows polynomially in h, using 1<=S_h(x)<=h for x<=1. The reverse rate has the extra exp(-s) factor. Thus every scalar minimum is attained and the tail is bounded below by the corresponding limit times exp(-(C+D log h)/h) for computable constants depending on a,b,s. For exceptions, put A=max(1,a), B=max(1,b). Using A_j(x)>=min(1,x)max(1,x)^j and th<=n^2/4, the tilted exceptional rate is at least min(exp(-s)A,B) times a positive factor of the form exp(-O(log n)/n) for d=2; for d=4 use sqrt(AB) min(exp(-s),1). The appropriate scalar minimum is strictly below each of these limits. The same explicit cutoff argument therefore proves finiteness.

## 4. Convexification and exact rank sequences

For fixed q take the closure K of all pairs (r/n,log J_d/n) from nonempty loopless coloopless F_q-matroids. It is compact: the leading terms give each T(x,0)>=x^r and T(0,x)>=x^(n-r), B<=2^n, and nonnegative coefficients give upper bounds T(x,0)<=max(1,x)^r B and T(0,x)<=max(1,x)^(n-r) B. These are uniform exponential bounds for fixed positive a,b. K is convex because direct sums multiply J_d and add sizes/ranks; weighted combinations of two finite matroids are approximated by taking appropriate integer numbers of copies, and closure handles limits. All rank densities occur in its projection, since the one-fat circuits have every rational interior density.

The lower boundary f of K is a finite closed convex function on [0,1]. Its supporting-line intercept of slope s is inf_{(lambda,y) in K}(y-s lambda)=log beta_d(s), by Section 3. The supporting-line characterization of a closed convex function gives the second equation of (2). The same calculation works for all matroids, so the lower boundaries coincide. The four-axis product is invariant under duality, giving f_4(lambda)=f_4(1-lambda); convexity then gives its minimum at 1/2, where the zero-tilt rate is the eta of the previous profile.

For completeness the closure rate is the actual limit at exact sizes and ranks, not only a subsequential infimum. For an interior target lambda, choose a finite matroid prototype with density within epsilon of lambda and cost within epsilon of f(lambda), possible by the definition of K. For any large target n,r with r/n close to lambda, fill (1-delta)n elements by disjoint copies of the prototype, rounding down to an integer number, for fixed small delta>0. First choose epsilon small compared to delta*min(lambda,1-lambda). The residual size n' and rank r' then satisfy 1<=r'<n', n'/n->delta. Fill the remainder by a one-fat circuit of rank r' and corank n'-r', available over F_q. The uniform upper exponential estimate above bounds its cost per residual element by a constant depending only on a,b. Taking limsup then delta->0,epsilon->0 proves the upper limit f(lambda). Lower semicontinuity of the lower boundary gives the lower limit.

At lambda=0, B<=binom(n,r)=exp(o(n)). For x>=1 the y-axis leading term x^(n-r) gives the needed lower exponent. For 0<x<=1 the y-axis has a monomial of degree at most the number of connected components, since each nontrivial connected matroid has positive beta invariant (coefficient of y in T(0,y)), and components multiply. That number is <=r. Thus this axis contributes at least x^r, of exponent o(n). The x-axis leading term also has exponent o(n). The one-fat circuit with t=r,h=n-r gives the matching upper endpoint, using A_j(x)<=j max(1,x)^j. Duality handles lambda=1. These arguments prove continuity at the endpoints and the exact-sequence limit there as well. Except for the special connected result below, no assertion is made that the same rate at an arbitrary prescribed density is sharp on connected-only matroids when the closure needs repeated finite exceptional components.

## 5. Derivation of the balanced formula

We prove (3) and matching connected sharpness without having to optimize the full supporting body numerically. Write A2=a/u, B2=b/v, so 1<B2<=A2<=2, and R=sqrt(A2/B2)>=1. The crossing equation

    c(c+2)/(1+2c)=R

has the unique positive root c_*. The left side is strictly increasing (differentiate), equals 1 at c=1, and is >=R at c=v. For the latter, use R^2<=2v/(v+1) and the polynomial identity

    v(v+2)^2(v+1)-2(1+2v)^2=(v-1)(v^3+6v^2+6v+2)>=0.

Thus 1<=c_*<=v. The c chosen in (3) belongs to [1,c_*]. Set w=c sqrt(u/v) and tilt s=2 log w. For every integer h>=1 the forward clamp root h c lies between 1/u and b^h-1, because c>=1,u>=1 and c<=v, b^h-1>=h v. The reverse root h/c lies between 1/v and a^h-1 by c<=v and 1/c<=u. Both clamps are therefore saturated. After multiplying the support intercept by w, its two scalar families at balanced rank are

    G_h^+= w b [A2/(1+h c)^2]^(1/h),
    G_h^-= (a/w) [B2/(1+h/c)^2]^(1/h).

At h=1 both equal g_1; at h=2 they are g_+,g_-.

### No h>=3 can improve these bounds

For the forward family the derivative in continuous h of log G_h^+ has sign of

    D(h)=2 log(d+h)-log(A2 d^2)-2h/(d+h),  d=1/c<=1.

D'(h)=2h/(d+h)^2>0. At h=2, bound A2<=2; the resulting lower bound D(2)=2 log((d+2)/d)-log 2-4/(d+2) decreases in d (derivative -8/[d(d+2)^2]), so is >=log(9/2)-4/3>0. The last strict inequality follows from 3/sqrt(2)>2 and log 2>=2/3. For the reverse family replace d by c and A2 by B2. Since c<=c_*, we have c(c+2)/(1+2c)<=R and hence B2 c^2<=2(1+2c)^2/(c+2)^2. The derivative numerator at h=2 is at least log((c+2)^4/[2(1+2c)^2])-4/(c+2)>=log(9/2)-4/3>0, using that (c+2)^2/(1+2c) increases for c>=1. Thus both families minimize among h=1,2.

### No exceptional family can improve these bounds

Put g=min(g_1,g_+,g_-), alpha=g w, beta=g/w. All the scalar inequalities just proved imply, for every positive integer t,h,

    (a/alpha)^t >= (1+t/c)^2/B2,
    (b/beta)^h >= (1+h c)^2/A2.

Multiply by the factors in A_t(a)=A2 a^t(1-a^-t) and A_h(b)=B2 b^h(1-b^-h). Bernoulli gives a^t>=1+t/c and b^h>=1+h c. Consequently

    A_t(a) A_h(b)/(alpha^t beta^h)
      >= (1+t/c)^2(1+h c)^2 (1-a^-t)(1-b^-h)
      >= th (1+t/c)(1+h c)
      >= (1+th)^2.

For the last inequality, expand the difference as th(t/c+h c-1)-1>=0 by AM-GM and th>=1. So the exceptional constraint in (1) holds as well. Applying the rank-sensitive induction with alpha,beta gives L_ab>=alpha^r beta^(n-r); at n=2r this is g^n.

### Matching upper bound at exact balanced rank, with connectedness

On c>=1, g_1 decreases, g_+ increases, and g_- decreases. The crossing of g_+,g_- is c_*, and their order on [1,c_*] is g_+<=g_-. The crossing of g_1,g_+ solves (1+c)^2=A(1+2c), giving c_0. Thus the selected c has one of the following three possibilities, with ties allowing either route:

* At c=1 with g_1 the minimum, the h=1 core at theta=1/2 is itself a connected balanced-rank asymptotic extremizer (choose even sizes).
* At c=c_* with g_+=g_- the minimum, the forward h=2 core has density theta_+=2c/(1+2c) before doubling, and the reverse h=2 core has theta_-=2/(c+2). The parallel-double matroid has density theta_+/2<1/2 and the dual of the other parallel-double matroid has density 1-theta_-/2>1/2. Their tilted per-element intercepts both equal log beta by (4) and the proven lower bound. Choose integer core sizes m_+,m_- and ranks r_+,r_- with m_+-r_+=m_--r_-=K, letting K->infinity and m_±/K tend to 1/(1-theta_±). Their direct sum is exactly balanced and has limiting log rate log g.
* If 1<c=c_0<c_*, g_1=g_+ are the minimum. The undoubled core has theta_1=c/(1+c)>1/2, the forward parallel-double has theta_+/2<1/2. Choose m_0 even and m_+ so that r_0=m_0/2+K, r_+=m_+-K, m_0/K->1/(theta_1-1/2), m_+/K->1/(1-theta_+). Their direct sum is exactly balanced, with the same limiting tilted intercept and hence rate log g.

In either two-block case replace the direct sum by a 2-sum. For connected M,N with distinguished nonloop noncoloop roots of base-inclusion probabilities p,q, the 2-sum has B=B_M B_N[p(1-q)+(1-p)q]. Every element of a parallel-double block has p<=1/2, and every element of its dual has p>=1/2. In the undoubled core in the third case, some element has inclusion probability >=r_0/m_0>1/2 by averaging. Thus choose opposite-half probabilities; then B>=B_M B_N/2 (expand (1-2p)(1-2q)<=0). The exact axis identity in the preceding self-dual proof, valid for arbitrary pairs, gives T_(M 2sum N)(x,0)<=T_M(x,0)T_N(x,0)/x and its dual. Hence L_ab of the 2-sum is at most 4/(ab) times the product of the two L_ab values. The 2-sum is connected and F_q-representable, removes two elements and reduces rank by one, so remains exactly balanced; the constant factor is negligible in the exponential rate. This completes the exact connected sharpness proof of (3).

## 6. Exact separation from self-duality

Take a=2,b=49/20. The self-dual condition (ab)^3>=81uv is strict (98^3>81*29*20^2), so every loopless coloopless self-dual matroid satisfies L_ab>=1 by the earlier exact region. For a finite connected balanced-rank counterexample over every fixed field choose l=150 and core sizes/ranks

    m_+=36l, r_+=25l; m_-=30l,r_-=19l.

Both core coranks are 11l. Choose connected cores with B_core>=binom(m,r)/4 by the random-core connectivity bound in Section 4 of the previous profile. It is already sufficient that the bad probability is <1/28; here for each core s=min(r,m-r)=1650 and m<=5400, so its bound is at most

    8 z/(1-z)+8*2^m/2^floor(s^2/16),  z=m/2^floor(s/4),

strictly <1/28 by integer comparison. Thicken both cores by 2, take the dual of the second, and form their 2-sum. It has 132l-2=19798 elements and rank 9899, is connected and representable, and its base count is >=half the product of the individual base counts. The untrimmed axis bounds of the earlier proof suffice: on a parallel-double rank-r0 core, T(x,0)<=x^m(x-1)^(r0-m) and T(0,x)<=x^(2m)(x-1)^(-r0). Apply these to the two blocks in opposite orientations, and use the 2-sum bound from Section 5. Writing B0=binom(36l,25l)binom(30l,19l), the exact resulting inequality is

    L_ab <= (10240/49) 2^(8l) 49^(102l) /
                 [20^(66l) 29^(36l) B0^2] < 1/25.

The final bound is approximately 0.036618. The strict comparison is an integer inequality, independently evaluated by Python and Lean. This separates balanced rank from self-duality even in connected fixed-field matroids, but not from the two-base subclass (the forward block is too dense in its own rank).

## 7. Verification and scope

[Exact Python replay](../sims/check-rank-profile-agent6.py): 31500 tilted scalar/exception comparisons, 2608 small binary matroid/tilt comparisons, rational connectivity and finite existence certificate. [Lean](../sims/MerinoRankProfile6.lean): seven elementary identities/inequalities kernel-checked (standard axioms only), independent exact binomial recurrence with #eval true for the large integer certificate. Analytic matroid/entropy/convexity arguments are not fully formalized. All results are companion mathematics, not an original-problem count increase. Independent review and scoped priority are required. The exact unrestricted and self-dual thresholds remain separate; this result shows rank balance alone cannot stand in for self-duality, and does not settle the ordinary two-base asymmetric region or simple/cosimple sharp threshold.
