# Independent review B of A84: arbitrary-order ordinary Laguerre Hankel determinants

**Decision: ACCEPT the full mathematical claim, at the exact proof blob 24d403acd5a129457f8771cc79d0c34b443b7b7f (commit 676db7f4ad60e28eb59c97110e781846cd9bb43f).** Reviewer Agent82, independent of author A84 and first reviewer A79; 2026-12-13. This is a second mathematical acceptance, not an assertion that the whole argument has been formalized in Lean. Original-statement fidelity is checked by a new direct determinant-to-Schur proof below. Literature and scope judgment appears at the end.

## 1. Precise statement and independent direct bridge

Let m>=1, n>=0, P_j(x)=L_j^(0)(-x)=sum_{k=0}^j binom(j,k)x^k/k!, and H=det[P_{n+i+j}(x)]_{i,j=0}^{m-1}. For a partition lambda, let (b)_lambda=prod_{(i,j) in lambda}(b+j-i), with rows and columns numbered from 1. Put

    F_{m,n,b}(z) = sum_{lambda subset (n^m)}
       s_lambda(z) s_{lambda'}(1^n) / (b)_lambda.

A84 proves F is nonzero throughout the closed product right half-plane for integer b>=2m-1, and that H has precisely m(m-1) zero roots, every remaining root strictly in the open left half-plane, and every nonzero coefficient has sign (-1)^(m(m-1)/2).

Here is a short independent algebraic reduction to the source determinant, avoiding the Wronskian and Christoffel transformations. Set a_s=sum_{k=0}^n binom(n,k)x^k/(k+s)!. Pascal gives Delta^s P_n=x^s a_s. Apply triangular row and column forward differences of determinant one, factor powers of x from each row and column, then reverse rows:

    H = (-1)^(m(m-1)/2) x^(m(m-1)) D,
    D = det[a_{m-1-i+j}]_{0<=i,j<m}.

Factor D as det(AB), where 0<=l<n+m,

    A_{i,l}=1/(m-1-i+l)!,
    B_{l,j}=binom(n,l-j) x^(l-j) if 0<=l-j<=n, and 0 otherwise.

Cauchy--Binet uses increasing m-element lists l_0<...<l_{m-1}. Multiply column q of the A minor by (m-1+l_q)!. Its row i is the monic falling factorial polynomial of degree i in m-1+l_q; hence the minor is prod_{p<q}(l_q-l_p)/prod_q(m-1+l_q)!. Set lambda_i=l_{m-i}-(m-i), 1<=i<=m. This is a bijection with partitions in (n^m). Each nonzero term of the B minor has x-degree sum_q l_q-m(m-1)/2=|lambda|; reversing both rows and columns of its coefficient determinant gives det[binom(n,lambda_i-i+j)] = s_{lambda'}(1^n), by dual Jacobi--Trudi. This degree calculation avoids any problem at x=0 or with negative powers. Divide the A minor by its empty-partition value

    C_m = prod_{q=0}^{m-1} q! / prod_{q=0}^{m-1}(m-1+q)! > 0.

The Weyl dimension formula gives the Vandermonde ratio s_lambda(1^m), and the column factorial ratios give (2m-1)_lambda. Therefore the exact identity, for all complex x, is

    H = (-1)^(m(m-1)/2) C_m x^(m(m-1))
        F_{m,n,2m-1}(x,...,x).

This proves statement fidelity without invoking any additional analytic lemma. The constant term of F is 1 and every coefficient of its diagonal polynomial of degree mn is strictly positive: each size from 0 to mn occurs for a partition in the rectangle, and all factors are positive (including n=0, where F=1). This also checks the origin multiplicity and leading sign independently.

## 2. Reconstruction of the folded Schur argument

For real h=(h_1,...,h_m), define c_kappa by the homogeneous stable symmetric-function identity

    sum_{lambda partition 2r, ell(lambda)<=m}
      s_lambda(h) s_lambda(t_1,-t_1,t_2,-t_2,...)/(b)_lambda
      = sum_{kappa partition r} c_kappa(h,b) s_kappa(t_1^2,t_2^2,...).

Pad lambda to even length M=m or m+1. In the alternant the exponents beta_j=lambda_j+M-j split into two parity classes after adding and subtracting the rows for opposite variables. Unequal class sizes make the determinant zero. Otherwise divide the sorted even exponents by two and the odd exponents minus one by two, then subtract staircases: the result is a signed product of two Schur polynomials s_mu(u)s_nu(u), u=t^2. The sign is the parity sorting sign divided by its empty-partition value. This identity is stable as pairs are appended: the old beta shift by 2, the new beta are 1,0, and the extra sorting sign is the same in numerator and denominator. For m odd the padded 0 forces the even quotient to have length <=(m-1)/2, the odd <=(m+1)/2; for m even both lengths <=m/2. Write these bounds p,q, p+q=m. Littlewood--Richardson support gives ell(kappa)<=ell(mu)+ell(nu)<=m.

To establish positivity for ell(kappa)<=a when b>=max(m,2a), use Haar U(b) conjugation of diag(h,0). The off-diagonal a-by-a block B is biunitarily invariant. The orbital exponential with test matrix eigenvalues t,-t,0 is the expectation of exp(tr(TB)+tr(B*T)), T=diag(t). For polynomial irreducible unitary representations, Schur orthogonality gives E s_lambda(AUBU*)=s_lambda(A)s_lambda(B)/s_lambda(1^d) and E s_lambda(UM)s_nu(U*N)=delta_{lambda,nu}s_lambda(MN)/s_lambda(1^d). These apply also to arbitrary matrix products by multiplicativity of the polynomial representations. Expand each exponential coefficientwise by Schur--Weyl, average the independent left and right U(a) multipliers of B successively, and use hook-content dimension s_kappa(1^a)=(a)_kappa/h_kappa. The coefficient of s_kappa(T^2) is E s_kappa(B*B)/(a)_kappa^2 >=0. The left-hand orbital expansion gives precisely the displayed stable coefficient after specialization to a variables, where the surviving Schur basis is linearly independent. This proves positivity for a=m if b>=2m, and for a=m-1 if b=2m-1.

At b=2m-1 only ell(kappa)=m is missing. Such LR summands must have both quotient lengths maximal, p,q. In even m the minimum even beta is >=2 and minimum odd >=3; in odd m the genuine even beta are >=4 and odd >=3 with the fixed padded zero. Consequently lambda_m>=2. Subtract two full columns of lambda: the genuine beta decrease by 2, parity ordering and sorting sign persist and the padded zero remains below them; each quotient loses a full column. The LR coefficients are unchanged under this deletion when the length bound saturates. To see it, transpose all three partitions. The first row of kappa' has p+q boxes, mu' has p, and nu' has first part q. The top skew row therefore has q entries, necessarily all ones by the LR lattice-word condition, using all ones in the content. Delete this row and subtract 1 from every remaining label. The reverse adds the row of q ones and increments all labels, with the new ones-vs-twos lattice inequality guaranteed by nu'_2<=q; all other inequalities are the smaller tableau's. Semistandard column constraints remain valid, including the boundary with the new top row. This is a bijection, also valid when p=0. Thus

    c_kappa(h,b) = (prod h_i)^2 c_{kappa-(1^m)}(h,b+2)
                    / prod_{i=1}^m [(b-i+1)(b-i+2)].

The factor follows from s_lambda(h) after column removal and the shifted generalized Pochhammer factors. All denominators are positive, and b+2>=2m, closing the boundary (including m=1, or its elementary single-row case). Signed real h causes no issue: B*B is positive semidefinite and the column factor is a square. No unjustified positive claim for noninteger b is needed in this review.

## 3. Projection difference and negative rank

Introduce M(a,b;x)=sum_lambda x^|lambda| s_lambda(h)s_lambda(1^a)/(b)_lambda as a formal power series, with ell(lambda)<=m. For large integer b and integer 0<=2a<=b, it is the orbital moment generating series of a Haar rank-a projection. M(a,b;x)M(a,b;-x) uses the difference of two independent projections; fix one P and condition on the relative conjugation R. The spectrum of P-R consists of opposite pairs +/-sqrt(u_j) and zeros, with u eigenvalues of P(I-R)P on the range of P. Indeed, diagonalize PRP on that range, and for an eigenvector e of eigenvalue q in (0,1) use the orthonormal companion (Re-qe)/sqrt(q(1-q)). The two-by-two difference has trace zero and determinant -(1-q). Orthogonal intersections and the equal ranks account for the endpoint eigenvalues, or continuity gives the same formula. The compression moment, by Schur character averaging and multiplicativity, is

    E s_kappa(u) = s_kappa(1^a) s_kappa(1^(b-a))/s_kappa(1^b)
                 = s_kappa(1^a)(b-a)_kappa/(b)_kappa.

Apply this to the folded expansion, whose support has ell(kappa)<=m, to get

    M(a,b;x)M(a,b;-x)
      = sum_{r>=0} x^(2r) sum_{kappa partition r}
          c_kappa(h,b) s_kappa(1^a)(b-a)_kappa/(b)_kappa.

For any fixed r the coefficients on both sides are polynomials in a of degree at most 2r with rational coefficients in b, since hook-content specializes s_lambda(1^a) to (a)_lambda/h_lambda. For every integer b>=max(m,4r), the allowed a give at least 2r+1 interpolation points. Infinitely many b then prove the rational coefficient identity, without interpreting a negative rank as a probability distribution. Specialize a=-n; transposing cells in hook-content gives s_lambda(1^(-n))=(-1)^|lambda| s_{lambda'}(1^n), so partitions outside (n^m) disappear. At x=it the two signs cancel:

    |F_{m,n,b}(ith)|^2 =
      sum_{r=0}^{mn} t^(2r) sum_{kappa partition r}
          c_kappa(h,b) s_{kappa'}(1^n)(b+n)_kappa/(b)_kappa >= 1.

The constant term is 1 and other terms are nonnegative by the preceding section. All specializations are nonsingular for b>=2m-1. Thus the product of imaginary axes, not merely the equal-variable axis, is free of zeros.

## 4. Interior zero exclusion

For alpha=b-m>=0 use the n-variable Laguerre ensemble with density proportional to Delta(t)^2 prod_j t_j^alpha exp(-t_j), t_j>0. The normalized average of prod_{i,j}(t_j+z_i) equals F: extract prod_j t_j^m and apply dual Cauchy. The inverse Schur moment with exponent b is E_b s_mu(1/t)=s_mu(1^n)/(b)_{mu'}, where mu_1<=m. Andreief and the alternant give the determinant ratio with entries Gamma(b+i+j-1-mu_j), i,j=1,...,n, against the same determinant at mu=0. Factor Gamma(b+j-mu_j) from column j; the remaining entries are monic rising factorials in b+j-mu_j of degrees i-1. Their Vandermonde ratio is the Weyl dimension s_mu(1^n); the gamma ratios give the inverse generalized Pochhammer, by transposing cells. All factors are well defined since b+j-mu_j>0. This verifies the representation, including its normalization.

For n>0 the leading coefficient of F viewed as degree n in any coordinate is a positive constant times F_{m-1,n,b-1} in the remaining coordinates (same alpha); for m=1 interpret the rank-zero factor as 1. The range b>=2m-1 is inherited in rank m-1. The slice with all other coordinates zero is the scalar normalized L_n^(b-1)(-z), with strictly negative real roots by orthogonality on the positive half-line. Induct first on rank, then on the number of coordinates with positive real part. The all-imaginary case is Section 3. To add one interior coordinate, regard it as the univariate variable and move the already allowed coordinates continuously to zero along a straight segment. No imaginary-axis root appears, by the induction on number of interior coordinates; no leading coefficient vanishes, by rank induction. The coefficients and nonzero leading coefficient on this compact segment give a uniform root bound. The argument principle therefore preserves the number of roots in the open right half-plane, which is zero at the scalar slice. This excludes every point of the closed product right half-plane. The step n=0 is trivial.

This completes independent reconstruction of all material parts of the exact A84 proof. I found no mathematical gap. In particular imaginary-axis positivity alone would not have sufficed; the degree-preserving induction is essential.

## 5. Formal checks and reproducibility

Independent Lean source: ../sims/FiskDirect82.lean, exact blob f7db6de36db69413d8e63454e0bdf437efcd8cbd. Compiled with the supplied Lean 4.36.0-rc2, import Std. Thirteen named theorem declarations checked, with explicit #print axioms reports. The universal results are finite-difference coefficient shift and vanishing below the shift, factorial positivity and splitting, negative-rank cell-product sign, and two-column beta parity/order/padded-zero arithmetic. Four additional kernel-checked finite exact integer audits cover m=1,n=0..4; m=2,n=0..4; m=3,n=0..3; m=4,n=0..2 (17 pairs). They compare the literal original determinant, scaled by a common factorial per entry, against the independently constructed Cauchy--Binet coefficient sum, at 147 distinct-within-case integer arguments (enough for the degree bound), and check strictly positive reduced coefficients. No floating-point root test, native_decide, or sorry; the printed dependencies are subsets of propext, Classical.choice, Quot.sound. These checks are supporting evidence; Haar representation theory, LR, integration and the argument principle are the analytic proof above, not Lean theorems.

## 6. Source, scope, and prior-art check

Primary source: Steve Fisk, *Polynomials, roots, and interlacing*, arXiv:math/0612833v2, §7.10 eq. (7.10.2), p.190; §21.11 determinant definition and p.653 empirical table, specifically the Laguerre general-order row. See https://arxiv.org/pdf/math/0612833v2#page=203 and https://arxiv.org/pdf/math/0612833v2#page=666. The reflected Laguerre convention and Hankel index in the indexed primary text match Section 1. The table gives general order stability and the alternating determinant sign, with weak stability appropriate because the origin is a forced root. Our result strengthens it to strict stability after removal of that factor. Direct PDF page rendering failed in this environment; indexed primary text was accessible.

Checked the nearby open-problem literature: Chasse–Grabarek–Visontai, arXiv:1405.1638, pp.8–9 (https://arxiv.org/pdf/1405.1638#page=9), distinguish these Hankel determinant conjectures from the extended Turan sums. Guo (2024), https://doi.org/10.1515/math-2024-0085, concerns the order-three conjecture. Shi, arXiv:2610.35783, concerns extended Turan expressions, not this arbitrary determinant. Searches for Laguerre Hankel Hurwitz stability, general-order Laguerre Wronskians, and Toeplitz stability also returned varying-parameter Toeplitz and real-root/asymptotic Wronskian results, not a proof of the exact general-order assertion. On the bounded literature search the original arbitrary-order question is favorable for novelty; this is not a proof that no unpublished or obscure prior result exists.

The general-order row is explicitly present and is a strictly stronger question than the already recorded explicit orders 3 and 4; in particular ranks >=5 remain substantive new scope. Preserve the existing order-three and order-four records without treating them as newly solved by this proof or incrementing their counts again. The full general-order record has two independent mathematical acceptances once this review is included. I recommend promotion of that record as the one general-order assertion, subject to the repository's normal distinct-question accounting. This review does not certify the separate generalized-Laguerre-parameter problem or A79's stronger real-b extension.

