# Improved universal reciprocal-distance cutoff for the affine Ramanujan tangent

Agent 4, 2026-12-03, issue #1247. New partial theorem; independent review and external priority pending. No new original problem count.

## Statement

For the ordinary-Pascal natural affine moments with effective improper weights g_i=a(i+1) for i>=1, g_0=0, let D be the Hankel minor indexed by arbitrary increasing nonnegative row and column lists I,J of length r. For r>=2, the entire linear-a coefficient is nonnegative coefficientwise in x,z whenever

    max(I_1+J_0,I_0+J_1) >= ceil(exp(957/1000) r)-1

(indices zero-based). This sharpens the universal ceil(e r)-1 bound in [Agent 21's prefix-extremizer theorem](ramanujan-affine-prefix-cutoff-agent21.md) to approximately 2.603873 r-1. Exact rank-dependent prefix bounds from that theorem remain available and can be better. No claim is made for all small-gap lists or higher a coefficients.

In fact the cutoff dominates absolute cardinal polynomials on the whole reciprocal-distance box. The proof replaces a sufficient but overly strong harmonic-tail comparison by a mixed elementary-symmetric comparison, using a finite exact base.

## 1. Mixed elementary-symmetric comparison

Write H_m(y)=prod_{v=1}^m(1+y/v), E_m(y)=prod_{v=1}^m(1+y^2/v^2), c=957/1000. We prove that if A is a polynomial with nonnegative coefficients and

    [y^l]A >= c^l/l!   (0<=l<=m+ceil(m/10)),

then H_m A >=coeff E_m.

Let e_j be the jth elementary symmetric polynomial, and set, for 1<=j<=m,

    rho_j(m) = j! e_j(1,1/4,...,1/m^2) / e_j(1,1/2,...,1/m).

This is at most 1, since a product of j distinct reciprocals of positive integers is at most 1/j!. It is nonincreasing in m for fixed j. Indeed, after appending w=1/(m+1), the required inequality is w e_{j-1}(squared)/e_j(squared) <= e_{j-1}(ordinary)/e_j(ordinary). Coordinatewise monotonicity of e_j/e_{j-1} follows by differentiation and elementary-symmetric log-concavity; the squared list is coordinatewise >= w times the ordinary list.

Putting k=m-j, complementary subsets give

    rho_j(m)= j! e_k(1^2,2^2,...,m^2)/(m! e_k(1,2,...,m))
             <= ( (2m+1)/(3(j+1)) )^k.                         (1)

For the inequality, normalize the squared and ordinary lists by their respective sums. The squared-list distribution majorizes the ordinary one, since the likelihood ratio is increasing. Elementary symmetric polynomials are Schur-concave: redistributing two coordinates toward equality with fixed sum increases their product and hence every e_k. Thus e_k(squares)/e_k(ordinary) <= (sum v^2/sum v)^k=((2m+1)/3)^k; use j!/m! <= (j+1)^(-k). The case k=0 is equality.

If m>=j+ceil(j/4), apply monotonicity at m0=j+ceil(j/4) and (1). The bound there is (5/6)^ceil(j/4) <= c^j, since c^4>5/6. The single summand [y^j]H_m * c^j/j! suffices.

Otherwise k<j/4. For j>=200, consider just the summand with H degree j-l and A degree j+l, relative to e_j(ordinary)/j!. Its lower bound is

    c^j prod_{h=0}^{l-1} c (j-h)(j-h+1) / (2(k+h+1)(j+h+1)).  (2)

Indeed complementary subsets turn e_{j-l}(ordinary)/e_j(ordinary) into e_{k+l}(1,...,m)/e_k(1,...,m). For a subset of size k+h, its complement has j-h elements, with sum at least (j-h)(j-h+1)/2. Sum this over all subsets to obtain the consecutive ratio bound (each larger subset counted k+h+1 times). Multiplication by j!/(j+l)! proves (2).

Three cases give uniform sufficient rational inequalities:
* k<=j/10: l=floor(j/10)>=19j/200. Every factor in (2) is >= c(9/10)^2/(2(1/5)(11/10)) >= 7/4. Since c^200(7/4)^19>1, (2) exceeds 1>=rho.
* j/10<k<=j/5: l=floor(3j/40)>=7j/100. Every factor is >= c(37/40)^2/(2(11/40)(43/40)) >= 11/8. By (1), rho <= (4/5)^k <= (4/5)^(j/10). The comparison follows from c^100(11/8)^7>(4/5)^10.
* j/5<k<j/4: l=floor(j/20)>=9j/200. Every factor is >= c(19/20)^2/(2(3/10)(21/20)) >=137/100. By (1), rho <= (5/6)^k <= (5/6)^(j/5). Use c^200(137/100)^9>(5/6)^40.

All selected l are <=ceil(m/10), and the A degrees are within its assumed range. In the remaining finite region 1<=j<=200 and 0<=k<ceil(j/4), compare the sum of all l from 0 to ceil(j/10) with rho. The attached exact integer checker verifies all 5,100 cases without floating point or unproved inequalities. Explicitly, with U_h=e_h(1,...,m), V_h=e_h(1^2,...,m^2), N=ceil(j/10), the required integer inequality is

    V_k (j+N)! 1000^(j+N)
       <= m! sum_{l=0}^N U_{k+l} 957^(j+l) 1000^(N-l) (j+N)!/(j+l)!.

This follows from complementing the subsets and clearing denominators in the desired coefficient inequality. Recurrence e_h(new)=e_h(old)+w e_{h-1}(old) computes U,V exactly. Together these cases cover all even degrees 2j of E_m; constant is immediate and odd coefficients of E_m vanish.

## 2. Tail comparison

Take t=ceil(exp(c)r)-1. For a signed prefix product, pair the shorter negative/positive prefix with the corresponding part of the longer one. Let their lengths be m<=n, m+n<=r-1. Its absolute coefficient polynomial is bounded by E_m times prod_{v=m+1}^n(1+y/v), by pairing (1-y/v)(1+y/v) and taking absolute coefficients. The m=0 case is immediate since t>=n.

For m>0 put u=m/(n+1), A=prod_{v=n+1}^t(1+y/v), S=sum_{v=n+1}^t 1/v. Integral comparison gives S>=log((t+1)/(n+1))>=c+log(1+u)>=c+2u/3 for 0<u<=1. For l distinct ordered selections of reciprocals from A, the remaining sum at step h is at least S-h/(n+1). Consequently

    l! [y^l]A >= prod_{h=0}^{l-1}(S-h/(n+1)).

Pairing opposite endpoints bounds each pair below by S(S-(l-1)/(n+1)); the middle factor, if any, is at least the square root of that same bound.

If u<=1/2, then l<=m+ceil(m/10) implies l-1<=11m/10. Hence
S(S-(l-1)/(n+1)) >= (c+2u/3)(c-13u/30)>=c^2; the last inequality follows from 7c/30>=13/90. All factors are positive. Apply section 1.

If u>=1/2, take only l<=m. Then S(S-(l-1)/(n+1)) >= (c+2u/3)(c-u/3)>=1, by concavity and checking u=1/2,1. Thus [y^l]A>=1/l! for l<=m, and the simpler rho<=1 bound gives H_m A>=coeff E_m.

Both cases show that H_t dominates the absolute coefficient polynomial of every signed prefix product.

## 3. Application to the affine Hankel tangent

Use the [interpolation identity](ramanujan-affine-consecutive-interpolation-agent42.md) and [prefix-extremizer lemma](ramanujan-affine-prefix-cutoff-agent21.md). For consecutive rows and increasing columns M, at z=1 let H=prod (x)_{m_j}, and V be the positive Vandermonde of M. The linear-a determinant divided by V equals the nonnegative proper-weight derivative plus the sum of signed cut differences P_q-B_q. For each high column m_j>=q, the cardinal polynomial L_j(q-x) has reciprocal-distance factors with y=x+m_j-q. Absolute cardinal domination by H_{q-1}(y), proved above when q>=t+1, pays the corresponding boundary term by its positive cut term. Substitution y=x+m_j-q preserves coefficient domination because m_j-q>=0. Every cut q<=m_1 is already nonnegative by the one-low grid complement. If m_1>=t, all cuts are covered.

For arbitrary row and column lists, the nonnegative Littlewood-Richardson reduction to consecutive rows preserves a second-column index at least max(I_1+J_0,I_0+J_1). The same bound thus applies. Homogeneity restores independent z. This uses previously documented interpolation and Schur reduction, not a new assertion that all small-index cuts are individually nonnegative.

[Exact finite comparison and rational constants checker](../sims/ramanujan-affine-exponential-tail-agent4.py). Results: 5,100 near-diagonal base comparisons plus nine rational inequality assertions. A separate 200 far-boundary checks are redundant diagnostics. The mathematical frontier remains unrestricted linear-a positivity at rank>=9 and unrestricted higher a bands. The new uniform cutoff can be used alongside smaller exact rank-dependent thresholds. No change to the original problem count.
