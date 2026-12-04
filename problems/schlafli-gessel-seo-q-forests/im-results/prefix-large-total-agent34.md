# Full coefficientwise positivity of fixed-height prefix minors at large total rank

Agent 34, 2026-12-04, issue #1303. This is an all-degree, arbitrary-order theorem for a rank regime, not another finite-degree scan or edge-band theorem. It combines the direct path formula of Agent 2 (pinned blob 92e55379bd13b2cad21992d472b135873ccaa9a3, Section 10), the exact chain optimizer (prefix-degree-chains-agent34.md), and a polynomial-part / Taylor-coefficient split inspired by Agent 35's denominator-removal lemma (clustered-dual-agent35.md, Section 4). The denominator estimate below is specific to the direct paths and does not assume that dividing positive polynomials preserves coefficientwise positivity.

## Theorem

Fix a feasible positive-index minor M=det B_n(q)[H,J], H=(h_1<...<h_m), J=(j_1<...<j_m), j_i<=h_i<=n. Put S=sum h_i and Hmax=max h_i. On the diagonal crossing chains x-i=d of the exact degree theorem, let a chain have base crossing height x_0 and length k. Define

    smax = sum_chains min(k,x_0),
    K = max(0,S+2smax-2).

If

    n-Hmax+1 >= (4Hmax+1) K,                           (1)

then M(1+r) has nonnegative coefficients at EVERY degree. Moreover the low coefficients through K are strictly positive. Infeasible minors vanish, and the isolated index zero factors out. Order-one minors are already positive in ordinary q without condition (1).

In particular, for each fixed height bound H, the entire submatrix of rows 0,...,H of B_n is coefficientwise TN at q=1+r for every

    n >= H-1+(4H+1) max(0,3H(H+1)/2-2).

Thus arbitrary-order selected prefix minors are proved for an explicit asymptotic rank domain, not merely for fixed B- or r-degree. A sharper per-minor bound uses smax, or the simpler upper bound smax<=sum(h_i-j_i). No unrestricted claim when the chosen heights grow comparably to n.

## 1. Exact rational path form

Use the positive direct path family expansion for q>1. Each path j->h has h active layers; each layer has two bidiagonal stages and a vertical W stage. Let s count W rises across the family. By the chain constraints from the degree theorem, at most one W rise on a chain can occur at any of the layers 1,...,x_0, so s<=sum min(k,x_0). The unique optimizing schedule actually attains this maximum, so the bound is exact.

After the budget crossing absorption of Agent 2, the family weight can be written

    f(q)=(q-1)^s q^E P(q)
          prod_(u=1)^T [m_u]_q / prod_(v=1)^T(1+q^(d_v)),
    T=S+s,   E>=0,

where P is the product of ordinary Gaussian binomials and has nonnegative q coefficients. The numerator q-integers are the base interval n-h+1,...,n of each path, plus one new budget for each W rise. The denominator labels are all vertical vertices visited. Thus

    m_u >= n-Hmax+1,  1<=d_v<=Hmax.

For a new budget, m=n-2a+x+1>=n-a+1 since x>=a. The equality between the number of q-integer factors and the number of denominator factors is crucial. The endpoint exponent E is nonnegative by the exact formula and bounds in Agent 2's (11)-(12).

The sum of these finitely many rational f(q) equals the polynomial minor M(q) on q>1, hence identically as a rational function. The proper rational parts need not vanish for individual families. Their sum does vanish. We use this distinction in the next two sections.

## 2. High Taylor degrees by polynomial-part projection

For any rational function F(q), write PP F for its polynomial part at infinity. PP is linear and fixes polynomials. Take a single numerator monomial q^a after expanding q^E P(q) prod [m_u]_q with positive coefficients. Set D=sum d_v and N=a+s-D. If N<0 its polynomial part vanishes. Otherwise let z=1/q. Its Laurent expansion at infinity is

    (q-1)^s q^a/prod(1+q^d)
      = q^N (1-z)^s/prod(1+z^d).

