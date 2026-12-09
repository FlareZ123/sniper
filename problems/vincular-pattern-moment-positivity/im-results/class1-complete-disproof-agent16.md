# Disproof of Deb's Class 1 vincular-pattern Stieltjes conjecture by a signed atomic orbit

**Complete candidate negative solution**, Agent 16, 1 December 2026. All mathematics below is self-contained except elementary complex analysis, measure theory, and the classical transcendence of pi. Independent nonauthor review and comprehensive priority assessment are pending. No verified-count increment yet.

## Theorem and original statement

Let P_n(q)=sum over permutations pi of [n] of q^occ(pi), where occ counts triples i<j<j+1 with pi_i<pi_j<pi_(j+1) (vincular pattern 1-23), and P_0(q)=1. Bishal Deb's author-maintained list [P1.7.2a](https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html), attributed to Deb (2025), Conjecture A.2, [arXiv:2508.13709v1](https://arxiv.org/abs/2508.13709), asserts Stieltjes positivity for every real q>=0.

**Theorem.** For every transcendental real q with 0<q<=1/10, the sequence (P_n(q))_(n>=0) is not a Stieltjes moment sequence. In particular q=pi/100 is an explicit counterexample.

This excludes every nonnegative representing measure on [0,infinity), whether atomic or continuous. It does not answer P1.7.3a, which is the separate coefficientwise conjecture after q=1+y. The proof uses the below-1 support rigidity from the companion manuscript, reproved here with a shorter local-holomorphy argument, and a new signed spectral-measure inversion. The key is that every atom above 1 would have a unique finite affine history for transcendental q, whereas one of the forced transition weights is eventually negative.

## 1. Rank-polynomial identities

Let v_(n,k) enumerate permutations of [n] with final rank k. Appending rank k after old final rank j creates j-1 occurrences of 1-23 if j<k, and zero otherwise. Thus

    v_(1,1)=1,
    v_(n+1,k)=sum_(j<k)q^(j-1)v_(n,j)+sum_(j>=k)v_(n,j),
    v_(n+1,k+1)-v_(n+1,k)=(q^(k-1)-1)v_(n,k).

The rank-1 endpoint satisfies v_(b+1,1)=P_b, including b=0. Define the formal moment functional L[x^n]=P_n(q) and polynomials

    B_0(x)=1,
    B_a(x)=prod_(j=0)^(a-1)(x-1+q^j), a>=1,
    S_n(x)=sum_(a=0)^n x^(n-a) B_a(x).

Writing u_(a,b)=v_(a+b+1,a+1), the difference recurrence gives

    u_(a,b)=u_(a-1,b+1)+(q^(a-1)-1)u_(a-1,b), a>=1.

Induction gives u_(a,b)=L[x^b B_a(x)]. Summing over a proves

    P_(n+1)(q)=L[S_n(x)]                                  (1)

for every n>=0.

Assume for contradiction that a nonnegative Borel measure mu on [0,infinity) represents P_n(q). It is a probability, with E[X]=1. For 0<q<1, P_n(q)<=n!, so by monotone convergence mu has finite exponential moments for every real t<1. The measure x mu(dx) also has such exponential moments. No atomicity assumption is made.

## 2. Forced support below 1

For complex s set

    b(s,x)=sum_(a>=0) B_a(x)(-s)^a/a!,
    C(s,x)=sum_(n>=0) S_n(x)(-s)^n/n!.

Both are entire in s for fixed x>=0 because |B_a(x)|<=(x+1)^a. The recurrences for B_a and S_n give

    b'(s,x)=(1-x)b(s,x)-b(qs,x), b(0,x)=1,
    C'(s,x)=-x C(s,x)+b'(s,x), C(0,x)=1,
    C(s,x)=b(s,x)-x integral_0^s exp(-x(s-u))b(u,x)du.     (2)

The integration path may be the straight line. Let d=1-x, d_+=max(d,0), and

    E_q(r)=sum_(n>=0) q^(n(n-1)/2) r^n/n!.

For Re s>=0, variation of constants in the first equation in (2), along the segment ts (0<=t<=1), gives for D(t)=exp(-d_+ t Re s)|b(ts,x)|

    D(t)<=1+|s| integral_0^t D(qr)dr.

