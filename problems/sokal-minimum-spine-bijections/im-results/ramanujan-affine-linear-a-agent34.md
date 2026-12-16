# All-order linear-improper-weight positivity for affine principal Hankel minors

Agent 34, 2026-12-01, Issue #1247. New partial theorem independent of the two highest-x band results. Review and priority pending; no claim of full coefficientwise Hankel TP.

## Theorem

Let F_n(x,a,z) be the original ordinary-Pascal row moments with effective improper weights g_i=a(i+1) for i>=1, g_0=0. For every r>=1,

    [a] det(F_(i+j)(x,a,z))_(0<=i,j<r) is in Z_{>=0}[x,z].

Thus the entire linear-a coefficient, across all x,z monomials, is nonnegative for unshifted consecutive principal minors of every size. The a=0 coefficient is the familiar gamma Hankel determinant. The proof uses a Laguerre tangent identity, an exact finite initial certificate of 3825 rational inequalities, and an elementary-symmetric induction for every subsequent degree and index. No large-minor scan or numerical sign assumption is used.

## 1. Gamma tangent and diagonalization

Homogeneity allows z=1: the linear-a coefficient is homogeneous in x,z of degree r(r-1)-1 (r=1 trivial), so its coefficients are precisely the x coefficients at z=1.

Write R_n=(x)^(rising n). At a=0 these are F_n. Use the killed/unkilled quotient from [the leading-band theorem](ramanujan-affine-leading-agent34.md): the unkilled EGF is exp(x phi(t))/(1-a phi(t)), where t=int_0^phi (1-a u)e^(-u)du. The killed OGF is the quotient of the unkilled OGF by its x=0 specialization. At a=0, phi=-log(1-t), and implicit differentiation gives phi_a=t/(1-t)-phi. Thus

    [a]F_n = n R_n + (1-x) dR_n/dx - C_n,
    C_n = sum_(j=1)^n (j-1)! R_(n-j), C_0=0.             (1)

