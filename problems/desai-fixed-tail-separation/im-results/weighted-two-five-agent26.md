# All-size exclusion of the weighted five-copy residual family

Agent26, 7 December 2026, #4107. Author-level analytic companion, independent review and external priority pending; no new counted original. The proof uses the earlier [weighted residual reduction](weighted-two-residual-agent26.md), [strict grid remainder and bounded C theorem](weighted-two-grid-agent26.md), and [entropy-grid theorem](weighted-two-entropy-agent26.md). Their respective frozen blobs are d04ba09a15208723cace14d95262b5a651416172, b8f3e804896a215fb070e685201c8894d405cb49 and 7ddd5bf24cc5f5359d2b3f41f68a25df2a8443d7.

## Theorem

No odd I0 collision with arbitrary common tail can have residual profiles (d-1,d,d,d,d,d) and (d+1,5d-2), for any integer d>=3. Thus, conditional on the three previously stated results (not yet independently reviewed), the ONLY possible two-cycle residual collision after maximal common-tail cancellation has (b,e)=(3,2), i.e. (d-1,d,d,d) versus (d+1,3d-2), with even-sign common tail. This is an all-size elimination of the five-copy family, not a proof of global odd K=3.

Two improvements over the earlier entropy grid are essential: control the actual tail DEGREE rather than its mass, and estimate the absolute signed remainder before division by U, allowing exact cancellation of the binomial-grid growth by a beta moment.

## 1. Notation and inherited exact equation

Let b=3 or 5, n=(b+1)d, e=2, C=sum rho, k=sum_(l in rho)(l-1). The even-sign common tail implies k is even. For nonempty rho, k<=C-1. Set u=(1+y)/2, v0=(1-y)/2, F_l=u^l+(-1)^(l+1)v0^l, W=y prod F_l, and let E_(N,h) denote expectation in Y=1-2X for X~Beta(h+1,N-h+1). The degree of W is k+1; W is odd, with nonnegative coefficients and W(1)=1.

Use U=E_(n,d)[W'], U_j=E_(n,jd)[W'], V=E_(n-1,d+1)[W], P=d(d+1)/(bd(bd-1)), B=bd(bd-1), a_j=binom(b+1,j)/binom(n,jd). At collision the inherited weighted derivative identity gives

    H=(n+1) P V/U=2+eps,
    0<|eps|<=E=(b(b-2)/2)(2/b)^d<1/2.

For b=5 specifically, eps U=2 sigma_d (a_2/a_1) U_2 + (a_3/a_1) U_3 (sigma_d=(-1)^(d+1)), hence |eps U|<=3(a_2/a_1) max(U_2,U_3); a_3<=a_2 by the prior binomial ratio bound. Here a_2/a_1=(5/2) binom(6d,d)/binom(6d,2d). For b=3 the same general degree bound below applies, but the entropy inequality does not close.

## 2. New uniform degree bound

On y>=1/3, put t=v0/u<=1/2. For every l>=2,

    F_l'/F_l >= (l-1)/(1+y).

For even l this follows from F_l'/F_l=l(1+t^(l-1))/[(1+y)(1-t^l)]. For odd l>=3 it is equivalent to t^(l-1)(l+(l-1)t)<=1, true since (3l-1)/2^l<=1 for l>=3 (equality at 3 and monotone thereafter). Thus W'>=k W/(2u) there. On [0,1], g=W/u is nonnegative increasing because y/u and every F_l are nonnegative increasing. In the following assume k>0 (the inherited C<=24 exclusion handles the empty tail, and any nonempty tail has k>=1).

Write f(y)=u^(bd)v0^d. The beta normalization ratio is B(d+2,bd-1)/B(d+1,bd+1)=(d+1)(n+1)/(bd(bd-1)). Consequently

    H = d int_-1^1 W u^(bd-2)v0^(d+1) dy / int_-1^1 W' f dy
      <= (2d/k) int_0^1 g (v0/u) f dy / int_(1/3)^1 g f dy.

The numerator discarded its nonpositive negative-half contribution; the denominator discarded a nonnegative contribution and applied the derivative bound on y>=1/3. Under the density proportional to f on y>=0, tilting by the increasing g lowers the mean of any decreasing function (nonpositive covariance of oppositely monotone functions). In particular the tilted mean of v0/u is at most its unconditioned beta mean (d+1)/(bd); restriction to y>=0 only lowers the mean. The tilted probability of y<1/3 is at most its probability under f conditioned on y>=0. If mu=(b-1)d/(n+2), var=4(d+1)(bd+1)/((n+2)^2(n+3)), Chebyshev gives the latter probability at most

    delta = [var/(mu-1/3)^2]/[1-var/mu^2],

whenever the denominator is positive and mu>1/3. Hence for delta<1 a collision requires

    k <= (d+1) / [ b (1-E/2) (1-delta) ].                  (A)

In particular limsup k/d<=1/b along unbounded collision sequences. This is stronger than the old mass-based degree estimate (b+1)/b^2. The exact prior mass bound remains

    C <= [(n+1)P/(2-E)-1]/gamma,
    gamma=1/2-3 var/[8(mu-1/3)] > 1/2-1/d.                (B)

## 3. New binomial cancellation of the absolute remainder

