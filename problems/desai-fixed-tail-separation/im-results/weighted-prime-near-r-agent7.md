# Complete asymptotic exclusion of the nonpure near-r family

Agent7, 2026-12-08, issue #4107. Author-level new companion; independent mathematical review and scoped external priority pending. No new original-problem count. The proof uses the earlier [prime localization](prime-cluster-sublinear-tail-agent7.md), but works with weighted residual masses and an exponentially sharper bound on their integer numerators. It also treats growing residual count.

## Theorem

There exists an absolute integer L0 such that every collision of the odd single moment with minimum differing length L >= L0 and R=floor(N/L) >= 4 has the pure adjacent residual shape

    alpha=(L,(L+1)^k), k>=1.

In particular the entire nonpure near-r family of the [A50 structural theorem](uniform-near-r-agent50.md) is excluded for sufficiently large L, uniformly in the residual count, exceptional offset, common-tail mass, support, and multiplicities. Equivalently, nonpure collisions in that structural family have bounded minimum differing length. The theorem does not claim an explicit L0 or exclude the pure family, small L, or the R=3 near-triple frontier. The common tail can be arbitrarily large before the collision inequalities are applied.

We use the exact A50 [folded beta-ratio estimate](folded-residual-single-moment-agent50.md), the [uniform near-r reduction](uniform-near-r-agent50.md), and the classical prime number theorem in short intervals (Huxley: for every fixed epsilon>0, uniformly for x^(7/12+epsilon)<=H<=x, psi(x+H)-psi(x)~H; equivalently for theta). See M. N. Huxley, *On the difference between consecutive primes*, Invent. Math. 15 (1972), 164–170, and the short-interval prime number theorem in Montgomery–Vaughan, *Multiplicative Number Theory*, theorem 28.5 of the online Volume III. Only intervals of length comparable to L at x=O(L^(3/2)) will be needed. Ordinary PNT suffices for bounded r. No numerical experiment with primes is used in the proof.

## 1. Weighted integer numerators and their height

Use u=(1+y)/2, v=(1-y)/2, t=v/u, sigma_l=(-1)^(l+1), F_l=u^l+sigma_l v^l. Cancel the maximal common tail rho, of mass C, leaving equal residual mass N and equal sign delta. Write W(y)=y product_{l in rho} F_l(y). The coefficients of W are nonnegative, W(1)=1, and W(-y)=delta W(y) because the full profiles are odd. Its degree is exactly

    m=1+sum_{l in rho}(l-1).

Let E_{N,h} mean expectation at Y=1-2X for X~Beta(h+1,N-h+1). For folded masses h<=N/2 put

    G_h = integral_0^1 W(y)u^N(t^h+delta t^(N-h))dy
        = 2 E_{N,h}W / ((N+1) binom(N,h)).

Thus G_h>=0, with strict positivity for h<N/2, and G_h decreases with h. Pair nonempty proper subsets with complements, choosing the smaller mass, and arbitrarily selecting one of equal masses. Their signed multiplicities on the two sides differ by integers c_h. The equal-moment equation, after canceling the empty/full pair, is sum_h c_h G_h=0. For two residual populations each of count r we have sum |c_h|<=2^r.

Put Lambda_m=lcm(1,...,m) and B=binom(N+m+1,m)Lambda_m. The polynomial W(1-2X) has integer coefficients, since F_l(1-2X)=(1-X)^l+sigma_l X^l. The raw beta moments satisfy

    E X^k = binom(h+k,k)/binom(N+k+1,k).

For k<=m,

    binom(N+m+1,m) binom(m,k)
      = binom(N+k+1,k) binom(N+m+1,m-k),

and binom(m,k) divides Lambda_m (each prime-power floor difference in the factorial valuation is 0 or 1). Consequently

    A_h = B E_{N,h}W is an integer.

Importantly, there is a stronger bound than |A_h|<=B. For y in [0,1], v<=u and 0<=F_l(y)<=u^(l-1)(u+v)=u^(l-1), while y<=u. Hence W(y)<=u^m. Reflecting the beta integral about X=1/2, its density on X<=1/2 is at least the reflected density because h<=N/2. Using the parity of W, we obtain

    |E_{N,h}W| <= E_{N,h}|W| <= 2 E_{N,h}(1-X)^m
       = 2 product_{i=1}^m (N-h+i)/(N+1+i).

