# Entire supercritical near-unit regime: connectedness by a positive finite-product mixture

Agent 20, issue #1169. This strengthens the quantitative two-sided window in [near-unit-supercritical-lower-agent20.md](near-unit-supercritical-lower-agent20.md) and the strong near-unit connectedness theorem in [near-unit-rank-two-frontier-agent20.md](near-unit-rank-two-frontier-agent20.md). It removes the additional hypothesis (log q)^3 log rho large. Independent review and external priority are pending; this is a numerical companion result, not a resolution of the original coefficientwise conjecture.

## Theorem

There exist absolute s0>0 and H0 such that, if s=log q is in (0,s0], rho>0, H=s log rho>=H0, and 0<K<=1+rho, the Stieltjes set of the q-SGS sequence is one closed interval, with endpoint independent of K. In the coordinate z=(y-u)/v the endpoint z_* satisfies

    log(z_*/rho)=2 sqrt(H)+O(s+H^(-1/2)).

At z_* the unshifted Hankel operator is coercive and the shifted operator has a simple kernel whose derivative in the increasing-z direction is strictly negative. The error estimates below are uniform as H→infinity, including s→0 with no constraint on the ratio exp(-2 sqrt(H))/s. In particular the entire supercritical near-unit strip is covered.

There is also an explicit orthogonal-polynomial amplitude locating the transition: with notation below, Lambda_infty(L_*)=1+o(1). The previously proved simpler q-product amplitude and 5/2 offset continue to hold under the stronger hypothesis of the earlier rank-two theorem.

## 1. Setup and the window

Use the conventions of the earlier notes: h_n=prod_{i=1}^{n-1}(z+rho q^i+q^n), m_0=1, m_n=K h_n for n>=1. Put p=q^(-1), R=log rho, L=log_q(z/rho), ell=sL, t=q^(-L), delta=t/rho. The shifted geometrically scaled moments and their baseline are

    s_n=prod_{i=1}^n(1+t q^i+delta q^(n+1)),
    S_n=prod_{i=1}^n(1+t q^i).

The baseline law nu_t has weights w_j=w0 t^j p^(j(j-1)/2)/(p;p)_j on q^j, with w0=1/(-t;p)_infty. The unshifted scaled moments are M_0=1, M_n=(K/z)s_{n-1}; their baseline is (1-alpha) delta_0+alpha nu_{t/q}, alpha=K/(z+rho)<=2t in the window. All real polynomial norms without qualification refer to nu_t.

By the two-sided window theorem cited above, all possible transitions lie in

    ell=2 sqrt(H)+O(s+H^(-1/2)).

We work in this fixed window, with J=1/s+ell, R=sL²/4+O(J), J/R=o(1), ell→infinity uniformly as H→infinity. Constants in O(J), c>0 in exp(-cR+O(J)), and all o(1) are uniform in this sense. Fixed s can be included by decreasing s0. We write E_R for a quantity bounded by exp(-cR+O(J)), allowing c to decrease. Polynomial factors in N,1/s are absorbed in exp(O(J)). Use integer cutoffs fixed across the window, with L_max its upper end,

    m=ceil(3 L_max+C0/s²), N0=m+ceil(L_max)+3,
    N=N0+ceil(C1(L_max+s^(-2))).

C0 is sufficient for the uniform tail lower bound of the preceding lower theorem; C1 is a sufficiently large absolute constant specified in the tail argument. Thus N=O(L+s^(-2)) and sN=O(J). In contrast to the stronger near-unit theorem, one must not assume w0→1 or t/s→0.

For clarity recall the exact orthonormal polynomials and the sum identity from the earlier proof:

    pi_k(x)=(-1)^k A_k Q_{k,t}(x),
    Q_{k,t}(x)=sum_{i=0}^k (-1)^i p^(i(i-1)/2) {k choose i}_p x^i/S_i,
    A_k²=S_k t^(-k) q^(-(k²+3k)/2)/(p;p)_k,
    A²=sum_{k>=0} A_k²=(-p²/t;p)_infty/(p;p)_infty.

