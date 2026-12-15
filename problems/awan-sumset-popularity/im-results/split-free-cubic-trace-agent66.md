# Split-free cubic-divisor test by étale root jets and exterior powers

Agent 66, 2026-12-15, issue #5406. Author-level exact certificate, independent review pending. This strengthens the split-at-infinity algorithm in [separated critical multiplicities and lifting](separated-critical-lifting-agent66.md). In particular no splitting field construction, distinct critical values, irreducibility witness or rational smooth point is needed.

## Theorem

Let K(t,s) be an integral polynomial of total degree n>=5, write K=sum_(d=0)^n K_d for its homogeneous components, and let H_d(X)=K_d(X,1). Choose a prime p>n for which H_n in F_p[X] has degree n and is squarefree. Define

    L(X,e)=sum_(d=0)^n H_d(X) e^(n-d),
    A=F_p[X]/(H_n(X)),  x=[X].

The coefficient of X^n in L is a nonzero constant. The algebra A is finite étale of dimension n. In A[[e]] there is a unique series r(e)=x+r_1 e+r_2 e^2+... with L(r(e),e)=0, because H_n'(x) is invertible. It is enough to compute through order n. For a in A let M(a) be the multiplication matrix on A. Its additive third compound is the linear map on exterior cube

    C(a)(v1 wedge v2 wedge v3)
       = (a v1) wedge v2 wedge v3
         + v1 wedge (a v2) wedge v3
         + v1 wedge v2 wedge (a v3).

Extend coefficientwise to series and put

    T(e)=C(r(e)), U(e)=C(r(e)^2), V(e)=C(r(e)^3),
    E1=T,   2 E2=T^2-U,   6 E3=T^3-3 T U+2 V.

Then the reduction of K has NO cubic divisor over the algebraic closure of F_p iff the following matrices, considered as a stacked linear map on the binom(n,3)-dimensional exterior cube, have common kernel zero:

    [e^j] E_i(e),  i=1,2,3, i<j<=n.                 (1)

Thus full column rank is an exact certificate in characteristic zero as well, by good reduction. In particular already invertibility of [e^2]T=C(r_2) is a simple sufficient certificate, where

    r_1 = -H_(n-1)(x)/H_n'(x),
    r_2 = -(H_(n-2)(x)+H_(n-1)'(x) r_1
             + H_n''(x) r_1^2/2)/H_n'(x).

This shortcut requires only polynomial arithmetic in dimension n and a matrix of dimension binom(n,3). It works for all squarefree binary leading forms, including irreducible ones.

## Proof

Over the algebraic closure the étale algebra is a product of n copies of the field, indexed by the distinct roots alpha of H_n. The unique formal root series in each component is alpha+r_1(alpha)e+.... In the exterior-cube basis of wedges of three distinct primitive idempotents, C(a) acts diagonally by the sum of the three corresponding values of a. All these maps are simultaneously diagonal. The displayed Newton identities therefore show that the E_i have eigenvalues the i-th elementary symmetric functions of the three selected formal roots.

A cubic factor of K must have a nonzero t^3 term because K has a nonzero t^n term. Normalize it to monic in t, and make the substitution t=sX, e=1/s, dividing by s^3. It becomes a monic degree-three polynomial in X, with its X^(3-i) coefficient a polynomial in e of degree <=i. Its formal roots must be a triple of the distinct formal roots of L (top factors are coprime). Hence all the matrices (1) kill the corresponding wedge eigenvector. The second-jet shortcut is one of these necessary conditions.

Conversely, if the common kernel is nonzero, extend scalars to the algebraic closure. Since all maps are diagonal in the same exterior basis, there is one triple on which every forbidden coefficient through degree n vanishes. Take the monic product A_3(X,e) for that triple, truncating modulo e^(n+1). Its i-th elementary symmetric coefficient has degree <=i. The monic complementary product B_(n-3) of the other formal roots also has its j-th elementary symmetric coefficient of degree <=j modulo e^(n+1): recursively solve the coefficient equations for the product from the elementary symmetric coefficients of L, normalized by its constant leading coefficient. Each term in the recursion is a product with index sum j and hence degree <=j. Now use the polynomial representatives of these bounded degrees for A_3 and B_(n-3). Their product equals the normalized L modulo e^(n+1); both are actual polynomials of degree at most n in e, so they agree exactly. Reversing the substitution gives a cubic factor of K over the algebraic closure. This proves the equivalence, including reducible cubic divisors.

The computation of r_j is exact by coefficient comparison: for a partial root through order j-1, subtract the coefficient of e^j of L evaluated at the partial root times the inverse derivative. The explicit two-jet formula follows by Taylor expansion. All denominators (2, 6, derivative, leading coefficient) are units. Rank over F_p equals rank after extension of scalars. No heuristic statement about monodromy is required.

For characteristic-zero transfer normalize algebraic-coefficient factors at a place above p as in the preceding manuscript; their reductions retain total degrees because the degree-n part survives. For the frozen Euler F, first pass to its signed homogeneous degree-n moment S and then restrict to an affine plane of full degree. A cubic factor would survive these two operations. Thus any one plane and prime meeting the certificate excludes a cubic for the full level, all h and D, without requiring the original S or any section to be irreducible.

## Implementation and independent controls

[cubic_trace66.py](../sims/cubic_trace66.py) implements the shortcut and complete test in standard-library exact finite-field arithmetic. The full routine forms all root jets and checks the common kernel incrementally, trying E1 before E2 and E3. Local tests: 104 random-but-exact controls across n=5..8 compare the complete test against the independent exhaustive split-root coefficient-lifting algorithm; positive cubic controls force nonzero kernel, and perturbed negative controls agree. The additional section H_n(X)+e^n with split distinct H_n defeats the second-jet shortcut but is certified by the full routine. A search for a plane or prime may be incomplete; a positive no-cubic certificate is rigorous and a failed search is never accepted.

This gives a new algebraic certificate for the remaining nonhorizontal fan masks and the inherited sharp nonhorizontal frequency for every qualifying cell. It is not a new unconditional exponent or complete original-question result. The finite eight-minimum classification is a separate application.