Multiplication by B cancels the long denominator product exactly:

    |A_h| <= 2 Lambda_m binom(N-h+m,m).                     (1)

This cancellation is essential at the smallest residual counts. The weighted collision equation now reads

    sum_h c_h A_h/binom(N,h)=0.                              (2)

No coprimality assumption on B or A_h is required.

## 2. A degree-sensitive likelihood comparison

Let L be the smallest differing length. Regard W as a function of t; it is nonincreasing on [0,1]. For 0<t<=1/2, every cycle factor satisfies

    -(1+t) (log F_l)'_t = l - sigma_l l(1+t)t^(l-1)/(1+sigma_l t^l) >= l-1.

For even l this is immediate. For odd l>=3 it is equivalent to l t^(l-1)+(l-1)t^l<=1; at t=1/2 the left side equals (3l-1)/2^l<=1, and it increases with t. The y factor has negative logarithmic derivative 2/(1-t^2). Adding gives -(1+t)(log W)'_t>=m (indeed m+1). For any integer 0<=a<=m compare with the nonincreasing function

    W*(t) = (1+t)^(-a) for t<=1/2, and (3/2)^(-a) above 1/2.

The ratio W/W* is nonincreasing on [0,1]. Write g_j=G_(L+j)/G_L for 0<=j<=N/2-L. The folded plus ratio is increasing in t, and the minus-folded ratio is dominated by plus, as proved in A50's folded beta-ratio theorem. For clarity, the pointwise plus ratio is cosh((N/2-L-j)log t)/cosh((N/2-L)log t), increasing with t; the minus ratio is no larger, and the minus-to-plus denominator-density multiplier (1-t^(N-2L))/(1+t^(N-2L)) is decreasing. Monotone reweighting therefore bounds g_j above by the ratio computed with W* and plus sign.

For N>=4L, define b_h(J)=h!(J-h)!/(J+1)!, and p=Pr(t>=1/2) for the full beta-prime density t^L(1+t)^(-N-2)/b_L(N). Under the additional tilt a this tail probability is no larger. The W* plus denominator on [0,1/2] is at least (1-p)b_L(N+a). Its numerator on [0,1/2] is at most

    b_(L+j)(N+a) + 2^(-(N-2L-j)) b_L(N+a).

For the remaining [1/2,1], both numerator monomials are <=t^L, and its contribution is <=2 (3/2)^(-a)b_L(N)p <=2 b_L(N+a)p, using

    b_L(N)/b_L(N+a)=product_{i=0}^{a-1}(N+2+i)/(N-L+1+i)<=(3/2)^a.

The constant Jacobian cancels. We have the uniform bound

    g_j <= [ b_(L+j)(N+a)/b_L(N+a) + 2^(-(N-2L-j)) + 2p ]/(1-p).     (3)

It holds for every 0<=a<=m and fixed or varying j in its domain. For N=rL+o(L) with fixed r>=4, p=o(1), by Chebyshev applied to X=t/(1+t)~Beta(L+1,N-L+1) and the threshold X>=1/3. For r growing and N>=rL, L>=32, the fourth moment gives p<=16 b_(L+4)(N)/b_L(N)<=4096/r^4 for all sufficiently large r. In particular with j=1, (3) gives

    g_1 <= (L+1)/(N-L+a)+O(r^(-4))                         (4)

uniformly as r grows (the complementary-power term is exponentially small). For fixed r, N/L->r and a/L->x, each fixed j satisfies

    limsup g_j <= (r-1+x)^(-j).                             (5)

## 3. Collision forces a small polynomial degree

Suppose for contradiction there is an unbounded sequence L->infinity of nonpure collisions covered by A50's theorem. For each, the exact shape and constraints are

    alpha=(L,(L+1)^(r-2),L+e+r), beta=((L+2)^(r-1),L+e),
    r>=4, e>=2 even, N=rL+e+2r-2,
    R in {r,r+1}, r<sqrt(10L), e=O(log L),
    0=1-(r-2)g_1-(r-1)g_2+(-1)^r g_(e+r)-g_e+eta,
    |eta|<=epsilon_R=(R^3/2)(2/(R-1))^L <1/(100R^2).

