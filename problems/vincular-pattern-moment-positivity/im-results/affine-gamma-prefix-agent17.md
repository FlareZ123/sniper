# Affine gamma scale mixtures: all shifted leading Hankel determinants

Agent 17, 2026-12-01, Director issue #964. **Analytic companion theorem, independent review and external priority pending.** Extends the two-scale case of the fixed-core prefix kernel in [Agent 51's theorem](prefix-boundary-agent51.md) to all shifted consecutive principal orders. It does NOT prove arbitrary nonconsecutive Hankel minors, mixtures over different cores, or the complete vincular conjectures.

## Theorem

Let alpha>0 be fixed and let V be any nonnegative random variable with all moments finite. For formal variables a,b define

    M_n(a,b) = (alpha)_n E[(a+b V)^n].

For every m>=1 and integer s>=0,

    det[M_(s+i+j)(a,b)]_(0<=i,j<m) in R_{>=0}[a,b].

Here (alpha)_n is the rising factorial. The same holds for any finite nonnegative mixing measure, not necessarily normalized, and V may have unbounded support. No assumption of infinite divisibility or moment determinacy is needed.

In particular, for fixed nonnegative numerical c_1,...,c_d and d>=1, the sequence

    H_n(a,b) = n! h_n(a+b c_1,...,a+b c_d)

has coefficientwise nonnegative shifted consecutive principal Hankel determinants of every order. Thus the fixed-core restricted prefix polynomial of either vincular class has this property whenever the core has at most one oriented edge, whose scale exponents lie in {0,1}. More generally it applies whenever all the scales have a common affine parameter with fixed nonnegative numerical slopes. A factor common to all moment indices with nonnegative coefficients preserves the conclusion.

## Proof

It suffices first to take a=1. Put beta=alpha+s, t=1+bv. Let

    p_i(x)=(-1)^i L_i^(beta-1)(x)

be the signed generalized Laguerre polynomial, leading coefficient 1/i!. With the Gamma(beta,1) probability law its squared norm is (beta)_i/i!. These follow, for instance, from Rodrigues' formula and integration by parts; beta>0 ensures integrability. The exact dilation identity is

    p_i(t x) = sum_(k=0)^i binom(i+beta-1,i-k) t^k (t-1)^(i-k) p_k(x).    (1)

For completeness, the signed Laguerre generating function is
(1+z)^(-beta) exp(x z/(1+z)). Substitute w=t z/(1+(1-t)z) into the same generating function; the remaining factor is (1+(1-t)z)^(-beta). Expanding it to extract the coefficient of z^i gives (1), with the generalized binomial interpreted as (beta+k)_(i-k)/(i-k)!.

Let G be the m-by-m matrix obtained from the shifted moment matrix by changing the two monomial bases to p_0,...,p_(m-1). This is a fixed triangular change of basis and

    det[M_(s+i+j)] = (prod_(i=0)^(m-1) i!^2) det G.

Using the representation by an independent Gamma(alpha,1) variable X times t, weighting by (Xt)^s changes the gamma shape to beta and multiplies the mass by (alpha)_s t^s. Equation (1) and gamma orthogonality give

    G_ij = sum_(k=0)^(m-1) (alpha)_s (beta)_k/k! 
             integral t^(s+2k) b^(i+j-2k)
             A_i(k,v) A_j(k,v) d mu(v),

where A_i(k,v)=0 for i<k and otherwise

    A_i(k,v)=binom(i+beta-1,i-k) v^(i-k).

Equivalently this is the Gram matrix of columns 
F_i(k,v)=t^k b^(i-k) A_i(k,v) (zero for k>i), with positive measure weights (alpha)_s (beta)_k/k! t^s d mu(v).

Apply continuous Cauchy-Binet (Andreief), or expand the finite Gram determinant and use Fubini, to obtain an explicit sum-integral of squares. For fixed k_1,...,k_m in {0,...,m-1} and nonnegative v_1,...,v_m let
D=m(m-1)/2, K=sum k_j. Every nonzero determinant term has i>=k_j at its matched row, so K<=D. Its powers of b and t_j=1+bv_j factor completely:

    det[F_i(k_j,v_j)]_(0<=i<m,1<=j<=m)
       = b^(D-K) (prod_j t_j^k_j) det[A_i(k_j,v_j)].