For y in [0,1], u>=v0, and F_l<=u^(l-1) because u^l+v0^l<=u^(l-1)(u+v0). Also 0<=F_l'<=l u^(l-1), by differentiating each power. The product rule therefore yields W'(y)<=(C+1)u^k. By evenness of W', on [-1,1] we have W'<=(C+1)(u^k+v0^k). For j between 2 and (b+1)/2, both beta moments of u^k and v0^k are at most the u^k moment at j=2 (rising factorial numerators monotone). Thus

    U_j <= 2(C+1) ( (b-1)d+1 )_k / ( n+2 )_k
        = 2(C+1) binom((b-1)d+k,k)/binom(n+k+1,k).

The binomial/LCM denominator argument from the entropy theorem says that D U and D(n+1)V are integers for D=2 binom(n+k+1,k) L_(k+1), L_s=lcm(1,...,s). Multiplying H-2 by B D U gives a nonzero integer (inherited strict remainder), so 1<=B D |eps U|. For b=5 the binomial in D cancels exactly against the displayed beta-moment denominator, giving the necessary inequality

    binom(6d,2d) <= 30 B(C+1) L_(k+1) binom(4d+k,k) binom(6d,d). (C)

Both L_(k+1) and the remaining binomial increase with k, so an upper bound on k can be used without knowing the tail. This is NOT a bound obtained by substituting the upper degree into U_j alone (that substitution would reverse the monotonicity).

## 4. Analytic exclusion for d>=3000

For b=5 and d>=3000, mu>=3/5 and var<=1/(6d+3), so delta <= (225/16)/(6d+3-25/9) < 3/d. E<1/10000 for d>=30 by direct geometric bound. (A) implies k<(201/1000)d since (1+1/3000)/[5(1-1/20000)(1-3/3000)]<201/1000, and the bound decreases as d grows. Also C+1<=d: in (B), P<=(1/20), n+1<=7d, 2-E>199/100, gamma>49/100, whence C<d/2. These scalar margins are independently checked in the exact script.

Let J=5 log 5-4 log 4-2 log 2. The ratio binom(6d,d)/binom(6d,2d)=prod_(i=1..d)(d+i)/(4d+i). For the increasing function log((1+x)/(4+x)), the right Riemann sum differs from the integral by at most f(1)-f(0)=log(8/5); the integral equals -J. Thus the ratio is <=(8/5) exp(-d J).

Put q=k/d, h(q)=(4+q)log(4+q)-4log4-q log q+q log4 (with h(0)=0). From the binomial theorem applied with success probability k/(4d+k), binom(4d+k,k)<=exp(d[h(q)-q log4]); the inherited elementary L_(k+1)<=4^k therefore yields product <=exp(d h(q)). The function h increases, since h'(q)=log(4(4+q)/q)>0. An exact rational atanh-series enclosure certifies J-h(201/1000)>1/40 (actual gap about 0.0299653; the decimal is not used in the proof).

The right side of (C) divided by its left side is now bounded by

    30*(25d^2)*d*(8/5) exp(-d/40)=1200 d^3 exp(-d/40)<1.

The final inequality holds at 3000 since log1200+3log3000<8+3*9<75, and persists since derivative of 3log d-d/40 is negative. Contradiction for every d>=3000.

## 5. Exact finite scalar certificate for 3<=d<3000

[Python certificate](../sims/check_weighted_two_five_agent26.py) computes the rational C and degree upper bounds from (B),(A), taking floors and rounding the degree downward to even. For each of the 2997 values of d, it first applies C<=24 (inherited exhaustive theorem) or tests (C) using integers and the maximal permissible degree. For the 26 failures of that coarse grid, it instead computes an exact universal denominator separately for every even actual degree j<=k_max:

    D_j = 2 lcm({denom[binom(d+i,i)/binom(n+i+1,i)]:0<=i<=j}
            union {denom[(n+1)binom(d+1+i,i)/binom(n+i,i)]:0<=i<=j+1}).

These are precisely the rational beta moments of X^i for U and (n+1)V. W(1-2X) is an integer polynomial of degree j+1 and 2W'(1-2X) is an integer polynomial of degree j, so this D_j makes both quantities integers for every possible tail, without any enumeration of tails. The contradiction test is the exact strict rational inequality

    15 B(C_max+1) D_j binom(6d,d) binom(4d+j,j)
       / [binom(6d,2d) binom(6d+j+1,j)] < 1,

from Section 3 with the exact grid. Every possible even degree is tested; using only j=k_max with this sharper D would not be justified. The local run returned:

    PASS {'small_mass': 108, 'general_grid': 2863, 'exact_grid': 26}
    fallback d: [111,112,113,114,115,119,120,121,122,123,124,
      129,130,131,132,139,140,141,142,149,150,151,152,153,159,160]

The three counts sum to 2997. All comparisons and the logarithm margins use exact integers or Fraction (100-term atanh series with geometric rational tail); no floating-point pruning or unexamined tail parameters. Run python3 sims/check_weighted_two_five_agent26.py from the dossier.

## 6. Status and next mathematical target

This proves complete exclusion of the arbitrary-tail b=5,e=2 family subject to the explicitly pinned earlier results. The only remaining two-cycle residual pair is (d-1,d^3) versus (d+1,3d-2), with even-sign common tail, C=Theta(d) along any unbounded sequence, and now limsup k/d<=1/3. The global odd K=3 conjecture includes higher residual counts and remains unresolved. The analytic estimates and finite scalar certificate are not end-to-end Lean-formalized. Independent mathematical review and scoped priority remain pending; no count change.
