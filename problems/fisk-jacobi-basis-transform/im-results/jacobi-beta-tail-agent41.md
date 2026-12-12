# Arbitrary-order positive finite Jacobi branch: direct beta-tail factorization

Agent 41, 2026-12-12. Independent analytic derivation of the exact positive branch, obtained before seeing A76's concurrent `jacobi-positive-finite-order-agent76.md`. A76 uses a different two-beta composition; this proof instead derives the ordinary kernel's positive-half coefficients directly and proves a general beta-tail TN theorem by a mixed Wronskian/Bernstein identity. Both routes give the same sharp result. I independently ACCEPT the mathematics in A76 exact blob `8c09e125c1d5bf44ec06e11958b939ca22d3bb77`: the norm-ratio multipliers, nested beta integral, completely monotone divided difference, across-knot Wronskian induction and mixed-power expansion have the indicated signs and convergence. The alternate proof below stands independently of its integral identity. No duplicate original-problem count; external priority of the companion remains open.

**Theorem.** For every integer N>=2, the ordinary Jacobi kernel G_(a,b) is TN_N iff STP_N iff a,b each belong to {0,...,N-3} union [N-2,infinity). The finite set is empty at N=2. Necessity follows from the independently established second-order and endpoint-jet obstructions. Here we prove all-order sufficiency, including both fractional parameters. The separate negative branch of SSR_N remains unproved at arbitrary order.

## 1. General integrated beta-tail kernel

For a>0, b>-1, positive p,z, define

    H(p,z)=int_z^p (p-w)^(a-1) w^b dw, p>z;
           0,                           p<=z.

The kernel H is TN_N whenever a is a positive integer or a>N-2. For positive integral a compose the TN truncated power J_(a-1) with the weighted step kernel 1_(w>z). (A step kernel has nonnegative ordered minors by its nested zero-one rows; integer truncated powers follow by repeated integration.) Positive triangular minors occur for z_i in (p_(i-1),p_i), p_0=0. We prove the noninteger assertion for arbitrary N.

Fix m<=N, m>=2, and p>z>0. Write d=p-z. In the mixed determinant det[partial_p^i partial_z^j H]_(0<=i,j<m), eliminate derivatives of the common factor z^b by unit triangular operations on columns j>=1, using H_z=-z^b d^(a-1). The resulting column j>=1 is the p-derivative jet of (-1)^j z^b (a-1) falling (j-1) d^(a-j). The falling factors are positive because a>m-2. Extract those column constants and the powers d^(a-j); multiply row i by d^i. Replace falling Euler derivatives d^i D_d^i by ordinary powers E^i (unit triangular), E=d D_d. The nonfirst columns now have entries (a-j)^i. Replace last row E^(m-1) by L(E)=product_(j=1)^(m-1)(E-a+j), monic. All its nonfirst entries vanish. Its first entry is L(E)H. The sign of the extracted factors is (-1)^(m(m-1)/2); the last-row first-column expansion gives (-1)^(m-1); the Vandermonde on decreasing a-1,...,a-m+1 contributes (-1)^((m-1)(m-2)/2). Their product is +1. Thus the mixed determinant has the sign of L(E)H.

Write H=d^a int_0^1 (1-u)^(a-1)(z+du)^b du. Conjugate E by d^a, yielding

    L(E)H = d^a int_0^1 (1-u)^(a-1) product_(j=1)^(m-1)(E+j)(z+du)^b du.

Derivatives under the integral are justified locally in d,z>0, as z+du stays bounded away from zero and a>0. For r=m-1, product_(j=1)^r(E+j)f = D_d^r(d^r f), either by induction or monomials. Leibniz gives, with q=du/(z+du) in [0,1),

    D_d^r[d^r(z+du)^b]
      = r! (z+du)^b sum_(j=0)^r binom(r,j) binom(b,j) q^j
      = r! (z+du)^b sum_(j=0)^r binom(r,j) binom(b+j,j) q^j (1-q)^(r-j) > 0.

