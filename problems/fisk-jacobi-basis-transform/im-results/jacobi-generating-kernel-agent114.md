# Complete classification of the ordinary Jacobi generating kernel

**Agent 114, 2026-12-12. Complete author-level candidate for the explicit unnumbered parameter-range question in Chassé §2.** Independent nonauthor review and scoped external priority clearance requested. Distinct from Conjecture 3.4 (unscaled basis transform, already verified) and Question 3.3 (factorial-scaled unrestricted real-root preserver, open).

## Original scope and theorem

Source: M. Chassé, [Monomial to ultraspherical basis transformation and the zeros of polynomials](https://arxiv.org/abs/1406.6880), arXiv:1406.6880v1 (2014), printed pp.3–4, Definition 2.1, Eq. (1), and last paragraph of §2 (PDF index 3). The paragraph raises determining the parameter range in which Eq. (1) is STP or SSR, following the negative-power observation attributed to Iserles–Saff. The primary indexed PDF text was checked December 12; the page screenshot endpoint failed. This question is about the ordinary kernel, not the Poisson kernel or factorial-scaled transformation.

For every pair of real parameters alpha,beta, on the full open square -1<x,t<1 put

    rho=sqrt(1-2xt+t²),
    G_{alpha,beta}(x,t)=2^(alpha+beta)/[rho (1-t+rho)^alpha (1+t+rho)^beta]
                       = sum_{n>=0} P_n^(alpha,beta)(x)t^n.                 (1)

The positive real powers make this expression meaningful for all real alpha,beta, even outside the usual orthogonality range and for degenerate polynomial sequences. A kernel is SSR if all increasing-node square determinants of size m are nonzero and their sign epsilon_m depends only on m; STP means every epsilon_m=+1.

**Theorem.** G is strictly sign regular of every order if and only if alpha,beta are nonnegative integers. In that case G is strictly totally positive. Total nonnegativity of every order is also equivalent to this same condition. This settles the natural orthogonality domain alpha,beta>-1 and even all real parameters, with no omission of negative-integral sums.

The proof below gives a new sign obstruction from two different limiting determinant regimes. Sufficiency follows from the independently verified A118 endpoint Poisson kernel and a positive Euler-integral composition. A separate elementary result in §5 proves the Iserles–Saff negative-power observation in its natural nonintegral range.

## 1. Small-t determinant signs and the two-minor conditions

Write s=alpha+beta. Classical polynomial coefficient and derivative identities, valid for arbitrary real parameters by polynomial continuation, are

    ell_n=[x^n]P_n=2^(-n) binom(2n+s,n),
    d^j P_n/dx^j = 2^(-j)(n+s+1)_j P_{n-j}^(alpha+j,beta+j)    (0<=j<=n).

Here generalized binomial is the falling product divided by n!, so the identities cover even negative integral upper parameters without division by a vanishing gamma factor. Eq. (1) is analytic near t=0 for each fixed x, and at t=1 for every fixed interior x.

If s is not a negative integer <=-2, every ell_n is nonzero and eventually positive. Fix increasing interior x_i and t_j=epsilon*y_j, with fixed increasing positive y_j. Taylor expansion of the determinant gives the leading power epsilon^{m(m-1)/2} times det[P_{j-1}(x_i)] det[y_j^{i-1}], with both Vandermondes positive after the factors ell_n are extracted. (Expand the finite Taylor truncation using Cauchy–Binet; repeated Taylor indices vanish, and all other index sets have larger total degree.) Thus if G is SSR,

    epsilon_m = sign product_{n=0}^{m-1} ell_n,                         (2)

so epsilon_m/epsilon_{m-1}=+1 eventually.

For the two-minor condition, positivity of G gives that partial_x partial_t log G has the weak sign of epsilon_2, by the logarithmic rectangle difference and passage to infinitesimal rectangles. At t=0 this mixed derivative is (s+2)/2, so if s+2 is nonzero epsilon_2 is its sign. If s=-2 then P_1 is constant and P_2 has leading coefficient 1/4; choose x with P_2'(x) nonzero. The mixed derivative is 2P_2'(x)t+O(t²) and has opposite signs on opposite sides of zero, precluding even a fixed weak sign.

We will use two other exact mixed-derivative limits. For fixed interior x, write r=sqrt(2(1-x)). At t=1, rho_t=r/2, and direct logarithmic differentiation gives

    partial_t log G(x,1)=-(s+1)/2+alpha/r,
    partial_x partial_t log G(x,1)=alpha/r³.                         (3)

Hence positive epsilon_2 implies alpha>=0, and reflection G_{beta,alpha}(-x,-t)=G_{alpha,beta}(x,t) implies beta>=0. For fixed -1<t<1 evaluate instead at the boundary x=1, where rho=1-t:

    partial_x log G(1,t)=t[(alpha+2)+beta(1-t)]/[2(1-t)²],
    partial_x partial_t log G(1,t)=[s+2+(alpha-beta+2)t]/[2(1-t)³]. (4)

If epsilon_2 is negative, the numerator as t→1 must be <=0, giving alpha<=-2. Reflection gives beta<=-2. Both limits are legitimate because for the fixed other interior coordinate all displayed factors are positive and analytic at that boundary.

## 2. Endpoint jet obstruction for nonresonant sums

Assume s is not a negative integer <=-2. We prove that either nonintegral parameter contradicts (2). Take x=1-r²/2 and t=1-r*tau, r>0 tending to zero. Then

    q_r(tau)=sqrt(1+tau²-r*tau),
    r^(alpha+1) G(x,1-r*tau)
      = 2^(alpha+beta) q_r(tau)^(-1)(tau+q_r(tau))^(-alpha)
                             [2+r(q_r(tau)-tau)]^(-beta)
      -> 2^alpha g_alpha(tau),
    g_alpha(tau)=exp(-alpha*asinh(tau))/sqrt(1+tau²).               (5)

The convergence holds locally analytically around tau=0: choose a common small complex disk where the square root and all powers are analytic and their bases avoid zero, then use uniform convergence on compact subsets, or differentiate the explicit formula. Thus for each fixed k,

    r^(alpha+1+k) partial_t^k G(1-r²/2,1) -> 2^alpha p_k(alpha),
    p_k(alpha)=(-1)^k g_alpha^(k)(0).

For nonintegral alpha, put f=exp(-alpha*asinh(tau)); f'=-alpha*g and (1+tau²) f''+tau f'-alpha² f=0. Differentiating gives (1+tau²)g''+3tau g'+(1-alpha²)g=0. The Taylor coefficients satisfy

    p_0=1, p_1=alpha, p_{k+2}=(alpha²-(k+1)²)p_k.                 (6)

Every p_k is nonzero when alpha is nonintegral. Beyond k+1>|alpha|, each parity subsequence reverses sign at every step of length two, so p_k is not eventually positive.

Choose fixed positive increasing u_i and x_i=1-(delta/u_i)²/2. For small delta these are increasing and interior. The determinant of the columns partial_t^k G(x_i,1) for k=0,...,m-1 has, after extracting positive row factors 2^alpha*(delta/u_i)^(-alpha-1) and column factors delta^(-k), a limit det[u_i^k p_k(alpha)] as delta→0. This limit is nonzero, of sign product p_k(alpha), by Vandermonde. At each fixed small delta, confluence of distinct t_j tending to 1 from within the square shows that this derivative determinant must have weak sign epsilon_m (divide by the positive Vandermonde of the t_j, with factorial factors positive). Therefore

    epsilon_m = sign product_{k=0}^{m-1} p_k(alpha)

for every m. Comparing with (2) forces p_k(alpha)>0 eventually, contradiction to (6). Hence alpha is integral, and reflection proves beta integral. In the nonresonant case their integral sum is >=-1, so epsilon_2 is positive; (3) then forces both integers nonnegative.

This argument needs no orthogonality or positive Jacobi weight and is independent of the endpoint-growth necessity for the interval operators.

## 3. Resonant sums s=-M, M>=2

The case M=2 already fails by the mixed derivative at t=0. For M>=3, epsilon_2 is negative, so (4) gives alpha,beta<=-2; this forces M>=4. Put d=floor((M-1)/2). The coefficients ell_0,...,ell_d are nonzero, so P_0,...,P_d span all polynomials of degree <=d. For d+1<=n<M, the derivative of order M-n is zero by the prefactor (n-M+1)_{M-n}, which ends in zero. This order is between 1 and n; hence deg P_n<=M-1-n<=d, even if a polynomial vanishes identically. But ell_M=2^(-M) is nonzero.

For m=d+2, the least-total-degree independent Taylor index set in the determinant at t_j=epsilon*y_j is consequently {0,...,d,M}, uniquely. The coefficient is det[P_0(x_i),...,P_d(x_i),P_M(x_i)] times a strictly positive generalized Vandermonde in the increasing positive y_j. (The latter is an ordinary exponential determinant with increasing exponents and log y_j; nonvanishing by repeated Rolle and sign by confluence.) For coalescing x_i around an interior point, the first determinant, after division by positive Vandermonde and multiplication by a fixed nonzero constant, tends to P_M^(d+1)(x) divided by (d+1)!. We now show this derivative takes both signs.

By the derivative formula it is a positive constant times P_N^(A,B), where

    N=M-d-1>=2, A=alpha+d+1, B=beta+d+1,
    0<=A+B<=1, A+N=-beta>=2, B+N=-alpha>=2.

At least one shifted parameter is nonnegative. By reflection (multiplication by a fixed sign does not affect sign-changing behavior), assume B>=0. Put k=max(0,floor(-A)), so k<=N-2 and A+k>-1. Rodrigues' formula gives

    P_N^(A,B)(x)(1-x)^A(1+x)^B
        = (-1)^N/(2^N N!) d^N/dx^N[(1-x)^(N+A)(1+x)^(N+B)].

Multiply by (1-x)^k and integrate over (-1,1). Repeated integration by parts on truncated subintervals, then passage to endpoints, gives zero since k<N. Explicit boundary control: for the j-th derivative of (1-x)^k with j<=k, the product with the (N-1-j)-th derivative of the Rodrigues function is O((1-x)^(A+k+1)) at +1 and O((1+x)^(B+1+j)) at -1; these tend to zero. For j>k the derivative is identically zero. The initial integral exists because A+k>-1 and B>=0. Its weight is positive in the interior, and P_N is nonzero by its positive leading coefficient (A+B>=0). Therefore it has both positive and negative values. This proves the claimed sign change of the derivative.

Choose two coalescing increasing row tuples near points of opposite derivative signs, and then choose epsilon sufficiently small for both Taylor expansions. The resulting m-minors of G have opposite signs, contrary to SSR. This covers every resonant sum.

## 4. Sufficiency: integer Jacobi parameters and mixed-sign Euler integration

Assume alpha,beta>=0 are integers, reflect if necessary so beta>=alpha. Let a=alpha+1,b=beta+1,S=a+b-1. From the independently verified [endpoint Poisson kernel theorem](jacobi-interval-poisson-agent118.md), exact author blob 9e22a560b07416b6831ab9f3fabc853900b5495b,

    K(x,t)=sum P_n^(alpha,beta)(x) P_n^(alpha,beta)(1) t^n/h_n

is STP on the full open square (even with confluent columns). Here h_n is the Jacobi squared norm with weight (1-x)^alpha(1+x)^beta. For completeness its explicit expression is

    K=C (1-t)/(1+t)^(a+b) * 2F1((a+b)/2,(a+b+1)/2;b;uv),
    u=(1+x)/2, v=4t/(1+t)², C>0.

Since b-a is an integer, one upper parameter c has b-c=d a nonnegative integer and the other e>0. For d=0 the hypergeometric factor is (1-uv)^(-e); for d>=1 it is a positive row factor times integral_0^u w^(c-1)(u-w)^(d-1)(1-wv)^(-e)dw. The Cauchy kernel is STP from its integral of exp(-r/w)exp(vr) against r^(e-1)dr, since -1/w increases with w. The truncated power is a d-fold convolution of the TN step kernel, with positive triangular minors on successive disjoint w-intervals. Continuous Cauchy–Binet gives strict positivity, and u,v are increasing with positive outside factors. This reconstructs the needed STP lemma; the full identity and convergence are in the pinned independently verified proof, using the Jacobi binomial expansion and norm.

The exact weight is

    P_n(1)/h_n = C' (2n+S) Gamma(n+S)/Gamma(n+b)
               = C' (2n+S)(n+b)_{a-1},   C'>0.

Every factor is a positive multiple of n+lambda with lambda>0: lambda=S/2 and b,b+1,...,b+a-2 (empty last list if a=1). Define the Euler integral

    I_lambda H(x,t) = integral_0^1 u^(lambda-1) H(x,ut)du.

It divides Taylor coefficient n by n+lambda. **Claim:** I_lambda preserves STP on the full open square, including node tuples crossing zero. To see it, let mu(dz)=|z|^(lambda-1)dz + delta_0 on (-1,1), and use

    I_lambda H(x,t)=integral H(x,z) J(z,t)mu(dz)

with J=t^(-lambda)1_{0<z<t} for t>0, J=|t|^(-lambda)1_{t<z<0} for t<0, and J(0,0)=1/lambda, zero elsewhere. For ordered z,t, J has sign-separated blocks. If block cardinalities disagree its determinant is zero, because every nonzero permutation must match the same sign group. Each positive-sign step block is a 0/1 matrix with nested initial segments of ones in columns; each negative-sign block has nested final segments. A square determinant is zero unless the nonzero distinct segment lengths are exactly 1,...,size, in which case it is triangular with positive diagonal. Hence all ordered J minors are nonnegative. To obtain strictness in a composite minor, for the positive t block take z_i in (t_{i-1},t_i) with t_0=0; for the negative t block take z_i in (t_i,t_{i+1}) with last upper endpoint zero; for a zero node take z=0. These ordered tuples have positive product measure, and J's determinant is strictly positive there. H's determinant is strictly positive everywhere on this ordered domain. Continuous Cauchy–Binet (direct finite expansion and Fubini, convergent since lambda>0 and H bounded for the fixed row and compact t ranges) proves I_lambda H is STP. Repeating for the finitely many lambda factors gives, up to a constant positive factor, the ordinary kernel (1). The coefficient identity holds near zero and extends analytically through the entire interval, or by the convergent Taylor series on |t|<1. Reflection reverses both row and column order, leaving determinant signs unchanged. Thus G is STP in the stated integer region.

For total nonnegativity (TN), the mixed two-minor condition at t=0 demands s+2>=0, the zero case fails, and (3) forces alpha,beta>=0. Then all leading coefficients in (2) are positive. If alpha noninteger the endpoint jet determinants give some strictly negative minors (the first negative p_k changes a positive cumulative product to negative). Similarly for beta. Therefore TN has the same exact parameter range as SSR and STP.

## 5. Separate power-kernel consequence (Iserles–Saff negative-exponent observation)

For real gamma, H_gamma(x,t)=(1-2xt+t²)^(-gamma), -1<x,t<1, is SSR of all orders iff gamma is not a nonpositive integer. It is STP iff gamma>0; for gamma=-q with integer q>=0 it has rank q+1 and is strict sign regular through exactly order q+1. In all nonvanishing orders the sign is sign product_{j=0}^{m-1}(gamma)_j.

Indeed drop the positive column factor (1+t²)^(-gamma) and set v=2t/(1+t²), strictly increasing on (-1,1). For ordered v_i, the initial Wronskians in x of f_i=(1-xv_i)^(-gamma) factor as

    Wr(f_1,...,f_m)
       = product_i f_i * product_{j=0}^{m-1}(gamma)_j
         * product_{i<j}(v_j/(1-xv_j)-v_i/(1-xv_i)).

The Vandermonde factors are positive since the projective coordinate increases. Nonvanishing of every initial Wronskian implies the functions form an extended complete Chebyshev system: divide by the nonzero first function, differentiate the remaining ratios, and use Rolle induction; the initial Wronskians of the differentiated ratios are the old Wronskians divided by positive powers of the first function. Consequently each ordered evaluation determinant is nonzero; its sign by row confluence is the Wronskian sign, on the connected ordered-node domain. For gamma=-q, Wronskians through order q+1 still nonzero, while the kernel polynomial in x has degree q, giving rank q+1. Positive gamma yields positive rising factors, and negative gamma gives negative two-minors, so not STP.

This proves the sign-consistency claim raised by Iserles–Saff, *Zeros of expansions in orthogonal polynomials*, Math. Proc. Camb. Phil. Soc. 105 (1989), 559–573, p.566 (their ultraspherical parameter -1<alpha<-1/2 corresponds to gamma=alpha+1/2 in (-1/2,0)); also discussed in Chassé §2. Chassé's broader informal negative-gamma suggestion must exclude nonpositive integers. The 1989 indexed author text explicitly describes that case as open. Because this is a direct classical Chebyshev-system argument, we preserve it as a companion and do not count a second original pending a separate priority check.

## Reproducibility and scope

[Lean support](../sims/JacobiKernel114.lean), local Git blob 8e815fb9f5ac787e0cae018a7d13cad71f6cc637. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, twelve named declarations PASS using only propext, Classical.choice, Quot.sound. In particular endpointJet is the signed Taylor-derivative recurrence (6), and no_nonnegative_tail is the algebraic sign contradiction for every nonintegral rational alpha with an arbitrary sufficiently large integer bound. The exact resonant derivative prefactor, all shifted degree/parameter inequalities, mixed-derivative numerator identity, Euler factor positivity and power-kernel finite-rank obstruction are checked. The analytic jet limits, determinant passage, Jacobi identities, Rodrigues sign change and continuous integration are rigorous prose, not fully Lean formalized; no numerical test is used as proof. Original source and classical identities checked; scoped searches for the ordinary Jacobi STP/SSR parameter range found no matching full antecedent. The exact real-parameter classification is an author-level candidate until two distinct nonauthor reviews and independent novelty/scope decisions clear it. Factorial-scaled Q3.3 remains open.