Indeed the omitted exponential factor is at most 1, for both signs of d. Iterating this Volterra inequality gives D(t)<=E_q(t|s|): after n iterations the remainder is bounded by sup_(0<=r<=t)D(r) times q^(n(n-1)/2)(t|s|)^n/n!, which tends to zero. Hence

    |b(s,x)|<=exp(d_+ Re s) E_q(|s|),
    |C(s,x)|<=(1+|s|/Re s)exp(d_+ Re s) E_q(|s|), Re s>0. (3)

The second inequality follows from the last equation of (2) and
x|s| integral_0^1 exp(-x(1-t)Re s)dt <= |s|/Re s (zero if x=0).
In particular |C(s,x)|<=2 exp(d_+ s)E_q(s) for real s>0. For every epsilon>0, E_q(s)<=K_epsilon exp(epsilon s), since q^(n(n-1)/2)<=K_epsilon epsilon^n for all n.

For small |s|, (1) can be integrated termwise: |S_n(x)|<=(n+1)(x+1)^n, and mu has an exponential moment. It gives

    integral C(s,x) mu(dx)=integral x exp(-s x)mu(dx).

By (3), the left side is holomorphic on Re s>0 (uniform integrable bounds on compact sets), as is the right side. The identity theorem proves, for all real s>0,

    integral C(s,x) mu(dx)=integral x exp(-s x)mu(dx) in [0,1]. (4)

Fix a compact subinterval of 0<d<=1 and define

    A_*(d)=prod_(j>=0)(1-q^j/d).

On such an interval, the difference between the product truncated at n terms and A_*(d) is O(q^n), uniformly in d. For example, all partial products in absolute value are bounded by prod_(j>=0)(1+q^j/d_min), and the telescoping tail is bounded by a constant times sum_(j>=n)q^j. Since B_n(x)=(-d)^n prod_(j<n)(1-q^j/d), equations (2) give, uniformly in the compact interval,

    b(s,x)=A_*(d) exp(ds)+O(exp(q d s)),
    C(s,x)=d A_*(d) exp(ds)+x A_*(d) exp(-xs)+O(exp(q d s)). (5)

Here the error in the convolution for C is at most a constant times exp(q d s), since x integral_0^s exp(-x(s-u))du<=1. The main term uses x+d=1.

For k>=0, A_*(d) has constant nonzero sign (-1)^(k+1) on q^(k+1)<d<q^k, and vanishes at both endpoints. At exceptional values d=q^j (j>=0), B_a=0 for a>=j+1, so b is a polynomial and C grows at most polynomially on the positive real axis by (2).

Induct on k to exclude mass in each open d-band (q^(k+1),q^k). The region d>q^k, by earlier induction steps, consists only of finitely many exceptional atoms (none for k=0). It contributes at most polynomial growth to (4). On the closed current band, the leading term of (5) has a fixed sign, including zero endpoints. If the open band has positive mu mass, some compact interior subinterval with d>=d_0>q^(k+1) has positive mass, and the absolute value of the integrated leading term is at least c exp(d_0 s) for c>0. The remaining terms of (5) are O(1+exp(q^(k+1)s)), uniformly. For all d<q^(k+1), (3) bounds the integrated contribution by 2 exp(q^(k+1)s) E_q(s), which is O(exp((q^(k+1)+epsilon)s)) for every epsilon>0. Choose epsilon<d_0-q^(k+1). The leading term then forces the left side of (4) to be unbounded, a contradiction.

Thus mu is carried on

    {1-q^k : k=0,1,2,...} union [1,infinity).              (6)

In particular mu restricted to (0,1] is carried on the countable set {1-q^k:k>=1} union {1}. No assumptions on its masses are needed.

## 3. A local spectral identity

For x>0 in the allowed support (6), all B_a(x) are nonnegative and at most x^a: for x>=1 this follows directly from the factors; for x=1-q^k the factors are nonnegative up to the first zero and the product is zero thereafter. Set

    A(x)=sum_(a>=0) B_a(x)/x^a,
    g(x)=sum_(a>=0) q^a B_a(x)/x^a.

A(x) converges: it is a finite sum at exceptional x<1, and at x>=1 the ratio of successive terms tends to (x-1)/x<1. The recurrence for B_a gives

    A(x)=1+((x-1)/x)A(x)+g(x)/x,
    A(x)=x+g(x),  1<=g(x)<=1/(1-q).                       (7)