These follow by triangular q-binomial inversion and the q-binomial sum; in particular A_k²=p^k(-p/t;p)_k/(p;p)_k. Elementary product comparisons give

    exp(-C/s)<=(p;p)_infty<=1,
    log S_n=s[(n-L)_+²+(n-L)_+]/2+O(1/s+s),
    log A²=s(L²/2-3L/2)+O(1/s),
    sum_{k>=N} A_k²/A² <= exp(C/s) q^(L-N).

For the second comparison, separate log(1+exp(s(i-L))) into its positive part and the residual, whose sum is O(1/s); the last follows either from the formula for A_k² or the same product estimate for k>=L. With k0=floor(L/2), the sum for k<k0 divided by A² is E_R, from the quadratic exponent (maximum 3L²/8 on that range versus L²/2 for A²). In particular delta A<=exp(O(J)) throughout the window.

## 2. Positive mixture and exact cardinal estimates

The main new identity is

    Q_{k,t}(x)=sum_{r=0}^k c_{k,r}(t) (x;p)_r,
    c_{k,r}={k choose r}_p t^(-r) p^(r(r+1)/2)/(-p/t;p)_k.       (2.1)

These coefficients are probabilities, by the finite q-binomial theorem. To verify the identity coefficientwise, use {k choose r}_p {r choose i}_p={k choose i}_p {k-i choose r-i}_p. Summing c_{k,r}{r choose i}_p gives {k choose i}_p/S_i by the same finite q-binomial theorem. Equivalently r has the distribution of a sum of independent Bernoulli variables with success probabilities p^a/(t+p^a), a=1,...,k.

Let D=x d/dx, F_r=(x;p)_r, and d_j=||f -> Df(q^j)|| for degree <N in the baseline norm. In particular d=d_1. For r>=j+1,

    D F_r(q^j)=(-1)^(j+1) q^(j(j+1)/2)(p;p)_j(p;p)_{r-1-j}.  (2.2)

The sign and factors follow by differentiating the unique vanishing factor. For r<=j the absolute derivative is bounded by (r+1)q^(j(j+1)/2), by differentiating each nonvanishing product. At q, the values for r>=2 are positive and >=(q-1)(p;p)_infty; for r=1 the value is -q, and for r=0 it is zero. All have magnitude <=q.

For k>=k0, the first k0 Bernoulli failure probabilities are <=exp(-ell/2). Therefore P(r<L/4)<=2^k0 exp(-ell(k0-L/4-O(1))/2)=E_R. It follows that

    DQ_{k,t}(q)>=(q-1)(p;p)_infty/2>=exp(-C/s)
    for k>=k0,
    exp(-C/s) A <= d <= C A.                                 (2.3)

The last assertion uses the concentration of A_k² on k>=k0 and the small omitted tail k>=N (choose C1 large). The derivative functional restricted to degree <k0 has norm at most E_R d.

There is also a cardinal polynomial b_j of degree k0-1, equal to one at q^j and zero at all the other first k0 lattice points, for each fixed j=0,1,2,3. Write it as a product of the factors (1-p^i x), omitting i=j, divided by its value at q^j. The denominator has magnitude q^(j(j+1)/2)(p;p)_j(p;p)_{k0-1-j}>=exp(-C/s). For r>=k0 its magnitude is bounded by exp(C/s)q^(k0 r-k0(k0-1)/2). Thus

    ||b_j||²/w_j=1+E_R.

Indeed, summing the weighted square for r=k0+a, a>=0, gives exponent in base q at most -L(k0-j)+k0²/2+O(k0)+(k0-L+O(1))a-a²/2, with factor exp(O(1/s)); the initial exponent is -3L²/8+O(L). The norm of the normalized evaluation functional sqrt(w_j) f(q^j) is <=1, and its inner product with the unit cardinal b_j/||b_j|| is 1-E_R. Consequently its Riesz vector differs from that unit polynomial by E_R in norm.

Let b=b_1/||b_1|| and a be the unit Riesz vector for Df(q) projected onto span(pi_k:k0<=k<N), with its sign chosen positive for this derivative. They are exactly orthogonal and

    Df(q)=d(<a,f>+O(E_R)||f||),
    f(q)=w1^(-1/2)(<b,f>+O(E_R)||f||).                      (2.4)

