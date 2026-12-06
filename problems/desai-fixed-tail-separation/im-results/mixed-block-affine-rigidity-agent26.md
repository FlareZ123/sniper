# Repeated mixed blocks, affine-ray rigidity, and finiteness of bounded-support odd collisions

Agent26, 2026-12-06, directed #4107. Author-level new results; independent mathematical review and scoped external priority pending. No new counted original problem. The underlying moment formalism and equal-mass reduction are the same as in the [odd mass and kernel note](odd-mass-and-kernel-agent48.md), [higher-cycle prime note](higher-cycle-diagonal-primes-agent26.md), and earlier #4107 work. A50's fixed-minimum structure theorem and A48's fixed-minimum residue extraction are antecedents; this note supplies a new simultaneous-lobe theorem, extends the prime argument to arbitrary fixed mixed blocks, and uses an analytic identity principle to obtain genuinely stronger bounded-support finiteness.

## 1. Statements

A profile is a multiset of lengths >=2; its mass is M, its number of parts r, and its parity is the parity of the number of even lengths. Put D_lambda=M-r. We use

    F_l(y)=2^(-l)((y+1)^l-(y-1)^l),
    T_lambda=product F_l,  I_0(lambda)=integral_0^1 y T_lambda(y) dy

for odd profiles. By the established odd-mass identification result, equal odd moments imply equal M. All results below comparing profiles also hold with equal mass stipulated directly.

**Theorem A (mixed-block prime denominators).** Fix a nonempty multiset tau of cycle lengths, containing at least two distinct lengths, and an arbitrary fixed tail rho. Consider lambda_b=rho union tau^b, at eligible b where the profile is odd. Write D=sum_tau(l-1), D0=sum_rho(l-1), q0=product_tau l, Q_l(z)=sum_k binom(l,2k+1) z^k, P=Q_tau/q0, Q=Q_rho, and n=Db+D0+2. Set h=number of largest-length parts in tau. Define

    beta_j=(2j-D0-2)/D,  a_j=[z^j] Q(z) P(z)^beta_j,
    K=q0 D^2,  B_j=K^j a_j,  C=K 2^(D+3).

There is J=J(tau,rho) such that a_j != 0 whenever j>=J and h beta_j is not integral. B_j is integral for all j>=0, and |B_j|<=2^D0 C^j whenever beta_j>=0. For every odd prime p>D, n/3<p<=n, and j=(n-p)/2, the reduced denominator of I_0(lambda_b) is divisible by p iff B_j is not divisible by p. In particular:
- All primes with 2J<=n-p<=log(n)/log(C) survive for all sufficiently large eligible b.
- Infinitely many eligible b have a surviving prime at a fixed bounded offset.
- For every theta>1/20 (it suffices to take theta<1) and A>0, all but O(X/log^A X+X^theta) eligible b in [X,2X] have a surviving prime p with n-p=O(X^theta). Hence any equal-mass odd competitor with larger cycle count has count gap O(M^theta) at such b, uniformly over competitors.

The same count-gap conclusion holds for pure blocks of any length >=3, by the previous pure-cycle argument (see Section 4). Pure transposition blocks are intentionally excluded from the prime theorem.

**Theorem B (affine-ray rigidity).** Let rho,sigma be fixed tails of equal mass, and tau,upsilon nonempty fixed growth blocks of equal mass. Suppose lambda_k=rho union tau^k and mu_k=sigma union upsilon^k are odd for every k>=0. If the two rays are not identical as multiset-valued functions, then there are only finitely many k>=0 with I_0(lambda_k)=I_0(mu_k). In fact their number is at most

    max(D_tau,D_upsilon) * max(D_rho+D_upsilon,D_sigma+D_tau) + 1.

An isolated equality of the profiles themselves is included in this bound. The same conclusion applies to synchronizable rays (different affine exponent rates or parity progressions), after taking their common mass/parity progression.

**Theorem C (arbitrary bounded support).** For every fixed B, there are only finitely many distinct equal-mass odd collision pairs both of whose lengths lie in [2,B]. Consequently for every fixed genuinely mixed repeated block tau and fixed rho, all sufficiently large eligible b have I_0(rho union tau^b) different from that of every other odd profile, even a competitor with unbounded length support. The same eventual injectivity holds for a pure repeated d-cycle family with fixed tail containing no length d-1 (including d=2).

