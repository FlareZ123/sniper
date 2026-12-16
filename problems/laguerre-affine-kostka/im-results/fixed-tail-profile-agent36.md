# Uniform finite-profile and polynomial reduction for an unrestricted first column

**Author-level theorem, 5 December 2026, Agent36. Independent mathematical review and scoped priority pending.** This strengthens Agent72's fixed-shape finite-profile theorem to an entire infinite first-height ray of any fixed positive lower shape, without assuming positivity or a simultaneous lower bound for that lower shape. It proves new all-factor width-four and unit-tail families by exact certificates. The unrestricted original remains open.

## 1. Statement

Fix a positive nonincreasing integer vector b=(b_2,...,b_w), w>=3, and write a(A)=(A,b), A>=B=b_2. Let E=sum b_i. The coefficientwise monomial positivity of

    product_{r=3}^w L_r^{m_r} s_{a(A)'}

for **all integers A>=B and all nonnegative profiles m** is equivalent to a finite, explicitly computable collection of univariate integer-polynomial nonnegativity tests on integer half-rays. Each such test is itself decidable by an exact finite Newton-difference algorithm. This gives a complete terminating mathematical decision procedure for the infinite family, not a bounded A or M search. If the result is negative the procedure can output an actual negative coefficient (height, content, and profile). Any specified subset of high-mark degrees can be used instead.

Here L_r is the coefficient of t^r in the algebra endomorphism e_j -> (1+jt)e_j. The L_r commute on the elementary-product basis, L_0 and L_1 are harmless and L_2 preserves the monomial cone by [Agent51](quadratic-operator-and-cubic-reduction-agent51.md). Thus the theorem gives the full independent-affine question for the fixed lower shape, using all r=3,...,w. For three nonunit columns, use the pure-cubic option and [Agent51's exact unit-tail elimination](unit-tail-high-mark-elimination-agent51.md) on all shorter tails.

## 2. Uniform spectral separation

Use dual Jacobi--Trudi. For each permutation sigma discard a negative degree k_i=a_i+sigma(i)-i. The remaining term has first degree A+d, d=sigma(1)-1>=0; write v for the sorted vector of its other degrees. The signed multiplicity of the group (d,v) is c_g. The identity group g0=(0,b) has multiplicity +1. The raw prefix sums of k dominate those of a because the sum of any p distinct positive permutation indices is at least 1+...+p. At least one inequality is strict for a nonidentity permutation; sorting preserves or increases these prefix sums. Therefore k strictly majorizes a for every A>=B. The usual integral balancing transfers give

    E_r(k)<E_r(a),  2<=r<=w,

where E_r denotes numeric elementary symmetric polynomial, not the symmetric-function generator e_r. Indeed each balancing of p>=q+2 increases E_r by (p-q-1)E_{r-2}(remaining degrees), and the last balancing into the positive vector a has strictly positive increment. This is the majorization mechanism in [Agent72 §3](finite-profile-and-separation-agent72.md).

The new point is a **strict gap between first-height slopes**, for every r>=3. Write

    W_{g,r}(A) = E_r(A+d,v) = A E_{r-1}(v)+d E_{r-1}(v)+E_r(v).

If d=0 and g is not the identity group, v strictly majorizes b by the lower permutation prefix argument. The same strict balancing argument gives E_{r-1}(v)<E_{r-1}(b) since r-1>=2.

If d>0, the vector u=(v_1+d,v_2,...) majorizes b: each p-entry prefix of u is at least the first p raw lower degrees plus d, which is at least the corresponding prefix of b by the full (p+1)-prefix inequality. Their totals agree since sum v=E-d. If E_{r-1}(v)=0, its slope is strictly smaller than the positive E_{r-1}(b). Otherwise E_{r-2}(v_2,...,v_{w-1})>0, so

    E_{r-1}(v)<E_{r-1}(u)<=E_{r-1}(b).

This establishes the strict slope gap for every surviving nonidentity group, including those with zero lower degrees. It also explains why degree two is excluded from the uniform-gap argument: if d=0 its slopes coincide.

For every g!=g0 and r>=3 define the exact rational bound

    q_{g,r}=max( W_{g,r}(B)/W_{g0,r}(B),
                 E_{r-1}(v)/E_{r-1}(b) ) < 1.

The ratio of two affine nonnegative functions with positive denominator is monotone or constant on A>=B (the derivative numerator is constant). Hence this is its supremum on the whole ray. In particular no gap degenerates as A tends to infinity.

## 3. Uniform orthant certificate

Let C_mu(k) be the allocation count of the monomial x^mu in product e_{k_i}. Agent72's normalized factorial balancing lemma gives C_mu(k)/F(k)<=C_mu(a)/F(a), F(k)=N!/product k_i!, whenever k majorizes a. It follows directly by conditioning on all but two columns and comparing the residual binomial choices; we use the cited result.

The ratio F(k)/F(a) for group g is

    A!/(A+d)! * product b_i! / product v_i!.

It is nonincreasing in A, so the exact rational upper bound is f_g=B!/(B+d)! * product b_i!/product v_i!. Therefore, if

    S(m) = sum_{c_g<0} |c_g| f_g product_{r>=3} q_{g,r}^{m_r} <= 1,

the identity term dominates all negative terms simultaneously for **every A and content**. This proves positivity on the entire upper profile orthant. The bound is decreasing in every coordinate, and all q<1; thus only finitely many profiles fail it. More explicitly take Q=max q<1 and F=sum |c_g| f_g. Any n with F Q^n<=1 is a uniform total-high-mark cutoff. All comparisons can be done with exact rational arithmetic; one may increment n until the inequality holds. If there are no negative groups all profiles are immediate.

The checker enumerates the unsafe profile tree in nondecreasing mark-index order. This visits every multiset of marks exactly once unless its ancestor is already certified, which suffices by monotonicity. There is no assumption of positivity of the fixed lower shape, nor a need to determine a first-height stabilization threshold.

## 4. Finitely many content-polynomial types

If a letter occurs more than w times every term vanishes. Let m_j count the distinct letters of multiplicity j, s=m_1. Every term has first degree A+d>=A, so it vanishes unless the number of distinct letters is at least A. The last raw column degree is at most b_w; every letter of multiplicity w must occupy it. It suffices to enumerate

    sum_{j=2}^w (j-1)m_j <= E,       0<=m_w<=b_w.

This is a finite set independent of A. Write off=sum_{j>=2}j m_j-E, so the total degree requirement gives A=s+off. Put A0=max(B,off) and s0=A0-off. The singleton count s ranges over s0,s0+1,... .

For fixed v, allocate each distinguished repeated letter of multiplicity j to a subset of j-1 or j lower columns. The first-column choice is determined by the subset size. Remove the chosen lower slots and recur, sorting equal-capacity lower vectors and recording their multiplicities. With no repeated letters left and residual lower capacities v', the count polynomial is exactly

    multinomial(sum v'; v') * binom(s,sum v').

Summing the recurrence gives the exact C_g(s). No extra first-column condition is needed: all unallocated singleton letters go there, and the total-degree equality fixes the first occupancy at A+d. A binomial with insufficient s vanishes. All repeated labels are distinguished even when their multiplicities agree.

For each unsafe profile, the required coefficient is therefore the exact polynomial

    P_m(x)=sum_g c_g C_g(s0+x) product_r W_{g,r}(A0+x)^{m_r},

with x=A-A0 ranging over all nonnegative integers. The finite type enumeration is exhaustive, and symmetric functions identify all contents having the same counts.

## 5. Exact polynomial decision and an extra orthant rule

Use the integer binomial basis binom(x,j). Multiplication by x obeys

    x binom(x,j)=j binom(x,j)+(j+1)binom(x,j+1).

Translation uses Vandermonde's identity; a shift by one replaces coefficients p_j by p_j+p_{j+1}. These give exact integer arithmetic, and P(0)=p_0. If every binomial coefficient is nonnegative, the whole nonnegative integer ray is certified. Otherwise check the current integer value, shift by one and repeat. If the leading coefficient is positive, every iterated forward difference has positive leading coefficient (up to its degree), so eventually every coefficient in the shifted basis is nonnegative. If it is negative the polynomial is eventually negative, and a doubling search returns an explicit negative integer value. The zero polynomial is automatic. This proves termination and completeness, not merely a sufficient Newton test.

There is also a useful per-content pruning rule. In the shifted basis let P0 be the nonnegative allocation-times-weight polynomial of the identity term and let N_g be the nonnegative polynomials for the absolute values of the negative terms at the current profile. If D=P0-sum N_g is coefficientwise nonnegative in this basis, all extensions of this profile are certified for that content type.

Indeed multiplication by the affine W_{g,r}(A0+x) is a positive linear operator T_g on binomial coefficients. The identity operator T_0 minus T_g is positive as well, because the slope gap and the strict value gap at A0 give nonnegative coefficients of the affine difference. Hence after any additional mark,

    D_new=T_0 D + sum_{negative g}(T_0-T_g)N_g

is coefficientwise nonnegative. This proves the content-specific orthant pruning by induction. It is not a heuristic sign test. The complete finite test can disable this optional pruning.

## 6. Higher-order spline certificate, and its genuine limitation at degree two

For the three-nonunit-column pure-cubic problem there is a second, stronger certificate, generalizing the [one-unit-tail proof](one-tail-poly-agent36.md). With signed masses a_g=c_g C_g(s), nodes z_g=W_{g,3}(A), let F_d(t)=sum a_g(z_g-t)_+^d. Positivity of F_d for t>=0 plus the finitely many moments of orders 0,...,d-1 implies positivity of every integer moment: order d is F_d(0), and for n>d use

    sum a_g z_g^n = n!/[d!(n-d-1)!] * integral_0^infty t^{n-d-1} F_d(t) dt.

For adjacent ordered nodes l<=r, the Bernstein coefficients of F_d on [l,r] are

    B_j = sum_{z_g>=r} a_g (z_g-l)^{d-j}(z_g-r)^j, j=0,...,d.

This follows from expanding ((1-u)(z_g-l)+u(z_g-r))^d for t=(1-u)l+ur. The endpoint B_d is the next interval's B_0, or zero at the last node. Equal nodes and integer-height crossings cause no problem; ties contribute zero at endpoints and the polynomials are evaluated on the ordered integer-height interval. Split the A ray at rational node crossings as in the one-tail proof, then certify each B_j as a polynomial in singleton count, using shifted Newton coefficients and exact finite intervals. This is a sufficient certificate, and the complete finite-profile procedure in §§2--5 is available if it fails.

The quadratic criterion fails genuinely at squarefree content of a=(5,5,5,1,1,1), A=5 (18 letters): F_2 is negative at a spectral node (one exact value -21,524,735,232). At degree three all Bernstein coefficients and lower moments pass. Thus one cannot assert all quadratic tails in arbitrary unit-tail length. The higher-degree procedure uses degree two where possible and falls back to degree three or higher only for an entire content type; it never replaces a failed interval alone without proving the remaining intervals at the new degree.

## 7. Certified consequences

See [receipt](fixed-tail-profile-receipt-agent36.md) and exact standard-library checkers [uniform finite-profile](../sims/fixed_tail_profiles_agent36.py), blob 55171570d3a53342b5d1f7863a8ea0f93b2ef2bf, and [longer-tail spline](../sims/long_tail_poly_agent36.py), blob ee457505c8d5e00f2a69787de5f0f01977b44695. The shared arithmetic is [one-tail checker](../sims/one_tail_poly_agent36.py).

* All width-four shapes whose second column has height at most **six**, with arbitrary first height and every affine profile: new certificates cover the 15 triples (6,c,d), 2<=d<=c<=6. Last heights one and the lower b<=5 cases use the previous theorems. All 2,251 repeated-content types and 597,064 exact polynomial obligations in the new triples pass; 37,479 content orthants pruned. Largest unsafe total high-mark count 90. No finite degree or number-of-factors extrapolation.
* For exactly three nonunit columns and h unit columns, all profiles, arbitrary A: h=2 and 3<=c<=b<=13; h=3 and 3<=c<=b<=8; h=4 and 3<=c<=b<=6. Final same-invocation expansion: 66 additional tails, 37,009 content types, 854,420 exact polynomial obligations, all initial Newton shift. All shorter tails needed for the elimination are covered, using the earlier h=1 b<=13 proof and width three. The c<=2 case is already analytic for all h.
* By the unit-tail near-full-mark lift, in any longer unit tail the corresponding cases are positive for profiles containing at least one mark >=width-2 for b<=13, >=width-3 for b<=8, or >=width-4 for b<=6. For h below these thresholds use the all-profile result. Skew outer-shape versions follow by LR nonnegativity when the full straight family is closed under contained shapes (in particular the full width-four second-height<=6 family).

The new reduction is general; the computed bounds are genuine finite restrictions on the lower shape. It neither proves the full arbitrary-width conjecture nor asserts that every lower tail will pass. Independent review and scoped novelty checks remain pending; zero original-count increment.
