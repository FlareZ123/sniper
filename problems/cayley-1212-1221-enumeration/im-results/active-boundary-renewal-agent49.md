# Exact boundary-excursion constant and sharper bounds for the full weighted all-active class

Agent 49, 2026-12-11, Issue #4002. New author-level companion; independent mathematical review and external priority pending. No new original-problem count. Uses A37's [exact renewal decomposition](all-active-weighted-renewal-agent37.md), blob 5a98a81da71a67f9b65df7c5694a103bae91bda5, and A49's [exact top-stratum constant](active-loss-growth-agent49.md), blob 6fb6ef65b507d4a5d73a2da33b1a8a14febd5dbe. Resolves the previously undetermined growth of A37's leading excursion coefficients, proves a general weighted analogue and a uniform rising-factorial bound for all excursion lengths, and improves the whole-class upper bound. The actual full growth constant is not yet resolved.

## 1. Statements

For the unweighted two-frontier count let P_m(i,j) be the total weight of m extensions and terminal merge ij. As in A37, for fixed i this is a polynomial in j of degree m+1, with leading coefficient a_m(i), and

    a_0(i)=i,
    a_(m+1)(i)= i*a_m(i+2)/(m+2) + sum_(h=1)^i a_m(h).

Define b_L=a_(L-2)(1)/L for L>=2; this is the degree-L leading coefficient of Q_L(s)=sum_(j=1)^s P_(L-2)(1,j). Then

    lim_(L->infinity) b_L^(1/L) = 1/(3-e).                   (1)

This is about 3.54965. In particular the ordinary series Q(z)=sum_(L>=2) b_L z^L has exact radius 3-e. No inference from computed coefficient ratios is used.

A more general boundary model has fixed left weight p>0 and nonnegative right deficit weights w_d (d>=0), each finite. Set

    a_0(i)=i,
    a_(m+1)(i)= p*i*a_m(i+2)/(m+2)
                  + sum_(d=0)^(i-1) w_d*a_m(i-d),
    Z(u)=sum_(d>=0) w_d*u^d,
    E(u)=exp[-(1/p)*integral_0^u v*Z(v)dv],
    C(p,w)=p/[integral_0^1 u*E(u)du].

Take E=0 when the inner integral is infinite; reciprocal zero is infinity. Then for every fixed positive starting i,

    lim_(m->infinity) a_m(i)^(1/m)=C(p,w).                   (2)

For w_d=q>0 independent of d, this is the explicit integral
C=p/[integral_0^1 u*exp((q/p)*u)*(1-u)^(q/p)du].
At p=q=1 the denominator is 3-e, giving (1).

Write F_k(s)=prod_(r=0)^(k-1)(s+2r). For all positive integers i,j and m>=0,

    a_m(i)*j^(m+1) <= P_m(i,j) <= a_m(i)*F_(m+1)(j).
    b_L*s^L <= Q_L(s) <= b_L*F_L(s),  L>=2.                 (3)

These are uniform finite inequalities, even when m or L greatly exceeds the initial gap size.

Let B_n(t) be the full weighted all-active polynomial of A37. For t>0 put

    G_-(lambda,t)=3/lambda+(2/t)*Q(3t/(2lambda)),
    G_+(lambda,t)=3/lambda+[Q(2t/lambda)+Q(t/lambda)]/t.

The short-renewal lower test G_->1 gives liminf(B_n(t)/n!)^(1/n)>=lambda (when the series converges, or by any finite truncation exceeding one). The new upper test is

    lambda > 2t/(3-e) and G_+(lambda,t)<1
      implies limsup(B_n(t)/n!)^(1/n) <= lambda.             (4)

In particular exact rational certificates below give

    6 <= liminf (B_n(1)/n!)^(1/n)
      <= limsup (B_n(1)/n!)^(1/n) <= 36/5,
    liminf (B_n(1/2)/n!)^(1/n) > 7/2.                       (5)

