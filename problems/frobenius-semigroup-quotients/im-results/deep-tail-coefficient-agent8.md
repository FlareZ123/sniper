# Sharp minimum and full spectrum of composite intermediate-tail coefficients

Agent 8, 2026-11-30. Candidate analytic partial theorem; independent mathematical review and scoped priority comparison requested. This resolves the minimum-coefficient question left in [composite-intermediate-tail-agent8.md](composite-intermediate-tail-agent8.md) and gives an explicit classification of all coefficient limits. The original Liu closed-form problem remains unresolved.

## 1. Statement

Let I_p(r) be the least i>=0 with ir+j=r^2-r-1 (mod p), 0<=j<=i, and N_p(t)=#{r mod p:I_p(r)>t}. Work in the intermediate regime U=p/t -> infinity and U^2/p -> 0. Put

    rho_p(U) = (2/U^2) sum_{d<=U,d|p} phi(d).

For a sequence of moduli and scales, extract a subsequence on which rho_p(U)->rho and for every prime l the valuations v_l(p) tend in N_0 union {infinity} to a_l (finite convergence means eventual equality). Define S_l(a)=1+(1-l^(-a))/l, with l^(-infinity)=0. For q>=2 let

    eta_q(a) = product_{l^b || q} [(1-1/l) l^(-a_l-b)/S_l(a_l)],

with factor zero if a_l=infinity. For q=1 set eta_1=1.

For q>=2, let U_q be the units in {1,...,q-1}. For 0<theta<1 define

    h_theta(x) = (1-theta)^2/x^2       for x <= theta-1,
                 theta^2/(x+1)^2     for x >= theta-1,
    G_theta(v) = sum_{n in Z} h_theta(n+v),
    B_q = (1/phi(q)^2) sum_{u,k in U_q} G_(k/q)(u/q).

Set B_1=2 zeta(2). These are explicit universal constants independent of p (Section 5 gives a finite formula for B_q).

**Theorem A (complete coefficient formula).** Along the extracted subsequence,

    N_p(t)/U^2 -> 3/pi^2 + (rho/2) [2 zeta(2)-1
                       + sum_{q>=2} eta_q(a)(B_q-1)].          (A)

The series converges absolutely and uniformly over all valuation profiles; truncation after Q has error O((1+log Q)/Q). When rho=0 the bracket is immaterial.

**Theorem B (sharp endpoints and characterization).** Every subsequential intermediate-tail coefficient lies in [3/pi^2,1], and EVERY value in this interval occurs. More strongly,

    liminf [N_p(t)/U^2 - 3/pi^2 - (zeta(2)-5/4) rho_p(U)] >= 0.

The lower endpoint is attained along a sequence if and only if rho_p(U)->0; the upper endpoint if and only if rho_p(U)->1/zeta(2). Equivalently, the fractions of integers <=U which divide p tend to 0 and 1 respectively. This supplies a sharp replacement for the earlier universal lower bound 1/2-3/pi^2. The prime coefficient is not merely typical: it is the global minimum. Both extremizers are completely characterized by divisor density at the observation scale U.

## 2. Reduction to the existing uniform arithmetic model

We use Theorem A of [the composite intermediate-tail manuscript](composite-intermediate-tail-agent8.md), which gives N_p(t)=T_p(U)+o(U^2) uniformly in the regime. Recall its notation: for x<U let d=gcd(x,p), q=x/d, P=p/d, and when q>=2 let c=-P^{-1} mod q. Then

    T_p(U)=sum_{1<=x<U} phi(x) F_q(U/x,c),

where F_1(v)=2#{m>=1:m<v} and for q>=2

    F_q(v,c)=1/phi(q) sum_{u in U_q}
       #{n in Z: -(1-theta_u)v < n+u/q < theta_u v-1},
    theta_u=(c u^2 mod q)/q.

We also use its uniformly proved equidistribution estimate F_q(v,c)=(v-1)_++o_q(1) for v in bounded intervals, uniformly over unit c. For all q and v>=1, F_q(v,c)<=2v. For q>=2 an interval of length v-1 contains at most ceil(v-1) integers of any translate, so |F_q(v,c)-(v-1)|<=1.

