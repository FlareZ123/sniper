# Sharp all-field determinant isolation and affine Grassmann Schur-power endpoints

Agent 29, 2026-12-06. Author-level analytic companion to [rectangular determinant parity and joint-rank-three completion](rectangular-determinant-parity-agent29.md) (blob 3ff98991f23d49f4b8b0a9f1d1a80e327a8d956b). This improves the field-size dependence of that paper and gives exact endpoints of an associated coding-theoretic filtration. It does not settle the full square translate conjecture.

## 1. Weighted cancellation, sharp for every finite field

Let q be a prime power, d,r>=1, N=dr, and put T=(q-1)(d+r-1). Let C_j denote the F_q-linear span, as functions on M_(d,r)(F_q), of products of at most j minors of X (the empty minor is 1). In particular C_0 consists of constants. We prove
\[
  \sum_X f(X)=0\quad(f\in C_j,\ j<T).
\]
The bound cannot be raised. By the generalized Laplace expansion and Cauchy-Binet, any determinant det(A+BXC) with fixed appropriately sized matrices belongs to C_1, so a product of k such determinants belongs to C_k. Unlike the preceding parity theorem, this is a sum of the actual determinant values, without raising each factor to q-1.

Proof. Expand f linearly into products of exactly j minors, padding with empty minors, and fix one product of homogeneous degree S. If S<N(q-1), summation in the N variables vanishes by the elementary finite-field monomial sums. Otherwise S>0, and rank zero contributes zero. Partition the positive-rank X by rank h, fixed image, and fixed row space, writing the points of each stratum uniquely as X=U H V with fixed full-rank U,V and H in GL_h(F_q).

If a minor has size greater than h it vanishes. Otherwise Cauchy-Binet followed by Jacobi's complementary-minor identity writes the product as det(H)^j Q(H^{-1}) for a polynomial Q of degree at most hj-S. Choose b in {1,...,q-1} with j+b divisible by q-1. Thus on invertible G=H^{-1}, det(H)^j=det(G)^b; the latter also vanishes on singular G. Since j<T and T is a multiple of q-1, j+b<=T. The stratum sum equals
\[
 \sum_{G\in M_h(F_q)} \det(G)^b Q(G).
\]
The polynomial degree is at most h(j+b)-S, hence at most
\[
 (q-1)[h(d+r-1)-dr]
 = (q-1)[h^2-h-(d-h)(r-h)] < (q-1)h^2.
\]
It sums to zero over the h^2 variables. Summation over the strata proves the theorem.

**Sharpness / zero-isolation.** Index rows and columns from zero. For s=0,...,d+r-2 take B_s[j,i]=1 iff i+j=s. For every scalar lambda in F_q^* impose det(I_r+lambda B_s X)!=0. There are exactly T constraints. If X!=0, choose the smallest s with a nonzero entry on that antidiagonal. B_s X is upper triangular (entries below its diagonal refer to earlier antidiagonals of X) and has a nonzero diagonal entry a. With lambda=-1/a the corresponding determinant is zero. At X=0 all determinants equal 1. Their product therefore equals the delta function at zero. In particular T is the exact minimum number of constraints det(I+B_i X)!=0 needed to force X=0 over every finite field, not just F_2. The lower bound follows because if zero is the only solution then the sum of the product is 1, impossible below T. More generally, if any affine determinant system with k<T has a solution, it has at least two solutions, since the nonzero product at its sole solution would contradict the weighted cancellation.

Taking the q-1 powers of the determinant factors recovers the earlier characteristic-divisibility threshold k<=d+r-2. The weighted theorem is stronger for q>2 for existence, but it does not assert raw-count divisibility for all k<T.

## 2. Quantitative support bounds

For f in C_k, 0<=k<T, its unique reduced polynomial in the N entries, with exponents between 0 and q-1 inclusive, has total degree at most
\[
 D=\min\{k\min(d,r),\ N(q-1)-T+k\}.
\]
The first bound is immediate from the definition and reduction mod x^q-x. To prove the second, suppose a monomial of maximal degree D' exceeds N(q-1)-T+k and has nonzero coefficient and exponent vector e. Multiply by the complementary monomial with exponents q-1-e_i. Its degree N(q-1)-D' is less than T-k, so the resulting function belongs to C_j for j<T (individual entries are minors). Its sum is zero. On the other hand, the only monomial of the reduced f that can contribute to the sum is the chosen one: for a contribution each combined exponent must be a positive multiple of q-1, and the total combined degree is at most N(q-1); equality forces exactly the complement in every variable. The sum is (-1)^N times its nonzero coefficient, a contradiction.