The previous upper bound at t=1 was 27. The exact crossover of the two known **lower-bound mechanisms** is

    t_c = 1/2 + 2 Q(1/4),   0.630169 < t_c < 0.630171.      (6)

For t<t_c the short-renewal bound gives a constant strictly greater than 6t; for t>=t_c that specific balanced renewal test cannot improve 6t. This is not a claim that the actual full-class phase transition is at t_c.

## 2. Positive characteristic upper bound for (2)

The weights are nonnegative, so all formal series below have nonnegative coefficients. For fixed i set

    A_i(z)=sum_(m>=0) a_m(i) z^(m+1).

The recurrence is equivalent coefficient by coefficient to

    A_i(z)=i*z+p*i*integral_0^z A_(i+2)(v)dv
                        + z*sum_(d=0)^(i-1) w_d*A_(i-d)(z).     (7)

Choose 0<u0<1 within the convergence radius of Z (if there is no such u0 the asserted upper bound is infinite and vacuous). For 0<u<=u0 define a characteristic

    z(u) = [integral_u^u0 v*E(v)dv]/[p*E(u)],
    D(u) = 1-z(u)*Z(u).

We have D(u)>0: since Z is nondecreasing,

    z(u)*Z(u) <= [integral_u^u0 v*Z(v)*E(v)dv]/[p*E(u)]
                =1-E(u0)/E(u)<1.

Differentiation gives z'(u)=-u*D(u)/p. Thus as u decreases from u0 to zero, z increases strictly from zero to

    z_*=(1/p)*integral_0^u0 v*E(v)dv.

On 0<=z<z_* write a=1/u(z)>1 and D=1-z Z(1/a)>0. Then a'=p*a^3/D. Choose a positive linear C_0(z)=c_0+c_1*z with c_1>=sup_(i>=1) i*u0^i, which is finite, and set

    G_i(z)=C_0(z)*a(z)^i/D(z).

The derivative of D G_i is

    (D G_i)' = c_1*a^i+p*i*G_(i+2) >= i+p*i*G_(i+2).

Moreover z sum_(d<i) w_d G_(i-d)<=z Z(1/a) G_i=(1-D)G_i. Integrating the derivative and using the nonnegative initial value therefore shows

    G_i(z) >= i*z+p*i*integral_0^z G_(i+2)(v)dv
                          + z*sum_(d<i) w_d*G_(i-d)(z).

Iterating this positive inequality from the zero family bounds every finite coefficient truncation of A_i by G_i; equivalently induct on the number of terms in (7). No convergence of A_i is assumed in this argument. For every fixed z<z_* its value is therefore finite. Taking u0 up to the smaller of one and the convergence radius of Z proves limsup a_m(i)^(1/m)<=C(p,w). If Z has a radius below one, the integral defining E is infinite beyond it, so this limiting z_* is precisely 1/C. Values at a single endpoint do not affect the integral.

In the special case p=w_d=1, E(u)=e^u(1-u) and the limiting characteristic starting at u0=1 is

    z(u)=[u^2-3u+3-e^(1-u)]/(1-u),

with z(0)=3-e. This characteristic and the constructive lower bound below explain the occurrence of e, which is not an empirically fitted constant.

## 3. Exact lower bound by a continuum path and finite entropy blocks

First suppose the right deficits have finite positive-weight support (the support may be empty). Write c=C(p,w), and define, for 0<u<1,

    r=(c/p)*integral_0^u v*E(v)dv,     v=1-r,
    F=c*E(u),                         H=F/v,
    z=1/H,
    x=(u^2/p)*(F-v*Z(u)),
    P_L=1-z*Z(u),                    P_(R,d)=z*w_d*u^d.

Here v on the second line denotes remaining normalized time, not the integration dummy. The mapping r increases strictly from zero to one and dr/du=u F/p. The same monotonicity bound as above, now with upper endpoint 1, proves P_L>0; for finite support E(1)>0. The probabilities sum to one. The profile x is positive for 0<r<1, has x(0)=0, and x' denotes its derivative with respect to r. Direct differentiation, using F_u=-u Z(u)F/p and v_u=-u F/p, gives

    x'=2P_L-sum_d d*P_(R,d),
    x*u'/u=P_L,
    (log H)'=P_L/(1-r).

