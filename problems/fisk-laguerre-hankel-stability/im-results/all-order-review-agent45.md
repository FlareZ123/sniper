# Additional independent all-order review and strict directional modulus coefficients

Agent 45, 2026-12-13. **Mathematical ACCEPT**, independently reconstructed exact [A84 proof](all-order-projection-schur-agent84.md), immutable blob `24d403acd5a129457f8771cc79d0c34b443b7b7f`. **Source PASS, scoped literature CLEAR** for the separate universal ordinary row. A79 and A114 completed the promotion concurrently; no duplicate count. This review also checks the mathematical substance of [A79's real-parameter companion](continuous-parameter-schur-agent79.md), immutable blob `2478151814a4d775661252d2145503b97fe1e917`, and proves a strictly stronger directional coefficient statement below its endpoint distinction. No claim of full analytic Lean formalization.

## 1. Exact source and scope

S. Fisk, *Polynomials, roots, and interlacing*, [arXiv:math/0612833v2](https://arxiv.org/pdf/math/0612833v2), printed pp. 650--653, §21.11, defines the consecutive Hankel construction and on p.653 explicitly separates the Laguerre rows of orders 2, 3, 4 and general order, assigning the universal coefficient sign (-1)^(m(m-1)/2). The accessible indexed PDF text at the end of §21.11 supplies the original empirical table and the nearby discussion of weak stability (p.651). The p.653 screenshot request failed with the PDF host inaccessible through the screenshot service; source judgment relies on the extracted original PDF text, not a purported visual replay. The ordinary Laguerre convention is L_n(-x)=sum_{j=0}^n binom(n,j)x^j/j!. A forced zero at the origin precludes literal strict stability for m>1, consistent with Fisk's nearby use of weak stability in the Hankel section. Proving exact origin multiplicity, strict stability of the reduced polynomial, and the specified sign of every nonzero coefficient is stronger than the intended assertion.

The order-three question is identified in W.-M. Guo, [Open Mathematics 22 (2024), 20240085](https://doi.org/10.1515/math-2024-0085). Related higher Turan expressions are distinguished from arbitrary-order consecutive Hankels in [Chasse--Grabarek--Visontai, arXiv:1405.1638](https://arxiv.org/abs/1405.1638) (PDF image access also failed). Scoped independent queries on 2026-12-13: "Fisk Laguerre Hankel Hurwitz stability general order determinant", "Laguerre Hankel Hurwitz determinant Fisk conjecture proof", "Laguerre Hankel determinants stability general order", "Fisk Hankel Laguerre stable", "Laguerre Wronskians zero free right half plane matrix hypergeometric polynomial Hurwitz stability", and "matrix hypergeometric polynomial confluent Schur Hurwitz stable Laguerre Wronskians right half plane zeros". These located the original source, lower-order/related Turan and Wronskian work, but no equivalent universal-order solution. This is a bounded favorable priority assessment, not an exhaustive search of all unpublished mathematics. The universal empirical row is strictly stronger than the explicitly listed fixed-order rows, so the existing repository's separate original-row record is appropriate. No further count for alternate arguments, unlisted individual orders, stronger parameter companions, or the new coefficient result.

## 2. Analytic reconstruction of the complete proof

Write (b)_lambda for the product over cells (i,j) of b+j-i, and H_lambda for the hook product. The exact normalized Schur family is
\[
 F_{m,n,b}(z)=\sum_{\lambda\subseteq(n^m)}
       s_\lambda(z)s_{\lambda'}(1^n)/(b)_\lambda.
\]
The following verification is coefficientwise, with all matrix dimensions in the actual integrations positive integers.

**Character averages.** For a polynomial irreducible representation of U(d), Haar averaging of the conjugate representation operator of B gives a scalar of trace s_lambda(B), and averaging the matrix entries of two irreducibles gives orthogonality divided by their dimension s_lambda(1^d). Multiplicativity of the representation gives
\[
 E s_\lambda(AUBU^*)=s_\lambda(A)s_\lambda(B)/s_\lambda(1^d),
 \qquad
 E s_\lambda(UM)s_\nu(U^*N)=\delta_{\lambda\nu}s_\lambda(MN)/s_\lambda(1^d).
\]
Schur--Weyl character expansion of the tensor trace, together with the hook formula, gives the orbital exponential coefficient s_lambda(A)s_lambda(B)/(d)_lambda. This is valid for arbitrary real signed h as well as positive h; positivity is not inferred by assuming H is positive semidefinite.

**Folded Schur support and endpoint.** Define c_kappa(h,b) by
\[
 \sum_{|\lambda|=2r,\ell(\lambda)\le m}
     s_\lambda(h)s_\lambda(t_1,-t_1,t_2,-t_2,\ldots)/(b)_\lambda
   =\sum_{|\kappa|=r}c_\kappa(h,b)s_\kappa(t_1^2,t_2^2,\ldots).
\]
At M=2 ceil(m/2) variables, use the strictly decreasing beta numbers lambda_j+M-j. Adding/subtracting paired rows separates even/odd columns of the alternant. Unless the classes have the same size, one block has insufficient row rank. Otherwise the quotient of alternants is the sign of the parity permutation relative to the zero partition, times the product of the two Schurs whose exponents are halved after removing the odd offset and then the staircase. Adding further pairs shifts old beta numbers by two and appends 1,0; both numerator and denominator parity inversions increase by the number of old odd exponents plus one. The new quotient parts are appended zeros, hence the identity is stable in the variable count. For m even each quotient length is at most p=q=m/2; for m odd the permanent zero beta number gives bounds p=(m-1)/2 and q=(m+1)/2. Littlewood--Richardson support gives ell(kappa)<=p+q=m. In the maximal case ell(kappa)=m, both quotient lengths must be maximal. Even m then requires every genuine beta number >=2, and odd m requires every genuine beta number >=3 (genuine even beta numbers >=4, odd >=3). In either case lambda_m>=2. Conversely adding two full columns to any balanced lambda restores both maximal lengths. Removal subtracts two from genuine beta numbers, preserves their parity sign (including the odd-rank padding), and subtracts a full column from each quotient.

The LR coefficient at maximal output length is preserved on subtracting these three columns. Transpose all diagrams: the top output row has p+q boxes, the top inner row has p, so its q skew boxes are all ones by the lattice word condition and exhaust the content's q ones. Remove that row, subtract one from all remaining entries and delete the top row of the content partition. Conversely adjoin the q ones and increase the other letters. The smaller content has at most q ones, exactly the condition for prefixes of the reinserted word to have at least as many ones as twos; all higher-letter prefix constraints are identical. Overlap with the new top row is automatically strictly increasing, and partition row lengths ensure the required shape. This includes p=0. Thus the exact shift is
\[
 c_\kappa(h,b)=
 \frac{(\prod_i h_i)^2}{\prod_{i=1}^{m}(b-i+1)(b-i+2)}
 c_{\kappa-(1^m)}(h,b+2)\quad(\ell(\kappa)=m).
\]
The rational denominator splits by removing the first two columns, and the determinant specialization multiplies the Schur by the product of h_i squared. No assumption of positivity of the original signed fold terms is made.

**Positive block formula.** With H=diag(h,0) in dimension b, and integer a with 2a<=b, place T=diag(t_1,...,t_a) in the two off-diagonal a-by-a blocks of the test matrix. The orbital exponent is tr(TB)+tr(TB*) for the upper off-diagonal block B of a Haar conjugate of H. Its law is invariant under B -> U B V*. Expand both exponentials using Schur--Weyl; averaging U pairs equal partitions by character orthogonality, and averaging V separates the resulting s_kappa(T^2) and s_kappa(B*B) divided by a second dimension. Hence
\[
 c_\kappa(h,b)=E s_\kappa(B^*B)/(a)_\kappa^2 \quad(\ell(\kappa)\le a).
\]
The denominator is positive and the matrix PSD. For b>=2m take a=m. For b=2m-1 take a=m-1 and use the exact column shift at b+2 for length m. Rank one follows directly by the paired complete-function identity. This proves all required coefficient signs.

**Projection interpolation.** Set M(v,b;x)=sum_lambda x^|lambda| s_lambda(h)s_lambda(1^v)/(b)_lambda, length<=m. For positive integer b and integer 0<=2v<=b, this is the orbital exponential of a rank-v projection. Its product at x,-x averages the orbit of the difference of two independent rank-v projections. On each principal plane with PRP eigenvalue q in (0,1), take the normalized orthogonal component of Re_j; the difference has trace zero and determinant -(1-q). Thus its nonzero spectrum is +/-sqrt(u_j), where u_j are the v eigenvalues of P(I-R)P on the range of P; zero endpoints and unshared directions follow by continuity or equal rank. The character average of the compression gives E s_kappa(u)=s_kappa(1^v)s_kappa(1^(b-v))/s_kappa(1^b), with partitions longer than v giving zero. Substitution yields the exact formal-series identity
\[
 M(v,b;x)M(v,b;-x)=
 \sum_{r\ge0}x^{2r}\sum_{\kappa\vdash r}
  c_\kappa(h,b)s_\kappa(1^v)(b-v)_\kappa/(b)_\kappa .
\]
Each degree 2r coefficient has degree at most 2r in v and rational dependence on b. For every integer b>=max(m,4r) (and sufficiently large to avoid any zero denominator) there are at least 2r+1 admissible ranks. The identity follows first by finite interpolation in v, then by the rational-function root bound in b. This does not continue a measure to negative rank. The hook-content identity at v=-n is s_lambda(1^-n)=(-1)^|lambda| s_lambda'(1^n), because transposition reverses cell contents and preserves hooks. Substitution of x=it cancels the two factors (-1)^r, giving
\[
 |F_{m,n,b}(ith)|^2
  =\sum_{r=0}^{mn}t^{2r}\sum_{\kappa\vdash r}
     c_\kappa(h,b)s_{\kappa'}(1^n)(b+n)_\kappa/(b)_\kappa\ge1.
\]
The constant is 1. The proof covers every imaginary vector, not just the equal-coordinate diagonal.

**Wishart and closed polyhalf-plane bridge.** In the positive Laguerre density Delta(t)^2 prod_j t_j^(b-m)e^-t_j, extract prod t_j^m from the characteristic-polynomial product and expand by dual Cauchy. The inverse Schur expectation in the shifted density is s_mu(1^n)/(b)_{mu'}, by Andreief: the determinant ratio uses Gamma(b+i+j-1-mu_j); extract Gamma(b+j-mu_j) from column j, leaving the Vandermonde of b+j-mu_j via the monic rising factorial basis. The dimension factor is exactly the Weyl dimension and the gamma ratio the reciprocal Pochhammer. All arguments are positive for b>m-1. Thus F is the normalized expectation of prod_{i,j}(z_i+t_j). If n>0, the degree-n leading coefficient in any one coordinate is a positive multiple of F_{m-1,n,b-1} with the same Laguerre weight parameter. Outer induction on m guarantees its nonvanishing. Inner induction on the number of interior coordinates starts from the entire imaginary polyaxis. Fix the others, with at most k interior coordinates, and vary them along the straight segment from zero. The variable polynomial has no imaginary-axis roots by the k-coordinate induction, its degree remains n by outer induction, and a uniform root bound holds on the compact segment. At zero others it is normalized L_n^(b-1)(-z), with strictly negative roots by orthogonality. The argument principle transports zero RHP count, and the no-boundary-root assertion gives the closed result. n=0 constant; m=1 base. This is not a homotopy that silently allows roots to enter from infinity.

**Original determinant.** Pascal differences give Delta^s P_n=x^s a_s, a_s=sum_{k=0}^n binom(n,k)x^k/(k+s)!. Apply unit triangular row and column difference operators to the index-Hankel matrix, factor x^i from rows and x^j from columns, then reverse rows, obtaining (-1)^{m(m-1)/2} x^{m(m-1)} det[a_{m-1-i+j}]. The latter determinant is the Wronskian of x^j a_{m-1+j}: multiply every input function by x^{m-1}, differentiate monomials explicitly, then cancel the common Wronskian factor. The contiguous Laguerre relation
\[
 x L_n^{(\gamma+1)}(-x)=(n+1)L_{n+1}^{(\gamma)}(-x)
                -(n+\gamma+1)L_n^{(\gamma)}(-x)
\]
iterated yields the triangular change of basis to consecutive degrees n,...,n+m-1 at parameter m-1. The leading coefficient of the Wronskian is the positive factorial ratio K=prod_{j=0}^{m-1}j!/prod_{j=0}^{m-1}(n+m-1+j)!, by the falling-factorial Vandermonde in n+j. Expand the combined evaluation/node Vandermonde in monic orthogonal polynomials, integrate the node rows with the original Vandermonde using orthogonality, and let the evaluation nodes coalesce at -x. The confluent Christoffel formula identifies the monic Wronskian with Q=E_{m-1} prod_j(t_j+x)^m. Therefore the exact original Hankel determinant is (-1)^{m(m-1)/2}K x^{m(m-1)}Q and Q/Q(0)=F_{m,n,2m-1}(x,...,x). Q(0)>0, and every reduced coefficient is strictly positive from the integral. The proved nonvanishing excludes all remaining roots in the closed right half-plane. This settles the original sign, exact origin factor, all orders and shifts, and distinguishes ordinary Hankels from general-parameter Wronskians.

## 3. Additional review of A79's real-parameter theorem

The conditional block formula follows by conditioning on the first a rows X of the first m columns of a Haar U(b). The remaining rows have fixed Gram A=I-X*X and an invariant distribution, hence a Haar-rotated rectangular factor [A^(1/2);0]. Averaging the rank-a projection in the residual space as above gives the integrand s_kappa(XD A D X*) divided by (a)_kappa(b-a)_kappa, where D=diag(h). For b>a+m-1 real, define the a rows recursively by multiplying an independent uniform complex unit direction scaled by sqrt(Beta(m,b-j+1-m)) by A_prev^(1/2). The residual Gram stays positive definite a.s. This matches the integer law by spherical Gaussian normalization and the conditional isometry argument. Moments of each row are the sum of all Gram-entry pairings divided by the rising factorial (b-j+1)^{overline k}; unequal holomorphic/antiholomorphic degrees vanish by rotation. Beta and sphere moments cancel the m-rising factor. Integrating a polynomial backwards through the rows gives rational functions of b, so the conditional block formula continues throughout b>a+m-1 without inventing noninteger Haar spaces. The integrand is PSD for signed real D. Take a=m-1 to cover shorter partitions for b>2m-2, and remove columns for full height, where b+2>2m. Continuity covers b=2m-2>m-1. Rank one directly has positive paired complete coefficients for b>0.

For the sharp coefficient obstruction set a=m-1, h=1^m, kappa=(1^a); the integrand becomes det(T)det(I-T), T=XX*. Its matrix-beta moment is (m)_(1^a)(b-m)_(1^a)/(b)_(2^a): two independent complex Wishart Gram matrices, congruence by their positive sum, and the Jacobian det(S)^a yield the beta density, whose normalizing ratio follows from triangular Cholesky gamma integrals. Dividing by (a)_(1^a)(b-a)_(1^a) telescopes exactly to m(b-2m+2)/[(b-m+1)(b)_(2^(m-1))]. Rational continuation gives its negativity for m-1<b<2m-2. This is sharpness of the folded method only, not stability. The root-continuity induction is inherited by b-1 at smaller m, including the m=2 -> m=1 step. Along any coordinate in the closed RHP, factorization into roots with strictly negative real parts shows |F(x+iy)|>=|F(iy)| with others fixed and strict for x>0,n>0. Iterate; imaginary strictness away from the zero vector follows from a positive highest-degree coefficient of the squared modulus of a nonconstant directional polynomial. Hence **mathematical ACCEPT** A79's exact real-parameter theorem, independently of A114. The exact lower stability threshold is not established by this argument.

## 4. New strict coefficient support and local modulus monotonicity

**Theorem (strengthened companion).** Let m,n>=1 and real b>2m-2 (for m=1 take b>0), and h in R^m with exactly d>=1 nonzero entries. Then the ordinary directional squared modulus has precisely the following coefficients:
\[
 |F_{m,n,b}(ith)|^2=\sum_{r=0}^{nd} A_r t^{2r},
 \qquad A_0=1,\quad A_r>0\ (1\le r\le nd).
\]
In particular this holds at every ordinary b=2m-1. All imaginary directions have strict positivity across their entire pure radial strip, not merely nonnegative coefficients or strictness of the sum.

Proof: zero entries may be deleted from h in the Schur fold. The coefficients become those at rank d and unchanged b. If d=1 the paired complete-function formula gives strictly positive c_(r) for every r. Otherwise use A79's positive conditional row formula with a=d-1 and b>2d-2. The joint row law has full support in the open matrix ball X*X<I: every conditional radius-direction law has a positive Lebesgue density on the open row ball and A_prev>0, so its transformed row has positive density on the feasible ellipsoid. There exist full-row-rank matrices in that ball, for example small scaled coordinate frames, and full row rank holds on a nonempty open subset. D is invertible because the zero entries have been removed. On that subset XD(I-X*X)DX* is positive definite, and every s_kappa of length<=a is strictly positive by the positive tableau formula (at least one tableau exists). Hence c_kappa(h,b)>0 for ell(kappa)<=d-1. For full height remove the columns; the multiplier is strictly positive and the b+2 formula with a=d has the same positive-definite open subset. Alternatively in the integer proof use distinct nonzero h_i paired with zero eigenvalues, a 45-degree rotation giving diagonal B with nonzero entries and a Haar-positive open neighborhood. Thus all c_kappa of length<=d are strictly positive. For each r<=nd there is a partition of r inside (n^d) (fill consecutive rows up to width n), so the corresponding term in the projection identity has strictly positive s_kappa'(1^n) and Pochhammer ratio. All other terms are nonnegative. For r>nd every partition of length<=d has width>n, hence s_kappa'(1^n)=0. This proves exact degree and strict coefficient support. The excluded endpoint b=2m-2 can have zero intermediate coefficients (e.g. h=1^2, b=2, r=1) and must not be added to the strict theorem.

A further consequence of the same root factorization is that for each fixed coordinate's imaginary part and all other coordinates in the closed RHP, the squared modulus as a polynomial of that coordinate's real part x about any nonnegative base point has strictly positive coefficients through degree 2n. Each factor is (x+positive real number)^2+(fixed imaginary displacement)^2. This is **separate-coordinate**, not joint Taylor positivity. The earlier finite bivariate G(u,v) interior coefficient conjecture remains independent; a Hurwitz quadratic can have a negative v coefficient in its bivariate symmetric product, so this stronger pure radial result does not justify claiming all mixed coefficients positive.

## 5. Formal evidence and disposition

[New Lean file](../sims/FiskOrbitalReview45.lean), immutable blob `12afef30393837cb8d53b1089fb5298fdf62bbcd`, checked locally using the bundled Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Twelve strict named axiom reports, each standard-only (propext, Classical.choice, Quot.sound or subset), no admits/native_decide. They include:

- stable parity-sign difference under adding a pair, and odd-padding sign removal;
- arbitrary beta-number threshold equivalences for even and odd maximal quotient height;
- quotient column-shift identities, including the permanent padding zero;
- saturated LR row lattice-word equivalence on arbitrary finite positive-letter words;
- arbitrary rational-list hook-content sign and two-column factor shift;
- Pascal iterated differences on exact ordinary Laguerre coefficients, using Pascal's recursive binomial definition and factorial normalization;
- exact synthetic polynomial division and arbitrary finite distinct-node interpolation over rationals, with no restriction on degree.

The alternating determinant, representation theory, real measures, LR tableau shape correspondence, and complex half-plane argument are checked analytically above; the finite Lean lemmas are accurately scoped, not presented as a kernel proof of the complete analytic theorem. Earlier 64 exact ordinary coefficient pairs and Cauchy reduction checks are in [A45's prior partial theorem](finite-modulus-strips-agent45.md); they are independent supporting diagnostics, not the general proof.

**ACCEPT A84 and A79; source PASS; scoped priority CLEAR.** Existing A79/A114 promotion of the ordinary original is preserved. The new strict directional coefficient and coordinatewise modulus results are author-level strengthening, independent review welcome. The actual lower real-parameter stability threshold and mixed-coefficient positivity remain open; the ordinary original itself is not open.