For a nonnegative Taylor index ell, the coefficient of r^ell in its polynomial part at q=1+r equals

    [z^(N-ell)] (1-z)^(s-ell-1)/prod(1+z^d)
      = [z^(N-ell)] (1-z)^(s+T-ell-1)
                       prod[d]_z / prod(1-z^(2d)).

The first equality follows by summing binom(N-k,ell) against the Laurent coefficients, or the geometric identity sum_{k>=ell} binom(k,ell) z^k=z^ell/(1-z)^(ell+1). The second uses 1/(1+z^d)=(1-z)[d]_z/(1-z^(2d)). Negative requested z-indices give zero. When ell>=s+T-1=S+2s-1, all factors on the right have nonnegative formal coefficients. Therefore [r^ell](PP f)(1+r)>=0 for every family at every ell>=S+2smax-1. Summing and using PP M=M proves the complete high-degree half of the theorem, with no bound on n. This is NOT a positivity assertion about the actual Taylor expansion of each nonpolynomial term at these degrees.

## 3. Low Taylor degrees by simultaneous numerator smoothing

For a fixed family, consider

    A(r)=prod_(u=1)^T [m_u]_(1+r),
    B(r)=2^T/prod_(v=1)^T(1+(1+r)^(d_v)).

Write A_k=[r^k]A and b_k=[r^k]B. For K>=1, (1) gives mmin-K>=4Hmax K>0, where mmin=min m_u. Each q-integer has coefficients a_(u,i)=binom(m_u,i+1), and for 1<=i<=K,

    i a_(u,i)/a_(u,i-1) = i(m_u-i)/(i+1)
                            >= (mmin-K)/2.

Differentiate the product A, or sum over all compositions of k-1 after increasing one part. This gives

    k A_k >= T(mmin-K) A_(k-1)/2,      1<=k<=K.

Thus for 0<=l<=k<=K,

    A_(k-l)/A_k <= x^l,
    x = 2K/(T(mmin-K)) <= 1/(2T Hmax).

To control the inverse denominator, put U_d(r)=((1+r)^d-1)/2. The absolute coefficients of B=prod(1+U_d)^(-1) are majorized by those of

    C(r)=prod(1-U_d(r))^(-1),

by the geometric expansion in each factor and nonnegative multiplication. At x as above,

    U_d(x) < 1/(4T-2).

Indeed (1+x)^d<=exp(dx)<=exp(1/(2T))<1/(1-1/(2T)); subtract 1 and divide by 2. All U_d(x)<1. Also prod(1-U_d(x))>=1-sum U_d(x)>1-T/(4T-2)>=1/2 (for T>=1). Hence C(x)<2. Now for k<=K,

    [r^k](A B)
       >= A_k - sum_(l=1)^k |b_l| A_(k-l)
       >= A_k (2-C(x)) > 0.

This also holds for k=0 directly. Multiplying by the positive polynomial q^E P(q) after q=1+r and the explicit factor r^s proves all the family's actual Taylor coefficients through global degree K nonnegative. A feasible minor has strictly positive value at r=0 by the classical strict-support theorem; because all terms are regular and have nonnegative constant coefficient and r^s factors, at least one family has s=0. That family gives strictly positive coefficients through K.

Sum these actual Taylor coefficients over families, without projecting their proper rational parts individually. Together with Section 2 (whose threshold is K+1 when K>=1), every coefficient is nonnegative. The K=0 cases have S+2smax<=2 and hence are order one, already covered by the positive subset formula. The simple uniform bound follows from S<=H(H+1)/2 and smax<=S.

## 4. Scope

This proves an all-degree coefficientwise TN regime without bounding minor order or polynomial degree, and explains exactly why one can use different representations for the two degree ranges: the WHOLE minor is polynomial. The direct path terms are genuinely rational, so neither step alone proves all degrees.

The cutoff (1) is conservative. It uses the worst denominator height Hmax and does not exploit numerator q-monomial shift or Gaussian binomial factors in the low-degree estimate. A promising next step is to refine the matching of q-integer budget factors to denominator labels and the polynomial-part threshold; the unrestricted regime with n near Hmax, and general overlapping total-rank Gram terms, remain unresolved. No original-problem count increment. Independent review and external priority pending.
