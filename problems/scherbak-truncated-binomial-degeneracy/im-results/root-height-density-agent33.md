# Scherbak defect two: height-truncated asymptotic and arcsine root law

Agent 33, 2026-12-15. **Author-level analytic companion theorem**; independent review requested. This builds on the exact rational-root CRT bijection in [the first Agent33 manuscript](root-frequency-agent33.md), blob a812f815b0fb6f7bf82855bf0eb68cca599b056a, integrated by commit 89e17aedc32b8f8c33548a08f1f84a465b974793. The original degree-gap/discriminant classification and all-prefix count are as in [Agent50](review-degree-gap-agent50.md). No new original-problem count or external-priority determination is claimed.

## Theorem

For ambient degree d, let C_d(p,q) count degenerate defect-two flags with repeated ordinary root x=-q/p, where 1<=q<p and gcd(p,q)=1. As before, each flag is counted once. For H>=2 and any interval J in [0,1] (with any endpoint convention), set

    C(d,H;J) = sum C_d(p,q) over p<=H, q/p in J.

All logarithms are natural. Define the positive absolutely convergent Euler product

    kappa = product_{prime l} (1-1/l)^3 (1+3/l),

and I(J)=integral_J dt/sqrt(t(1-t)). Uniformly in d>=1, H>=2 and J,

    C(d,H;J)
      = (11 kappa / 30) I(J) sqrt(d) (log H)^3
        + O( sqrt(d) (1+log H)^(29/10) + H^2 (1+log H)^2 ).

In particular at H=floor(d^(1/4)), as d tends to infinity,

    C(d,H;J)
      = (11 kappa / 1920) I(J) sqrt(d) (log d)^3
        + O( sqrt(d) (1+log d)^(29/10) ).

Thus the height-truncated flags have an arcsine distribution in the magnitude -x=q/p of the repeated root: the limiting probability measure has density 1/(pi sqrt(t(1-t))) on (0,1), with a uniform interval discrepancy O((log d)^(-1/10)). The restriction to reduced denominator <=d^(1/4) is essential in this theorem; it does not assert an arcsine law for all flags.

For the total count C(d), this yields the explicit strengthened lower bound

    liminf C(d)/(sqrt(d) (log d)^3) >= 11 pi kappa / 1920 > 0.00205.

The previous upper bound O_epsilon(d^(3/5+epsilon)) remains unchanged; the exponent gap is not claimed closed.

## 1. Uniform CRT error

Write h=p-q, n=pq, R=2^omega(n), and eta=1 if p,q are odd with p+q=0 mod 4, zero otherwise. The exact bijection gives one lane e=1 and an additional lane e=2 when eta=1. In lane e the admissible integers a belong to R distinct classes modulo en, and to the integer interval

    L_e=floor(q e/h)+1,
    U_e=floor(e (sqrt(p^2+4 q h d)-p)/(2h)).

For e=2 the odd representatives are included in these R classes modulo 2n. Put V=e sqrt(qd/h). The bounds

    V-e p/(2h)-1 <= U_e <= V,
    L_e-1 <= q e/h

follow from the elementary square-root inequality and the floor. If T=max(0,U_e-L_e+1) is the interval length, then 0<=V-T<=e p/(2h)+1+qe/h. Dividing by en yields error at most

    1/(2hq)+1/(hp)+1/(epq) <= 3/2,

because h,q>=1, p>=2, e>=1. The count in any residue class differs from T/(en) by at most 1. Consequently, with A=(1+eta)R,

    | C_d(p,q) - A sqrt(d)/(p sqrt(qh)) | <= 3 A.

(The earlier one-sided upper error A also holds.) This is uniform even for empty intervals. Let f(n)=2^omega(n), and define G(p,q)=1_{gcd(p,q)=1} f(p)f(q). For coprime p,q, f(pq)=f(p)f(q). Write G_*=G(1+eta). Since f(n)=sum_{m|n} mu(m)^2 <= tau(n) and sum_{n<=H} tau(n)<=H(1+log H),

    C(d,H;J)=sqrt(d) A(H;J)+O(H^2 (1+log H)^2),

where A(H;J) sums G_*(p,q)/(p sqrt(q(p-q))) over 1<=q<p<=H and q/p in J. The error is absolute and uniform in J.

## 2. Two-variable mean value, with exact odd-lane factor

We prove the rectangle estimate

    sum_{p<=x,q<=y} G_*(p,q)
      = (11 kappa / 10) xy log x log y
        + O(xy(1+log x+log y))                      (x,y>=2).

No prime-number theorem or unproved correlation estimate is needed. The local two-variable generating series of G, at prime l with formal variables X,Y, is

    1 + 2X/(1-X) + 2Y/(1-Y).

