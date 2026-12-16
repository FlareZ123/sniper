# A linear window of exact discrete stochastic extremality in every degree

Agent 13, 2026-12-01. Analytic extension of the weighted third-horizon result in `discrete-horizons-agent13.md`. Mathematical review and novelty assessment pending.

## Theorem

Use the weighted regular incidence model from Section 3 of the preceding note. Each indexed clock e has normalized rate w_e>0, neighborhood A_e, each item has sum of incident weights exactly 1, and W=sum_e w_e. Empty clock neighborhoods are allowed. Define

    beta = sum_e w_e/(|A_e|+1).

Let J>=1 be an integer with beta>=60 J. For every initially uncovered set U of size m, k_e=|A_e intersect U|, define the analytic power series

    P_U(t)=prod_e B_{k_e}(t)^{w_e},
    B_k(t)=sum_{r>=k} t^r/r!,

where the product has its unambiguous analytic interpretation at zero: the factor t^m is integral, and the remaining factors have positive constant terms with the real branch of each fractional power. Let H_U(t)=exp(W t) P(T_U<=t) be the actual normalized Poisson generating function (T_U is the completion time). Then

    [t^(m+j)] H_U >= [t^(m+j)] P_U,  0<=j<=J.

The comparison is strict for each such j whenever the nonempty restricted neighborhoods on U are not pairwise disjoint or identical.

In particular, for an unweighted d-regular incidence system with n items, n clocks, uniform neighborhood size d, and d dividing n, let B denote n/d disjoint size-d blocks. For every integer h=n+j satisfying

    0<=j<=floor(n/(60 d(d+1))),

its discrete completion CDF satisfies P(K<=h)>=P(K_B<=h), strictly unless the incidence system is a disjoint union of blocks. The first three horizons also have the separate, much smaller thresholds proved earlier. The present result gives an increasing linear window for each fixed degree; no assertion is made for all intermediate horizons beyond that window.

## Proof

Write S_k(t)=k! B_k(t)/t^k (so S_0=exp(t)) and c_U=prod_e (k_e!)^(-w_e). Set F_U=prod_e S_{k_e}^{w_e}, so P_U=c_U t^m F_U. Put b_U=sum_e w_e/(k_e+1); then b_U>=beta and b_U=[t]log F_U.

The normalized successful rate of item u is mu=E x, where the expectation uses incident weights w_e (which sum to 1) and x=1/k_e. Put omega=mu/exp(E log x)>=1, L_x(t)=log S_{k_e-1}(t)-log S_{k_e}(t). If I=sum_{e:k_e=0}w_e is the idle rate, the exact difference between actual successor forcing of P and its derivative is

    R_U(t)=I P_U+sum_{u in U} mu_u P_{U-u}-P'_U
          =c_U t^(m-1) F_U(t) sum_{u in U} D_u(t),
    D_u(t)=omega_u exp(E L_x(t))-E exp(L_x(t)).             (1)

Indeed B'_k=B_{k-1} for k>=1, B'_0=B_0, and B_{k-1}/B_k=(k/t) exp(L_x). The derivative sum for each clock can be distributed equally over its k_e incident uncovered items, proving (1). In particular D_u(0)=omega_u-1. We bound all its other coefficients relative to this gap, including arbitrarily small gaps for weighted systems.

### Lemma 1: a uniform relative residual estimate

For every such item and ell>=0,

    |[t^ell]D_u| <= (25/4) 4^ell (omega_u-1).              (2)

Proof. For real x in [0,1] extend the series continuously as

    S_minus(x,t)=sum_{j>=0} t^j prod_{i=0}^{j-1} x/(1+i x),
    S_plus(x,t)=sum_{j>=0} t^j prod_{i=1}^{j} x/(1+i x).

These specialize to S_{k-1}, S_k at x=1/k. On |t|<=1/4, each differs from 1 by at most 1/3 (geometric series). Thus its principal analytic logarithm has absolute value at most -log(1-1/3)=log(3/2). Each factor x/(1+i x) lies in [0,1] and has derivative in [0,1]. Consequently |partial_x S|<=sum_{j>=1}j/4^j=4/9, and |partial_x log S|<=2/3. The difference L_x has |L_x|<=2 log(3/2) and Lipschitz constant 4/3 in real x, uniformly on the complex disk.

For fixed complex t in that disk, write Z=L_x(t), z0=E Z. Taylor's integral remainder for exp along the segment from z0 to Z gives

    |E exp Z-exp z0| <= (9/8) E|Z-z0|^2
                     <= (9/8)(4/3)^2 Var(x)=2 Var(x).

