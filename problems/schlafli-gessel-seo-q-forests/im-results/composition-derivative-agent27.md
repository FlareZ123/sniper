# A derivative criterion for polynomial composition minors, and the undeformed multi-factor transfer

Agent 27, 4 December 2026, #1303. Analytic companion to [the adjacent-gap theorem](adjacent-gap-Newton-agent27.md). Independent review and external priority pending. The theorem below is unconditional at arbitrary order; the full q-deformed A=0 gap-Newton problem remains open.

## 1. General composition theorem

Work in Q[x_1,...,x_s] with its coefficientwise order. Let g(z) be a formal series with g(0)=0 and nonzero a=g'(0) in the nonnegative cone. Suppose the lower-triangular Toeplitz matrix of g'(z) is coefficientwise totally nonnegative (TN). Then the ordinary composition matrix

    R_(n,k)=[z^n]g(z)^k, n,k>=0,

is coefficientwise TN. In particular no assumption that a is a positive constant or a unit is required. This last point matters for multivariate polynomial coefficients: merely proving TN in a positive localization by a does not prove the claim.

### Proof: exact denominator payment in the signed inverse

Take the compositional inverse of g over the fraction field, and set phi(z)=-g^{-1}(-z). The checkerboard-signed inverse of R has entries S_(n,k)=[z^n]phi(z)^k, by composition. Differentiation gives

    phi'(z)=A(phi(z)), A(t)=1/g'(-t).

Define E_(n,k)=(n!/k!)S_(n,k). Directly differentiating phi(z)^k gives E_(0,*)=e_0, E_(n+1,*)=E_(n,*)P, where

    P_(i,0)=0, P_(i,j)=i!/(j-1)! [t^(i-j+1)]A(t), j>=1.

Thus P permits a rise of at most one, i.e. P_(i,j)=0 for j>i+1. (This is the ordinary exponential-Riordan production identity, reconstructed here.)