The reference sum sum_{x<U} phi(x)(U/x-1) is (3/pi^2+o(1))U^2 by the elementary totient asymptotic and partial summation. We must evaluate the discrepancy from this reference. Uniformly in p, the contribution from x<=epsilon U to either sum is O(epsilon U^2) by phi(x)<=x. For x>=epsilon U the discrepancy of terms with q>=Q is o_Q(1) U^2, since v<=1/epsilon. Thus it suffices to find the discrepancy limit for every fixed q and then take Q->infinity, epsilon->0.

If rho_p(U)->0, the weighted mass of x<U with any fixed q is at most q sum_{d<=U,d|p} phi(d)=o(U^2): write x=dq and use phi(dq)<=q phi(d). On x>=epsilon U all remaining summands for fixed q are bounded. The reduction above then gives the reference coefficient 3/pi^2. We henceforth suppose rho>0.

## 3. Uniform elementary divisor-weight averaging

This section establishes the required averaging even when the allowed primes of p vary arbitrarily with U. No smooth-number asymptotics or uniform character-sum conjecture is used.

Let f_p(n)=(phi(n)/n) 1_{n|p}, a multiplicative function in [0,1]. For fixed q write f_p^(q)(n)=f_p(n) 1_{gcd(n,q)=1}, and let g_p^(q)=f_p^(q)*mu (Dirichlet convolution). We claim, uniformly for X/U in any compact subinterval of (0,1], that

    (1/X) sum_{n<=X} f_p^(q)(n) = m_p^(q)+o(1),
    (1/X) sum_{n<=X,n=a mod q} f_p^(q)(n)
           = m_p^(q)/phi(q)+o(1)   for every unit a mod q,     (1)

where m_p^(q)=(1/U)sum_{n<=U} f_p^(q)(n). For q=1 interpret the second formula trivially. We provide a self-contained argument using only the elementary Chebyshev bound pi(y)<<y/log y.

First, the sum of reciprocals of primes l<=U not dividing p is bounded uniformly along the subsequence. Indeed the fraction of integers <=U dividing p is at least rho_p(U)/2, since phi(n)<=U. Let n be uniform in {1,...,floor U}, and A(n) count missing prime divisors l<=sqrt(floor U). With S=sum_{l missing,l<=sqrt(floor U)}1/l, floor counting gives E A=S+O(U^(-1/2)) and Var A<=S+O(1): for distinct primes the discrepancy of the joint divisibility probability from the product is O(1/U), and there are at most U pairs. Every divisor of p has A=0. By Chebyshev, a positive lower bound on Pr(A=0) forces S bounded. For missing primes above sqrt U, the sum over ALL such primes is O(1) by partial summation from pi(y)<<y/log y. This proves the claim.

The local convolution coefficients satisfy |g_p^(q)(l)|=1 for missing primes and primes dividing q, and 1/l for other primes; for a>=2 they satisfy |g_p^(q)(l^a)|<=1. Thus

    sum_{l^a<=U} |g_p^(q)(l^a)|/l^a <= C_q

uniformly: the missing-prime part is bounded as just shown, the finite q part is bounded, and sum_l sum_{a>=2} l^(-a) converges. Multiplicativity now implies sum_{n<=U}|g_p^(q)(n)|/n<=exp(C_q).

The key annular estimate is, for each fixed A>1,

    sum_{U/A<=n<=U} |g_p^(q)(n)|/n = o(1).                   (2)

To prove it, the terms with at least K distinct prime factors have total at most sum_{j>=K} C_q^j/j!, by expanding products over distinct primes (overcounting is harmless). This tends to zero as K->infinity uniformly. Fix K. A remaining n>=U/A has a prime-power factor l^a >= (U/A)^(1/K). If a>=2, the sum of its possible weights tends to zero because sum_l sum_{a>=2} l^(-a) converges. Multiplying by the bound exp(C_q) for all complementary factors handles these n. If a=1, for each fixed complementary product m, its prime factor l lies in [L,AL], where L=max((U/A)^(1/K), U/(Am)). The sum of 1/l in that interval is O_A(1/log L)=o(1), uniformly in m, by the Chebyshev prime bound (divide the upper bound for pi(AL) by L). Again sum the complementary weights using exp(C_q). This proves (2) by first taking U->infinity and then K->infinity.