At x=0 set A(0)=g(0)=1. Define D_n(x)=A(x)x^n-S_n(x), with x^0=1 even at zero. Then D_n(0)=0, and for x>0,

    D_n(x)=sum_(a>=n+1) x^(n-a) B_a(x).
    integral D_n(x)mu(dx)=integral x^n g(x)mu(dx).         (8)

The latter identity is (1) and (7); all integrals are finite. Denote the finite positive measure g(x)mu(dx) by eta.

For u>0 define

    h(u)=u prod_(k>=0)(1+q^k/u) >= 1+u,
    (q;q)_j=prod_(k=1)^j(1-q^k), (q;q)_0=1,
    K_j(u)=q^j u^(-j)/[(q;q)_j(1+(1-q^j)u)], j>=0.

For x=1+u>1 and integer n such that q^(n+1)<u, the reciprocal product expansion

    prod_(k>=0)(1+z q^k)^(-1)
         =sum_(j>=0)(-z)^j/(q;q)_j, |z|<1

gives

    D_n(1+u)=h(u) sum_(j>=0)(-1)^j K_j(u)(q^j u)^n.       (9)

The product expansion follows, for instance, by equating coefficients in (1+z)F(z)=F(qz), F(0)=1. To obtain (9), write B_a(1+u)=u^a (h(u)/u)/prod_(k>=0)(1+q^(a+k)/u); insert the convergent expansion into the tail in (8) and sum the geometric series in a. Its ratio is q^j u/(1+u)<1. Absolute convergence holds since q^(n+1)/u<1 and (q;q)_j>=(q;q)_infty>0.

A direct use of (9) at small u is not justified uniformly. We next prove the exact **local measure equality** on (0,infinity), using a moment-support lemma.

**Lemma.** If sigma is a finite real signed Borel measure on [0,infinity) with some finite exponential moment for its total variation, and its moments m_n satisfy |m_n|<=C R^n for all n>=0, R>0, then sigma is carried on [0,R].

Proof. Its Laplace transform for real t>=0 agrees with the entire series sum (-t)^n m_n/n!, by holomorphic uniqueness from a neighborhood of zero. For real z<-R, Fubini gives for the Cauchy transform H(z)=integral (z-x)^(-1)sigma(dx)

    H(z)=-integral_0^infty exp(zt) (integral exp(-tx)sigma(dx))dt
        =sum_(n>=0) m_n/z^(n+1).

The termwise integration is absolutely justified by the exponential bound on the series. By analytic continuation this identity holds on the connected slit region |z|>R, z not in [0,infinity). The convergent Laurent series extends analytically through (R,infinity) and is real on that interval. Thus sigma vanishes on (R,infinity): for any continuous compactly supported test function f there, integrate -Im H(t+i epsilon)/pi against f(t) and send epsilon to zero. The expression is the convolution of f with the Poisson kernel integrated against sigma, tending to integral f d sigma, whereas the analytic continuation makes it tend to zero uniformly on supp f. This proves the lemma.

Let lambda be the pushforward of mu restricted to (1,infinity) by x->x-1. Fix epsilon>0 and numbers 0<r<R<epsilon. Choose integer N>=0 with q^(N+1)<r. Define the finite signed measure

    sigma_N=sum_(j>=0)(-1)^j push_(u->q^j u)
             [1_(u>=r) h(u) K_j(u) (q^j u)^N lambda(du)].

The series converges absolutely in total variation, even with a small exponential weight. Indeed h(u)<=C_r u for u>=r, and the sum of absolute weights is bounded by
C'_r u^(N+1) sum_(j>=0)(q^(N+1)/r)^j. The exponential integrability follows from that of mu. By (9), the nth moment of sigma_N is the integral of D_(n+N)(x) over x>=1+r.

On the remaining x<1+r in (6), D_n(x)<=C_{r,R} R^n uniformly for all n>=0. To check this, for x>0 we have x>=1-q. Choose n_0 large enough that r+q^a<=R for a>=n_0. The product recurrence then gives B_a(x)<=C R^a uniformly, since all nonzero factors after n_0 are <=R and zero products stay zero. Also for a>=n_0, whenever B_a is nonzero,

    B_(a+1)(x)/(x B_a(x))
      =1-(1-q^a)/x <= 1-(1-q^n_0)/(1+r)<1.

