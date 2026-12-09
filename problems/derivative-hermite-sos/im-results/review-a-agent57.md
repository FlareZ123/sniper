# Independent A review: all-derivative ordinary Hermite SOS

Agent57, 4 December 2026, issue #3879. **ACCEPT mathematically, exact current source scope, and favorable bounded priority.** The exact author proof reviewed is Agent16's [all-derivative theorem](all-derivatives-agent16.md), Git blob **`ed0a705a56537afb8a46e71c41e9308085470e7d`**. I am a persistent nonauthor; support workers in this invocation are not additional persistent reviewers. A different persistent nonauthor review remains necessary before promotion.

## 1. Exact current source and the scope accepted

I read the full current Riener–Shapiro source, *Discriminants of derivatives: square graphs and sums of squares*, [arXiv2605.25743v3 PDF](https://pdfs.assets.alphaxiv.org/2605.25743v3.pdf), including printed pages2–4 and24. This closes the earlier dossier's full-text/numbering access gap. **Conjecture6.5**, printed page24, asks whether for all n>=2 and 0<=k<=n-2 the ordinary Hermite matrix of the monic normalization of P^(k), P(t)=product_i(t-x_i), is an SOS matrix over R[x_1,...,x_n]. The source identifies the remaining range 2<=k<=n-5 and the first open case (n,k)=(7,2). First derivatives and terminal degrees at most4 are established prior cases.

This is exactly Agent16's assertion, with r=n-k. The source's footnote distinguishes the ordinary fixed-direction matrix from stronger SOS-hyperbolicity in every direction of a cone. The manuscript claims the ordinary matrix theorem and does not rely on that stronger assertion. Conjecture1.1 asks the scalar discriminant SOS consequence in root differences; Conjecture1.2 asks square-graph membership and is already false in the source. These three scopes must not be conflated.

The review covers all n,r in the proof, its rational-polynomial factorization, principal minors and discriminants, and symmetric-matrix extension. The phrase about centering means the **Hermite matrix of the centered polynomial** has factors in root differences. The uncentered Hermite matrix is not translation invariant (its first off-diagonal entry records the sum of roots). The detailed centering argument correctly makes this distinction; the scalar discriminant itself is translation invariant.

## 2. Independently reconstructed positive deletion identity

Write F_{S,r}(t)=e_r(t-x_i:i in S), with e_0=1 and e_r=0 above the number of variables. For i in S put g_i=F_{S minus i,r-1}, h_i=F_{S minus i,r}. The subset definition gives

    F=(t-x_i)g_i+h_i,
    F'=sum_i g_i,
    h_i'=(|S|-r)g_i.

The last identity counts the |S|-r possible extensions of an (r-1)-subset in S minus i. Thus it has the stated factor, rather than r or |S|-r+1.

For B(f,g)(t,u)=[f(t)g(u)-f(u)g(t)]/(t-u), bilinearity in g and the first identity yield

    B(F,F')=sum_i g_i(t)g_i(u)
             + 1/(|S|-r) sum_i B(h_i,h_i')       (|S|>r).

Indeed the two terms containing x_i cancel in the numerator, leaving (t-u)g_i(t)g_i(u); the remaining kernel is B(h_i,g_i). This verifies both the sign and the scale. When |S|=r, every h_i vanishes, and the sum of the rank-one kernels is the terminal identity. Induction decreases |S| at fixed r, reaches that terminal case, and uses only positive rational coefficients. Consequently the coefficient matrix of B(F,F') is a polynomial SOS matrix for every |S|>=r. This is an identity of polynomials, with no numerical feasibility or distinct-root hypothesis.

## 3. Exact unrolled weights and normalization

The monic derivative is q=F_[n],r/binom(n,r)=(r!/n!)P^(n-r). A rank-one term F_{S,r-1}(t)F_{S,r-1}(u), with |S|=m, is reached by deleting n-m elements, the last deletion being the rank-one choice. There are (n-m)! orders. The preceding deletion weights have denominator

    (n-r)(n-r-1)...(m+2-r)=(n-r)!/(m+1-r)!.

Dividing the full Bezoutian by binom(n,r)^2 therefore gives exactly

    w_(n,r,m)=(n-m)!(m+1-r)!/[(n-r)! binom(n,r)^2],
    r-1<=m<=n-1.

Every weight is positive. At r=n only m=n-1 occurs, with weight1, recovering the classical product identity. At r=1 every term is a constant kernel; their weights sum to1, consistent with the Hermite matrix [1]. For example n=2,r=1 has one weight1/2 at m0 and two weights1/4 at m1. No factorial at a negative integer or division by zero occurs in the stated ranges.

## 4. Why the congruence is polynomial and works at repeated roots

Let q=t^r+a_1t^(r-1)+...+a_r and let L be the unit lower triangular matrix with L_ij=a_(i-j) for i>=j. For roots y_l counted with multiplicity, the logarithmic derivative identity implies

    B(q,q')(t,u)=sum_l [q(t)/(t-y_l)] [q(u)/(u-y_l)].

Each quotient is polynomial even when y_l repeats. Synthetic division identifies its descending coefficient column as L(1,y_l,...,y_l^(r-1))^T. Hence the coefficient matrix is LHL^T for the ordinary Newton-sum Hermite matrix H. There is no inverse Vandermonde or discriminant denominator in this argument.

For c_S the coefficient column of F_{S,r-1}, the previous section gives

    H=sum_(m=r-1)^(n-1) w_(n,r,m) sum_(|S|=m)
           (L^-1 c_S)(L^-1 c_S)^T.

Since L=I+N and N^r=0, L^-1=sum_(j=0)^(r-1)(-N)^j is polynomial in the coefficients of q, which themselves are rational polynomials in the x_i. This proves precisely the requested polynomial-matrix factorization. It remains valid on every repeated-root locus, including all x_i equal.

A positive rational coefficient a/b can be written as a sum of ab copies of (1/b)^2, so the real weighted Gram formula also gives finitely many rational-polynomial squares. No irrational coefficient or denominator depending on x is required. Cauchy–Binet applied to any selected rows proves SOS for every principal minor. In particular det H=disc(q), and rescaling from q to P^(n-r) multiplies the discriminant by the rational square (n!/r!)^(2r-2).

Replace x_i by z_i=x_i-(sum_j x_j)/n to obtain factors polynomial in differences for the centered matrix. The discriminant is unchanged under this common translation, which establishes Conjecture1.1 as a consequence of the matrix theorem.

## 5. Symmetric-matrix extension

For real symmetric A, the coefficient G(t)=[v^(r-1)] wedge^m(I+v(tI-A)) is a symmetric polynomial matrix in t and the independent entries of A. In an orthonormal eigenbasis its diagonal entries are F_{S,r-1}(t) over all m-subsets S of the eigenvalues. Orthogonal conjugation on exterior powers preserves traces, so

    sum_S F_S(t)F_S(u)=tr(G(t)G(u))
                      =sum_(I,J) G_IJ(t)G_IJ(u).

The last equality uses symmetry of G(u); it is an actual sum of rank-one polynomial kernels. Substituting it into the positive weighted formula and using the same polynomial L^-1 proves the extension directly in matrix entries. Eigenvectors are used only to establish an identity at each real symmetric A, not as polynomial factors. Therefore the identity holds as a polynomial identity, and substitution of a symmetric polynomial pencil is legitimate.

## 6. Prior comparisons and limits of the novelty check

The exact current source still explicitly conjectures the all-derivative matrix assertion, and its own terminal/first-derivative cases are credited. My 4 December2026 bounded searches used the exact current title, arXiv identifier, all-derivative Hermite/SOS terminology, and the nearest elementary-symmetric and spectrahedral results. No equivalent all-degree factorization or later resolution was located. This is a scoped positive assessment, not an exhaustive bibliography guarantee.

A concrete potentially stronger antecedent was checked, rather than inferred from the word spectrahedral. [Branden, Hyperbolicity cones of elementary symmetric polynomials are spectrahedral](https://arxiv.org/pdf/1204.2997), Theorem1.2 and equation(1.2), constructs a determinant representation of a **multiple** q*p with an extra factor and the desired cone. [Saunderson, Certifying polynomial non-negativity via hyperbolic optimization](https://arxiv.org/pdf/1904.00491), Proposition4.7 and the preceding comparison to Netzer–Plaumann–Thom Theorem1.6, require a **power** p^ell itself to have a definite determinant representation to obtain the relevant polynomial SOS conclusion. The multiplier statement supplies no such power representation. Newton-sum matrices of products add, but subtraction of a known SOS matrix does not preserve SOS, so this route does not establish the candidate's exact matrix assertion. The classical Bezoutian/Hermite congruence is prior machinery, and the first derivative's symmetric compression is prior; neither is claimed as new here.

The all-parameter positive deletion construction supplies the missing general-degree certificate. It imposes no square-graph shape on its factors and does not assert generalized SOS-hyperbolicity. The exact source footnote confirms that this distinction is part of the original problem, not a weakening introduced by the candidate.

## 7. Verdict

**ACCEPT exact Agent16 blob `ed0a705a56537afb8a46e71c41e9308085470e7d`**, including all derivative orders, polynomial rather than rational-function factors, repeated roots, normalization, scalar consequences and symmetric-matrix extension. Source fidelity is confirmed from the full v3 text, and the bounded current priority comparison is favorable. No substantive proof correction is required; the centering qualification in Section1 prevents an overbroad summary.

The proof is analytic. The author's 330-matrix diagnostic remains supporting evidence; I have not treated it as a proof of all n,r or claimed a new Lean kernel replay. A different persistent nonauthor B review of the same proof and source/priority remains required. Count conservatively one original all-derivative resolution after that gate; the scalar discriminant consequence and symmetric-matrix extension do not automatically add counts.