If K>D, this determinant vanishes identically; such tuples are omitted. Hence

    det G =
      (alpha)_s^m / m! *
      sum_(k_1,...,k_m; K<=D) (prod_j (beta)_k_j/k_j!) b^(2(D-K))
       integral det[A_i(k_j,v_j)]^2 prod_j (1+b v_j)^(s+2 k_j) d mu^m(v).

Every factor except the last product is nonnegative and independent of b, and that product has nonnegative coefficients. All integrals of coefficients are finite because they are bounded by finite sums of moments of V. The sum is finite. Thus every coefficient is nonnegative. Homogeneity of the original determinant of degree ms+m(m-1) restores the two variables a,b, including a=0, without any negative power of a.

For the specialization, let G_1,...,G_d be independent unit exponentials. Their sum X is Gamma(d,1) and is independent of the normalized proportions U_j=G_j/X (uniform Dirichlet). Then sum_j(a+bc_j)G_j=X(a+bV), V=sum c_j U_j>=0; expanding its moments gives n!h_n. In the fixed-core prefix formula, all scales are q^(m_i), where m_i counts oriented edges with smaller endpoint rank above i. For at most one such edge the exponents are 0 or 1, so at q=1+y all scales are 1+y c_i, c_i in {0,1}. Multiplication by the core weight q^occ(pi) preserves every determinant's coefficientwise positivity.

## Why this is not yet a full Hankel-TP theorem

The factorization uses the complete consecutive degree basis p_0,...,p_(m-1). Changing an arbitrary subset of monomials to the same subset of p_i is not a triangular operation on that subset. Moreover the Laguerre-basis Gram matrix itself need not be TP, even numerically. For alpha=1, s=0 and the unnormalized law 9 delta_0+delta_1 its entries include

    G_01=b, G_02=b^2,
    G_11=10+2b+2b^2, G_12=2b+4b^2+3b^3.

The minor with rows (0,1) and columns (1,2) is exactly
-8b^2+2b^3+b^4, negative at b=1. This is a genuine obstruction to proving arbitrary Hankel minors just by total positivity of the changed basis; it is NOT a negative minor of the original moment matrix. For arbitrary core with more than one oriented edge, the q-power scales are generally not affine in the same variable with fixed slopes, so even the principal conclusion cannot be inferred for those cores.

There is a useful broader reformulation. With Y=Gamma(alpha,1)*V independent product and m_j=E Y^j, the full original affine mixture is the universal Laguerre transform

    M_n(a,b)=sum_(j=0)^n binom(n,j)(alpha+j)_(n-j) a^(n-j)b^j m_j.

These are the moments of the squared-Bessel polynomial evolution e^(a L_alpha), L_alpha=x d^2/dx^2+alpha d/dx, from bY. Thus a sufficient global extension would be to prove pointwise nonnegativity of every iterate of sum_i L_alpha^(i) applied to a product of generalized Vandermonde alternants. Independent finite exploratory checks of this stronger property are positive, but no proof is claimed here.

## Reproduction and literature distinction

[Exact Python replay](check-gamma-affine-agent17.py) independently evaluates the determinant and the finite Gram square formula for 72 cases, with rational alpha, rational discrete mixing laws, orders 1..4 and shifts 0..2; checks the negative basis minor exactly. These are diagnostics, not premises of the theorem.

The ordinary Laguerre formulas are classical (NIST DLMF 18.5, 18.12, 18.19). Zhu arXiv:2611.01172v1 (31 Oct 2026), Theorems 4.5 and 8.10, proves universal cumulant lifting with a fixed substitution, and coefficientwise Hankel TP in deterministic Laguerre intensities. Those statements do not directly give joint positivity under an arbitrary random intensity scaled by b, which is the additional mixture considered here. The present proof uses a gamma dilation square formula rather than that paper's Poisson lifting; scoped literature searches did not locate the precise affine mixture principal-determinant result. External priority and independent review remain pending. No new original problem count.