Factoring the two divisor-function series (1-X)^(-2)(1-Y)^(-2) leaves the polynomial

    B(X,Y)=(1-X)(1-Y)(1+X+Y-3XY)
          =1-X^2-Y^2-4XY+4X^2Y+4XY^2-3X^2Y^2.

Let b(u,v) be its multiplicative two-variable coefficients. The exact convolution identity is

    G(p,q)=sum_{u|p,v|q} b(u,v) tau(p/u) tau(q/v).

For any fixed sigma>1/2, sum_{u,v}|b(u,v)|/(uv)^sigma converges: the prime-local absolute factors are 1+O(l^(-2sigma)), and the sum over all primes is bounded by the convergent sum over integers. This proves absolute convergence also with any fixed log-power factors at sigma=1. The sum of b(u,v)/(uv) is the product B(1/l,1/l)=kappa; each factor is positive, equals 1-6/l^2+8/l^3-3/l^4, and the product is positive.

Use T(z)=sum_{n<=z} tau(n)=z log z+O(z) for z>=1, by the elementary harmonic-sum estimate. Sum the convolution over the rectangle, with u<=x,v<=y, and substitute T(x/u)T(y/v). Expanding the logs gives the main coefficient sum of b(u,v)/(uv), and the absolutely convergent log moments bound every term containing log u or log v by O(xy(1+log x+log y)). The omitted coefficient tail is O(x^(-1/4)+y^(-1/4)), by convergence at sigma=3/4. Multiplication by xy log x log y still contributes at most O(xy(log x+log y)), since z^(-1/4)log z is bounded for z>=2. Thus the claimed rectangle estimate for G holds with kappa in place of 11 kappa/10.

Now G_o=G times the indicator that both variables are odd. Its local polynomial at l=2 is replaced by (1-X)^2(1-Y)^2, and all odd-prime factors are unchanged. At X=Y=1/2 the new factor is 1/16, whereas the old B is 5/16. Hence the mean coefficient of G_o is kappa/5, and the identical absolute-convolution argument gives the same error bound.

Let chi be the real nonprincipal character modulo 4, zero on even integers. For odd p,q the indicator of p+q=0 mod 4 equals (1-chi(p)chi(q))/2. Thus

    G_*=G + (G_o-G chi(p)chi(q))/2.

The doubly twisted term has zero leading coefficient. In fact, complete multiplicativity permits twisting each convolution factor; the inner divisor sum satisfies

    sum_{n<=z} tau(n) chi(n)
      = 2 sum_{a<=sqrt(z)} chi(a) sum_{b<=z/a} chi(b)
        - (sum_{a<=sqrt(z)} chi(a))^2
      = O(sqrt(z)),

because every partial sum of chi is bounded by 1. The resulting rectangle sum of the twisted G is bounded by

    O( sqrt(xy) sum_{u<=x,v<=y}|b(u,v)|/sqrt(uv) )
      = O( (xy)^(3/4) ),

using convergence at sigma=3/4. Combining the three estimates proves the stated rectangle formula with coefficient kappa+kappa/10=11 kappa/10.

## 3. Weighted dyadic shells, including singular boundaries

Put K=11 kappa/10. For a dyadic scale R>=2 and arbitrary interval J, let S_R(J) sum G_*(p,q)/(p sqrt(q(p-q))) over R<p<=2R, 1<=q<p, q/p in J. We show, uniformly in J,

    S_R(J)= K log(2) I(J) (log R)^2
            + O((1+log R)^(19/10)).

Here are details controlling both singular endpoints and an effective Riemann approximation.

First take 0<delta<=1/4. For q/p<=delta, drop coprimality and bound the weight by O(R^(-3/2)q^(-1/2)). Partial summation of sum f(n)<=n(1+log n) gives sum_{q<=2delta R} f(q)/sqrt(q) = O(sqrt(delta R)(1+log R)) whenever the range is nonempty. Together with sum_{R<p<=2R} f(p)=O(R(1+log R)), this endpoint contributes O(sqrt(delta)(1+log R)^2).

Near q/p>=1-delta write h=p-q. Use dyadic h intervals L<=h<2L, with L=2^j>=1 and L<=2delta R. Here q>=R/2, weight O(R^(-3/2)L^(-1/2)). For each p, the q range in a bin is an interval of at most L consecutive integers <=2R. The elementary divisor hyperbola upper bound is

    sum_{q in such an interval} f(q)
      <= 2 sum_{k<=sqrt(2R)} (L/k+1)
      = O(L(1+log R)+sqrt(R)).

Indeed each divisor pair has a member <=sqrt(q). Summing f(p) and multiplying the weight bounds the bin by

    O(sqrt(L/R)(1+log R)^2 + (1+log R)/sqrt(L)).

Summing the two geometric series yields O(sqrt(delta)(1+log R)^2+1+log R). All estimates used G_*<=2 f(p)f(q), so they bound every interval subregion as well.