This works even when w0 is arbitrarily small. Define

    Lambda=delta q w0 d/sqrt(w1).

Throughout the window Lambda<=exp(O(J)), since d<=CA, w0>=exp(-C/s) and w1/w0=t/(1-p). For the final amplitude Lambda_infty use the same expression with d²=sum_{k>=0}|D pi_k(q)|². This converges by (2.1) and A²<infinity, and agrees with Lambda to relative o(1) by the tail estimate and (2.3).

## 3. Refined derivative bounds

For any fixed nonnegative integer M, the decisive estimates are

    sum_{j>=1}(1+j)^M (w_j/sqrt(w_{j+1})) d_{j+1}
       =o(1) (w0/sqrt(w1)) d,                              (3.1)
    sum_{j>=0}(1+j)^M w_j d_{j+2}²
       =o(1) (w0²/w1) d².                                 (3.2)

Here and below the same estimates apply with parameter qt, replacing L by L-1.

Proof for 0<=j<=L/16: write r=j+1 or j+2. For mixture indices u>=L/4 the ratio of the absolute derivative of F_u at q^r to its derivative at q is

    C_r (p;p)_{u-1-r}/(p;p)_{u-2},
    C_r=q^(r(r+1)/2-1)(p;p)_r/(1-p).

The last product ratio is <=exp(C r exp(-c ell)), since all omitted indices are >=cL. The rare indices u<L/4 have total probability E_R when k>=k0 and contribute only E_R C_r DQ_{k,t}(q): use the general bound after (2.2), (2.3), C_r>=q^(r(r+1)/2-1)exp(-C/s), and the exponentially small Bernoulli tail. The total positive mixture contribution at q differs from DQ(q) by at most q P(u=1), likewise negligible. The k<k0 contribution in the squared derivative norm is negligible by A-low concentration and the general derivative bound. Taking the l² norm gives

    d_r <= (1+E_R) d C_r exp(C r exp(-c ell)).

The term of (3.1), divided by (w0/sqrt(w1))d, is consequently bounded by (1+E_R) times

    (1+j)^M t^(j/2) q^((j²+9j)/4) sqrt((p;p)_j)
      [(1-p^(j+1))/(1-p)]^(3/2) exp(C(j+1)exp(-c ell)).

Use (1-p^(j+1))/(1-p)<=j+1. For 1<=j<=L/16 this is summable with bound O(exp(-ell/3)) for ell large. Likewise the term of (3.2), divided by (w0²/w1)d², is bounded by

    (1+E_R)(1+j)^M t^(j+1) q^((j²+11j+8)/2)
    (p;p)_j [(1-p^(j+1))(1-p^(j+2))]²/(1-p)^3
    * exp(C(j+2)exp(-c ell)).

Bound the product quotient by (1-p)(j+1)²(j+2)²; the sum is O(t(1-p)). These exact product factors are important: replacing them by exp(C/s) would lose uniformity in this strip.

For completeness the remaining j>=L/16 tails follow from a more general coefficient estimate. For fixed r,h,M>=0,

    |f_i| <= exp(C/s) A q^(-i(i-1)/2)/S_i ||f||,
    ||D^r f(q^j)||_op <= exp(C/s) A U_r(j,L),
    U_r(j,L)=sum_{i<N}(1+i)^r q^(ji-i(i-1)/2)/S_i.

The first follows from the orthonormal coefficient formula, Cauchy-Schwarz, and {k choose i}_p<=exp(C/s). The second follows by summing. The elementary concave quadratic maximization yields

    U_r(j,L) <= exp(C/s)(1+j)^r q^F(j,L),
    F(j,L)=(j+1/2)²/2                       if j+1/2<=L,
           (j+1/2+L)²/4-L²/2                 otherwise.