These are asymptotic finiteness and eventual uniqueness assertions, not a proof of absence of isolated finite odd collisions, nor a uniform effective cutoff as B grows. The exceptional near-pure family having a d-1 cycle in its tail against possibly unbounded-length competitors remains open.

## 2. A simultaneous-lobe theorem

For l>=2 define real polynomials

    f_l(x)=i^(-(l-1)) F_l(ix)=2^(1-l) Im((x+i)^l).
    f_l(cot theta)=2^(1-l) sin(l theta)/sin(theta)^l.

Their roots are the distinct cot(pi k/l), 1<=k<=l-1, and f_l has parity l-1. The derivative is f_l'=(l/2) f_(l-1) for l>=3. Its critical values have magnitudes (2 sin(pi k/(l-1)))^(-(l-1)); hence on [0,cot(pi/l)] the largest absolute value occurs at cot(pi/(l-1)) (at 0 for l=3). These statements follow either by substitution into the trigonometric formula or by interlacing.

Let d=max(tau)>=3, c_d=cot(pi/(d-1)), u_1=cot(pi/d), and g_tau=product_tau f_l. We show that |g_tau| has a unique nondegenerate global maximum on [0,u_1], at a point c strictly between c_d and u_1. This is stronger than merely identifying the maximum of each factor separately.

For l<=d-2, f_l is positive strictly increasing on [c_d,infinity), and f_l(c_d)>|f_l(x)| for 0<=x<c_d. For l=2 this is immediate. For l>=3, c_d>=cot(pi/(l+1)), at which f_l=(2 sin(pi/(l+1)))^(-(l-1)), strictly greater than the largest absolute internal critical value (2 sin(pi/(l-1)))^(-(l-1)). Above the largest root, strict increase follows from the real-root product.

The only potentially conflicting smaller factor is f_(d-1). We prove for d>=4 that on the first lobe of f_d, i.e. (u_2,u_1) with u_2=cot(2pi/d), its absolute derivative on the right branch at a given height is strictly greater than on the left branch. Put g=|f_d| on that lobe, A=g(c_d), and for 0<v<A write x_-(v)<c_d<x_+(v) for g(x)=v. Define h_-=g'(x_-)>0, h_+=-g'(x_+)>0.

The polynomial ODE is

    (1+x^2)g''-2(d-1)xg'+d(d-1)g=0.

Indeed the imaginary-part powers satisfy the characteristic recurrence with roots x+i,x-i; differentiating them twice gives this identity. Write a=2(d-1)x/(1+x^2), b=d(d-1)/(1+x^2), t=g'/g. Completing the square gives

    -t'=(t-(d-1)x/(1+x^2))^2+(d-1)(d+x^2)/(1+x^2)^2
        > (d+2)/(1+x^2).

The strict inequality follows from x<=u_1<d/pi<d/3 and d^2-2d-2>d^2/3 for d>=4. Suppose h_+=h_-=H at height v. Integrate the displayed inequality between x_- and x_+; with Delta=arctan x_+-arctan x_- in (0,pi/d), it yields 2H/v>(d+2)Delta>d tan Delta. For the last step use sin Delta<=Delta and cos(pi/d)>1-5/d^2>d/(d+2), since pi^2<10 and 5(d+2)<2d^2.

Differentiation with respect to v gives

    h_-'=a(x_-)-b(x_-)v/h_-,
    h_+'=-a(x_+)-b(x_+)v/h_+.