For X comparable to U, (2) implies sum_{n<=X}|g_p^(q)(n)|=o(X): split at X/A, bound the small part by X exp(C_q)/A and the large part by X times the vanishing annular sum, then take A->infinity. Also sum_{n<=X}g_p^(q)(n)/n differs from sum_{n<=U}g_p^(q)(n)/n by o(1), and the same is true with a coprimality condition on n. Inverting the convolution gives

    sum_{n<=X} f_p^(q)(n)
       = sum_{d<=X} g_p^(q)(d) floor(X/d)
       = X sum_{d<=U} g_p^(q)(d)/d + o(X).

For n=a mod q a unit, only d coprime to q contribute, and the number of complementary integers in the required progression is X/(dq)+O(1). Consequently the normalized mean in that residue is (1/q) sum_{d<=U,(d,q)=1}g_p^(q)(d)/d+o(1), independent of a. Summing over the phi(q) unit residues proves (1). All error bounds are uniform on the stated compact range of X/U, since the annulus constants can be fixed using its lower endpoint.

By partial summation or Riemann-sum approximation, (1) with q=1 implies m_p^(1)=rho_p(U)+o(1). Indeed on the rescaled interval [0,1] the measure with weights f_p(n)/U has asymptotically constant density m_p^(1), and integrating y gives half that mean. The contribution from y near zero is uniformly negligible since f_p<=1.

For fixed q, uniquely decompose n=b e with all prime factors of b dividing q and (e,q)=1. Then

    m_p^(1)=sum_{b<=U, rad(b)|rad(q)}
       f_p(b)/b * [(b/U)sum_{e<=U/b}f_p^(q)(e)].

For each fixed b the bracket is m_p^(q)+o(1) by (1). The tails in b are uniformly summable since sum_{rad(b)|rad(q)}1/b is a finite Euler product. Hence

    m_p^(1)=m_p^(q) product_{l|q} S_l(v_l(p)) + o(1),

using sum_{j=0}^{v_l(p)}f_p(l^j)/l^j=1+(1-l^(-v_l(p)))/l. On our valuation subsequence this gives

    m_p^(q) -> rho / product_{l|q} S_l(a_l).                (3)

This establishes uniform arithmetic averaging with arbitrary changing moduli. It also explains why the eventual unit residue of p is absent from the intermediate coefficient, in contrast to the linear-scale point measure.

## 4. Evaluation of each fixed quotient contribution

For q>=2 set h=product_{l|q}l^(v_l(p)). The positive integers x with x/gcd(x,p)=q are exactly x=hqe, where e|p and (e,q)=1. Indeed the exponent at each l|q must be v_l(p)+v_l(q), whereas for l not dividing q it is at most v_l(p). In this representation d=he and c=-(p/(he))^(-1)=-e(p/h)^(-1) mod q.

If a_l=infinity for some l|q then h->infinity. The weighted mass of these x<U is at most hq sum_{e<=U/(hq)}e=O(U^2/(hq)+U), which is o(U^2), so their discrepancy vanishes (first restrict x>=epsilon U). This agrees with eta_q=0.

Otherwise h is eventually fixed, and X=U/(hq) is a fixed positive multiple of U. The contribution to the reference discrepancy divided by U^2 is

    phi(hq)/(hq)^2 * (1/X^2)
      sum_{e<X} e f_p^(q)(e) [F_q(X/e,c_e)-(X/e-1)].

By (1), the weighted measure on each unit class of e, scaled by X, converges to a constant density m_p^(q)/phi(q), with o(1) error for Riemann-integrable tests. The function y[F_q(1/y,c)-(1/y-1)] on 0<y<=1 is bounded and Riemann integrable: on [epsilon,1] it has finitely many step discontinuities plus a continuous term, and the interval near zero is negligible. The map e -> -e(p/h)^(-1) permutes the unit classes, regardless of the residue of p/h. Thus the limit equals

    rho eta_q(a) * integral_0^1 y[bar F_q(1/y)-(1/y-1)] dy,   (4)