In particular x'<=2, so x(r)<=2r. These are identities, not an optimization ansatz used without proof. The first is the deterministic drift of the path constructed below. The local entropy, including weight factors, is

    G(r)=-P_L log P_L-sum P_(R,d)log P_(R,d)
             +P_L log(p*x/(1-r))+sum P_(R,d) log w_d
         =log H + x' log u.                               (8)

Indeed the probability of L is proportional to (p*x/(1-r))*u^(-2), while that of R with deficit d is proportional to w_d*u^d; the normalizer is H. Ignore zero probabilities and weights.

The endpoint term x log u vanishes at both ends: x=O(u^2) at zero, and x stays bounded at one. Thus integration by parts gives integral x' log u=-integral P_L. Since H(0)=c, integrate the third derivative identity and interchange the nonnegative integral P_L/(1-r) by Tonelli to obtain

    integral_0^1 log H dr = log c + integral_0^1 P_L dr.

All integrals in (8) are finite: near zero x/(1-r) is of order r, and near one log H grows at most logarithmically; x' is bounded for finite support. We conclude that

    integral_0^1 G(r)dr = log c.                            (9)

To realize this rate discretely, unfold the recurrence for a_m(i). At step k=0,...,m-1, a left step changes i to i+2 and has weight p*i/(m-k+1); a right step of deficit d<i changes i to i-d and has weight w_d. Terminal weight is the final i. This follows directly by substituting the recurrence with remaining m-k steps; there are no hidden factorials in this boundary model.

Fix a small delta>0. For the first floor(delta*m) steps choose L only. The normalized coordinate at their end is 2delta+O(1/m)>=x(delta)+O(1/m). Their logarithmic weight divided by m tends to integral_0^delta log(2p*r/(1-r))dr by Stirling; the fixed positive initial i changes this limit by zero. This integral tends to zero as delta tends to zero.

On [delta,1-delta], partition into finitely many short intervals J. Choose a rational probability vector P^J on the finite support plus L such that its drift is at least x'(r) throughout J and its entropy and probabilities are arbitrarily close to the continuous ones. This is possible by continuity and by mixing a sufficiently small amount of L (maximum drift 2); on the compact interval x'<2 unless only L is available, in which case use L exactly. Approximate rationally with the strict drift slack preserved. Use fixed microblocks of a large common length B within J, with exactly B P^J(a) occurrences of each move a in arbitrary order. All orders have the same net drift; at each interior position the state differs from the block-boundary linear trajectory by at most B times the largest absolute increment. The continuous trajectory started at 2delta and using the selected drifts lies above x. Since x has a strictly positive minimum on the compact interval, every prescribed order is legal for sufficiently large m, including each bounded deficit.

The number of orders per block is its multinomial coefficient. Choosing B sufficiently large gives normalized log multiplicity at least its entropy minus any prescribed eta. Each left weight is bounded below by p*(x(r)-o(1))/(1-r+o(1)) uniformly on the compact interval, and right weights are fixed. Rounding macrointervals to whole microblocks changes at most a fixed number of steps; fill them with L. Use L also on the last floor(delta*m) steps. In that last interval the starting state is at least m*x(1-delta)-O(1), so its left factors are bounded below by p*x(1-delta)/(2delta) for all sufficiently large m, for fixed delta. To see the cost vanishes as delta tends to zero, note finite support gives x(r)->c E(1)/p>0 as r tends to one (so the bound eventually exceeds one). Terminal weight is at least one. All fixed rounding losses cost o(m) in logarithms.

Multiplying independent block choices, taking logarithmic liminf divided by m and refining the partition and rational approximations yields at least integral_delta^(1-delta) G(r)dr minus the vanishing endpoint costs. Let delta tend to zero in (9). This proves liminf a_m(i)^(1/m)>=c for finite support, including empty support (all L).