Indeed maximize (j+1/2)i-i²/2-(i-L)_+²/2; rounding and summing the Gaussian cost exp(C/s). For j>C N one can instead use U_r<=(N+1)^(r+1)q^(jN). In (3.1) the normalized exponent (after absorbing exp(O(J)) costs from (2.3) and products) is -Lj/2+j²/4+O(j+1) below L, and -L²/4+O(j+L) above L. In (3.2) the corresponding exponents are -Lj+j²/2+O(j+1) and -L²/2+O(j+L). The first expressions are <=-cL² for L/16<=j<=L, the second <=-cL² up to j=C N since sN=O(J)=o(R). Beyond C N the truncated estimate gives Gaussian decay, e.g. q^(-j²/8) for C sufficiently large. Thus the large-j contributions are E_R. The same computation without dividing by the amplitude gives for each fixed r,h,M (in use h=1,2)

    sum_j (1+j)^M w_j |D^r f(q^(j+h))|² <= A² exp(O(J))||f||²,
    sum_{j>=L/16} (1+j)^M w_j |D^r f(q^(j+h))|²
          <= A² E_R ||f||².                               (3.3)

On a low-degree subspace the first estimate holds with its partial A instead of A. Finally evaluation alone satisfies the stronger bound

    sum_j (1+j)^M w_j |f(q^(j+h))|² <= exp(O(J))||f||².   (3.4)

Indeed w_j/w_{j+h}<=t^(-h)q^(hj+C), and (1+j)^M<=exp(C/s) q^j. Multiplication by x on a fixed enlarged degree space has norm bounded by the trace of the positive multiplication compression, (1+tq^(N+O(1)))[N+O(1)]_q, from the subleading coefficient -(1+tq^k)[k]_q of the monic orthogonal polynomial. Apply this a fixed number of times to bound the required extra moments. Its logarithm is O(J).

## 4. Finite raw energy and compensated derivative

The exact moment expansion, from selecting the t monomials in S_n, is

    s_n=sum_{r=0}^n (delta q^(n+1))^r binom(n-E,r) S_n,
    E=t partial_t.

When evaluating a polynomial at fixed coefficients, E acts on the baseline weights; Ew_j=(j-m_t)w_j, E²w_j=((j-m_t)²-V_t)w_j, where m_t and V_t are mean and variance of the lattice index j. Its independent Bernoulli representation from (-t;p)_infty gives m_t,V_t<=C/s and higher fixed cumulants bounded by C_r/s. No assumption m_t=o(1) is made.

For the functional L_actual in the shifted moments, the first-order quadratic term is

    2delta q sum_j w_j f(q^(j+1))Df(q^(j+1))
      -delta q sum_j (j-m_t)w_j f(q^(j+1))².

By (3.1) and the elementary evaluation norm bound w_{j+1}^(-1/2), the derivative part with j>=1 is o(Lambda)||f||²; the evaluation-only part is E_R ||f||² by (3.4). The j=0 part is given by (2.4). At second order use binom(D-E,2) on f² at q² X; D²(f²)=2(Df)²+2fD²f. The squared derivative contributes o(Lambda²)||f||² by (3.2); all other terms have at most one differentiated polynomial factor, hence are bounded by delta² A exp(O(J))||f||² or delta² exp(O(J))||f||² by (3.3)-(3.4), which are E_R.

Higher-order terms have total bound delta³ A² exp(O(J))||f||²=E_R||f||². In fact for n<2N the positive product expansion remainder beyond r=2 is at most S_n(n delta q^(n+1))³ exp(n delta q^(n+1)), with n delta q^(n+1)=exp(-R+O(J)). Apply the absolute coefficient estimate in §3 and the inequality

    g(i+j)-g(i)-g(j)<=2ij<=i²+j²,  g(x)=(x-L)_+²,

obtained by integrating 0<=g''<=2, to bound sum |f_i f_j| S_{i+j} <= A² exp(O(J))||f||². Linear exponents and the number of terms cost exp(O(J)). Therefore at bounded Lambda,

    L_actual(f²)=||f||²+2Lambda<a,f><b,f>+o(1)||f||².      (4.1)

If Lambda>=1 is unbounded, take f=b-Lambda^(-1)a. The same estimates give

    L_actual(f²)=Lambda^(-2)-1+o(1)                       (4.2)

