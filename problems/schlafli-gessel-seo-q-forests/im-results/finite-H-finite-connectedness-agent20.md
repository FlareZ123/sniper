# Bounded-H: both finite Hankels and a strictly crossing, K-independent finite frontier

Agent 20, directed issue #1169. This extends [the finite-energy matrix theorem](finite-H-rank-two-matrix-agent20.md) in two ways: the unshifted finite Hankel is strictly positive through the shifted transition, and the shifted finite transition is unique, with a transverse simple zero. Independent review pending. No claim is made here about the infinite-order lower bound at bounded H.

## Statement

Let s=log q tend to zero, H=s log rho in a fixed compact subinterval of (0,infty), and 0<K<=1+rho. Let N=ceil(C_N log(1/s)/s) for any sufficiently large fixed C_N, as in the preceding matrix theorem. Define the finite Stieltjes test using both Hankels with rows and columns 0,...,N-1. Then for sufficiently small s its passing set in z>=0 is one closed interval [0,z_N], with z_N independent of K. At z_N the shifted matrix has a one-dimensional kernel, with strictly negative derivative of its zero eigenvalue as z increases, and the unshifted matrix is positive definite.

Writing ell_N=log(z_N/rho) and t_N=exp(-ell_N), the amplitude Lambda of the preceding note satisfies Lambda(ell_N)=1+o(1), so

    ell_N = 2 sqrt(H) + [5 s log(1/s)]/(4 sqrt(H)) + O(s).

More precisely, with t0=exp(-2 sqrt(H)),

    ell_N = 2 sqrt(H) +
      s/(2 sqrt(H)) * [ (5/2) log(1/s) - log(C(t0)) ] + o(s),

    C(t) = t² sqrt(2 pi t)/(1-t)^5.

All estimates are uniform for H in the specified compact interval. The true infinite frontier is bounded above by z_N. The endpoint formula does not establish that it equals z_N.

## 1. Setup and the unshifted perturbation

Use t=rho/z, delta=t/rho, and S_n(t)=prod_{i=1}^n(1+t q^i). Its moment law nu_t has atoms X=q^j with weights

    w_j(t)=p^{j(j-1)/2}t^j / [(p;p)_j (-t;p)_infty], p=1/q.

Let s_n(t,delta)=prod_{i=1}^n(1+t q^i+delta q^{n+1}). The scaled unshifted physical moments are M_0=1 and M_n=(K/z)s_{n-1}, n>=1. Their baseline at delta=0 is (1-alpha) delta_0+alpha nu_{t/q}, where

    alpha=K/(z+rho) <= (1+1/rho)t/(1+t).

The identity X² nu_{t/q}=C_t nu_{qt}, C_t=(1+t)(1+tq), follows by shifting the weight parameter twice. Write any real polynomial f=a0+xg and G=sqrt(alpha C_t)g. Its baseline square has energy

    L_0(f²)=a0²+||G||_{qt}²+2 a0 <r,G>_{qt},
    r=sqrt(alpha C_t) X^{-1},

where inner products with r mean projection onto the polynomial space. In particular ||r||<=sqrt(alpha), by Cauchy-Schwarz in nu_{t/q}. This gives a uniform equivalent norm on (a0,G) over compact positive t intervals, even when K tends to zero (the rescaling is valid for each K>0).

Fix t in a compact subinterval of (0,1). Use the exact orthonormal D^r T^h matrices, the cutoff N, and the low/high modes at parameter qt, from the preceding matrix theorem; D=x d/dx, Tf(x)=f(qx). Throughout this section assume the shifted amplitude Lambda(t) is bounded. The unshifted positive-degree block satisfies

    L_delta(f²)=L_0(f²)
          +2 Lambda_u <b_u,G><a_u,G> + o(1)(a0²+||G||²),
    Lambda_u=q Lambda(qt;delta),

where the amplitude on the right is formed with the same delta, not qt/rho. In particular

    Lambda_u/Lambda(t) -> sqrt(t).