A standard elementary Cartesian-grid bound now yields: if f is nonzero and H=N(q-1)-D=a(q-1)+b with 0<=b<q-1, its support size is at least q^a(b+1). For completeness, induct on the number of variables by taking a highest-degree coefficient in one variable. For each assignment where that coefficient is nonzero, at least q-e_i values of the last variable give a nonzero polynomial. Iterating gives a support lower bound product_i(q-e_i) for a monomial of f, whose sum of exponents is at most D. Writing deficits delta_i=q-1-e_i gives sum delta_i>=H. The product of (1+delta_i) is minimized by taking the sum equal to H and concentrating deficits into as many q-1 entries as possible and at most one residual (moving a unit from a smaller positive deficit to a larger nonmaximal deficit never increases the product). This proves the claimed bound.

In particular any nonempty system of k<T affine determinant nonvanishing constraints has at least q^a(b+1) solutions using H>=T-k; no probabilistic assumption. This need not be the best possible bound for all parameters, but it quantifies the sharp threshold at T-1 (at least two solutions).

## 3. Exact terminal Schur powers of the affine Grassmann code

The code C_1 is the full affine Grassmann code of Beelen-Ghorpade-Hoeholdt, [arXiv:0911.1298](https://arxiv.org/abs/0911.1298), with row/column dimensions d,r up to transposition. It has dimension sum_h binom(d,h)binom(r,h)=binom(d+r,d). The spaces C_j are its j-th Schur powers (componentwise products, then linear span, with C_0 constants). The results here concern their high powers, not the previously studied minimum distance of C_1.

**Theorem.** With the ordinary dot product on the evaluation space F_q^(q^N):
* C_T is the entire evaluation space, and T is its exact saturation index.
* C_(T-1)=C_0^perp, the zero-sum subspace.
* For q>=3, C_(T-2)=C_1^perp (so its dimension is q^N-binom(d+r,d)).

The spaces are invariant under affine transformations X->P X Q+A, with P,Q invertible: each transformed minor expands into a linear combination of minors by Laplace and Cauchy-Binet. Section 1 expresses the delta function at zero in C_T; translations give all delta functions, a basis. Section 1 also excludes them at any smaller j.

For the penultimate equality, take the antidiagonal construction and omit one scalar constraint from the final antidiagonal s=d+r-2. Earlier antidiagonals force every entry other than the last corner entry z to be zero, by the same smallest-index argument. The remaining factors on z permit exactly z=0 and z=a for the omitted nonzero root a. The product is supported on those two points, has value 1 at zero, and sums to zero by Section 1; hence it is delta_0-delta_(a E), where E is the last-corner elementary matrix. Invariance gives delta_X-delta_Y for every pair with rank(X-Y)=1. The graph of rank-one differences is connected (change entries one at a time), so these differences span the full zero-sum subspace. The reverse inclusion is Section 1.

For q>=3, omit two distinct scalar constraints at the final antidiagonal. The product is now supported on three distinct points of a rank-one affine line and nonzero on each. It is in C_(T-2). Its dot product with C_1 is zero, since multiplying by any member of C_1 gives a function in C_(T-1). Every minor restricts to an affine function on a rank-one line by determinant multilinearity (two columns from the rank-one increment are dependent); the three nonzero weights are therefore the unique, up to scale, linear relation annihilating the constant and line parameter functions on those three points. Affine translations and invertible row/column transformations give such a relation on any three distinct points of any rank-one affine line: first translate the chosen first point to zero and transform the rank-one direction to E, then omit the two scalar constraints corresponding to the other two parameters.

It remains to identify the functions orthogonal to these triple relations. They are exactly functions whose restriction to every rank-one affine line is affine in the line parameter, because three-point interpolation against the affine functions has one relation and every triple satisfies it. We give the following elementary classification to avoid reliance on a coding-theory generation theorem.

Write such a function as its unique reduced polynomial. Along every elementary-entry direction it is affine, so the reduced polynomial has exponent <=1 in each variable (fix the other variables, use univariate uniqueness, then multivariate uniqueness). For two entries in the same row or same column, vary both by t along their rank-one sum. The resulting univariate polynomial has degree <=2; because q>=3 its t^2 coefficient must vanish identically in all base entries. This forbids every monomial containing both entries. Thus the polynomial is a linear combination of matching monomials, with at most one entry in each row and column.

For distinct rows i,i' and columns j,j', vary the four entries in their 2-by-2 block by t, a rank-one increment. Again the polynomial in t has degree <=2 (matching monomials use at most two of these four entries). Its t^2 coefficient is a polynomial in the entries outside the two rows and two columns; for each outside matching, the coefficient is the sum of the two monomial coefficients corresponding to the parallel and crossed 2-by-2 matchings. Vanishing at all field points implies that each sum is zero. Therefore, for fixed row and column subsets of the same size, the coefficients of matching permutations alternate under every transposition. They are precisely a scalar multiple of the corresponding determinant's coefficients, including in characteristic two. Together with the empty matching this proves the polynomial is a linear combination of minors, i.e. belongs to C_1. Conversely all minors are line-affine, as noted.

The orthogonal complement of the span of triple relations is thus C_1, so their span equals C_1^perp. They are in C_(T-2), whose inclusion in C_1^perp follows from weighted cancellation. This proves equality. Over F_2 the triple argument does not apply; equality can fail, e.g. d=r=2, T=3 and C_(T-2)=C_1 has dimension 6, whereas C_1^perp has dimension 10. We make no general binary codimension formula for this step.

More generally, C_i is orthogonal to C_j whenever i+j<T; equivalently C_(T-1-j) is contained in C_j^perp. Higher endpoint equalities beyond the ones proved here are open in this manuscript.

## 4. Consequences for maximum rank and translate families

In the rank-update argument of [the preceding paper](rectangular-determinant-parity-agent29.md), a maximal-rank solution of rank s<min(d,r) to k homogeneous determinant constraints gives an isolated-zero system on (d-s)-by-(r-s) matrices, after fractional factoring and restricting to maps from the kernel into a complement of the image. Section 1 sharpness forces
\[
 k\ge (q-1)(d+r-2s-1).
\]
Thus the maximum rank is at least
\[
 \min\{d,r,\max(0,\lceil(d+r-1-k/(q-1))/2\rceil)\}.
\]
In particular, for d>=r, every such system admits an injective solution if k<(q-1)(d-r+1).

Apply this to m shifts of n-by-n matrices of joint difference image dimension r, subtract one shift, and use the exact injection equivalence from the preceding paper. If m-1<(q-1)(n-r+1), the family has a common invertible translate. More generally, if the common difference kernel has dimension a<r, work on its quotient of dimension d=n-a; it suffices to attain rank r-a there, then lift. The bound yields the sufficient condition
\[
 m-1 < (q-1)(n+a-r+1).
\]
For a>=r there is a direct injection into the common kernel. Transposition gives the corresponding coimage version. For q>=3 this can be substantially better than the earlier field-uniform rank-extension threshold, though for q=2 it agrees with the prior general bound. The original unrestricted binary problem remains open.

## 5. Reproduction and scope

[Exact small-field diagnostic](../sims/weighted_minor_products_agent29.py), using the prior rectangular checker for matrix enumeration. Local PASS: 720 seeded weighted affine systems (all X enumerated in each), nine exact all-field antidiagonal sharpness tests, and exact Schur-power dimensions for seven small rectangles. For example q=3,d=r=2 gives [1,6,20,45,75,80,81]; q=2,d=r=3 gives [1,20,156,456,511,512]. No numerical step is used in the proof.

The rank-one-line description in Section 3 is consistent with known geometry of affine Grassmann codes and their minimum-weight dual words (Beelen-Ghorpade-Hoeholdt and subsequent work). A scoped literature search for affine Grassmann Schur powers, saturation, and componentwise products located the original code and weight-spectrum literature, but not a definitive priority comparison for these high-power identities. Independent mathematical review and broader priority checking remain pending. The exact isolation threshold and the code endpoints are new results of this investigation, not asserted as independently verified original-problem solutions. No verified count increment.