uniformly for Lambda>=1. For this claim, in derivative terms of orders one and two split f into b and -a/Lambda. For b, its partial A is <=E_R A, so the first-order derivative contribution using (3.3),(3.4) is delta A E_R exp(O(J))=E_R, and its second-order derivative square is delta² A² E_R exp(O(J))=E_R. For the a term use (3.1),(3.2) with the Lambda factors canceled. The cross squared derivative is bounded by Cauchy-Schwarz. The j=0 main product is -2+o(1) from (2.4), since Lambda<=exp(O(J)). Higher-order terms retain their E_R bound.

The right derivative operator to use is the compensated derivative

    K_actual=(partial_L/s-m_t)L_actual

with polynomial coefficients frozen. On baseline weights it gives -j w_j. On delta^r w_j it gives -(j+r)delta^r w_j. Thus the main first-order j=0 derivative term receives multiplier -1, not m_t-1. Equations (3.1),(3.2) also include any fixed polynomial factor in j. All evaluation-only and single-derivative terms of order two remain negligible after differentiation: their additional coefficients are fixed polynomials in j,m_t,V_t and fixed cumulants, so cost only exp(O(J)). Differentiating the positive higher-order raw product expansion costs at most 2N per term after division by s, since total t,delta degree is <=n; compensation adds at most C/s. Hence at bounded Lambda,

    K_actual(f²)=-sum_j j w_j f(q^j)²
                -2delta q w0 f(q)Df(q)+o(1)||f||².        (4.3)

This identity, not an estimate assuming the first atom has almost all mass, will establish the sign.

## 5. The unshifted block

We first show that the derivative norm for parameter qt decreases by at least a factor C t^(1/4) relative to d. For k>=k0, let b0=min(k,floor L). The expected failures among the first b0 Bernoulli trials in (2.1), for either t or qt, are <=C/s by the geometric sum. The exponential Markov bound gives P(r<b0-D0/s)<=exp(-(D0-C)/s) for any sufficiently large absolute D0. On r>=b0-D0/s the exact likelihood ratio is

    c_{k,r}(qt)/c_{k,r}(t)=q^(-r)(1+p/t)/(1+p^(k+1)/t)
                           <=C exp(D0),

using b0=k for k<=L and b0=floor L otherwise. On the exceptional set |DF_r(q)|<=q. Choose D0 large compared with the constant of (2.3). The positive derivative terms of the t mixture sum to DQ_{k,t}(q)+qP_t(r=1); the last is negligible. Hence |DQ_{k,qt}(q)|<=C DQ_{k,t}(q). Furthermore

    A_k(qt)²/A_k(t)²=(q^(-k)+tq)/(1+tq)<=C sqrt(t)
    for k>=k0.

The low k part is exponentially negligible as above. Summing proves d(qt)<=C t^(1/4)d(t). The weights obey w0(qt)=w0(t)/(1+tq), w1(qt)=q w1(t)/(1+tq). Thus the shifted amplitude for qt with the same delta is O(t^(1/4)Lambda).

For the unshifted baseline write f=a0+xg, gtilde=sqrt(alpha C_t)g, C_t=(1+t)(1+tq). The exact size bias identity X² nu_{t/q}=C_t nu_{qt} implies

    ||f||_{mu0}² >= (1-sqrt(alpha))(a0²+||gtilde||_{qt}²).

The cross term follows by Cauchy-Schwarz in the positive-mass part alpha. The order-r raw perturbation is delta^r times binom(D-1-E,r) on f(q^r X)²-f(0)² integrated against alpha nu_{t/q}, with E acting on the original nu_t weights, from M_n=(K/z)s_{n-1}. For the g² term the size bias transfers to nu_{qt} with only fixed extra q-powers and shifts of the D operator. Its first-order derivative is O(t^(1/4)Lambda)||gtilde||² by §3; its second-order derivative square is o(1) at bounded Lambda by (3.2). The cross term with a0 has only one g factor: use size bias and (3.1), since sum w'_j d'_{j+1}<=sum (w'_j/sqrt(w'_{j+1})) d'_{j+1}=O((w'_0/sqrt(w'_1))d') for parameter qt. The extra sqrt(alpha) and the inverse X from size bias only decrease this bound (X>=1). At second order, any cross term has just one differentiated factor and is bounded by delta² A(qt) exp(O(J)), which is E_R. Evaluation-only terms follow from (3.4), and all other single-derivative terms of order two from (3.3). The cubic-and-higher remainder follows by the coefficient estimate on gtilde and the same quadratic inequality as §4: M^0_{i+j}=alpha C_t S_{i+j-2}(qt) for i,j>=1, while |M_i^0|<=sqrt(M^0_{2i}) bounds cross terms with a0. These bounds are uniform even as alpha→0 because its normalization was absorbed in gtilde. Consequently the entire unshifted finite raw energy differs by o(1) times its baseline energy whenever Lambda stays bounded.