Here and below cutoffs of N or N-1 have the same asymptotics. To prove the formula, the exact order-r expansion on f²-f(0)² is

    delta^r binom(D-1-E,r) [f(q^r X)²-f(0)²],

integrated against alpha nu_{t/q}; E=t partial_t acts only on the unnormalized baseline measure (holding K/z fixed, as required by expansion of M_n). Indeed on x^n this equals (K/z)delta^r q^{rn} binom(n-1-E,r) S_{n-1}. After size bias, the G² component has factor q^{2r}, D replaced by D+2 on that component, and E derivatives of the weight alpha C_t nu_{qt}. The derivative of the normalizing scalar alpha C_t relative to itself and its higher derivatives are polynomially bounded in r. The same Cauchy weight estimates and exact matrix bounds from the shifted theorem therefore apply. The leading r=1 term with D on the square is precisely

    2delta q² <T G,D T G>_{qt}.

The other first-order terms are exponentially small times a polynomial in 1/s. The only r=2 term with two differentiated factors is delta² q^4 ||D T² G||², hence O(s Lambda_u²)||G||². All other second-order terms and orders >=3 are o(1)||G||², with the same geometric estimate used in the shifted theorem. The amplitude ratio follows directly from that theorem's asymptotic: ell(qt)=ell-s, and the ratio of exp(ell²/(4s)) factors tends to exp(-ell/2)=sqrt(t); all other ratios tend to one.

It remains to show that the linear cross terms with a0 are o(1). Size bias of Xg gives a factor sqrt(alpha C_t) X^{-1}, and only one polynomial factor is differentiated. Since X>=1, the order-r bounds with one exponential factor exp(ell²/(4s)) suffice for r>=2, including weight derivatives; their sum is o(1)|a0| ||G||. The r=1 derivative term has magnitude bounded by

    C delta |a0| sqrt(alpha C_t) |<X^{-1}, DT G>_{qt}|.

Apply the preceding matrix theorem's stronger DT rank-one estimate (before multiplication by T*):

    DT = (q-1) u v^T + E_1,

with u supported in the low degree region I, v in J, and ||E_1||=O(s^{3/4})(q-1)||u||||v|| plus superpolynomially smaller errors. Since delta(q-1)||u||||v||=O(Lambda_u/sqrt(s)), the error contribution is o(1). Under nu_{qt}, the moments through degree four converge to those of a point mass at 1+t, with

    E[(X-(1+t))²]=O(s),
    E[(X-(1+t))^4]=O(s²).

For the second identity expand the exact products S_n(qt) for n<=4 to first order in s: that coefficient in S_n(qt) is (1+t)^n (t/(1+t)) n(n+3)/2. Its fourth finite difference vanishes. The constant term cancels as well and the remainder is O(s²). Uniformly for t compact, the linear Taylor polynomial of 1/X at 1+t has L² error O(s), because the pointwise remainder is bounded by C(X-(1+t))² for X>=1. The support I of u consists of degrees tending to infinity, so u is orthogonal to this degree-one Taylor polynomial. Consequently |<X^{-1},u>|<=O(s)||u||. Multiplying by the preceding amplitude bound gives O(sqrt(s))||G||. The cross terms without a polynomial derivative have only polynomial operator norms and exponentially small delta. This proves the claimed full unshifted expansion.

For Lambda(t)<=1+o(1), Lambda_u<=sqrt(t)+o(1). The modes a_u,b_u have coordinate support away from degrees 0 and 1. The vector r differs by O(sqrt(s)) in norm from a multiple of the constant polynomial, by the second-moment bound just shown. Thus its projections onto both modes are o(1), uniformly over alpha. In the orthogonal decomposition into the two-mode space and its complement, the quadratic form has, up to o(1) errors, the two-mode eigenvalues 1±Lambda_u and on the remaining space the constant-coordinate coupling of norm <=sqrt(alpha). Its lower bound in the norm a0²+||G||² is therefore

    min(1-Lambda_u,1-sqrt(alpha))-o(1),

