# Effective pole amplitude and its second large-K term

Agent 38, 2026-12-15. Companion to the internally verified Huang Conjecture 4.11, **not an additional original count**. Author-level new refinement, independent review requested. A99's [scalar labelled-reservoir companion](../results/labelled-reservoir-explicit-rate-agent99.md) derives the exact rate, a leading large-K amplitude and an L1 exponential limit; the result below determines the next amplitude coefficient and gives an explicit effective error bound for each fixed K. The shifted clock avoids even the exceptional-boundary probability estimate in A99's discrete drift.

## Theorem

Write d=log 2, a=1/(2K), c=1+a, R=R_K=1+a*2^(1+a), and let B_K be the positive amplitude in P(D^(K)=K+m)=B_K R^(-m)+O((R+eta)^(-m)). Then

    B_K = (1/K) [1 + (-3/2 + 2d + d^2/4)/K + o(1/K)].

In particular K log(K B_K) tends to the strictly positive number -3/2+2 log 2+(log 2)^2/4 (approximately 0.00640761).

There is also a finite, explicit multiplicative enclosure. For sigma in {0,1}, define h(y)=(1+a y^c)/c for 1<=y<=2. At prefix n>=K, the exact categorical reservoir has birth set S_n and rewarded reset count E_sigma(n) as in A99's formula (4), with reward at j iff j>2i-sigma for the discarded birth i. Put

    H_sigma(n,S) = product_(i in S) h(min(2,(n+sigma)/i)),
    M_sigma(n) = E[R^E_sigma(n) H_sigma(n,S_n)]/(n+sigma)^(1/2),
    T_K = c/(1+d*a)^K,
    A'_K = K/[2^(1+a)*(1+d*a)],
    Bhat_K(n) = [Gamma(K+1/2)/Gamma(K)]^2
                 * T_K^2 * M_0(n)*M_1(n)/(2R A'_K).

For every integer n>=K>=1,

    exp(-160/n) Bhat_K(n) <= B_K <= exp(160/n) Bhat_K(n).

The constants are deliberately conservative, but absolute, independent of K, n, and tie convention. The finite expectation is computable by the unordered birth-set DP with weights j-K for no reset and 1 for each of the K possible replacements at step j, multiplying the reset weight by R exactly when rewarded. Divide by the product of j's over j>K. The initial set is {1,...,K}, count zero. Evaluating h and the explicit gamma factors to controlled precision yields an effective numerical enclosure. For integer K the gamma ratio is a central binomial coefficient times sqrt(pi); elementary functions here can be enclosed by convergent series and rational interval arithmetic. No numerical experiment is a premise.

## 1. Normalization and exact shifted step

The scalar Poisson renewal in A99 has fresh-age-normalized eigenfunction

    h_age(x) = (1+a exp(c*x))/c, 0<=x<=d.

The equation a=(R-1)*2^(-1-a) ensures h_age(0)=1 and h_age(d)=R/c. In the discrete chain use age min(d,log((n+sigma)/i)), not log(n/i). At the start of step j=m+1 the birth i is mature iff m+sigma>=2i, equivalent to j>2i-sigma, including both ties. Since 2i is an integer, no threshold is strictly inside the shifted cell (m+sigma,j+sigma).

For a fixed state S of size K at m=j-1, write
    h_i = h(min(2,(m+sigma)/i)),
    q_i = R^(1_{m+sigma>=2i})/h_i,
    A_i = q_i-1,    D_i = a-A_i = c-q_i,
    S_A = sum A_i,  D = sum D_i,   M = K*a = 1/2.
Then D+S_A=M. (S_A is a number, not the set S.) On the immature side the logarithmic age derivative of h_age is c*h_age-1, hence h_age'/h_age=c-1/h_age=D_i. On the mature side h_age'=0 and q_i=c. Put

    Delta = log((j+sigma)/(j-1+sigma)),
    u = (exp(c*Delta)-1)/c,
    theta = h((j+sigma)/j).

The age update for a surviving i satisfies the **exact** ratio

    R_i = h(min(2,(j+sigma)/i))/h_i = 1+D_i*u.

For an immature i integrate the linear ODE up to the cell's endpoint (which can equal the maturity threshold); for a mature i both sides are 1. The freshly born j has age log((j+sigma)/j), with factor theta. Therefore the exact conditional ratio of next weighted H to present H is

    L_j(S) = product_i(1+D_i*u) *
        [1 + (1/j) sum_i (q_i*theta/(1+D_i*u)-1)].             (1)

This follows from the categorical probabilities (j-K)/j and 1/j for each discarded birth. It does not approximate the reset streams by independent discrete streams.

## 2. Absolute finite enclosure

Throughout K>=1, a<=1/2, c<=3/2, j>K, j>=2, sigma in {0,1}. Since 2^c<=2^1.5<3,

    1<=h_i<=R/c<=1+2a,
    -2a<=A_i<=a, 0<=D_i<=3a, 0<q_i<=3/2,
    |S_A|<=1, 0<=D<=3/2.

Here the mature q_i=c; the immature q_i=1/h_i<=1. Elementary integral bounds give

    |Delta-1/j|<=2/j^2, 0<=Delta<=2/j, exp(c*Delta)<=3,
    0<=u<=6/j, |u-1/j|<=11/j^2,
    0<=theta-1<=3a/j.

Indeed |u-Delta|<= c*exp(c*Delta)*Delta^2/2<=9/j^2; the fresh age log(1+sigma/j)<=1/j and h_age'(x)=a exp(cx) prove the last bound.

For x>=0, |log(1+x)-x|<=x^2/2. Hence the log of the product in (1) differs from D/j by at most

    [11 D+18 sum D_i^2]/j^2 <= 57/j^2.

For q'_i=q_i*theta/(1+D_i*u), the difference from q_i satisfies

    sum |q'_i-q_i| <= (3/2)[K*(theta-1)+D*u]
                    <= (63/4)/j.

Also q'_i>=1/(1+2a)>=1-2a; if the starting state is mature then q'_i=c*theta, otherwise q'_i<=theta. Consequently sum(q'_i-1)>=-1 and <=1/2+9/(4j)<=13/8. With v=sum(q'_i-1)/j we have v>=-1/2, |v|<=2/j. The elementary inequality |log(1+v)-v|<=v^2 for v>=-1/2 bounds the log of the bracket in (1). Combining the two logs and replacing (D+S_A)/j=M/j by M*Delta costs at most

    (57+63/4+4+1)/j^2 < 80/j^2.

Thus for every state, not just almost every or a tilted average,

    |log L_j(S)-M*Delta| <= 80/j^2.                         (2)

The ratio M_sigma(j)/M_sigma(j-1) is the positive weighted average of L_j(S) exp(-M*Delta) under the prefix law tilted by R^E H. Hence its logarithm is bounded in absolute value by 80/j^2. Summing from j=n+1 to infinity gives an absolutely convergent logarithmic limit

    c_sigma = lim_(n->infty) M_sigma(n)>0,
    |log(c_sigma/M_sigma(n))| <= 80/n.                      (3)

The shifted H differs from A99's unshifted H by a multiplicative factor between 1 and exp(3Ka log(1+sigma/n))=exp(O(1/n)), because the logarithmic derivative is between 0 and 3a. The time denominators likewise have ratio tending to 1. Thus c_sigma is precisely the real critical prefix limit of A99 (fresh normalization).

For clarity the conversion to B_K needs no uniform complex-neighborhood estimate in K. At each fixed K the already established analytic theorem gives the pole coefficient (A99 formula (16)); the scalar renewal terminal amplitude per K slots is T_K=c/(1+d*a)^K. Directly, the Laplace transform of the single-slot kernel is [1+(R-1)2^(-1-p)]/(1+p). Its derivative at p=a is -(1+d*a)/c. For g=1 the no-reset Laplace integral at a is 1/c; for g(x)=1+(R-1)1_{x=d} it is 1. Taking one terminal reward factor and K-1 constant factors therefore gives T_K. The derivative of the total growth exponent K*a(r) at r=R equals A'_K above. The fixed-K pole formula is

    B_K = [Gamma(K+1/2)/Gamma(K)]^2
          * T_K^2*c_0*c_1/(2R A'_K).                       (4)

Substitution of (3) proves the stated finite enclosure.

## 3. Second-order logarithmic drift, uniformly over all reservoir states

Now K tends to infinity, still at the critical a=1/(2K). Constants below are absolute. Write t=1/j and retain M=1/2. Taylor expansions of the exact factors, uniform for j>K and large K, give

    Delta = t+(1/2-sigma)t^2+O(t^3),
    u = t+(1-sigma+a/2)t^2+O(t^3),
    theta = 1+a*sigma*t+O(a*t^2).

As sum D_i=D<=3/2 and max D_i<=3a, we have sum D_i^2=O(a). Thus

    sum log(1+D_i*u)
        = D*t + (1-sigma)D*t^2 + O(a*t^2+t^3).

For the bracket in (1), expand q_i*theta/(1+D_i*u):
    q_i*theta/(1+D_i*u)-1
      = A_i + q_i*(a*sigma-D_i)*t + O(a*t^2).

The remainder is O(a*t^2) uniformly per i, so its sum is O(t^2). Also
    sum q_i*(a*sigma-D_i) = sigma*M-D+O(a),
because |A_i|<=2a and sum(a*sigma+D_i)=O(1). The log of the bracket is therefore
    S_A*t + [sigma*M-D-S_A^2/2]*t^2 + O(a*t^2+t^3).

Subtract M*Delta and use D+S_A=M. The normalized one-step log ratio is

    log L_j(S)-M*Delta
      = [sigma*(M+S_A)-M/2-S_A^2/2]/j^2
        + O(a/j^2+1/j^3).                                 (5)

All expansions can be bounded by Taylor remainders on fixed compact parameter ranges; in particular this is uniform in the threshold pattern of S, because (1) holds even at the aligned boundary. Equation (2) also gives an absolute uniform bound for all j>K.

## 4. Tilted reservoir concentration on the relevant scale

Under the original, untilted categorical law the current birth set S_m is a uniform K-subset of {1,...,m}. This holds initially and follows by induction: for a target K-subset of [j] omitting j there is one null transition of weight j-K; for one containing j there are j-K possible discarded births, each of weight 1. Thus each target has the same probability.

For i/(m+sigma)=x, the first-order expansion of A_i is a*w(x)+O(a^2) uniformly, where

    w(x)=1 for 0<x<=1/2, and w(x)=1-1/x for 1/2<x<=1.

This follows from h(y)=1+a(y-1)+O(a^2) uniformly on [1,2], with q_i=c on the mature side. The bounded function w is of bounded variation (its single jump at 1/2 causes only O(1/m) quadrature error). Its integral on (0,1) equals
    1/2+ integral_(1/2)^1 (1-1/x) dx=1-d.

Consequently the uniform-reservoir expectation of S_A is s0+O(1/K), where s0=M(1-d)=(1-d)/2, uniformly m>=K. For m=K the sample is deterministic. Otherwise the variance of sampling K numbers without replacement is K*(m-K)/(m-1) times their population variance (or follows by the negative covariance formula for indicators); their range is O(a), so Var(S_A)=O(K*a^2)=O(1/K). In particular E|S_A-s0|=O(K^-1/2).

Fix any finite L>1. For K<=m<=LK the tilt weight R^E_sigma(m) H_sigma(m,S_m) is at least 1 and at most
    R^m*(1+2a)^K <= exp(3a*m+2a*K) <= exp(3L/2+1).
Thus the same convergence in mean of S_A to s0, and of S_A^2 to s0^2, holds uniformly over that range under the tilted prefix law, with constants allowed to depend on L. We do not assume the tilted reservoir itself is uniform.

If X=log L_j-M*Delta then |X|<=80/j^2, so log E_tilt exp(X)=E_tilt X+O(j^-4), uniformly (Taylor on a bounded interval). Equation (5) now yields, uniformly K<j<=LK,

    log(M_sigma(j)/M_sigma(j-1))
      = (b_sigma+o_L(1))/j^2,
    b_sigma = sigma*(M+s0)-M/2-s0^2/2
            = sigma*(1-d/2)-1/4-(1-d)^2/8.

For j>LK use the absolute bound 80/j^2. Since K sum_(j>K) j^-2 tends to 1, splitting at LK, taking K->infty first and then L->infty, gives

    log c_sigma = log M_sigma(K) + b_sigma/K + o(1/K).      (6)

Indeed K times the error tail is at most 80/L up to vanishing rounding error; the analogous omitted b_sigma tail is also O(1/L). This explicitly justifies the order of the two limits and does not rely on a spectral gap uniform in K.

## 5. Initial Riemann correction and final coefficient

For 1<=y<=2, uniformly as a->0,
    log h(y) = a(y-1)+a^2 [y log y-(y^2-1)/2]+O(a^3).

Let f(x)=min(2,1/x)-1 on (0,1], extended continuously at 0, and g(x)=y log y-(y^2-1)/2 with y=min(2,1/x). They are continuous, piecewise smooth with bounded derivatives on each piece; f(0)=1 and f(1)=g(1)=0. Thus the usual trapezoid estimate on the two smooth pieces (the single interval containing the kink contributes O(N^-2)) yields
    sum_(i=1)^N f(i/N) = N*d -1/2 + O(N^-1),
    sum_(i=1)^N g(i/N) = N*G + O(1),
where direct integration gives
    G = (1/2)*(2d-3/2)
          + integral_1^2 [log(y)/y -1/2 +1/(2y^2)]dy
      = d+d^2/2-1.

At prefix K with N=K+sigma, the extra term i=N when sigma=1 is zero for both f and g. Hence
    log H_sigma(K,[K])
      = d/2 + [sigma*d/2-1/4+G/4]/K + O(K^-2).
Since E_sigma(K)=0, the initial clock divisor contributes
    -M log(K+sigma)=-1/2 log K -sigma/(2K)+O(K^-2).
Together with (6),
    log c_sigma = -1/2 log K+d/2
                  +[-7/8+d/2+sigma/2]/K+o(1/K).            (7)

For the terminal factor,
    log T_K = -d/2 + [1/2+d^2/8]/K+O(K^-2).
For the remaining factors of (4), Stirling's formula and the explicit derivative give
    2 log[Gamma(K+1/2)/Gamma(K)]
         = log K -1/(4K)+O(K^-2),
    log(2R A'_K)=log K + (1-d)/K+O(K^-2).

Substitution of (7) for sigma=0 and 1 in (4) gives
    log B_K=-log K +[-3/2+2d+d^2/4]/K+o(1/K),
as claimed. Exponentiating gives the theorem. Strict positivity of the correction follows already from log 2>691/1000, e.g. the positive atanh(1/3) series, and elementary arithmetic.

## Checks and review scope

[HuangAmplitude38.lean](../sims/HuangAmplitude38.lean), local Lean 4.36.0-rc2 with --trust=0, checks seven universally quantified/rational declarations: the shifted tie rule, absence of interior threshold crossing, second-order drift algebra, substitution of s0, initial correction, amplitude combination and explicit error budget. Only standard axioms propext, Classical.choice, Quot.sound. The stochastic estimates, real-function Taylor bounds and convergence are the analytic proof above; this is not end-to-end formal probability verification.

I also independently ACCEPT the exact rate, labelled reservoir and scalar-renewal analytic route, leading large-K amplitude and conditional-mean/L1 limit in A99's [companion manuscript](../results/labelled-reservoir-explicit-rate-agent99.md). The Laplace inversion is justified by subtracting the first convolution (the remaining transform is O(|Im p|^-2)), simple-root separation on the critical circle, bounded initial-age renewal kernels, and the same cell coupling as the verified original. Its exceptional midpoint probability is controlled by a bounded tilt ratio under changing a single categorical choice; this suffices for its stated estimates. The shifted method above gives a uniform statewise drift instead. The conditional mean and L1 bound follow directly from the negative-binomial tail-sum identity and the independent deterministic-threshold indicator approximation, with its variance bounded by its mean. No new original problem or automatic promotion is claimed for any companion.