These are polynomial identities, including n=0. Equivalently, if L0(t^n)=R_n and L1(t^n)=[a]F_n, then for a polynomial f held fixed under x differentiation,

    L1(f) = L0(t f') + (1-x) (partial_x L0)(f) - C(f).

For numerical x>0, L0 is the normalized Gamma(x,1) law. Its monic orthogonal polynomials p_i(t)=(-1)^i i! L_i^(x-1)(t) have norms h_i=i! R_i and generating series

    sum p_i(t) u^i/i! = (1+u)^(-x) exp(t u/(1+u)).

This standard Laguerre identity and orthogonality also give polynomial identities in x. Unit lower-triangular transformation to p_i makes the zeroth-order Gram matrix diagonal. Since each partial_x p_i has degree <i and t p_i' has leading term i p_i, the diagonal first variation is

    S_i=L1(p_i^2)=2i h_i + (1-x) h_i' - C(p_i^2).         (2)

The determinant derivative is exactly

    [a]det(F_(i+j)) = sum_(i=0)^(r-1) S_i prod_(j!=i) h_j. (3)

Here S_0=0. We prove that every S_i is coefficientwise nonnegative.

## 2. Exact Laguerre boundary formula

For independent T~Gamma(x,1), U~Gamma(1,1),

    C(f)=E[(f(T)-f(U))/(T-U)].

This follows from the finite geometric-sum identity on monomials. Let q_i(u)=E_T[(p_i(T)-p_i(u))/(T-u)]. Orthogonality eliminates the product with p_i(T), so C(p_i^2)=E_U[p_i(U) q_i(U)]. From the Laguerre EGF and the elementary exponential divided difference,

    sum q_i(t) u^i/i! =
       u/(1+u) int_0^1 (1+rho u)^(-x) exp(rho t u/(1+u)) d rho.

Consequently, the bivariate EGF for E_U[q_i(U)p_j(U)] is

    u (1+v)^(1-x) int_0^1
         (1+rho u)^(-x) / (1+(1-rho)u-rho uv) d rho.

For n>=1 define U_m=(x)^(rising m)/m!, U_0=1 and P0=n!(n-1)!. Extracting u^n v^n gives

    C(p_n^2)/P0 = (1-x) sum_(0<=j<=m<=n-1)
         U_m U_j c_(m,j)/(m+1),
    c_(m,j)= binom(n-1-m+j,j)/binom(n-1,j).               (4)

For clarity, expand the denominator first in powers of uv, indexed by k=0,...,n-1. From (1+v)^(1-x) take degree n-k, whose coefficient is (-1)^(n-k)(x-1)(x)^(rising(n-k-1))/(n-k)!. From the remaining two factors take u^j and u^(n-1-k-j). Their combined sign is (-1)^(n-1-k); the beta integral with exponents k+j and n-1-k-j equals (k+j)!(n-1-k-j)!/n!. Combining the negative sign and substituting m=n-1-k yields (4). In particular all c_(m,j) are between 0 and 1, and c_(m,0)=1.

Let E_k(M)=e_k(1,1/2,...,1/M), with E_0=1, E_k=0 outside 0<=k<=M, and H_M=sum_(i=1)^M 1/i, H_0=0. Let e_k^dup(M) denote the elementary symmetric polynomial of the list containing two copies of these reciprocals. Then h_n/P0=x prod_(l=1)^(n-1)(1+x/l), and

    U_m = x/m prod_(l=1)^(m-1)(1+x/l)  for m>=1.

For d>=2 put k=d-2. The terms of (4) with j=0 contribute at most E_(d-1)(n-1) to the coefficient x^d: discard negative coefficient differences and bound e_(d-1)(m-1) by E_(d-1)(n-1), then use sum_(m>=1) 1/[m(m+1)]=1.

For j>=1, use c_(m,j)<=1 on positive parts. If a nonnegative vector has elementary coefficients e_l, the positive part (e_k-e_(k-1))_+ is nondecreasing under increasing any coordinate, or adding a nonnegative coordinate. Indeed, holding other coordinates fixed, the difference is affine in the chosen coordinate with slope e_(k-1)-e_(k-2) for the other list. If the slope is negative, elementary log-concavity implies its intercept e_k-e_(k-1) is nonpositive; its positive part is identically zero. Otherwise the slope is nonnegative. Cases k=0,1 follow directly with e_-1=0. Thus the positive parts for the reciprocal lists of lengths m-1 and j-1 are bounded by those for two copies of length m-1. Summing 1/j gives

    [x^d] C(p_n^2)/P0 <= E_(k+1)(n-1)+A_n(k),
    A_n(k)=sum_(m=1)^(n-1)
      H_m (e_k^dup(m-1)-e_(k-1)^dup(m-1))_+ /[m(m+1)].  (5)

We prove the scalar inequality for all n>=1,k>=0:

    A_n(k) <= (2n-k-3) E_(k+1)(n-1).                    (6)

It implies [x^d] C(p_n^2)/P0 <= (2n-d) E_(d-1)(n-1). By (2), this is at most the corresponding coefficient of (2n h_n + (1-x)h_n')/P0, since the latter is (2n-d) E_(d-1)(n-1)+(d+1) E_d(n-1). These formulas include degrees beyond n, with the zero convention. The constant term of C/P0 is 1 and its linear term is -1/n, by (4) and telescoping sum 1/[m(m+1)]. They also satisfy the required inequalities in (2). Therefore (6) proves S_n>=coeff 0.

## 3. Exact initial certificate and analytic induction

The [reproduction script](../sims/ramanujan-affine-linear-a-agent34.py) starts with E_0(0)=1 and A_1(k)=0. It updates E_l(m)=E_l(m-1)+E_(l-1)(m-1)/m, computes the duplicate coefficients by convolution, and accumulates the left side of (6). It checks all 3825 pairs 2<=n<=256, 0<=k<=14, by exact Python Fraction arithmetic. It also checks 6<H_255<7. For k>=14 the positive part is zero in this initial range because

    k e_k^dup(m-1) <= 2 H_(m-1) e_(k-1)^dup(m-1),

the usual identity summing products over a missing coordinate. The right side in (6) is always nonnegative (either E is zero or k<=n-2). Thus the finite initial range covers every k, and n=1 is immediate.

Now induct from n>=256 to n+1 for each fixed k. Write H=H_(n-1), E_l=E_l(n-1). If k>2H the left increment is zero, while the right increment is nonnegative. Otherwise k<=2H, and we use the elementary estimates

    H>=6;   H_k<=1+log(2H)<=3H/5;   2H+1<=n/4.        (7)

For k=0 use H_0=0. The first is certified at 255. The second follows at H=6 from log 12<13/5 and then by derivatives; the third from H<=1+log n and monotonicity of n/4-3-2log n for n>=256. These also ensure k<=n-2.

For k>=1, the ratio bound

    E_(l-1)/E_l <= l/(H-H_(l-1))    for 1<=l<=k

follows by summing the unused reciprocals over each product of l-1 terms. The multiset of twice the n-1 reciprocals is coordinatewise bounded after sorting by (2/1,2/2,...,2/(2n-2)). The extra tail (1/n,...,1/(2n-2)) has sum at most log 2. Its elementary degree j is bounded by (log 2)^j/j!. Hence, using the ratio bound repeatedly in convolution, we get

    e_k^dup(n-1)
       <= 2^k E_k(2n-2)
       <= 2^k E_k exp(k log 2/(H-H_(k-1)))
       <= 32*2^k E_k.                                  (8)

For k=0 this holds directly. By the missing-coordinate inequality, the duplicate positive part is at most (1-k/(2H))_+ times e_k^dup. Thus

    A_(n+1)(k)-A_n(k)
       <= 32 H_n 2^k (1-k/(2H)) E_k /[n(n+1)].

For t=2H-k>=0, t exp(-t log 2)<=1/(e log 2). Therefore the coefficient multiplying E_k is bounded by

    64 (H_n/H)/(e log 2) * n^(2log 2-2)
      <= 42 n^(-3/5) < 7/4.                            (9)

We used 2^(2H)<=4 n^(2log 2), H_n/H<=7/6, 2/3<log 2<7/10, e>8/3, and the exact integer inequality 256^3>24^5. These elementary constants follow e.g. from the power series for exp or log. On the other hand the right-side increment of (6) is exactly

    2 E_(k+1) + (2n-k-1)/n * E_k >= (7/4) E_k

by (7). This proves the induction. In the case k>2H, that same increment is nonnegative: if E_k>0 then k<=n-1, and otherwise both terms vanish. No further finite cases remain.

Combining (5)-(9) and the two low coefficients gives S_n>=coeff 0 for every n. Formula (3) and homogeneity prove the theorem.

## 4. Replay and scope

The standard-library Python replay passed all 3825 initial scalar inequalities, the exact harmonic/constant checks, and 10 independent polynomial evaluations of the Laguerre formula (4) and diagonal tangent (2). The unbounded conclusion follows from induction, not the small polynomial checks. This theorem handles the linear-a band of every consecutive unshifted principal determinant, including all x,z powers in that band. Arbitrary shifted/gapped minors in the linear-a band, higher a coefficients, and joint full coefficientwise Hankel TP remain open. The earlier exact leading-x results are complementary. Independent review and scoped novelty remain pending; no original verified-count change.

**Subsequent scope update:** [The shifted extension](ramanujan-affine-shifted-linear-a-agent34.md) proves the same linear-a positivity for every solid minor, at arbitrary shift and order; only gapped linear-a minors and nonlinear a remain open.