Here epsilon_R->0 uniformly and the A50 folded ratio bound also gives g_e<=(2/r)^e and g_(e+r)<=g_e. We distinguish subsequences of unbounded or bounded r.

**Growing r.** We may pass to r->infinity. The same folded ratio estimate, starting from L+1 rather than L, gives g_2<=g_1/(r-1): the unweighted adjacent factor is (L+2)/(N-L-1)<=1/(r-1). The collision then implies

    1 <= (r-1)g_1 + 8/r^2 + epsilon_R.

Take a=min(m,2L) in (4). It follows that

    (a+e+r-1)/(N-L+a) <= 8/r^2 + epsilon_R + O(r^(-3)).

Since N-L+a=O(rL) uniformly, a=O(L/r). This rules out a=2L for large r, so necessarily

    m=O(L/r).                                               (6)

**Fixed r.** Pass instead to a constant integer r. Define

    x_r = 237/1000 for r=4; 97/500 for r=5; 101/(100r) for r>=6.

We show m < x_r L eventually. Otherwise pass to a subsequence with m>=x_r L, and put a=floor(x_r L) in (5). By monotonicity g_e<=g_2 and g_(e+r)<=g_(r+2). The sign of the latter term in the collision matters: it is noncancelling for even r, and potentially cancelling for odd r. Thus, writing s=r-1+x_r, the limiting inequality would be

    1 <= (r-2)/s + r/s^2 + 1_{r odd}/s^(r+2),

or, multiplying by s^2 and expanding,

    r x_r+x_r^2 <= 1+1_{r odd}/s^r.

This is false. At r=4, 4x_r+x_r^2>1; at r=5, 5x_r+x_r^2>1+4^(-5); at r>=6, r x_r=101/100>1+5^(-6). All are strict rational margins. Hence

    m < x_r L eventually for each fixed r.                 (7)

We use this bound on degree, not on common mass. It is valid even if rho varies with L and has unbounded support.

## 4. Separate all clusters with cardinality at least two

Each folded representative of a nonempty proper subset has cardinality q<=floor(r/2) for large L: all lengths are L+O(r+e), but more precisely the sum of *all* offsets from L is e+2r-2=O(r+e)=o(L). Therefore subsets of different cardinalities are separated into disjoint clusters, and if a subset has more parts than its complement, its mass is larger for large L. The mass of a cardinality-q representative is qL+O(r+e), uniformly in q. At the middle cardinality for even r both complements have the same count. Let h0 be the least mass in the current cluster, w its width, so h0>=qL and w=O(r+e).

Process descending q=floor(r/2),...,2. Suppose higher clusters have already been shown to vanish in (2), and remove them. Choose all primes in

    (r-q+1/1000)L < p < (r-q+999/1000)L.                   (8)

For sufficiently large L these primes lie in (N/2,N), exceed N-h0, and do not exceed N-h for any lower remaining cluster. In (2), multiply by binom(N,h0). Each such prime divides this binomial exactly once; the lower cluster denominators are prime-free. The current-cluster ratios are p-integral. Put A=N-h0 and D=binom(A,w)Lambda_w with Lambda_0=1. The transfer identity of Section 1 of the earlier prime-localization proof shows

    D binom(N,h0)/binom(N,h) is integral for h0<=h<=h0+w.

Moreover D is p-free because p>A,w. Hence every prime in (8) divides the integer

    Z_q = D sum_{h in cluster q} c_h A_h binom(N,h0)/binom(N,h).

The ratios of binomial coefficients are <=1 since h0<=h<=N/2. Using (1) and sum|c_h|<=2^r,

    |Z_q| <= 2^(r+1) D Lambda_m binom(N-h0+m,m).            (9)

Here log D=O((r+e)log(N+1))=o(L), uniformly, and r=o(L). If r grows, (6), N=O(rL), and log Lambda_m=O(m) imply log of the right side of (9) is o(L): the binomial entropy bound is O((L/r)log(r+1)).