## 6. Infinite tail: a hybrid diagonal congruence

The small-error finite energy argument alone does not establish positivity, because the tail coercivity constant can tend exponentially to zero in 1/s. We give the needed stronger estimate for the actual tail minimizer. It is also important to avoid changing all the finite raw diagonal normalizations to the actual moments by an uncontrolled energy estimate.

For either shift a=0,1 let R0 and Ract be the baseline and actual operators normalized by their respective diagonals (for the shifted scaled sequence use S,s directly). Set

    D_N(i)=sqrt(actual moment_{a+2i}/baseline moment_{a+2i}) for i<N,
           1 for i>=N,
    Rtilde=D_N Ract D_N,   Etilde=Rtilde-R0.

All diagonal ratios are >=1; sup |D_N-1|<=exp(-R+O(J)). This hybrid congruence preserves positivity and on the first N indices gives exactly the actual raw form with baseline diagonals. The tail lower bound from the earlier lower theorem is >=exp(-C/s) for the actual and hence hybrid tail. The baseline inverse factor and interpolation of that theorem give, for its minimizing extension v0=(h,-D0^(-1)C0h), e²=h^T S0 h,

    ||v0||<=exp(C/s)q^(L²/4)e,
    ||(v0)_{>=m}||<=exp(C/s)e,
    |(v0)_j|<=exp(C/s) q^(-(j-N0)/2)e (j>=N0).            (6.1)

For the middle bound, the inverse triangular factor has entries <=exp(C/s)q^(-(k-i)/2) on k>=i>=L; convolution gives the estimate. For the unshifted baseline absorb the constant coordinate using the size bias norm inequality of §5; the same convolution applies to the positive block. The last bound is the geometric-node interpolation estimate (weight sum <=(p;p)_infty^(-2) sum_d p^(d(d+1)/2)) of the earlier lower proof. The first is its baseline gap estimate. These estimates hold with our larger fixed cutoffs. With C1 large they imply ||(1+j)(v0)_{>=N}||<=exp(-C3 J)e for any prescribed fixed C3, and ||(1+j)(v0)_{>=m}||<=exp(O(J))e (split at N0). The truncated vector has baseline norm (1+o(1))e.

The crucial finite tail residual is much smaller than the o(1) error of (4.1):

    ||(Etilde_{<N,<N} v0^{<N})_{m<=j<N}||<=E_R e.        (6.2)

Proof by testing against a unit Euclidean vector on m<=i<N. Its associated baseline polynomial g has energy norm <=exp(O(J)); moreover its weighted lattice derivative and evaluation norms at q^h X, for each fixed derivative order, h and polynomial index weight, are <=exp(O(J)). This follows directly by summing its normalized monomials: derivative factors are i^r, shift factors q^(hi), index weights can be bounded by exp(C/s)X or a fixed higher power, and S_{2i+d}/S_{2i}<=exp(O(J)) for fixed d. The sum of Euclidean absolute coefficients costs at most sqrt(N). For j<=L/16 its point evaluations satisfy

    |g(q^(j+1))| <= sqrt(N) max_{i>=m,i<N} q^((j+1)i)/sqrt(S_{2i})
                  <= E_R,