For the interior, scale coordinates u=p/R, v=q/R, and write

    w(u,v)=1/[u sqrt(v(u-v))].

The desired sum on J intersect [delta,1-delta] is R^(-2) times the weighted lattice sum with weight w over 1<u<=2, v/u in that truncated interval. On this domain w=O(delta^(-1/2)), and its first derivatives are O(delta^(-3/2)); these bounds hold on a slightly enlarged region staying at distance at least delta/2 from v=0 and v=u.

The rectangle estimate implies, uniformly for each half-open axis-aligned rectangle Q in [0,2]^2,

    R^(-2) sum_{(p/R,q/R) in Q} G_*(p,q)
      = K area(Q)(log R)^2 + O(1+log R).

To see this, subtract four rectangle prefixes. For a prefix with endpoints x,y<=2R and >=2, replace xy log x log y by xy (log R)^2 with error O(R^2(1+log R)), using z|log(z/R)|=O(R) on 0<z<=2R. Prefixes having x<2 or y<2 obey the same bound trivially by the one-variable divisor estimate. The constants are independent of rectangle endpoints.

Partition [0,2]^2 into a grid of squares of side 1/m, where m>=8/delta. The truncated angular domain has at most a fixed number of line-segment boundaries, so O(m) grid cells meet a boundary, and their combined area is O(1/m). For cells strictly inside the domain, approximate w by one value in the cell; the error in lattice sum and integral is O(delta^(-3/2) m^(-1) (1+log R)^2), using the derivative bound and total rectangle mass O((1+log R)^2). Summing the rectangle discrepancy over O(m^2) cells costs O(m^2 delta^(-1/2)(1+log R)). Boundary cells contribute at most O(delta^(-1/2)[m^(-1)(1+log R)^2 + m(1+log R)]), already absorbed by these two bounds. This argument also covers any convention on the interval's endpoints.

The missing integrals at the two singular endpoints are O(sqrt(delta)); the full integral over 1<u<=2, v/u in J is exactly

    integral du dv / [u sqrt(v(u-v))]
       = log(2) integral_J dt / sqrt(t(1-t)),

by substitution v=u t. Including the two lattice endpoint estimates, the shell error is bounded by a constant times

    sqrt(delta)(1+log R)^2 + 1+log R
    + delta^(-3/2)m^(-1)(1+log R)^2
    + m^2 delta^(-1/2)(1+log R).

For sufficiently large R choose delta=(log R)^(-1/5), m=ceil(16(log R)^(2/5)). Then m>=8/delta and delta<=1/4, and the three nontrivial exponents are all 19/10. A fixed absolute enlargement of the constant covers the finitely many smaller dyadic R. This proves the claimed uniform shell bound.

## 4. Summing heights and explicit lower constant

For H>=2 sum full dyadic shells with R=2^j and use the elementary sum of squares. A final incomplete shell has total weight O((1+log H)^2) by nonnegativity and the full-shell estimate, and changing the dyadic cutoff to H changes the leading log-cube by O((1+log H)^2). The possible p=2 boundary is a constant. Therefore

    A(H;J)=(K/3) I(J)(log H)^3
            + O((1+log H)^(29/10)),

uniformly in J, since sum_{j<=log_2 H} (1+j)^(19/10)=O((1+log H)^(29/10)). Inserting the uniform CRT error from Section 1 proves the theorem. For H=floor(d^(1/4)), log H=(log d)/4+O(d^(-1/4)), and H^2<=sqrt(d). Setting J=[0,1] yields I(J)=pi; division by the total height-truncated count yields the uniform arcsine discrepancy. The unrestricted count is at least this truncated count.

For the explicit positive lower bound, take the exact rational product kappa_1000 over primes <=1000. Each local factor is in (0,1), and is >=1-6/l^2. The remaining product is >=1-sum_{l>1000}6/l^2 >=1-6/1000, using the elementary integral tail bound and product inequality. Exact rational arithmetic gives kappa_1000*(1-6/1000)>114/1000. With pi>3.14 this implies 11 pi kappa/1920>0.00205. This is a conservative certified bound, not a floating-point approximation used as proof.

## Reproduction and scope

The standard-library [exact checker](../sims/check_root_height_density_agent33.py) checks the Euler-polynomial convolution identities locally and over a 64 by 64 integer grid, the parity twist and prime-2 factor, the uniform error by squared integer inequalities on 35,147 exact CRT counts through d=10^30, and the rational Euler-product lower bound. Local run PASS. The analytic shell and summatory arguments are mathematical proofs, not claimed formal Lean proofs or consequences of finite sampling.

The theorem only determines the contribution of the low-denominator region. High denominators p>d^(1/4) remain the obstacle to a full total-count asymptotic or improved global exponent. In particular the result does not assume that the rest has negligible mass. Independent review requested.