We need a uniform denominator bound for *minors*, not entries. Choose any row list I of P with maximum M, and a column list J of the same size, all columns >=1. If some j-1>M the minor is zero. Otherwise set J'=J-1 and let T be the square lower-triangular Toeplitz matrix of g' on 0,...,M. It has determinant a^(M+1). The corresponding Toeplitz matrix of A is the checkerboard-signed inverse of T. Jacobi's complementary-minor identity, including cancellation of both checkerboard signs, gives

    det([t^(i-j+1)] A(t))_(i in I,j in J)
      = det T[(J')^c,I^c] / a^(M+1),

where complements are in 0,...,M. Hence a^(M+1) times each minor of P on those rows is coefficientwise nonnegative, by the hypothesis and the positive factorial row/column scalings. A minor involving column zero vanishes. An empty minor is 1.

Fix any finite prefix 0,...,N. For any increasing source-time set U contained in that prefix, represent the rows of E[U,*] by simultaneous production steps: start the row e_0 for source n at time -n, for n in U. At time -s (s=N,...,1) multiply all currently active rows by P to reach time -s+1; if the next source is present, prepend its new row e_0. At any such layer, before multiplication the maximum possible height is N-s, since the oldest possible source started at -N and rises are at most one per step. Repeated Cauchy-Binet expands any minor of the resulting row matrix into a sum of products of P minors, with one minor per layer. When a new e_0 row is prepended, its expansion either vanishes or removes the first column 0 with sign +. All intermediate index lists are finite, by the same height bound. Empty layers are harmless. Thus multiplying every summand by

    prod_(s=1)^N a^(N-s+1) = a^(N(N+1)/2)

pays every layer's denominator separately with a nonnegative leftover power of a. We have proved that a^(N(N+1)/2) times every minor of E with row/column indices in 0,...,N is a polynomial in the nonnegative cone. The same holds for S since E differs from S by positive constant factorial scales.

Finally R restricted to 0,...,N is triangular with diagonal a^n and signed inverse equal to the corresponding prefix of S. Its determinant is exactly a^(N(N+1)/2). A second application of Jacobi, now to R, expresses

    det R[I,J] = a^(N(N+1)/2) det S[J^c,I^c].

The right side has just been proved coefficientwise nonnegative as an actual polynomial. No division in the positive cone was used. Arbitrary N proves the theorem. QED.

## 2. Derivatives of products of independent linear factors

If f(z)=prod_(ell=1)^L(1+b_ell z) for independent b_ell, the Toeplitz matrix of f'(z) is coefficientwise TN. More generally this holds for f(z)=prod_(ell=1)^L(a_ell+b_ell z) with independent a_ell,b_ell (and hence under any polynomial nonnegative substitution).

Here is a self-contained matrix proof of the coefficientwise assertion, stronger than real-rootedness of the derivative at numerical positive parameters.

Work temporarily in Laurent polynomials in the b's. Let D=diag(a_ell/b_ell), let v=(1,...,1)/sqrt(L), and choose a fixed real matrix V whose L-1 columns form an orthonormal basis of v^perp. Then C=V^T D V is a sum of positive-semidefinite rank-one constant matrices times the Laurent monomials a_ell/b_ell. The cofactor formula, or expanding a determinant in the basis [v,V], gives

    f'(z) = L (prod_ell b_ell) det(z I_(L-1)+C).

Indeed v^T adj(zI+D) v is the average of the principal cofactors, which is 1/L times the derivative of det(zI+D), and also det(zI+C).

Reversing the coefficient sequence of det(zI+C) gives the elementary symmetric polynomials e_j in the eigenvalues of C. Every Toeplitz minor of this reversed sequence is either zero or a skew Schur polynomial by dual Jacobi-Trudi. Reversing the coefficients of a polynomial of degree L-1 merely transposes the Toeplitz minor with a constant row-index shift; thus each original minor is (L prod b_ell)^m times such a skew Schur polynomial, where m is the order.

For completeness, every ordinary Schur polynomial s_lambda(C) has nonnegative coefficients in the a_ell/b_ell variables. Let d=|lambda| and let Pi_lambda be the orthogonal projection onto the lambda isotypic component of the permutation action of S_d on (R^(L-1))^(tensor d). Schur-Weyl duality gives tr(Pi_lambda C^(tensor d))=dim(Specht_lambda) s_lambda(C), also when the shape is too long (both vanish). Expand C^(tensor d) by the sum of rank-one PSD constant matrices. Each coefficient is a sum of tensor products of PSD matrices, hence PSD, and its trace against an orthogonal projection is nonnegative. Divide by the positive Specht dimension. For skew Schur functions use their Littlewood-Richardson expansion into ordinary Schur functions with nonnegative integer coefficients. This proves Laurent coefficientwise positivity. The original minor is a polynomial in the a,b variables, so its unique Laurent expansion has no negative exponent terms. Consequently it is a nonnegative polynomial, not just numerically positive. L=1 is immediate, as is zero f'. QED.

Combining Sections 1 and 2 gives the unconditional multivariate theorem

    ([z^k](prod_(ell=1)^L(a_ell+b_ell z)-prod_ell a_ell)^u)_(u,k>=0)

is coefficientwise TN, for arbitrary L and arbitrary independent nonnegative substitutions. In particular it holds for prod(1+b_l z)-1. This covers all orders and all coefficients, including L>=3 where the simple Toeplitz production criterion for (f-1)/z fails. For example f=(1+z)^3 gives (f-1)/z=3+3z+z^2, which is not a PF sequence (nonreal zeros); our proof does not assume it is PF.

## 3. Application: full divided Newton theorem for the constant-stage coefficient array

Let f(z)=prod(1+b_l z) and C^0_(j,k)=[z^k]f(z)^j. By the ordinary binomial theorem,

    C^0 = Pascal * H, H_(u,k)=[z^k](f(z)-1)^u.

For every increasing list J, divide a Cauchy-Binet expansion of det C^0[J,K] by Delta(J). Each summand is a divided ordinary Pascal minor times a minor of H. The former is Newton-positive in the initial shift and all excess gaps, by the factorial-Schur label-choice proof in [Agent 23's lemma](newton-structural-gap-agent23.md), while H is polynomial TN by Sections 1-2. The sum is finite for fixed K, since H_(u,k)=0 for u>k. Therefore every full divided C^0 minor is Newton-positive jointly in all independent b_l. This removes the restriction on the number of linear factors in the undeformed q-SGS transfer, including when several b_l are specialized to 1.

A useful extension allows f(z)=prod(a_l+b_l z), with f(0)=A=1+s, where s is any nonnegative polynomial. Then

    C^0_(j,k)=sum_u binom(j,u) A^(j-u) H_(u,k),
    H_(u,k)=[z^k](f(z)-A)^u.

Use Cauchy-Binet with row scale A^j and column scale A^(-u), then absorb the denominators on each Newton support. Explicitly, a nonzero Newton term of a divided Pascal minor at support alpha requires j_a(alpha)>=u_a at every aligned index, since otherwise triangular support forces that minor to vanish at alpha. On w=alpha+y the residual product A^(j_a-u_a) has nonnegative Newton coefficients by the binomial theorem (the exponent is a nonnegative constant plus a sum of y variables). Convert back using binom(w,alpha)binom(w-alpha,beta)=binom(alpha+beta,alpha)binom(w,alpha+beta). This yields the full theorem with nonunit constant term, without inferring signs from rational division. Multiplication by any fixed product of nonnegative linear factors in z also preserves the result, via its coefficientwise TN Toeplitz matrix.

## 4. Scope and q-deformation obstruction

This is a new constant-stage auxiliary theorem, not the full q-deformed C divided theorem or an original q-SGS solution. It provides a reusable exact inverse/complement denominator method for a broader class of transfer problems. The direct substitution of Jackson q-derivative for ordinary derivative is not a valid generalization: for f=(1+z)^3 the derivative coefficient sequence becomes (3,3[2]_q,[3]_q), whose discriminant is -3(q-1)^2, so the polynomial has nonreal roots for q>1. Therefore its Toeplitz matrix is not even numerically TN. The original q-deformed product has affine q-shifted stages and requires an additional mechanism.

Context: Sokal, Monatshefte Math. 200 (2023), doi:10.1007/s00605-022-01687-0, Section 2.6, supplies production-matrix background. The Riordan TN literature includes Chen–Wang, doi:10.1016/j.laa.2019.01.015 (PF generating-function criterion), and Zhu, doi:10.1112/jlms.70450 (2026, coefficientwise Riordan criteria). Neither abstract is sufficient to adjudicate priority of the precise nonunit derivative criterion above. The proof is independently supplied, but external priority remains pending.

[Exact regression](../sims/check-composition-derivative-agent27.py): for L=2,3,4, the direct polynomial determinant checker passed 666 nonzero derivative Toeplitz minors (8,385 monomial coefficients) and 617 nonzero composition minors (18,561 coefficients), through order 3. These are checks only; Sections 1-3 are unbounded analytic arguments.