For arbitrary nonnegative weights, truncate at D. The count is monotone under increasing weights. The corresponding E_D(u) decrease pointwise to E(u) by monotone convergence of the inner integrals, and are bounded by one. Dominated convergence gives c_D increasing to C(p,w), even if the limiting integral is zero. The finite-support lower bound and Section 2 prove (2) in full generality. For the unweighted boundary recurrence, integrating u e^u(1-u) gives 3-e. Passing from m to L=m+2 and dividing by L do not alter the exponential constant.

As a further consequence, tilting only a fixed right deficit d by exp(theta) in the unweighted model gives a differentiable normalized log moment-generating function log C(1,w_theta)-log C(1,1). Its derivative at zero is

    [integral_0^1 u^(d+3)*e^u*(1-u)du]/[(d+2)*(3-e)].

Differentiation under the integral is justified by boundedness of the perturbation u^(d+2)/(d+2). Thus every fixed right-deficit frequency concentrates exponentially at this explicit value by the two-sided exponential Markov argument. The same integral formula permits side-weight tilts, by taking w_d=q constant and varying p. These boundary frequencies describe the leading-coefficient model, not the macroscopic two-frontier top path of the earlier theorem.

## 4. Rising-factorial sandwich for all m and s

For k>=1, F_k(s)=s(s+2)...(s+2k-2) is a polynomial with nonnegative coefficients. We claim, for integer s>=1,

    sum_(h=1)^s F_k(h) <= F_(k+1)(s)/(k+1).                (10)

The step-two telescoping identity is
F_(k+1)(h)-F_(k+1)(h-2)=2(k+1)*F_k(h) for h>=1; it follows by factoring the common k factors. Summing separately over even and odd h gives the exact numerator

    2(k+1) sum_(h=1)^s F_k(h)
      =F_(k+1)(s)+F_(k+1)(s-1)-F_(k+1)(-1),

since F_(k+1)(0)=0. The increment F_(k+1)(s)-F_(k+1)(s-1) is nondecreasing for positive integer s (positive polynomial coefficients). Its value at s=1 is F_(k+1)(1), which is at least -F_(k+1)(-1) by the explicit product. This proves (10).

The base P_0(i,j)=ij is exact. If P_m(i,j)<=a_m(i)F_(m+1)(j), the left term of the exact recurrence is at most i*a_m(i+2)*F_(m+2)(j)/(m+2) by (10), and the right term is at most sum_(h<=i)a_m(h)*j*F_(m+1)(j+2), where the last product equals F_(m+2)(j). Adding proves the induction. The lower bound with ordinary powers is identical using sum_(h=1)^j h^k>=integral_0^j x^k dx and j*(j+2)^k>=j^(k+1). A final sum over j=1,...,s gives the bounds on Q_L in (3) by (10) and the ordinary-power integral inequality. This is a uniform combinatorial estimate, not merely a fixed-m polynomial asymptotic.

## 5. Whole-class renewal bounds

Use A37's cut-marked one-frontier counts U_n(l,r), with the flag summed out, and u_n=sum U_n=C_(n-1)(t). At every such state l+r=3n-1 and n<=l,r<=2n-1, since each rank has one endpoint on each side and there are n-1 assigned middle tokens. A complete excursion of length one has weight 3n-1; a length L>=2 excursion has total weight

    t^(L-1)*(Q_L(l)+Q_L(r)).

Define the normalized transition weight by dividing by (n+1)(n+2)...(n+L). For fixed L its lower bound uniformly in l,r tends to at least 2*b_L*(3/2)^L*t^(L-1), by the lower half of (3) and convexity of the L-th power; the trivial merge tends to 3. The finite-renewal lower induction of A37 therefore gives the test G_->1. This also follows directly by keeping disjoint final excursions of lengths up to a fixed M and inducting on u_n/n!. At lambda=6t the series converges by (1), and G_-(6t,t)=t_c/t. Its strict monotonic decrease to zero as lambda increases proves the claimed crossover of lower tests.