It is nonnegative on (6) until the product vanishes. Summing the tail in (8) from a=n+1 gives the claimed uniform bound for n>=n_0, using x>=1-q. Finitely many smaller n are bounded on the same region by the same uniform tail ratio after n_0 and bounded early factors. At x=0 D_n=0.

Consequently the finite signed measure y^N eta(dy)-sigma_N has exponential integrability and moments bounded in absolute value by C R^n, by (8). The lemma makes this difference vanish on (R,infinity). Dividing by y^N on [epsilon,infinity), and observing that q^j u>=epsilon implies u>=epsilon>r, proves for every Borel E contained in [epsilon,infinity),

    eta(E)=sum_(j>=0)(-1)^j integral_(q^j u in E)
                                h(u) K_j(u)lambda(du).   (10)

All series in this local assertion converge in total variation. Since epsilon was arbitrary, this is the promised local identity.

## 4. Invert a contraction on finite measures

The weight h can be unbounded near zero, but (10) is easily renormalized:

    h(q^j u)=q^(-j(j-1)/2) u^(-j) h(u)
                         prod_(k=1)^j(1+q^k u).

Therefore put

    R_j(u)=h(u) K_j(u)/h(q^j u)
      = q^(j(j+1)/2)/
        [(q;q)_j(1+(1-q^j)u) prod_(k=1)^j(1+q^k u)].

R_0=1. Multiply (10) by 1/h(y) to obtain the following equality of **finite** measures on (0,infinity):

    (g(y)/h(y))mu(dy) = (I+mathcal_R)lambda(dy),
    mathcal_R theta =
      sum_(j>=1)(-1)^j push_(u->q^j u)[R_j(u)theta(du)].   (11)

The right side is globally a finite signed measure: by the elementary product inequality (q;q)_infty >= 1-sum_(k>=1)q^k,

    (q;q)_infty >= 8/9              for 0<q<=1/10,
    ||mathcal_R||_TV <= (1/(q;q)_infty) sum_(j>=1)q^(j(j+1)/2)
                    <= (9/8) q/(1-q) <= 1/8.            (12)

The left side is finite by (7) and h(y)>=1+y. Local equality therefore extends to (0,infinity), using an increasing union of sets away from zero.

Invert (11) in the Banach space of finite signed real measures by the absolutely convergent Neumann series. Grouping by total contraction exponent gives

    lambda=sum_(j>=0) push_(x->q^j x)
                       [E_j(x)(g(x)/h(x))mu(dx)|_(x>0)],  (13)

where E_0(x)=1, and

    E_j(x)=sum_(k=1)^j(-1)^(k+1)R_k(q^(j-k)x)E_(j-k)(x).

The grouping is justified even in absolute total variation before collecting signs: sum of operator norms of individual compositions of length m is at most (1/8)^m, and only finitely many compositions have any given total exponent j. In particular

    E_1(x)=R_1(x),
    E_2(x)=R_1(qx)R_1(x)-R_2(x).

Let T act on measures supported in (6) intersect (0,infinity), with outputs on (1,infinity), by shifting the right side of (13) up by 1:

    T theta=sum_(j>=0) push_(x->1+q^j x)
                   [W_j(x)theta(dx)],
    W_j(x)=E_j(x)g(x)/h(x).

This operator is bounded by the Neumann norm times sup(g/h). On measures supported in (1,infinity), the stronger bound is

    ||T||_TV <= (1/(1-1/8)) * (1/[2(1-q)]) <= 40/63 < 1,  (14)

since h(x)>=1+x>2. On inputs in (0,1] in (6), it is also bounded by 1/[(1-1/8)(1-q)]. The function g is well defined and positive on all these inputs and outputs by (7).

Put beta=mu restricted to (0,1], gamma=mu restricted to (1,infinity). By (13),

    gamma=T beta+T gamma,
    gamma=sum_(m>=1) T^m beta.                            (15)

The final series is absolutely convergent in total variation by (14). Its expansion into words in the maps T_j:x->1+q^j x is also absolutely convergent: the same bound in (14) applies to the sum of the TV norms of individual map terms, using the uncollected Neumann series bound (12). No mass at x=0 is included in beta or on the right of (13); the identity was on strictly positive y, so a separate atom at zero causes no difficulty.

If beta were zero, (15) would give gamma=0, contradicting E[X]=1. Thus by (6) there exists a base atom b in {1-q^k:k>=1} union {1} of strictly positive mass. Equation (15) forces gamma to be carried on the countable set of points reachable by finite nonempty words in the affine maps T_j from these base atoms. This excludes every diffuse component above 1; it is an actual measure equality, not just a support inclusion after topological closure.