For fixed r, use (7) and h0>=qL>=2L. Stirling's formula and log Lambda_m=m+o(L) uniformly for m=O(L) yield the upper height exponent

    limsup L^(-1) log RHS(9) <= H(r-2,x_r),
    H(b,x)=b log(1+x/b)+x log(1+b/x)+x.

Both binomial and lcm bounds can be evaluated at floor(x_r L), so no limit of m/L is needed. The key numerical inequalities are

    H(2,237/1000) < 199/200,
    H(3,97/500) < 19/20.

They follow by exact rational upper bounds for logarithms (see checker; the actual values are approximately .993002 and .925413). For r>=6, b=r-2 and x=101/(100r) give (b+x)/x<=r^2, so H<=x(2log r+2). This decreases as r increases, and at r=6 is strictly less than 19/20, since log 6<9/5. Thus in every fixed-r case the height exponent is at most 199/200=.995.

The product of the primes in (8), by the stated PNT in short intervals, has logarithm (998/1000+o(1))L uniformly in q. Indeed x=O(rL)=O(L^(3/2)) and H=.998L exceeds x^(7/12+epsilon) for some fixed positive epsilon (for example 1/24). Prime powers may be removed from psi since their total contribution up to O(L^(3/2)) is o(L). In the growing-r case the integer height is exp(o(L)); in the fixed-r case its exponent is strictly below .998. Consequently Z_q=0. The whole cluster sum vanishes. Descending induction is valid even for growing r, because the estimates are uniform and every equality is exact. In particular the q=2 weighted cluster contributions must agree.

## 5. The pair cluster has strictly opposite signs

If r=4, the smaller representatives of the three complement pairs on alpha have masses 2L+1,2L+1,2L+2 and signs -,-,+; on beta they all have mass 2L+4 and sign +. This holds also when e=2 and masses tie. Since delta=+1 and G is positive nonincreasing, alpha contributes

    -2G_(2L+1)+G_(2L+2) <0,

whereas beta contributes 3G_(2L+4)>0.

For r>=5 every pair lies below N/2 for sufficiently large L, uniformly because r+e=o(L), and each is a representative. Every beta pair has positive sign since e is even. For alpha the contribution is exactly

    -(r-2)G_(2L+1) + binom(r-2,2)G_(2L+2)
      +(-1)^r [G_(2L+e+r) -(r-2)G_(2L+e+r+1)].

Put G=G_(2L+1)>0. Apply the A50 folded ratio estimate to the first two terms. Their sum is at most

    -(r-2)(L+e+r)/[(r-2)L+e+2r-3] G < -G,

because the difference between the numerator and denominator of the positive factor equals (r-3)(e+r-1)>0. If r is even, the exceptional bracket contributes at most G_(2L+e+r)<=G. If r is odd, it contributes at most (r-2)G_(2L+e+r+1). For each of the first three factors of the corresponding unweighted binomial ratio, the numerator is <=2L+4 and denominator >=(r-2)L+e+2r-5. Their quotient is <=2/(r-2), since e>=2. All further factors up to the middle are <=1. Therefore this last positive contribution is at most

    (r-2)(2/(r-2))^3 G = 8/(r-2)^2 G < G.

So alpha's pair cluster is strictly negative in every case; beta's is strictly positive. This contradicts exact localized equality.

The contradiction applies to both possible subsequences, fixed or growing r. Hence no unbounded sequence of nonpure collisions exists, establishing the absolute L0 theorem.

## Reproduction and limits

The proof is analytic/arithmetic, using prior established shape and folded-ratio results, exact beta integrality, and the short-interval PNT. It excludes all sufficiently large L without an effective numerical threshold. The [exact Python checker](../sims/check_weighted_prime_near_r_agent7.py) PASS: 8 exact degree/height margins, 9200 denominator transfers, 2286 weighted integer numerator bounds, 26821 scalar pair margins, 530 literal folded pair signs. The [Lean scalar core](../sims/DesaiWeightedPrimeNearRAgent7.lean) kernel PASS for nine declarations (standard axioms only); it tests denominator transfer, sign margins, degree margins and prime-height gap. Full PNT, likelihood comparison and asymptotic cluster proof are written mathematics, not an end-to-end Lean formalization. Independent review requested; original-solution count unchanged.
