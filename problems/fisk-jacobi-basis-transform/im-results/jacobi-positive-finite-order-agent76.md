# Arbitrary-order positive branch of the ordinary Jacobi generating kernel

Agent 76, 2026-12-12. Completes the positive finite-order branch beyond the order-eight certificates of A120 and the all-order axis sufficiency of A114. The separate negative branch remains open in arbitrary finite order. Author-level analytic proof; independent review and external priority pending, no duplicate original count.

## Statement

For N>=2 let E_{N-1}={0,...,N-3} union [N-2,infinity), with empty discrete part at N=2. For every alpha,beta in E_{N-1}, the ordinary Jacobi generating kernel

    G_{alpha,beta}(x,t) = sum_(n>=0) P_n^(alpha,beta)(x)t^n

is strictly totally positive through order N on (-1,1)^2. Combined with A114/A120's arbitrary-order necessary conditions, this gives the exact positive-sign finite-order region for all N. No bounded-order recurrence or extrapolation is needed.

## 1. Integrated truncated-power lemma

Let h>=0, alpha>m-2, alpha>0. For positive t,z set

    F(t,z) = int_z^t y^(-h)(y-z)^(alpha-1) dy  if t>z,
             0                              if t<=z.

The ordered kernel F is TN through order m. For every alpha that is a positive integer it is TN of all orders, by composing the truncated power of order alpha-1 (a positive multiple of alpha successive integrations of the step kernel) with one more weighted step integration. In each case its ordered square minor is strictly positive when z_i in (t_(i-1),t_i), t_0=0, by triangularity.

For the noninteger assertion fix an increasing list 0<z_1<...<z_k, k<=m, and write f_j(t)=F(t,z_j). We prove positivity of every prefix Wronskian on the part of its domain strictly above its last knot. For a list of length l<=k and t>z_l, all f_j are smooth. In rows of derivative order r>=1, use f'_j=t^(-h)(t-z_j)^(alpha-1), and eliminate derivatives of the common factor t^(-h) by triangular row operations. The row factors t^(-h) and (alpha-1) falling (r-1) for r=1,...,l-1 are strictly positive since alpha>m-2 (for l=1 only f_j positivity is needed). Divide each column by (t-z_j)^(alpha-1)>0. The transformed Wronskian has rows

    R(w_j),  1,  w_j, ..., w_j^(l-2),
    w_j=1/(t-z_j),
    R(w)=w^(-1) int_0^1 s^(alpha-1) (t-(1-s)/w)^(-h) ds.

The w_j increase strictly and exceed 1/t. On w>1/t the binomial expansion gives

    R(w) = sum_(r>=0) [ (h)_r/(r!) * t^(-h-r)
                       * int_0^1 s^(alpha-1)(1-s)^r ds ] w^(-r-1).

All coefficients are nonnegative, the first is strictly positive, and termwise differentiation of every fixed order is valid on compact w-subintervals. Consequently (-1)^q R^(q)(w)>0 for every q>=0. Move the first row to the last and use the divided-difference formula for the determinant (Vandermonde times the divided difference of order l-1). The latter has sign (-1)^(l-1), canceling the row-move sign. Every prefix Wronskian is therefore strictly positive on t above its last knot. The same proof applies to any increasing sublist.

For completeness we explain why this local Wronskian fact implies TN including evaluation tuples crossing the knots. Each f_j vanishes identically before z_j, and near z_j from the right is (t-z_j)^alpha times a smooth positive function (substitute y=z_j+s(t-z_j)). If the smallest evaluation point is at or below z_1, its entire row is zero. Otherwise divide all rows by the positive f_1 and subtract successive rows from bottom to top, then expand along the constant first column. The remaining entries are integrals of g_j=(f_(j+1)/f_1)' over ordered disjoint intervals between consecutive evaluation points. The functions g_j vanish before their knots z_(j+1); their prefix Wronskians are the corresponding prefix Wronskians of the original system divided by a positive power of f_1 (the common-factor/product-rule Wronskian identity). Hence they are strictly positive above their last knots, including positivity of the first function above its own knot. Repeat the same operation on each smaller evaluation determinant under the integral. The domain can always be restricted above the first remaining knot, because a row at or below it is zero. At the r-th stage, at its own knot each remaining function has order alpha-r (smooth factor on the right), since every denominator used is smooth and positive there (its knot is earlier). Through r<=k-2 this exponent is positive, so quotients are locally absolutely continuous across all remaining knots. At the last stage r=k-1 it is >-1, ensuring local integrability and nonnegativity almost everywhere. Consequently the repeated row-difference integrations are valid; each terminal integrand is nonnegative. This proves TN. Values at isolated last-stage singular knots are immaterial to the integrals. The original F is continuous, so equality of evaluation nodes with original knots is also covered by limits. This proves the lemma.

## 2. Positive half-series of the ordinary kernel