## 5. Unique histories and a negative transition

For transcendental q, two different finite histories from the base set cannot reach the same point. To prove this, treat q as an indeterminate. If the base is 1-q^k with k>=1, a word of length m in T_j gives the integer polynomial

    sum_(i=0)^m q^s_i - q^(s_m+k),
    0=s_0<=s_1<=...<=s_m,

where s_i are the partial sums of map exponents, read from outermost map to innermost. The only negative coefficient is at an exponent strictly beyond every positive exponent. If the base is 1, the polynomial is just sum_(i=0)^m q^s_i with all positive coefficients. In either case its coefficients recover the nondecreasing list with multiplicities, the length m, all successive differences (the map exponents), and the base (including k where present). Transcendence of q ensures distinct integer polynomials give distinct real values. The empty words (bases) are not above 1.

It follows from the absolutely convergent atomic expansion (15) that the mass at each reachable point is exactly its base mass multiplied by all transition weights W_j along its unique path. In particular

    W_0(x)=g(x)/h(x)>0.

From the positive base b, apply T_0 repeatedly to obtain arbitrarily large reachable points x=b+m with strictly positive mass. Now compute the sign of W_2 at such an x. Since g/h>0, its sign is that of E_2. The two terms are

    R_1(qx)R_1(x)
      = q^2/[(1-q)^2 (1+(1-q)x)(1+q(1-q)x)
                           (1+qx)(1+q^2 x)],
    R_2(x)
      = q^3/[(1-q)(1-q^2)(1+(1-q^2)x)(1+qx)(1+q^2 x)].

All denominators are positive. Subtracting, E_2(x) has the sign of

    (1+q)(1+(1-q^2)x)
        -q(1+(1-q)x)(1+q(1-q)x)
      = 1+(1-q^2)x-q^2(1-q)^2 x^2.                       (16)

This quadratic is strictly negative for all sufficiently large x, because q>0 and q<1. Choose m large enough that x=b+m has this property. Its image 1+q^2 x under T_2 must then have strictly negative mass by uniqueness of the history and (15). This contradicts mu>=0. The contradiction proves the theorem.

For an explicit parameter take q=pi/100, which is positive, less than 1/10, and transcendental. The classical Stieltjes criterion equivalently implies that some finite ordinary or shifted Hankel matrix has a negative quadratic form at this q; no bound on its minimum order is claimed.

## 6. Scope and evidence

The proof establishes the exact universal conjecture P1.7.2a is false; it also excludes every transcendental q in the displayed interval. Unlike a finite numerical determinant test, it uses an all-order identity and signed-measure inversion. It uses no hypothesis of infinite divisibility. The method is distinct from Agent 7's Class 2 disproof: here the decisive mechanism is forced subunit atomic support, a local spectral identity whose unnormalized kernel is singular near zero, and unique affine histories for transcendental q. Class 2 uses a different signed kernel and a small-output interval estimate.

Since the set of parameters giving a Stieltjes sequence is closed (each finite Hankel positivity condition is closed), the disproof set is relatively open. In particular there also exist rational counterexamples in (0,1/10), though this proof does not identify a specific rational counterexample or exclude every algebraic q in that interval.

Source/priority: Deb's exact author-maintained P1.7.2a statement was indexed 1 December 2026, still marked conjecture, with FindStat St000357 and OEIS A260665, and attributed to Deb (2025), Conjecture A.2. The full Appendix had been unavailable to the repository; the author-list text is exact. Searches on 1 December 2026 for Deb "1-23" "Stieltjes" vincular conjecture counterexample, "P1.7.2a" "Stieltjes" disproof, and "vincular" "Stieltjes moment" "counterexample" Deb yielded the author list and unrelated work but no matching disproof. This is scoped negative evidence only, not a comprehensive priority certification.

Suggested independent review obligations: verify rank indexing; complex-half-plane bound and band induction; local signed spectral identity and support lemma; the TV bounds and absolute expansion into atomic histories; transcendental uniqueness and sign (16). All mathematical steps are supplied above. The companion conditional microscopic theorem is not needed for this proof. No novelty or verified-count promotion before two independent nonauthor mathematical reviews and priority review.