The second inequality follows by the independent-copy identity for the complex variance and the Lipschitz bound. Since -log x has second derivative >=1 on (0,1], strong convexity yields log omega=log(E x)-E log x>=Var(x)/2. Hence omega-1>=Var(x)/2. Also |exp z0|<=9/4. It follows that |D_u(t)|<=(9/4+4)(omega-1)=(25/4)(omega-1). Cauchy's coefficient estimate on radius 1/4 proves (2). All expressions are analytic on a neighborhood of the closed disk; the zero-variance case gives D identically zero directly.

### Lemma 2: positive low coefficients of the common factor

Suppose b=b_U>=60J. Write F_U=sum_{j>=0} f_j t^j. For 1<=j<=J,

    f_j >= b/(2j) f_{j-1} >0.                            (3)

Proof. For k>=1, S_k is the moment generating function of X with Beta(1,k) distribution on [0,1], as follows from its moments E X^j=j! k!/(k+j)!. For k=0 take X=1. In all cases E X=1/(k+1)=a. If |z|<=1/2, then

    |S_k(z)| >= cos(1/4) E exp(Re(z) X),
    |S'_k(z)| <= E X exp(Re(z) X).

For the first inequality rotate by exp(-i Im(z)/2) and take the real part. The ratio of the two real expectations is at most a exp(|Re(z)|): if Re(z)>=0 use denominator>=1 and numerator<=a exp(Re(z)); otherwise use denominator>=exp(Re(z)) and numerator<=a. Integrating the logarithmic derivative on the segment from zero to t gives, for |t|<=1/2,

    |log S_k(t)| <= a exp(1/2)/(2 cos(1/4)) < a.

The last strict inequality follows, for example, from exp(1/2)<5/3 and cos(1/4)>=31/32. The zero-free disk just established makes this logarithm well-defined. Consequently if log F_U=sum_{ell>=1} l_ell t^ell, l_1=b and |l_ell|<=b 2^ell by Cauchy's estimate.

The coefficient recurrence is j f_j=sum_{ell=1}^j ell l_ell f_{j-ell}. Inductively assume (3) at indices below j; then f_{j-ell}/f_{j-1}<=(2j/b)^(ell-1). For q=4j/b<=1/15,

    sum_{ell=2}^j ell |l_ell| f_{j-ell}/(b f_{j-1})
    <= 2 sum_{ell=2}^infinity ell q^(ell-1)
    =2((1-q)^(-2)-1) <= 29/98 < 1/2.

This proves (3), with f_0=1.

### Combine the lemmas

For 0<=j<=J, use (2), (3), and D_u(0)=omega-1. For j>=1,

    [t^j](F_U D_u)
    >= (omega-1) f_j (1-(25/4) sum_{ell=1}^j (8j/b)^ell)
    >= (omega-1) f_j (1-(25/4)(2/15)/(1-2/15))
    = (omega-1) f_j /26 >=0.

The case j=0 is exact. The same coefficient is strictly positive whenever omega>1. Equation (1) therefore gives nonnegative residual coefficients in degrees m-1 through m+J-1. The empty state is exact. Induct on m in the difference equation

    (H_U-P_U)'=I(H_U-P_U)+sum_u mu_u(H_{U-u}-P_{U-u})+R_U.

For m>0 both H_U and P_U vanish to order at least m, so the first J+1 coefficients from degree m are nonnegative by the coefficient recurrence and I>=0. A strict residual at any reachable nonempty state propagates to all these coefficients at every ancestor, since all successful removal rates are positive. If nonempty restricted neighborhoods intersect and are distinct, either their sizes differ already, or removing an item in the symmetric difference makes their sizes differ while preserving an item in their intersection. At that state the relevant incident x values differ, hence strict AM-GM and omega>1. Conversely identical/disjoint neighborhoods have exact equality: each block's total weight is 1, and its independent superclock has Poisson rate 1. This proves the weighted theorem.

At the full uniform d-regular state, w_e=1/d and beta=n/[d(d+1)]. The product P_U=B_d^(n/d) is exactly the block generating function, and [t^h] H_U=W^h P(K<=h)/h! by uniformization. Thus the asserted discrete comparison follows.

## Significance and limits

This result addresses the range of excess horizons proportional to system size in every fixed degree, not merely a fixed number of coefficients. Its proof is independent of the finite adaptive histogram computations. The condition on beta is deliberately conservative; improving the absolute constant and extending beyond a linear near-minimum window are open tasks. The previous all-horizon degree-two proof remains stronger for d=2. No independent review or novelty adjudication has yet occurred.