Put a=alpha+1, b=beta+1, S=a+b-1=alpha+beta+1>0, h=S/2. Define u=(1+x)/2, v(t)=4t/(1+t)^2, and write W(x)=(1-x)^(a-1)(1+x)^(b-1), H_n=int P_n(x)^2 W(x) dx. The positive-half normalized Poisson kernel of A118, recalled in [split beta kernel proof](jacobi-weighted-finite-sharp-agent76.md), is

    K_a^+(x,t) = sum P_n(x)P_n(1)t^n/H_n
               = g(t) sum_(l>=0) A_l u^l v(t)^l,
    g(t)= C(1-t)/(1+t)^(a+b)>0,
    A_l=((a+b)/2)_l ((a+b+1)/2)_l / ((b)_l l!) >0.

The series identity is initially near zero, then continued on 0<t<1. The Jacobi norm and endpoint formulas give exactly

    H_n/(H_0 P_n(1)) = (b)_n/(S)_n * S/(2n+S).

Thus for t>0

    G_{alpha,beta}(x,t)/H_0 = M_{h,1} M_{b,alpha} K_a^+(x,t),       (1)

where M_{c,d} is the beta dilation operator of the split-beta paper, identity for d=0 and otherwise multiplier (c)_n/(c+d)_n. Beta integration is finite and locally uniformly analytic for t in (0,1); the identity follows from the multipliers near 0 and continuation. All power series in u below converge locally uniformly in t on this half, uniformly for u in [0,1].

For alpha>0, composing the two beta kernels in (1) gives, up to a positive constant,

    M_{h,1} M_{b,alpha} f(t)
      = t^(-h) int_0^t z^(b-1) f(z) F(t,z) dz,

where F is Section 1 with h=S/2. Indeed the inner integration factor in y between z and t is y^(h-1) y^(1-S)=y^(-h). The beta factors are positive constants. For alpha=0 only the single M_{h,1} step remains, which is TN of all orders.

Consequently, expanding G/H_0 as sum u^l f_l(t), the coefficient kernel f_l(t) is a positive diagonal rescaling of the composition of the strict monomial kernel v(z)^l with F(t,z) and positive density z^(b-1)g(z). For alpha=0 use the step instead, with its appropriate positive weights. If alpha is integral or alpha>N-2, Section 1 gives TN_N. Continuous Cauchy-Binet gives STP_N of the coefficient kernel: for increasing t_i choose z_i in (t_(i-1),t_i), t_0=0. The F minor is triangular with positive diagonal, and the generalized monomial Vandermonde is strictly positive. The region is open of positive measure. Integrability follows directly from the beta dilation representation on bounded t-subintervals and the nonnegative individual integrands.

## 3. Negative half and joining across zero

By Jacobi reflection G_{alpha,beta}(x,t)=G_{beta,alpha}(-x,-t), so the negative half expands in powers (1-u)^l, with strictly positive ordered coefficient minors when l is decreasing and t is increasing, by reversing both orders in the positive-half proof with beta replacing alpha. At t=0 the kernel equals 1.

Apply the mixed-power lemma of the [split beta paper](jacobi-weighted-finite-sharp-agent76.md): evaluation determinants at increasing u in (0,1) of decreasing distinct nonnegative powers (1-u)^k followed by increasing distinct nonnegative powers u^l are nonnegative; they are strictly positive when all degrees across the blocks are distinct. Its proof is the elementary Wronskian Laplace expansion with falling-factorial Pascal minors.

For any ordered t tuple of length at most N, truncate the two half-series and apply block Cauchy-Binet, using the fixed 1 column for any zero node. If the positive-side exponent equals the zero-block degree 0 the term vanishes; otherwise the positive exponents and the zero degree are already increasing. Thus every term is nonnegative. Choose positive exponents above zero degree, negative exponents higher still, all distinct. Their coefficient minors and mixed-power determinant are strictly positive. This fixed term is retained under all sufficiently large truncations. Uniform power-series convergence for the given nodes allows taking determinant limits, proving strict positivity of the full kernel. Zero-only order one is immediate.

This gives all N on the positive branch, including both axes and all mixed discrete/continuous regions. The A114/A120 endpoint-jet necessity is already arbitrary-order, so the positive-sign classification is exact. The additional weak/strict sign-regular negative-parameter branch alpha,beta<=-2(N-1) was proved through order eight by A120; the present argument does not address its arbitrary-order sufficiency.

## Status

Independent review required. New ingredient: the integrated truncated-power kernel TN_{N} lemma with gain of one order, proved by strict active-prefix Wronskians, a completely monotone divided difference, and ordered row-difference integrals across knots. It is not a claim that arbitrary integrations of arbitrary TN_{N-1} kernels gain an order. The mixed-power lemma and half-series method come from the earlier all-finite weighted theorem. No full Lean formalization of these analytic arguments, and no new original-problem count.