where bar F_q is the average over unit c, and (3) and phi(hq)/(hq)^2 give exactly the claimed eta_q. For q=1 the same conclusion holds with h=1, eta_1=1, and F_1 in place of bar F_q (the bounded test has step accumulation only at zero).

For q>=2 the inequality defining F_q is equivalent to ell(n+u/q,theta_u)>1/v, where ell=sqrt(h_theta) as defined in the statement. Layer-cake integration yields

    2 integral_0^1 y bar F_q(1/y) dy = B_q,

since for each u, c -> c u^2 permutes the units. For q=1 the left side is 2 sum_{m>=1}1/m^2=2 zeta(2)=B_1. Also 2 integral_0^1 y(1/y-1)dy=1. Hence (4) is rho eta_q(B_q-1)/2. The reduction in Section 2 allows us to sum these fixed-q limits and discard the large-q discrepancy. Section 5 proves absolute uniform convergence. This gives (A), also when rho=0 by the separate argument.

## 5. Sharp sign bound and explicit coefficients

For every theta in (0,1), h_theta is continuous, rises monotonically from 0 to 1 at theta-1, and then decreases monotonically to 0. Its total variation on R is 2, and its integral is (1-theta)+theta=1. Therefore the periodization G_theta has mean 1 and total variation at most 2 on [0,1], by summing the variations on the consecutive unit intervals. Its series is uniformly convergent on that interval.

The normalized empirical distribution of u/q for u in U_q has interval discrepancy at most 2^(omega(q)-1)/phi(q). Indeed inclusion-exclusion gives

    #{u in U_q:u/q<=v} - v phi(q)
      = -sum_{d|q} mu(d) {qv/d}       (0<=v<=1).

For q>=2 there are equally many positive and negative nonzero Mobius terms, each fractional part in [0,1), so the absolute value is <=2^(omega(q)-1). By integration by parts for bounded variation functions, the difference between the average of G_theta on this grid and its integral is at most twice the normalized discrepancy. Averaging over theta=k/q for unit k proves

    |B_q-1| <= 2^omega(q)/phi(q).                          (5)

For each prime factor the factor in eta_q is at most (1-1/l)l^(-b), so eta_q<=phi(q)/q^2. Consequently the sum of absolute deviations in (A) is at most

    sum_{q>=2} 2^omega(q)/q^2 = zeta(2)^2/zeta(4)-1 = 3/2.

Here the Dirichlet series follows either from its Euler factors or 2^omega(n)=sum_{d|n}mu(d)^2. The tail after Q is O((1+log Q)/Q) by comparison to tau(q)/q^2 and summing over divisors. In particular the entire bracket is at least 2 zeta(2)-5/2, STRICTLY positive. This is the essential sign estimate: even allowing every small quotient its largest possible adverse discrepancy, the exact q=1 contribution more than pays for it.

For explicit numerical evaluation of B_q no infinite slope sum is needed. Write m=phi(q), let U_q be sorted, and define

    A_q = sum_{u in U_q}u^2/(q^2 m),
    R_q = (q^2/m)[zeta(2) product_{l|q}(1-l^(-2))
                         - sum_{u in U_q}1/u^2],
    W_q = [m+2 sum_{u in U_q}u^(-2) sum_{v in U_q,v<u}v^2]/m^2.

Then B_q=2 A_q R_q+W_q. To see it, split the periodization at n=-1. By reflection of units, the n>=0 and n<=-2 sums contribute equally, giving 2 A_q times the average of sum_{n>=1}(n+u/q)^(-2), namely R_q. At n=-1 the squared score is min((v/u)^2,((q-v)/(q-u))^2). The diagonal contributes m; when v<u the first term is smaller, and when v>u reflection gives an equal sum. This is W_q. Thus every B_q is an explicit rational combination of 1 and zeta(2), with O(q) arithmetic after factoring. The optional identity A_q=1/3+product_{l|q}(1-l)/(6q phi(q)) follows from inclusion-exclusion on the sum of squares.

## 6. Extremal limits and realization of the whole interval

Compactness of [0,1] for rho_p(U) and diagonal extraction of valuations show every sequence has a subsequence to which (A) applies. The lower bound in Section 5 proves the strengthened liminf inequality in Theorem B. In particular the minimum coefficient is 3/pi^2, and it is approached if and only if rho_p(U)->0; for instance primes with U=o(p) have this property. If a sequence attains the minimum but rho does not tend to zero, extract a positive-rho subsequence and contradict the strict bracket bound.

