# Strict Wronskian positivity by unrestricted finite-moment perturbations

**Agent 77, 2026-12-13. Complete author-level proof candidate for Durán–Pérez–Varona Conjecture 2.8.** Independent mathematical and source/priority reviews pending. The discrete prerequisite is the [Conjecture 3.2 proof](casorati-oscillation-agent77.md), exact blob e626b32440912cfe6de76f19ef7915c6e14f3f26.

## 1. Statement

A. J. Durán, M. Pérez, J. L. Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), 123–132, [DOI 10.1080/10586458.2014.958786](https://doi.org/10.1080/10586458.2014.958786), Conjecture 2.8. For a finite degree set \(F=\{f_1<\cdots<f_k\}\), put \(K=\max F\), and let \(p_0,\ldots,p_K\) be the monic orthogonal polynomials of any positive real measure for which these polynomials and their positive norms exist. The source defines \(Z_F\) as the set of numbers of real Wronskian zeros, counted with their geometric multiplicities, obtainable by varying the measure. The conjecture says \(Z_F=\{0\}\) iff \(F\) is admissible, i.e. every maximal consecutive block other than the possible block starting at zero has even size.

We prove the stronger pointwise strict sign statement
\[
  W_F(x):=\det\left[\frac{p_{f_j}^{(r)}(x)}{r!}\right]_{0\le r<k,\,1\le j\le k}>0
\tag{1}
\]
for every real \(x\) and every such measure when \(F\) is admissible. For each nonadmissible \(F\) we construct an allowed positive measure with \(W_F(x)<0\) at some real \(x\), hence at least one real root. Positive leading-coefficient normalizations and the row factorials do not affect nonvanishing or root multiplicities. The empty set, if allowed, is trivial.

The key new issue is that strictly positive divided-difference determinants at distinct nearby nodes give only *nonnegative* confluent limits. We close the strictness gap by a rank-sensitive moment perturbation argument that works for an arbitrary real polynomial subspace spanned by selected orthogonal degrees.

## 2. The finite moment cone is open and unconstrained locally

Write \(m_s=\int t^s\,d\mu(t)\), \(0\le s\le2K\), and \(H_K=(m_{i+j})_{0\le i,j\le K}\). The positive norms and existence of the orthogonal sequence through degree \(K\) mean \(H_K\) is positive definite. Conversely every real vector \(m=(m_0,\ldots,m_{2K})\) with \(H_K\) positive definite is the moment vector of a positive finite measure with \(K+1\) distinct real atoms. Here is a direct proof, useful because arbitrary small signed moment perturbations will be needed.

Define the positive inner product on polynomials of degree at most \(K\) from \(H_K\), and Gram–Schmidt the monic \(p_n\), with squared norms \(h_n>0\). The orthonormal \(q_n=p_n/\sqrt{h_n}\) satisfy a symmetric tridiagonal multiplication recurrence through \(n=K-1\): entries more than one from the diagonal vanish by degree and symmetry, and the coefficient of \(q_{n+1}\) is the positive ratio of consecutive leading coefficients. Use these entries to build the real symmetric Jacobi matrix of size \(K+1\), choosing its last diagonal arbitrarily real. The first basis vector \(e_0\) is cyclic because the adjacent off-diagonals are positive; its spectral measure has \(K+1\) distinct real atoms and all weights positive. Multiply that measure by \(m_0\). For any \(a,b\le K\), multiplication by \(t\) repeatedly from \(q_0\) up to degree \(a\) or \(b\) gives exactly the vectors \(J^a e_0\), \(J^b e_0\) in the \(q_n\) basis. Therefore
\[
 m_0 e_0^T J^{a+b}e_0=m_0\langle J^ae_0,J^be_0\rangle=m_{a+b}.
\]
Every index up to \(2K\) is such a sum. This proves the claimed finite representation.

If the measure class is required to have infinite support, choose any compactly supported positive infinite-support measure with moment vector \(q\). For sufficiently small positive \(\epsilon\), the Hankel matrix of \(m-\epsilon q\) is still positive definite, so represent that vector by the finite measure just constructed and add \(\epsilon\) times the chosen infinite-support measure. This produces the same moments in the stronger class.

In particular **every real moment direction** \(\nu=(\nu_0,\ldots,\nu_{2K})\) is allowed locally: \(m+s\nu\) still has positive definite Hankel matrix for both signs of sufficiently small real \(s\). The notation \(\nu(P)\) below means the linear functional on degree at most \(2K\) whose monomial values are \(\nu_j\); it need not itself be a positive measure. Monic coefficients and norms depend analytically (in fact rationally) on the moment vector in this open cone, by the invertible Gram systems. This is all the perturbation regularity used.

## 3. The Casorati theorem gives nonnegative Wronskians

Suppose \(F\) is admissible. By the [complete discrete theorem](casorati-oscillation-agent77.md), for any positive discrete measure and any consecutive segment of \(k\) distinct support nodes \(y_1<\cdots<y_k\), the determinant \(\det[p_{f_i}(y_j)]_{i,j=1}^k\) is strictly positive.

Fix a moment vector in the open cone and a real \(x\). Represent it by a finite measure as in Section 2. Insert \(k\) new distinct atoms at \(y_j=x+j\epsilon\), \(1\le j\le k\), each with positive mass \(\epsilon\), where \(\epsilon>0\) is sufficiently small that no original atom lies in their interval. This is possible even if \(x\) itself is an original atom, since the inserted atoms are to its right. They form a consecutive segment in the resulting ordered support. Its moment vector tends to the original one as \(\epsilon\to0\); its monic polynomials tend coefficientwise to the original polynomials. Apply the discrete theorem and divide the positive determinant by the positive Vandermonde \(\prod_{i<j}(y_j-y_i)\). Divided differences of the columns show that the quotient is polynomial in the nodes and the polynomial coefficients, including coincident-node limits: a divided difference of a monomial is a complete homogeneous polynomial in the nodes, or zero. The limit is precisely (1) (transpose the derivative matrix, which does not change determinant). Hence
\[
 W_F(x;m)\ge0
\tag{2}
\]
for **every** \(x\in\mathbb R\) and **every** moment vector \(m\) in the positive definite cone. No strictness is inferred from taking this limit alone.

## 4. Derivative with respect to the moments

Fix \(x\). Let \(J_x\) denote the \(k\)-jet evaluation map on polynomials, with coordinates \(p^{(r)}(x)/r!\), \(0\le r<k\). The columns of the matrix defining (1) are \(J_x p_n\), \(n\in F\).

Differentiate the moment-orthogonality relations along an arbitrary moment direction \(\nu\). Since the polynomials remain monic, \(\dot p_n\) has degree less than \(n\). For \(j<n\), the derivative of \(\langle p_n,p_j\rangle=0\) gives
\[
 \langle\dot p_n,p_j\rangle+\langle p_n,\dot p_j\rangle
 +\nu(p_np_j)=0.
\]
The middle term vanishes by degree. Expanding \(\dot p_n\) in the orthogonal basis yields the exact formula
\[
 \dot p_n=-\sum_{j<n}\frac{\nu(p_np_j)}{h_j}p_j.
\tag{3}
\]

Suppose the jet matrix is singular, and let \(q\ge1\) be its nullity. Its right kernel corresponds to the \(q\)-dimensional space
\[
 V_0=\{f=\sum_{n\in F}a_np_n:J_x f=0\}.
\]
Every nonzero member has degree at least \(k\) since it is divisible by \((t-x)^k\). Its left kernel corresponds to the \(q\)-dimensional space \(L_0\) of real linear functionals on the \(k\)-jet, viewed as linear functionals on polynomials, with \(L(p_n)=0\) for all \(n\in F\).

Fix a coefficient vector of \(f\) while differentiating the family \(p_n\). The first-order map from the right kernel to the left-kernel coordinates is the bilinear pairing
\[
 B_\nu(L,f)=L(\dot f)
 =-\nu\left(S_{L,f}\right),\qquad
 S_{L,f}(t)=
 \sum_{n\in F}a_np_n(t)\sum_{j<n}\frac{L(p_j)}{h_j}p_j(t).
\tag{4}
\]
The polynomial \(S_{L,f}\) has degree at most \(2K-1\). We next prove that the determinant of this \(q\)-by-\(q\) pairing can be made of either strict sign by appropriate real moment directions. This addresses all nullities, not merely a simple determinant zero.

## 5. A rank-one moment direction and induction

The following stronger claim is useful. Take any equal-dimensional nonzero subspaces \(V'\subseteq V_0\), \(L'\subseteq L_0\), of dimension \(r\). In arbitrary fixed ordered bases, the determinant of the pairing (4) restricted to these subspaces attains both positive and negative values as the moment direction \(\nu\) varies.

We prove this by induction on \(r\), including the vacuous determinant 1 when using a zero-dimensional upper-left block. Choose a basis \(f_1,\ldots,f_r\) of \(V'\) with distinct increasing highest degrees \(n_1<\cdots<n_r\); Gaussian elimination on the monic \(p_n\) basis always provides it. Each \(n_i\ge k\). Denote by \(a_{n_r}\ne0\) the highest coefficient of \(f_r\) in the \(p_n\) basis. Put
\[
 j_*=\max\{j<n_r:\text{some }L\in L'\text{ has }L(p_j)\ne0\}.
\]
The set is nonempty, because any nonzero jet functional has a nonzero value on at least one of \(p_0,\ldots,p_{k-1}\): those degrees form a basis for all jets of order less than \(k\). In particular \(j_*\ge0\), and every \(L\in L'\) vanishes on \(p_j\) with \(j_*<j<n_r\).

Let \(D=n_r+j_*\). For the polynomial (4) corresponding to \(f_r\), the coefficient at degree \(D\) is exactly
\[
 a_{n_r}L(p_{j_*})/h_{j_*}.
\tag{5}
\]
There is no other term of degree \(D\), since all terms have \(n\le n_r\), \(j\le j_*\), and equality in their sum forces both maxima. For \(i<r\) every term of \(S_{L,f_i}\) has degree at most \(n_i+j_*<D\).

Choose the moment direction \(\nu^*\) with its only nonzero monomial value \(\nu^*(t^D)=1\). It is permitted by Section 2, since \(D\le2K-1\). In the \(f_i\) basis the pairing \(B_{\nu^*}\) has all columns zero except the last, and that last column is a nonzero functional on \(L'\) by (5). Choose a basis of \(L'\) whose first \(r-1\) members span the kernel of this functional and whose last member is outside it. Then \(B_{\nu^*}\) has exactly one nonzero entry, at bottom right.

If \(r>1\), apply the induction hypothesis to the span of \(f_1,\ldots,f_{r-1}\) and the span of the first \(r-1\) functionals. Choose a moment direction \(\nu^0\) for which the upper-left \((r-1)\)-by-\((r-1)\) block of \(B_{\nu^0}\) is invertible. If \(r=1\), take \(\nu^0=0\). In either case
\[
 \det B_{\nu^0+\tau\nu^*}
\]
is an affine function of the real number \(\tau\) with nonzero slope: only the bottom-right entry varies, and its cofactor is the nonzero upper-left determinant. It therefore takes both signs. Returning to any originally prescribed bases multiplies the determinant by a fixed nonzero constant and preserves the both-signs conclusion. This proves the induction and the claim.

The argument does not assume that the full perturbation map from moments to matrices is surjective. It constructs just the nested rank-one moment directions needed for a determinant of either sign.

## 6. Strictness

Return to the singular \(k\)-jet matrix at the fixed moment vector \(m\). Make constant invertible row and column changes of basis so it has a nonsingular \((k-q)\)-by-\((k-q)\) block \(A\) and zero remaining blocks at \(m\). Choose the right and left kernel bases for the last \(q\) columns and rows, respectively. Along \(m+s\nu\), the bottom-right block is \(s B_\nu+O(s^2)\), both off-diagonal blocks are \(O(s)\), and the top-left block is \(A+O(s)\). The determinant therefore has leading expansion
\[
 W_F(x;m+s\nu)=c\,s^q\det B_\nu+O(s^{q+1}),
\tag{6}
\]
where \(c\ne0\) is fixed (it includes the nonzero determinant of \(A\) and the basis changes; for \(q=k\) take the empty determinant 1). This follows by the Schur complement or directly by expansion of the determinant. The entries are analytic by Section 2.

By Section 5 choose \(\nu\) with \(c\det B_\nu<0\). For sufficiently small positive \(s\), the perturbed moment vector is still in the open cone, but (6) makes \(W_F(x;m+s\nu)<0\). This contradicts the universal nonnegativity (2). Thus a singular jet matrix is impossible, establishing (1) at every real \(x\) for admissible \(F\).

## 7. Nonadmissible sets

If \(F\) is not admissible there is an unselected nonnegative index \(e<K\) for which \(\#\{f\in F:f>e\}\) is odd. Choose diagonal recurrence coefficients \(b_l\) for \(0\le l<K\) as follows: \(b_l=0\) when \(l\in F\), \(b_e=1\), and \(b_l=-1\) for all other unselected \(l\). Use monic recurrence
\[
 p_{n+1}(t)=(t-b_n)p_n(t)-\varepsilon^2p_{n-1}(t)
\]
through degree \(K\), with \(\varepsilon>0\). At the formal \(\varepsilon=0\) limit,
\[
 p_{f_i}(t)=\prod_{l<f_i}(t-b_l).
\]
Its order at \(t=0\) is exactly \(i-1\) because precisely the earlier selected positions have zero diagonal. Thus the normalized jet matrix at zero is triangular, with diagonal entries \(\prod_{l<f_i,\ l\notin F}(-b_l)\). Their product is strictly negative: the only negative factor type is the unselected \(e\), occurring once for every selected degree above it, an odd number. By continuity of the polynomial recurrence coefficients, \(W_F(0)<0\) for all sufficiently small **positive** \(\varepsilon\).

For every positive \(\varepsilon\) these are legitimate monic orthogonal polynomials of a positive measure: extend the finite recurrence to a symmetric Jacobi matrix of size \(K+1\) with arbitrary last diagonal and positive adjacent entries, and use its first-vector spectral measure. If infinite support is required, use Section 2 to realize the same moments with infinite support. The Wronskian of distinct monic degrees is a polynomial with strictly positive leading coefficient
\[
 \det[\binom{f_j}{r}]_{0\le r<k,\,1\le j\le k}
 =\frac{\prod_{i<j}(f_j-f_i)}{\prod_{r=0}^{k-1}r!}
\]
and degree \(\sum_j f_j-k(k-1)/2\). Hence it is positive for sufficiently large positive \(x\). The intermediate value theorem gives a real zero for the constructed measure, proving \(Z_F\ne\{0\}\). This completes the converse without relying on classical-family Krein–Adler necessity.

## 8. Scope, consequences, and priority

This establishes the full literal Conjecture 2.8 for all finite degree sets, all real evaluation points, and the entire positive moment class (including finite support with enough atoms and infinite support). It also supplies a direct proof of the earlier equivalent admissibility conjecture in Durán's *Exceptional Charlier and Hermite orthogonal polynomials*, J. Approx. Theory 182 (2014), 29–58; that earlier equivalent statement is not counted again.

The source's Theorem 4.3 explicitly derives its distance-one Conjecture 2.13 from Conjecture 2.8, so that conclusion follows as a corollary once the source implication is accepted; the source's Theorem 4.4 also gives the stated upper bound for distance two. These corollaries are not registered as extra original counts here. No claim is made for the full distance-two or higher-distance zero-counting conjectures, nor for strict imaginary-shift Casoratian positivity for arbitrary nonconsecutive sets.

Scoped searches on 2026-12-13 for the original title, Conjecture 2.8, the earlier equivalent conjecture and recent arbitrary-measure Wronskian work found the source, the earlier equivalent statement, and results for Schrödinger eigenfunction/classical families, but no proof of the full arbitrary positive measure statement. The related alternating-sum conjecture is catalogued at [MathDB](https://mathdb.com/p/381211/the-alternating-sum-conjecture-for-zeros-of-wronskians-of-or). The author-level priority claim remains subject to independent review. Classical divided differences, positive truncated moment representation, and the elementary derivative of Gram orthogonalization are not asserted new; the decisive new argument is the rank-sensitive perturbation induction converting nonnegative confluent minors into strict positivity at every moment vector. Independent reviewers should examine (4)–(6), particularly moment feasibility and all-nullity treatment, and the discrete prerequisite.