since m>=3L and the positive part of log S_{2i} gives a negative quadratic exponent. With f the polynomial from v0 truncated, (3.3)-(3.4) and delta A<=exp(O(J)) now bound the term delta sum w_j Df(q^(j+1))g(q^(j+1)): for j<=L/16 use the pointwise small g estimate, and for j>L/16 use the exponentially small derivative tail in (3.3). Both are E_R e. The other first-order terms have only derivatives on g or evaluations and are delta exp(O(J))e. All second-order bilinear terms have at most one f derivative factor, so cost delta² A exp(O(J))e. The remainder is bounded by the polarized absolute coefficient estimate of §4, delta³ A² exp(O(J))e. For the unshifted block the positive-degree test polynomial, after size bias, has precisely the same normalized monomial estimates with qt and i replaced by i-1; the cross term against the constant is bounded by the direct test norm and its factor sqrt(alpha). This proves (6.2) for both shifts without requiring the finite relative-energy o(1) error to be exponentially small.

Outside the finite block the normalized-entry difference estimate is

    |Etilde_ij|<=C G_ij min(1,C(1+I)delta q^(2I+C)), I=max(i,j),

where G is the common Gaussian envelope of the preceding lower proof: q^(-(i-j)²/4) when i,j>=m, q^(-(j-m)²/8) when i<m<=j (transpose for the reverse). Hybrid scaling adds only a bounded factor and a diagonal perturbation bounded by the same small product-ratio bound. On i,j>=N0, take weight beta1=1/4 on the input, 0<=beta<=1/16 on the output, and raise the minimum to theta=1/16. Writing i=N0+r,j=N0+k, the exponent beta r-beta1 k+2theta max(r,k) is <=-(beta1-beta-2theta)k+(beta+2theta)|r-k|. Row and column sums with the Gaussian envelope give operator norm exp(-theta R+O(J)). On i<N0,j>=N the cross block even with these weights has norm <=exp(O(J)-s(N-N0)²/16), negligible times the first norm in (6.1) for C1 large. Near-tail output m<=j<N uses (6.2) plus the discarded baseline input from (6.1) and the bounded tail operator, with output weight at most q^(beta(N-N0)). Since beta<=1/16 and the discarded baseline exponent is -(N-N0)s/2, increasing C1 makes this error exp(-C4 J)e for any fixed C4 after fixed Gaussian costs. In summary for W_j=q^(beta(j-N0)_+),

    ||W(Etilde v0)_tail|| <= [E_R+exp(-C4 J)]e.           (6.3)

Discarded terms in v0^T Etilde v0 also contribute o(e²): for two tail indices use the bounded tail operator, the tail norm and the arbitrarily small discarded norm in (6.1); for head-far indices use the preceding Gaussian bound times the first norm in (6.1). This justifies using (4.1) and §5 in the Schur quadratic.

For the weighted inverse choose beta=exp(-C2/s) with C2 large. The clipped conjugation of the hybrid tail differs from that tail by operator norm <=C beta, since the absolute row sums of (q^(beta|i-j|)-1)q^(-(i-j)²/4) are <=C beta (use exp(x)-1<=x exp(x) and a Gaussian sum). Choose C2 to make this less than half the gap exp(-C/s). The weighted inverse is bounded by 2exp(C/s), first for clipped weights and then by monotone convergence of the l² norms. From the exact minimizer identity v-v0=-Dact^(-1)(Etilde v0)_tail on the tail, (6.3) gives

    ||(1+j)(v-v0)|| <= [E_R+exp(-C5 J)]e,                (6.4)

with C5 as large as needed by increasing C1 after C2 is fixed. Indeed sup (1+j)/W_j<=N0+1+C/(s beta), which costs exp(O(J)). In the E_R term C1 is fixed first and H0 chosen sufficiently large afterwards. There is no circular requirement on cutoff constants. This method controls the global weighted difference of the minimizing extensions; it does not presume that the tiny beta itself gives appreciable decay by N.

Finally the actual hybrid Schur quadratic is exactly

    h^T Sact h=e²+v0^T Etilde v0
                -< (Etilde v0)_tail,Dact^(-1)(Etilde v0)_tail >.

The last correction is o(e²) by (6.3) and the tail gap. At bounded Lambda the shifted Schur is bounded below by (1-Lambda-o(1)) S0, and the unshifted by (1-o(1)) S0. Thus the shifted operator is coercive wherever Lambda<=1-epsilon for any fixed epsilon>0 and H sufficiently large; the unshifted operator is coercive at every bounded Lambda. The permanent negative witness (4.2) excludes Lambda>=1+epsilon. All assertions concern the infinite operator, not just finite principal matrices.