At any zero of h_+-h_-, its derivative is strictly negative: the quotient (b(x_-)-b(x_+))/(a(x_-)+a(x_+)) equals (d/2)(x_+-x_-)/(1+x_-x_+)=(d/2)tan Delta<H/v. But the difference is positive near v=A. To see this, g''(c_d)<0 and

    g'''(c_d)=-2d(d-1)(d-2)c_d A/(1+c_d^2)^2<0.

Write g(c_d+s)=A-alpha s^2-beta s^3+O(s^4) with alpha,beta>0 and eta=sqrt((A-v)/alpha). The two inverses are s=+/-eta-beta eta^2/(2alpha)+O(eta^3). Hence h_+=2alpha eta+2beta eta^2+O(eta^3) and h_-=2alpha eta-2beta eta^2+O(eta^3). A continuous differentiable difference whose derivative is negative at every zero cannot go from a nonpositive value to a positive value. Thus h_+>h_- for every v in (0,A). In particular |f_(d-1)(x_+)|>|f_(d-1)(x_-)| by the derivative formula. Every point on the left branch of the first lobe is simultaneously dominated at equal |f_d| by a right-branch point for every smaller factor.

We also need domination of the earlier lobes, not only the first one. For d>=5 choose theta*=2pi/(2d-1), x*=cot(theta*) in (c_d,u_1). Then

    |f_d(x*)|=(2 sin theta*)^(-(d-1))/(2 cos(theta*/2)),
    |f_(d-1)(x*)|=(2 sin theta*)^(-(d-2))/(2 cos(theta*/2)).

For f_d the earlier-lobe maximum on [0,u_2] is at most (2 sin(2pi/(d-1)))^(-(d-1)); the first formula exceeds this because sin(2pi/(d-1))/sin theta* >= 2cos theta* > sqrt(2), with d-1>=4. For f_(d-1) on [0,u_2], its maximum is at most its largest internal critical value (2 sin(pi/(d-2)))^(-(d-2)): u_2 lies below its largest root c_d. Set l=d-2>=3. We need (sin(pi/l)/sin(pi/(l+3/2)))^l>2. When l>=4, integration of cotangent proves its log is at least

    (3/2) * l/(l+3/2) * ((pi/l)cot(pi/l))
      >= (3/2)*(8/11)*(pi/4) > 9/11 > log 2,

since x cot x decreases for 0<x<=pi/4 (differentiate and use sin(2x)<2x). For l=3 use sin(2pi/9)<2/3: otherwise the triple-angle expression 3s-4s^3 would be <=22/27<sqrt(3)/2, a contradiction. Then the ratio is >3sqrt(3)/4, whose cube exceeds 2. Thus x* simultaneously strictly dominates earlier lobes in both largest factors, and in all other factors by the previous monotonicity bound. For d=4 the earlier interval consists only of x=0, where f_d vanishes. For d=3 the interval below c_d=0 is empty.

It follows that the global maximum of the genuinely mixed product is not below c_d. At c_d, if an adjacent factor occurs the product is zero; otherwise a smaller factor has strictly positive logarithmic derivative while the largest factor has derivative zero, so the product's magnitude increases to the right. This includes d=3, where the smaller f_2 vanishes at 0. No factor has a root in (c_d,u_1). On that interval the log magnitude has strictly negative second derivative, the sum of -multiplicity/(x-root)^2 over the real roots. The product vanishes at u_1, so it has a unique interior maximum there, nondegenerate by the strict second derivative. All other positive-root intervals are separated from this maximum and have strictly smaller maxima. This proves the simultaneous-lobe theorem.

## 3. No fixed tail can cancel this saddle

A stronger fact is that the maximum c is not the root of any cycle polynomial f_l, however large l is. Suppose c=cot(pi k/q) for coprime k,q with 0<k/q<1/2. The algebraic expression i(zeta_q^k+1)/(zeta_q^k-1) has a conjugate +/-cot(pi/q) under an automorphism of Q(i,zeta_q), since the cyclotomic automorphism sending zeta_q^k to zeta_q extends to that Galois field. The derivative g_tau' has rational coefficients and vanishes at c, but g_tau(c)!=0. Hence at cot(pi/q) its derivative vanishes and it is not a root (use parity to remove the possible sign). If q>d, this point is above all real roots of g_tau, where the real-root product has positive derivative. If q=d, it is a root. Both are impossible, so q<=d-1, whence c<=cot(pi/(d-1))=c_d, another contradiction. This proves the assertion. The root 0 of an even cycle also cannot equal c>0.

In particular, for every fixed tail rho,

    R(x)=i^(-D0) T_rho(ix)

is nonzero at c. Unlike the pure-cycle saddle, no divided-difference argument is necessary for tail noncancellation.

## 4. Exact cut, heights, and denominator consequence

Let the distinct positive roots of g_tau be v_1>...>v_m>0, with multiplicities h_i, cumulative H_i=h_1+...+h_i, v_(m+1)=0. Here v_1=u_1 and H_1=h. Put E=#even parts of tau, e0=#even parts of rho. The polynomial P=product_i(1+v_i^2 z)^h_i has degree (D-E)/2. The cut contour for the coefficient a_j in Theorem A is valid for beta=beta_j>=0 because

    deg Q + beta deg P = j-(e0+2+E beta)/2 < j.

The outer circle therefore vanishes; small root indentations vanish since beta>=0. Just as in the pure-cycle note, the upper minus lower cut value after crossing i roots includes the factor 2i sin(pi H_i beta). Substitute z=-x^(-2), using Q(-x^-2)=2^D0 x^-D0 R(x), P(-x^-2)=(2^D/q0)x^-D g_tau(x). This gives the exact formula

    a_j = (-1)^(j+1) 2^(D0+1) (2^D/q0)^beta / pi
          * sum_i sin(pi H_i beta)
                   integral_[v_(i+1),v_i] x R(x) |g_tau(x)|^beta dx.

The first integral has a unique nondegenerate interior maximum A of |g_tau|, and its weight xR(x) is nonzero there by Section 3. A Taylor expansion at c (or a change of variable sqrt(A-|g_tau|)) yields a nonzero leading constant times A^beta /sqrt(beta). For rigor, a small fixed neighborhood has constant-sign weight, with magnitude bounded below, and on |x-c|<=beta^-1/2 the factor is bounded below by a positive constant times A^beta; outside the fixed neighborhood the factor is O(A_2^beta), A_2<A. Every other cut interval also has maximum strictly less than A. If h beta is nonintegral, |sin(pi h beta)|>=sin(pi/D)>0. Thus a_j!=0 for all sufficiently large such j.

The arithmetic and height arguments extend verbatim, but are included for clarity. For beta=a/D the denominator of binom(a/D,k) divides D^(2k): for primes not dividing D, progression a,a-D,...,a-(k-1)D supplies at least floor(k/p^t) factors at each prime power, canceling k!; for p|D, k v_p(D)+v_p(k!)<=2k v_p(D). Expand P^beta=sum_k binom(beta,k)(P-1)^k, with k<=j for coefficient j. The denominators of P coefficients divide q0. This proves K^j a_j integral, K=q0 D^2. On |z|=2^(-D-2), |P(z)-1|<1/4 using P(1)=2^D/q0, Q(1)=2^D0. Since beta<=j, Cauchy's estimate gives |K^j a_j|<=2^D0 (K 2^(D+3))^j.

In odd parity the actual moment is 2^(-D_lambda) sum_j q_j/(n-2j), where q_j=[z^j]Q Q_tau^b, and all denominators are positive odd. For p>D and n/3<p<=n there is only one possible denominator divisible by p, namely p=n-2j. In particular j<p. Since tau is genuinely mixed, D>=d, p is coprime to q0D. The exponent beta_j=b-p/D is congruent to b in the localization at p. All binomial denominators k!, k<=j, are units. Thus q_j = q0^b a_j mod p, and the denominator pole criterion follows. Further, h<D and gcd(p,D)=1, so h beta_j is nonintegral.

If J<=j<=log(n)/(2log C), the nonzero integer |B_j|<p for all large n, proving the logarithmic-window claim. For bounded-offset infinitely many b choose fixed j>=J with gcd(D,D0+2-2j)=1 (when D is even, eligibility requires D0 odd). Dirichlet's theorem in this residue class supplies infinitely many p avoiding B_j, with b=(p+2j-D0-2)/D eligible.

For the density-one statement use Chaohua Jia, "Almost all short intervals containing prime numbers", Acta Arithmetica 76 (1996), 21-84, DOI 10.4064/aa-76-1-21-84, theorem p.21 (same primary result inspected in the higher-cycle note). For small delta>0 and each A>0, almost all integer t in [Y,2Y] have >=0.005 t^(1/20+delta)/log t primes in (t,t+t^(1/20+delta)), with O(Y/log^A Y) exceptions. Choose alpha=1/20+delta<theta and H=ceil((3DX)^alpha)+2J+2. At b in [X,2X], take t=n-H; the resulting prime-rich interval lies in (n-H,n-2J]. Outside O(X/log^A X) exponents, there are Omega(H/log X) such primes. A bad pair (b,p) has j=(n-p)/2 in [J,H/2] and p|B_j. Each fixed j with h beta_j nonintegral has O((j+1)/log X) distinct such prime divisors by the height bound; each p determines at most one b. Summing yields O(H^2/log X) bad pairs. Thus at most O(H) prime-rich exponents can have all their primes bad. A surviving prime is larger than every denominator of any equal-mass profile whose cycle count exceeds r(lambda_b) by more than H. This proves Theorem A, including its uniformity over competitors.

For a pure block d^h, reduce to repetition of one d-cycle at exponent hb. The [pure-cycle proof](higher-cycle-diagonal-primes-agent26.md) applies for d>=5, and its even-d argument applies unchanged for d=4 (one positive cut, distinct critical values at +/-cot(pi/3), and the root-order contradiction for B=C(f)). For d=3 the only cut interval is [0,cot(pi/3)] with unique maximum of |f_3| at 0, f_3=(3x^2-1)/4. On that interval xR(x) has a nonzero constant-sign leading monomial at 0, giving a nonzero leading Laplace term from the endpoint, so again every sufficiently large nonintegral beta_j has a_j!=0. At eligible exponents beta is a half-integer for prime offsets. The height and prime count proof then applies to d=3,4 as well (alternatively the earlier all-exponent O(M^0.525) theorem for d=3,4 already suffices for Theorem B). The density-one exceptional bound transfers to the arithmetic progression hb, since h is fixed. A pure transposition block has P=1, and no such conclusion is asserted.

## 5. First differing multiplicity forces a nearly pure profile

We give a self-contained asymptotic lemma, weaker than A50's finer structural result but sufficient here. Let lambda,mu have equal mass M, with first differing length L fixed. Orient so m=c_L(lambda)-c_L(mu)>0, and put a=c_(L+1)(lambda)-c_(L+1)(mu). Then uniformly over all other multiplicities,

    I_0(lambda)-I_0(mu)
      = 2 sigma_L L! M^(-L-1) (m-(L+1)a/M+O_L((m+1)/M)),
    sigma_l=(-1)^(l+1).

Indeed set t=(1-y)/(1+y), P_lambda(t)=product_l(1+sigma_l t^l)^(c_l). The moment is exactly 2 integral_0^1 (1-t)(1+t)^(-M-3) P_lambda(t) dt. For 0<=t<=1/4, using log(1+u)=u+O(u^2),

    log P_lambda-log P_mu
       =sigma_L(m t^L-a t^(L+1))+O(m t^(2L)+M t^(L+2)).
    |log P_lambda|,|log P_mu| <= M t^2.

The exponential difference equals the log difference times the average of exp of the convex combinations of the two logs, differing from 1 by O(M t^2 exp(Mt^2)). Also replacing (1-t)(1+t)^(-M-3) by exp(-Mt) incurs an error bounded by C(t+Mt^2)exp(-c Mt) with an absolute c>0; the product with exp(Mt^2) is still exponentially decreasing in Mt (one may use log(1+t)>=t-t^2/2). Since |a|<=M, integrating the listed errors against such kernels yields O_L((m+1)M^(-L-2)); extend the leading integrals to infinity, giving h!/M^(h+1) for t^h. On [1/4,1], |P_lambda|,|P_mu| <=(1+t^2)^(M/2), so the ratio (sqrt(1+t^2)/(1+t))^M makes the entire tail exponentially small uniformly. This proves the lemma.

If the moments are equal, m<=1+O_L((m+1)/M), since (L+1)a<=M. For sufficiently large M this forces the positive integer m=1, and then a=M/(L+1)+O_L(1). Since c_(L+1)(lambda)<=M/(L+1) and c_(L+1)(mu)>=0, lambda has all but O_L(1) mass in cycles of length d=L+1, and mu has O_L(1) such cycles. The common counts below L and both counts at L are also bounded. This is an absolute bounded-tail conclusion, not just convergence of densities.

## 6. Synchronized affine rays

Let A(y)=T_tau(y), B(z)=T_upsilon(z), U(y)=yT_rho(y), V(z)=zT_sigma(z). Each A,B is a nonconstant polynomial with nonnegative coefficients, strictly increasing with positive derivative on (0,1], and A(1)=B(1)=1. (Nonnegative coefficients follow from the binomial formula for F_l.) Push the two measures U(y)dy,V(z)dz forward by A,B. Their densities are respectively

    W_A(s)=U(A^(-1)(s))/A'(A^(-1)(s)),
    W_B(s)=V(B^(-1)(s))/B'(B^(-1)(s)),

positive on the respective open supports (A(0),1), (B(0),1), zero outside, integrable, and real analytic in the open supports and in a neighborhood of 1. The odd moments at exponent k are exactly their Mellin moments integral s^k W(s)ds.

If the density difference is not identically zero near 1, the first nonzero Taylor coefficient there gives a constant sign and lower bound c(1-s)^m in a fixed neighborhood. Its integral against s^k has order at least k^(-m-1) (restrict 1-s to [1/(2k),1/k]); the complementary integral is bounded by an exponentially small multiple of the total variation. Consequently moments differ for every sufficiently large k. If the densities coincide near 1, they coincide throughout the common open support by real analyticity. If the lower endpoints differ, the extra interval has strictly positive or negative density difference and all moments differ. If they agree, the measures agree, and all moments agree. We have proved the identity principle: infinitely many equalities imply equality for all k.

Suppose two nonidentical rays have infinitely many equalities. At all sufficiently large k their first differing length L is fixed, because the multiplicity differences are affine in k. Orient the rays as in Section 5, where equality forces lambda_k nearly pure d=L+1 and c_d(mu_k)=O(1). Since the multiplicities are affine, the growth block tau must be purely d-cycles; upsilon contains no length <=d. (Counts below L coincide, their boundedness follows from the nearly pure conclusion, and the count difference at L is 1.) Their growth masses are equal and positive, so

    r(lambda_k)-r(mu_k) >= k mass(tau)/(d(d+1)) - O(1).

In particular mu_k has a linear cycle-count disadvantage, and its growth block has min length >=d+1>=4. By Theorem A and its pure-block extension, a density-one set of k has a surviving odd denominator prime of mu_k within O(M^theta) of its top denominator, for a fixed theta<1. That prime lies above every denominator of lambda_k for all large k in the set. This contradicts the identity principle, which forced equality at every k. Thus Theorem B's finiteness follows.

For the explicit cardinality bound, if the two densities are identical on their common support then either all moments agree (already excluded for nonidentical rays) or none do. Otherwise a density equality at s gives positive y,z with

    F(y,z)=A(y)-B(z)=0,
    G(y,z)=U(y)B'(z)-V(z)A'(y)=0.

The positive physical branch of F=0 over the common support is connected and smooth since A',B'>0. It belongs to one irreducible complex algebraic component K of F: it cannot pass from one distinct component to another because their intersection would give grad F=0. No repeated factor vanishes on the branch, for the same reason. If K divides G, the densities agree on the whole overlap, contrary to the current case. Bezout thus bounds the number of common-support zeros by deg F deg G <= max(D_tau,D_upsilon) max(D_rho+D_upsilon,D_sigma+D_tau). There is at most one further sign change at a lower endpoint. If an integrable signed density has t sign changes at distinct positive s_i and t+1 distinct vanishing Mellin moments at nonnegative integer k_i, choose a nonzero linear combination of the t+1 monomials s^k_i vanishing at all t change points. Any such combination has at most t positive zeros counting multiplicity: divide by the least power and apply Rolle inductively, with multiplicities. Therefore the prescribed zeros are simple, there are no other positive zeros, and its sign can be chosen to match that of the signed density. Its integral against the density is strictly positive, contradicting the vanishing moments. The number of equality exponents is at most t, proving the stated degree bound.

## 7. Extracting finite affine rays from bounded-length collisions

Assume for contradiction an unbounded sequence of distinct equal-mass odd collisions with all lengths <=B. Pass to a subsequence of fixed first differing L and fixed orientation. Section 5 forces lambda nearly pure d=L+1 with bounded tail; pass to a fixed tail, so every multiplicity of lambda is exactly rational affine in M.

We recall the exact normalized beta expansion, used in A48's fixed-minimum residue work. With P_lambda(t)=sum_h A_h t^h as above, odd parity gives A_(M-h)=-A_h. Substitute y=(1-t)/(1+t) in the full even integral of yT_lambda (or integrate (y+1) and (y-1) powers by beta integrals) to obtain

    J(lambda)=(M+1)(M+2) I_0(lambda)/(2M)
      =sum_(0<=h<M/2) A_h w_h(1/M),
    w_h(z)=h! z^h (1-2hz) product_(i=0)^(h-1)(1-i z)^(-1).

This is exact. The large-h remainder is uniform in the profile: let R=floor(M/2), q=floor(h/2). Then |A_h|<=sum_(i<=q) binom(R,i)<=(q+1)binom(R,q), since at most R cycles occur and any subset of mass h contains at most q of them. Also binom(M,h)>=binom(R,q)^2 by choosing q and h-q from the two complementary halves (when M is odd, the larger half has one extra element). Here h<M/2 ensures these choices are within the increasing binomial ranges, with the possible central pair equal. Since w_h(1/M)=(1-2h/M)/binom(M,h), the contribution from h>=2K+6 is O_K(M^2/binom(R,K+3))=O_K(M^(-K-1)). At fixed bounded h, terms corresponding to q indexed cycles have coefficient O(M^q) and w_h=O(M^-h). If the corresponding multiplicities are rational affine in M, their binomial polynomials have rational coefficients and permit a rational asymptotic expansion to any fixed order.

Inductively assume the mu counts of lengths <j are already exactly rational affine in M along the subsequence. To compare normalized moments through order M^(-(j-1)), the only dependence on an unknown count of length >=j is the leading j-cycle singleton term

    sigma_j j! (c_j(mu)/M) M^(-(j-1)).

For larger lengths, singleton contributions are O(M^-j); terms with q>=2 and any unknown length have h>=j+2(q-1), hence h-q>=j and are also O(M^-j). The bounded-h terms built from known counts and all lambda terms admit rational expansions; the uniform tail estimate just proved ensures their remainders are O(M^-j). Equality of moments forces all earlier coefficients to agree and then gives c_j(mu)=a_j M+O(1) for a rational a_j. If a_j=u/v in lowest terms, c_j(mu)-a_j M lies in (1/v) Z and is bounded, so pass to an infinite subsequence on which it is a fixed rational b_j. This makes the count exactly affine. Repeat finitely many times through j=B. There is no assumption of a simultaneous infinite extraction of infinitely many lengths.

Now all counts of both profiles are rational affine in M, with nonnegative slopes and weighted slope sum 1. Choose one residue class for M modulo a common denominator of all slopes, doubled to preserve parity, containing infinitely many sequence terms. Take a base M0 among these terms; for step W equal to that modulus, all increments W times the slopes are nonnegative integers, each block has mass W, and the number of even parts added is even. The base tails are valid odd profiles, and both rays contain the entire remaining subsequence. Their multiset functions are distinct, because the original sequence has distinct profiles. This contradicts Theorem B, proving the bounded-support assertion.

Finally fix a repeated mixed-block family lambda_b. In any infinite sequence of collisions its first differing length L is bounded by the largest length of lambda_b (if all counts through that length agreed, equal mass would forbid further parts of the competitor). Pass to fixed L and orientation. By Section 5 one of the two profiles must be nearly pure with bounded tail. The mixed growth family has two distinct linearly growing counts and cannot be nearly pure. Thus the competitor is nearly pure with bounded tail, so its support is bounded as well; Section 7 excludes the infinite sequence. For pure growth d with no d-1 in the tail, if lambda_b were the nearly pure side it would have to be pure growth at length L+1=d with a strictly positive count difference at L=d-1, impossible. Hence again the competitor is nearly pure and the support is bounded. This proves all of Theorem C.

## 8. Reproducible checks and limitations

- [Exact diagnostics](../sims/check_mixed_block_diagonals_agent26.py), blob fcc4356afe0b0e20b6f6fbb37ebd3470b740c34f, using the preceding [pure-cycle checker](../sims/check_diagonal_primes_agent26.py). PASS 298 ODE/scalar identities; 4,928 simultaneous rational lobe witnesses (d=4..80, 64 samples each; floating trigonometry proposes witnesses only, all strict inequalities evaluated as exact rational polynomial values); 76 mixed blocks, 34,264 height inequalities, 65,175 modular congruences, 10,147 exact rational denominator valuations. Zero nonintegral eligible diagonal zeros in the tested range is diagnostic, not asserted globally at small j. Saturation tests: 75,702 ordered profile pairs, 1,703 instances of the integer saturation identity.
- [Lean core](../sims/DesaiMixedBlockAgent26.lean), blob d0da15f366da30ff5a1d42d748c8c18f4b7d854d, Lean 4.36.0-rc2: all six printed principal declarations pass kernel with standard axioms only. General characteristic recurrence and cleared ODE, two infinite integer scalar inequalities, mass-saturation rigidity and quantitative pure-block count gap. No sorry or native_decide. One unused-variable warning. The real/complex analysis, asymptotic extraction, prime distribution, and Bezout arguments remain written mathematics; the Lean file is not a formalization of the full result.
- New structural finiteness, not a resolution of global odd K=3. In particular, bounded support B is fixed in Theorem C, and no effective uniform mass bound is claimed. The density-one theorem alone cannot rule out all sparse bad exponents against unbounded support; the affine-ray identity principle is essential. The remaining pure-growth near-pure family with a d-1 tail part against unbounded support, and sequences with growing first differing length, require further work. Independent review requested.