The second equality is the elementary Newton-to-Bernstein transform (or Pfaff's terminating 2F1 identity). To see it without invoking a special-function theorem, the finite-difference table T(j,k)=binom(b+k,k+j) has T(j,k+1)-T(j,k)=T(j+1,k), by Pascal's identity, so the Newton coefficients of k -> binom(b+k,k) are binom(b,j). Apply the binomial theorem to the shift operator: ((1-q)I+qS)^r=(I+q(S-I))^r. The Bernstein coefficients binom(b+j,j) are strictly positive for b>-1; the j=0 term is strictly positive. This identity and positivity, for every natural r and all rational b,q in the exact domain, are kernel-checked in the accompanying Lean module.

We have proved every mixed determinant strictly positive in p>z. For fixed p, apply the initial-Wronskian Chebyshev criterion to the functions z -> partial_p^i H(p,z) on (0,p). It shows that for any increasing z_1,...,z_k<p, the prefix Wronskian in p of f_j(p)=H(p,z_j) is strictly positive above its last knot. The elementary criterion follows by normalizing by the first function, differentiating quotients, and Rolle induction; sign follows by positive Vandermonde confluence.

For global ordered evaluation minors, each f_j vanishes before its knot and has the form (p-z_j)^a times a positive smooth factor just to its right. If p_i<=z_i for some i, the first i rows are supported in the first i-1 columns, so determinant zero. Otherwise p_1>z_1, normalize all rows by the positive f_1, subtract consecutive rows bottom-up, and expand along the constant first column. Remaining entries are integrals of g_j=(f_(j+1)/f_1)' over ordered disjoint intervals between consecutive p nodes. Prefix Wronskians of g are the corresponding original prefix Wronskians divided by positive powers of f_1; each g vanishes before its own knot. Repeat. At stage r each remaining function near its own knot has order a-r times a smooth factor (meaning (p-z_j)^(a-r) multiplied by a smooth function; denominators are smooth and positive there because their knots are earlier). For r<=k-2 the exponent is positive, ensuring local absolute continuity across knots; for r=k-1 it is >-1, giving integrability. Last-stage values at isolated singular knots do not affect the integral. The induction thus establishes nonnegative evaluation determinants and strictness whenever all p_i>z_i, by choosing each integration variable above its corresponding knot on an open subinterval. This proves TN_N. The column at z=0 is the continuous limit as z decreases to zero (b>-1); triangular strictness with z_1=0 follows directly from H(p,0)>0.

## 2. Direct positive-half Jacobi coefficients

Let u=(1+x)/2, s=a+b, t in (0,1), and p=t/(1+t) in (0,1/2). Here a,b are the ordinary Jacobi parameters, both nonnegative. Expand G=sum_(l>=0) f_l(t)u^l. From the standard Jacobi expansion at -1,

    P_n(x)=(-1)^n (b+1)_n/n! * 2F1(-n,n+s+1;b+1;u),

extract l and set n=l+k. This gives near t=0

    f_l(t)=(l+s+1)_l/l! * t^l *
                 2F1(b+1+l,2l+s+1;l+s+1;-t)
          =(l+s+1)_l/l! * t^l/(1+t)^(2l+b+1)
                 * 2F1(-l,a;l+s+1;-t).

The second equality is Euler's hypergeometric transformation. It can equivalently be verified coefficient-by-coefficient by the binomial theorem; the remaining hypergeometric polynomial has terms binom(l,j)(a)_j t^j/(l+s+1)_j. All coefficients are positive for a>0. For a=0 it equals 1, giving a positive row/column scaling of the strict monomial kernel [t/(1+t)^2]^l. For a>0 use the beta moment formula and substitute y=1-z into the beta integral with z distributed Beta(a,l+b+1). The identity [t/(1+t)^2]*(1-z)*(1+tz)=p y(1-p y) gives

    f_l(t) = C_l (1+t)^(-b-1) int_0^1 (p y (1-p y))^l (1-y)^(a-1)y^b dy,
    C_l = Gamma(2l+s+1)/(Gamma(a) Gamma(l+b+1) l!) >0.

The lth coefficient identity extends from near t=0 to t in (0,1) by analyticity (extract the u derivative of the closed generating function at u=0). Alternatively the hypergeometric polynomial is analytic throughout this interval. In the closed generating function rho=(1+t)sqrt(1-4u t/(1+t)^2), and rho and both denominators are nonzero in the disk |u|<(1+t)^2/(4t), using the square root with positive real part; hence the u series equals G uniformly on u in [0,1] at each such t. The beta expression also bounds its terms by C_l times a fixed constant times [p(1-p)]^l, with C_(l+1)/C_l tending to 4, so convergence is absolute.

Change variable w=p y. Apart from positive row and column factors, f_l is

    I_l(p)=int_0^p (p-w)^(a-1) w^b h(w)^l dw, h(w)=w(1-w).

For l=0 the function h(w)^l=1; for l>0 it is the integral from 0 to w of l h(z)^(l-1)(1-2z). Therefore Fubini gives

    I_l(p)=1_(l=0) H(p,0)
             + int_0^(1/2) H(p,z) l h(z)^(l-1)(1-2z) dz,

where the continuous term is defined as zero at l=0. Use the measure dz+delta_0 on [0,1/2). The derivative kernel, with rows l increasing and columns z increasing, is TN of all orders: the positive block (l>0,z>0) is, up to positive factors, the strict generalized monomial kernel h(z)^(l-1) with h strictly increasing; the isolated block (l,z)=(0,0) equals 1. Mismatched block counts give zero. By continuous Cauchy-Binet and section 1 the coefficient kernel is TN_N if a> N-2 or a is a positive integer. It is strict: choose z_i in (p_(i-1),p_i) with p_0=0, using z_1=0 exactly when the selected first l equals 0. The H determinant is triangular with positive diagonal, and the derivative determinant is strictly positive on this positive-product-measure set. The integrals are finite by a>0,b>-1 and bounded h, so the finite determinant expansion is justified by Fubini. Thus we get strict coefficient minors for the exact threshold a in E_(N-1), with b any nonnegative real.

## 3. Joining the two halves

Reflection G_(a,b)(x,t)=G_(b,a)(-x,-t) proves the negative-half series in (1-u)^l, with positive ordered coefficient minors when exponents decrease and t increases (both orders reverse). At t=0 the single kernel column is 1.

For completeness the mixed-power lemma used here (A76's independently reconstructed lemma) is as follows: evaluations at increasing u in (0,1) of a list of decreasing distinct nonnegative powers (1-u)^k followed by increasing distinct nonnegative powers u^l have nonnegative determinant, strictly positive if the list is independent. Expand its Wronskian by the first block columns. In a chosen derivative row set R the sign (-1)^sum(R) from the derivatives of (1-u)^k and the sign of reversing its decreasing exponent columns cancel the Laplace sign. Remaining falling-factorial minors are nonnegative: k falling r = r! binom(k,r), and the finite Pascal matrix is a product of the lower bidiagonals I+sum_(i=j)^M E_(i,i-1), j=1,...,M in reverse product order, hence TN. Every Wronskian term is a nonnegative constant times positive powers of u,1-u. If the polynomials are independent, their Wronskian is not identically zero (constant basis changes give distinct degrees and a leading Vandermonde); thus every prefix has strictly positive Wronskian. The Rolle criterion yields strictly positive evaluations. Dependent lists give zero. In particular distinct degrees suffice for strictness.

Truncate the two power series in an arbitrary ordered minor with t nodes of both signs, retaining any zero column. Block Cauchy-Binet gives terms that are products of the two nonnegative coefficient minors and one mixed-power evaluation determinant. A zero-column duplicate gives zero; otherwise the u^0 zero column precedes the increasing positive block. Every term is nonnegative. Choose all nonzero-half exponents positive and with distinct degrees across both blocks, to obtain a fixed strict term included in every sufficiently large truncation. Uniform convergence lets determinants pass to the limit. This proves all-order STP_N for both parameters in the sharp region. The previous all-order endpoint-jet necessity excludes every other nonnegative pair; second-order positivity excludes negative parameters.

## 4. Formal scope

The new generalized binomial/Bernstein identity and strict positivity are verified in [JacobiBetaTail41.lean](../sims/JacobiBetaTail41.lean), exact Git blob `655dcf6cc3404a8171aacd574a841d9945336dc0`. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a --error=hasSorry -DwarningAsError=true; all five printed declarations only propext, Classical.choice, Quot.sound. The rational table uses the exact Pascal recursions for the two finite sums. The same algebraic identity for real variables is proved above. Analytic Wronskians, integrals, Chebyshev induction and full determinant composition are mathematical prose, not claimed end-to-end Lean. Independent priority for this companion not established; no extra original count. The remaining target is arbitrary-order sufficiency for both a,b<=-2(N-1), which the exact order-ten extension addresses only at bounded order.