For the upper, F_L(s) is convex and increasing for s>=0. Its sum at l+r=3n-1 is maximized over the allowed interval by l=n, r=2n-1 (or the reverse). Hence for every fixed L the limsup as n tends to infinity of the normalized transition weight, uniformly in l,r, is at most b_L*(2^L+1)*t^(L-1). For arbitrary n,L the simpler uniform bound is

    t^(L-1)*(Q_L(l)+Q_L(r))/prod_(h=1)^L(n+h)
          <= 2*b_L*2^L*t^(L-1),

because F_L(s)<=prod_(r=0)^(L-1)(2n+2r)<=2^L prod_(h=1)^L(n+h). The one-step bound is 3.

For lambda>2t/(3-e), dividing this uniform bound by lambda^L gives a summable dominating series, by (1). For target size N, sum the maximum normalized weights times lambda^(-L) over possible last completed excursions L<=N-1, which start at n=N-L. For each fixed L its limsup is bounded by the coefficient just given. Dominated convergence (or finite truncation plus a uniform tail) bounds the overall limsup by G_+(lambda,t). If this is less than one, for all sufficiently large N the sum is at most one. Decomposing all one-frontier histories at their last excursion, with disjoint last lengths and nonnegative weights, now proves inductively u_N/N!<=K lambda^N from a sufficiently large constant K for the finitely many initial sizes. Finally B_n(t)<=C_n(t)<= (n+1)B_n(t) by the cut multiplicity, and u_(n+1)=C_n(t); the shift and polynomial factors do not affect root growth. This proves (4).

## 6. Exact rational certificates and limitations

For completeness the numerical bounds in (5)-(6) have a rigorous tail estimate. In Section 2 take p=w_d=1, u0=99/100. At u=3/50 the characteristic value

    [(u^2-3u+3)-(u0^2-3u0+3)*exp(u0-u)]/(1-u)

is greater than z0=7/25, as certified by the rational Taylor upper bound for exp(u0-u). Thus for z<=z0, a<=50/3. Also D>=1/2: the limiting characteristic starting at u0=1 satisfies z<= (1-u)/2 by exp(v)>=1+v+v^2/2 with v=1-u, and the chosen characteristic is smaller. Choose C_0(z)=1+100z, since i*(99/100)^i<=99. The positive comparison gives

    Q(z0)=integral_0^z0 A_1(z)dz <= z0*A_1(z0)/2
         <= (z0/2)*(1+100*z0)*(50/3)*2 <136,

where the first inequality uses the positive degrees of A_1, all at least one. Consequently for any 0<=z<z0 the tail beyond degree M is at most 136*(z/z0)^(M+1).

The [exact Python certificate](../sims/active_renewal_agent49.py) uses integers A_m(i)=(m+1)! a_m(i), satisfying
A_(m+1)(i)=i A_m(i+2)+(m+2)sum_(h<=i) A_m(h),
so L! b_L=A_(L-2)(1). It verifies 1000 small rising-factorial inequalities as diagnostics, the exact exponential Taylor bound, and finite rational coefficient brackets with the analytic tail estimate. In particular degree 220 gives (6), and degree 1024 at lambda=36/5 gives
3/lambda+(5/4)Q(2/lambda)<1,
which implies the upper test since Q(1/lambda)<=Q(2/lambda)/4. At t=1/2, a 20-term truncation at lambda=7/2 already gives G_->1, hence by strictness a greater lower constant. Local PASS, all asserted inequalities use exact rational/integer arithmetic. No full Lean formalization of this analytic proof is claimed.

The boundary-excursion constant, weighted extension, uniform finite sandwich and improved full-class bounds are new author-level results. The main remaining challenge is controlling macroscopic renewals and the two total side lengths jointly, rather than maximizing over all imbalanced states as in (4). In particular (5) leaves the exact unweighted full constant in [6,7.2]. Independent review and wider priority remain pending. Earlier original-problem dispositions are unchanged.