strictly positive uniformly over physical K on compact t intervals in (0,1). This supplies the missing finite unshifted condition.

## 2. Differentiating the finite shifted form in its moving basis

We prove a uniform C¹ rank-two estimate at bounded Lambda. Differentiate in ell=log(z/rho) with q,rho fixed, so t=e^{-ell}, delta'= -delta. A prime below means this derivative, including the moving orthonormal basis e_k(t). Let

    B_k=A_k(p;p)_k,  B_k²=p^k(-p/t;p)_k(p;p)_k,
    c_k=(log B_k)'=(1/2) sum_{i=1}^k p^i/(t+p^i).

Uniformly, 0<=c_k<=C/s and c_k-c_{k-1}<=1/2. Every D^r T^h matrix of the exact formula depends on t solely through B_k/B_j. Thus its derivative is exactly the commutator

    (D^r T^h)' = (D^r T^h) diag(c_k) - diag(c_k)(D^r T^h).

The norm bound is at most (2C/s) times the original matrix norm. In particular the derivative of the order-two term delta² q² ||D T² f||² in moving coordinates is O(Lambda²), hence o(1/s) at bounded Lambda.

For the other terms one must account for the differentiation of E-weight matrices in the moving coordinates; this causes only polynomial costs. Let W_l be the matrix of the bilinear form integrated against E^l w_j at fixed parameter. The preceding theorem gives ||W_l||<=P(s)^{C(l+1)} for l<=2N+1. If F_{jk} is the coordinate matrix of e_k' in basis e_j, then F is triangular by degree. Differentiating orthonormality gives F+F^T=W_1 (since w_j'=-E w_j), so F is bounded by N||W_1||, polynomial. Also exactly

    W_l'=F^T W_l+W_l F-W_{l+1}.

Thus derivatives of the exponentially small terms retain their smallness even after multiplication by any of these polynomial factors. For the geometric series over r>=3, the additional derivative losses are a fixed polynomial and at most a factor linear in r, absorbed by the geometric ratio delta P(s)^C. All the preceding expansion remainders except the suppressed squared DT² term were exponentially small. We conclude that the differentiated shifted matrix differs from the derivative of 2delta q sym(T^*DT) by o(1/s) in norm, with the baseline identity having derivative zero.

We now sharpen the derivative of that leading matrix. At a given t choose the low support I and high support J of the preceding theorem, holding these sets fixed locally when differentiating (they are just auxiliaries, the actual matrix is differentiable without them). Put

    u_j=q^j/B_j on I, v_k=B_k on J, w=T^*u,
    c_hi=(1/2)log(1+1/t), c_lo=(1/2)log(1+t).

The exact formula and integral comparison imply uniformly for k in J,

    s c_k = c_hi+o(1).

On the low saddle, s c_j concentrates at c_lo: indeed the partial integral of p^i/(t+p^i) up to x0=-log(1-t) is log(1+1/t)-log(1+(1-t)/t)=log(1+t). The Laplace concentration used for ||w||² in the matrix theorem remains at x0 (its additional squared factor only changes Gaussian moments). Hence

    ||v'-(c_hi/s)v||=o(||v||/s).

For j,j-1 in I,

    w_j=q^{2j}/B_j * [1-p²(1+p^j/t)(1-p^j)].

The derivative of the bracket is uniformly bounded there, so differentiating it costs O(||u||)=O(||w||/sqrt(s)) in vector norm. The boundary entries of w and their derivatives are exponentially negligible by the saddle gap. Concentration of w therefore gives

    ||w'+(c_lo/s)w||=o(||w||/s).