## 7. Every PSD boundary crosses strictly in one direction

Any boundary of shifted PSD in the possible-transition window has Lambda=1+o(1) by the two preceding signs (and the window excludes any boundary elsewhere). The unshifted block is coercive at all such points. At a PSD boundary the shifted hybrid Schur is singular, since otherwise the full operator would be coercive in a neighborhood. Let v be a nonzero kernel vector, h its head and e its positive baseline Schur norm. It is the true minimizing extension. By (6.1),(6.4), the polynomial f with coefficients v_i/sqrt(S_{2i}), i<N, has baseline norm (1+o(1))e. Its actual finite raw quadratic is o(e²), since v is a kernel vector and the discarded tail quadratic equals the truncated quadratic; the tail block is bounded and the far-tail norm is exponentially small. Equation (4.1) shows that f/e differs from one of ±(b-a)/sqrt(2) by o(1) in baseline norm. The kernel is simple: otherwise a nonzero linear combination of two independent kernel heads could be chosen with its truncated polynomial orthogonal to b-a, contradicting (4.1) and the norm estimate.

For j=0,1,2,3 the normalized evaluation vector is E_R-close to the corresponding unit cardinal, all lying in the low-degree subspace. Thus a has negligible lattice energy at those four indices, whereas b has energy 1-o(1) at j=1. It follows that at least 1/2-o(1) of the baseline energy of f/e lies at j>=4. Hence sum_j j w_j f(q^j)² >=(2-o(1))e². The main derivative interaction 2delta q w0 f(q)Df(q)=-(1+o(1))e², by (4.1) and the rank-two derivation. The compensated derivative (4.3) now gives

    K_actual(f²) <= -(1-o(1)) e².

This finite derivative sign transfers to the infinite quadratic on v. Freeze the hybrid diagonal normalization at the boundary. The compensated raw derivative entries have magnitude <=(i+j+m_t) Rtilde_ij, because the derivative divided by s of log s_n has magnitude <=n. Pairs with one discarded index and both >=m are controlled by the Gaussian convolution, ||(1+j)v_{>=m}||<=exp(O(J))e and ||(1+j)v_{>=N}||<=E_R e+exp(-C5 J)e using (6.1),(6.4); choose C5 large enough. Head-far pairs with the extra linear weights are negligible by the cross Gaussian and ||v0||<=exp(C/s)q^(L²/4)e. Thus their contribution is o(e²). The compensation -m_t Rtilde has zero quadratic on the kernel, as do the derivatives of the diagonal normalization factors. Consequently <v,(partial_L Rtilde)v>/s<0.

For fixed q,rho, operator norm differentiability near the boundary follows from the Gaussian envelopes and the product formula: partial_L log s_n=-sn+O(sn/(delta q^n)), and the corresponding second derivative estimate after the linear cancellation decays in n. The same argument applies to the finite hybrid congruence. Differentiating the finite Schur complement on its kernel yields the quadratic on its minimizing extension, hence the simple zero eigenvalue has strictly negative derivative. All other Schur eigenvalues and the tail block remain positive. There is therefore a left coercive neighborhood and a right non-PSD neighborhood at every boundary. Closedness, initial positivity and permanent exclusion beyond the window imply the shifted PSD set is one interval: any later component would have a first boundary with a positive left neighborhood, a contradiction. At any shifted PSD point in the window Lambda is bounded by (4.2), so the unshifted block is coercive there. The lower theorem gives it throughout the initial region. This proves full connectedness and endpoint independence of K, because the shifted condition itself is independent of K. The known positive y<=u region joins the interval.

All constants are absolute after the fixed cutoff choices and H0 is increased to make the uniform small errors strict. This proves the claimed theorem and Lambda_infty(L_*)=1+o(1). The remaining near-unit regime is bounded H, not the previously uncovered intermediate supercritical strip. No assertion here is made about unrestricted q,rho or the original coefficientwise conjecture.