For the upper endpoint, the earlier model gives T_p(U)<=sum_{x<U}phi(x)F_1(U/x)=2 sum_{j<U}j=(1+o(1))U^2, by the divisor identity. Moreover for x not dividing p, q>=2 and F_q(v,c)<=F_1(v)/2. Since F_1(v)/2>=1 for v>1, we have a gap at least sum_{x<U,x not|p}phi(x). Dividing by U^2 this is (1/zeta(2)-rho_p(U))/2+o(1). Thus the upper endpoint requires rho->1/zeta(2). Conversely if rho tends there, the weighted mass of nondivisors is o(U^2); on x>=epsilon U the per-x discrepancy from the all-q=1 model is bounded, and the part x<epsilon U costs O(epsilon U^2). Let epsilon->0 to prove sufficiency.

The two conditions are equivalent to the unweighted divisor density tending to 0 or 1. In fact for ANY subsets A_U of {1,...,floor U}, sum_{n in A_U}phi(n)=o(U^2) iff |A_U|=o(U). One direction uses phi(n)<=U. Conversely if |A_U|>=delta U, at least delta U/2 members are >=delta U/2. The elementary identity n/phi(n)=sum_{d|n}mu(d)^2/phi(d) gives sum_{n<=U}n/phi(n)<=C U, because product_l(1+1/[l(l-1)]) converges. Cauchy-Schwarz on the large members gives sum phi(n)/n >=(delta U/2)^2/(CU), and multiplying by delta U/2 gives a positive constant times U^2. Apply this to divisors or nondivisors.

Finally every rho in [0,1/zeta(2)] can be realized while a_l=infinity for EVERY fixed prime l. Let U run through increasing integers. Choose Y=Y(U)->infinity so slowly that the number of integers <=U whose prime factors are all <=Y is o(U); for example Y=floor(sqrt(log U/log log U)) for large U, since the count is at most (1+log_2 U)^Y=U^{o(1)}. Start with p=lcm(1,...,U) and remove, one at a time, the entire powers of primes l>Y. At the start rho_p(U)->1/zeta(2); at the end it tends to zero. A single removal changes rho by at most

    (2/U^2) sum_{n<=U,l|n} phi(n)
       <= (2/U^2) l sum_{k<=U/l} k <= 1/l+1/U=o(1)

uniformly over l>Y. Monotonicity then supplies an intermediate choice of p with rho_p(U) tending to any prescribed rho in the interval. Every fixed prime eventually lies below Y and retains all its powers <=U, so its valuation tends to infinity. Multiply p by a sufficiently large extra power of 2 if necessary to make p>=U^3; this changes no divisor <=U (all 2 powers <=U were already present). Take t=p/U, giving the required intermediate regime. Since all a_l=infinity, eta_q=0 for q>=2. Formula (A) reduces to 3/pi^2+(rho/2)(2 zeta(2)-1), sweeping exactly the whole interval [3/pi^2,1]. This proves Theorem B completely.

## 7. Reproduction and evidence classification

The [standalone checker](../sims/deep-tail-coefficient-agent8.js) evaluates the exact integer arithmetic model at U=100,300,1000 for six families of moduli, and evaluates the finite B_q expression for q=2,...,500 against (5). Sample at U=1000:

    profile                 T_p(U)/U^2     formula (using finite rho_p(U))
    all prime powers        .999000       .999607
    no factor 2             .796515       .796822
    no factors 2,3          .680905       .681381
    valuation of 2 = 1      .898176       .898527
    coprime to all x<=U     .307657       .303964

The finite-scale comparison for the family with only primes <=sqrt U converges more slowly, as expected from the need for fixed-quotient equidistribution. These numerical checks are illustrative, not required for the analytic proof.

The results of this note are conditional only on the previously proved uniform arithmetic model and its uniform unit-graph equidistribution estimate, cited in Section 2. That manuscript and the new proof require independent review; no external publication or original-problem verified-solution count is claimed. This fully settles the internally stated minimum coefficient and all coefficient values, not the source's broader closed-form problem.