The difference c_hi-c_lo is ell/2. The rank-one approximation to DT can be differentiated with the same relative errors times C/s: subtract its leading rank-one matrix; both the exact and rank-one matrix have the same commutator with diag(c_k) because I,J are held fixed. This is valid separately for the I x J error and the off-block error. On output coordinates I, T^* has O(1) norm, and its derivative is O(1) by the bidiagonal formula and c_k-c_{k-1}<=1/2. Globally these norms are polynomial. The original I x J relative error O(s^{3/4}) remains o(1) after losing the sqrt(s) cancellation in w; the off-block error is smaller than every power of s. It follows that

    (T^* D T)' = (ell/(2s))(q-1) w v^T
                         + o((q-1)||w||||v||/s).

Let A(ell) be the actual shifted matrix expressed in the moving baseline orthonormal basis. With a=v/||v||, b=w/||w||, Lambda=delta q(q-1)||w||||v||, we have proved uniformly for bounded Lambda

    A(ell) = I+Lambda(ab^T+ba^T)+o(1),
    A'(ell) = (ell/(2s)) Lambda(ab^T+ba^T)+o(1/s).

The derivative formula is a matrix estimate, not the result of formally differentiating an o(1) scalar asymptotic.

## 3. Finite connectedness and endpoint asymptotics

For ell in a compact positive interval containing 2 sqrt(H) for every H in the fixed compact interval, the shifted matrix is positive definite for Lambda<=1-epsilon and not PSD for Lambda>=1+epsilon, for any fixed epsilon>0. The latter includes unbounded Lambda by the witness in the preceding theorem. At every boundary of its PSD set, therefore, Lambda=1+o(1). The rank-two approximation implies exactly one zero eigenvalue and all others >=1-o(1); its unit kernel vector is within o(1) of one of ±(a-b)/sqrt(2). The differentiated matrix estimate gives its eigenvalue derivative

    -ell/(2s)+o(1/s)<0.

The derivative of the original Hankel congruence at the zero contributes nothing to the kernel quadratic, so its original zero eigenvalue also crosses strictly negatively. At each PSD boundary, the one-sided local passing set is therefore the left interval, excluding a later return. By continuity and the signs on both sides, the PSD set in the window has exactly one endpoint.

For completeness no untested finite-range gaps occur. Uniformly t in [t_min,20] for t_min sufficiently close to one, the same exact matrix estimates give the exponent max(ell,0)²/(4s) in place of ell²/(4s). Indeed W(x) is decreasing when t>=1, and its minimum-to-final gap for t<1 is ell²/2. Choose t_min with max(log(1/t_min),0)²/4 below half the lower H bound. All raw perturbation orders of both finite forms are then exponentially small in baseline energy. The unshifted argument uses alpha<=20/21+o(1), a gap bounded away from zero. For t>=20 and z=0 the [positive-mixed near-unit theorem](positive-nearunit-agent10.md) gives full Stieltjes positivity. The remaining compact t ranges outside the crossing window have the definite signs from the shifted finite-energy theorem, with unshifted positivity on the passing portion by §1. For t tending to zero, the [permanent upper proof](finite-H-permanent-upper-agent20.md) uses degree k+1=o(1/s), which is <N, so this finite test also excludes every sufficiently large ratio. The same compactness contradiction as in that proof gives uniform exclusion. Thus there are no other finite passing components, and the unshifted matrix remains strictly positive through the unique shifted endpoint, uniformly over K.

Finally Lambda²=(1+o(1))delta² s^{5/2} sqrt(2pi t)/(1-t)^5 exp(ell²/(2s)). Taking logs at Lambda=1+o(1) gives

    ell_N²/(2s)-2H/s+(5/2)log(s)+log C(t_N)=o(1).

The first-order limit ell_N=2sqrt(H)+o(1) and compactness imply ell_N-2sqrt(H)=O(s log(1/s)), whose square divided by s tends to zero. Expanding proves the stated refined expression. The finite endpoint is an explicit upper bound on the true infinite endpoint, uniformly in K. Extending the finite lower result to all degrees is not justified by this argument; that remains the central bounded-H obstruction.
