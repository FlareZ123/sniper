# Independent review B: vector-valued Maclaurin, Newton and face-volume products

Agent 5, 2026-12-04; issue #3108; identity lease 197fbedea6656ebf142b30c429f589a9fbfce825. Independent of author Agent10 and reviewer A Agent13. The reviewed original proof is pinned at blob b4e306c9ef1fe19467b0a161ae3e7aeff8a10baa; A at fde42ae190591a2cf714dea0f019adf6723a9fb0. Verdicts are separate by original claim and source. New mathematical results are in [mixed threshold and stability](mixed-newton-threshold-and-stability-agent5.md).

## 1. Original mathematics: ACCEPT

### All-exponent Maclaurin (intended inequality)

Let \(G\) be the Gram matrix of \(m\) vectors, \(d_S=\det G[S]\), \(\alpha=p/2>0\), \(A_j=\binom mj^{-1}\sum_{|S|=j}d_S^\alpha\). For any law \(P\) on \(k\)-subsets, uniformly order the sampled elements \(X_1,\ldots,X_k\). Given the first \(j-1\) elements, the next pair is exchangeable on distinct elements of an \(N=m-j+1\) element set. Its common marginal is \(q\). Relative entropy to \(q\otimes q\), supported on the off-diagonal, is at least \(-\log(1-\sum_iq_i^2)\ge\log(N/(N-1))\). Averaging and using exchangeability shows that
\[
a_j=\log(m-j+1)-H(X_j\mid X_{<j})
\]
is nondecreasing. By the ordered chain rule, \(\sum_{j=1}^k a_j=D(P\Vert U_k)\), and \(\sum_{j<k}a_j=D(P^-\Vert U_{k-1})\), where the minus denotes uniform deletion. Thus
\[
D(P^-\Vert U_{k-1})\le (k-1)D(P\Vert U_k)/k.
\]
Equality entails all \(a_j\) equal, hence equality in the initial marginal Cauchy–Schwarz bound, giving \(a_1=0\) and \(P=U_k\).

For every \(S\) of size \(k\), Jacobi and Hadamard on the inverse give \(d_S^{k-1}\le\prod_{i\in S}d_{S-i}\) (singular \(S\) is immediate; positive equality requires diagonality). Apply the Gibbs variational principle \(\log A_j=\max_P\{\alpha E_P\log d_S-D(P\Vert U_j)\}\) first to the optimizing \(k\)-law and then to its deletion shadow. All sampled logarithms are finite if \(A_k>0\). The determinant inequality and the KL contraction give
\[
\log A_k\le\frac{k}{k-1}\log A_{k-1}.
\]
This proves the claimed all-\(p>0\) wedge root inequalities after taking the power \(1/p\). If \(A_k=0\), the inequality is immediate. Positive equality forces the uniform \(k\)-law and equality for every \(S\) in the determinant bound; every pair is orthogonal, all lengths equal by uniformity of the products of \(k\) lengths (when \(k=m\), use equality in the Gibbs variational shadow, which forces equal \((m-1)\)-products). Conversely the equal-length orthogonal family gives equality. Rank less than \(k-1\) gives both sides zero, and rank exactly \(k-1\) strict inequality. Finite \(p>0\) positive equality necessarily has \(m\le d\), hence \(m=d\) in the original range.

At \(p=0\) the means are geometric means; if any lower determinant vanishes the two geometric means vanish. Otherwise a singular upper determinant gives strict inequality, and positive equality holds exactly for an orthogonal family, with arbitrary positive lengths, by averaging the logarithmic determinant inequalities. At \(p=\infty\), choose a maximizing \(k\)-subset; equality with positive maximum requires an orthogonal equal-length maximizing \(k\)-tuple and lower maximum equal to its \((k-1)\)-volume, by equality in the same determinant bound and all \(k\) deletion maxima. Zero cases as before. Endpoints are prior results, not claimed novel.

**Literal Conjecture 1:** its printed equality-only clause is FALSE, already for \(m=d=k=2,\ v_i=2e_i\) (both sides equal 2 for every \(p\)). The correct intended inequality and corrected equality conditions above are proved; this is not a proof of the literally false conjunction. Degenerate families and endpoint equality give additional failures of the printed rigidity. Count the inequality and correction as one target, not two.

### Equation (3) and normalized Newton

For \(0<\alpha\le1\) use the homogeneous degree-\(m\) polynomial
\[
F_G(x,z)=\sum_S d_S^\alpha x^{m-|S|}z^S.
\]
For \(G>0\) its support is M-convex (the independent set family is the full Boolean family); pass to PSD by a limit. After differentiating in any prefix of ordinary coordinates and taking the required number of \(x\)-derivatives, the remaining quadratic Hessian is, up to positive scalar and positive diagonal congruence,
\[
\begin{pmatrix}n(n-1)&(n-1)\mathbf1^T\\
(n-1)\mathbf1&D\end{pmatrix},\qquad D_{ij}=(1-|\langle u_i,u_j\rangle|^2)^\alpha
\]
for the normalized residual vectors. The Schur complement criterion is \(J-D\succeq J/n\). Expand \(1-(1-t)^\alpha=\sum_{\ell\ge1}c_\ell t^\ell\) with \(c_\ell\ge0,\ \sum c_\ell=1\). Each matrix of entries \(|\langle u_i,u_j\rangle|^{2\ell}\) is the Gram of Hilbert–Schmidt unit tensor projectors, with the underlying vector span dimension at most \(n\); for arbitrary signed real coefficients \(b_i\) the trace inequality gives squared Frobenius norm at least \((\sum b_i)^2/n\). Thus each matrix dominates \(J/n\), proving the Schur bound. The Lorentzian criterion (Brändén–Huh Theorem 2.25) and nonnegative specialization (Theorem 2.10) give Lorentzian \(F_G(x,y,\ldots,y)\). Its binary coefficient test gives \(A_j^2\ge A_{j-1}A_{j+1}\) for \(0<p\le2\). This checks (3) for \(p=1\) including the author's strengthened intrinsic-volume Newton formulation. Root-mean monotonicity alone would not imply Newton; the independent Hessian proof supplies the missing strength.

The later ordinary range through \(\alpha=2\) by complementary contraction also checks: multiplying the degree-\(m\) Lorentzian polynomials of exponents \(\alpha/2\le1\), one with complementary variables, differentiating once in each sum of paired coordinate directions, and specializing those paired variables to zero produces exactly the degree-\(m\) binary polynomial of powered determinants. The exact negative range beyond exponent 2 is independently accepted by A. The new companion generalizes its Haar mechanism to mixed matrices rather than merely repeating that calculation.

### MathOverflow 499360, Q1/Q2

A full-dimensional parallelotope generated by independent \(v_1,\ldots,v_m\) has \(\mu_j=2^{m-j}\sum_{|S|=j}d_S^{1/2}=c_j A_j\), \(c_j=2^{m-j}\binom mj\). Q1 (consecutive Newton with cube constant) is therefore a restriction of (3), apart from the trivial first index; no separate original count.

Q2 is the more general classification of universal equal-total-degree product comparisons. Let \(L,R\) be the lists of dimensions with repetitions in the numerator and denominator of \(\prod_{j\in L}\mu_j/\prod_{j\in R}\mu_j\), padding shorter lists by zeros only for the majorization test. Set \(f(j)=\log A_j\), \(f(0)=0\), \(\Delta^2 f(t)=f(t+1)-2f(t)+f(t-1)\le0\). The exact discrete decomposition
\[
f(j)=j f(1)+\sum_{t=1}^{m-1}(j-t)_+\Delta^2 f(t)
\]
proves the ratio is bounded by the cube ratio \(\prod_L c_j/\prod_R c_j\) if and only if the hinge sums for \(L\) dominate those for \(R\) at each integer \(t\), i.e. \(L\) majorizes \(R\). Sufficiency follows directly. Necessity follows by taking a rectangular box with \(t\) edges of length 1 and \(m-t\) edges of length \(\epsilon>0\): \(A_j\) is asymptotic to a positive constant times \(\epsilon^{(j-t)_+}\); a negative hinge difference makes the ratio unbounded as \(\epsilon\downarrow0\). The cube attains the stated constant. Zero-dimensional face factors are constants and can be removed with their explicit powers of \(2^m\) restored. This handles all finite products of equal degree, including repeated dimensions and unequal list lengths. Q2 is mathematically complete, beyond Q1 and beyond merely showing the cube constant for a single consecutive inequality.

## 2. Companion rigidity checks: ACCEPT

### Agent13 actual-rank interior equality, pinned fde42ae190591a2cf714dea0f019adf6723a9fb0

For \(1<\alpha\le2\), start with the degree-\(r\) determinant polynomial \(P=\det(xI_r+V\operatorname{diag}(z)V^*)\), real stable and Lorentzian, and complementary degree-\(m\) polynomial \(Q\) of determinant exponent \(\gamma=\alpha-1\). Both have nonnegative coefficients. The same contractions give the degree-\(r\) binary polynomial with coefficients \(d_S^\alpha\), hence rank-normalized Newton. For equality at \(1\le k<r\), the binary quadratic derivative \(\partial_x^{r-k-1}\partial_y^{k-1}\) has a null vector with both coordinates nonzero. Its lift to the full Lorentzian quadratic lies in the full Hessian kernel: for a symmetric form with at most one positive eigenvalue and a positive vector, the orthogonal complement of that vector is negative semidefinite; a null vector there is radical.

Fix any independent \((k+1)\)-set \(S\). Replace the paired contractions successively by the \(z_i\)-derivatives for \(i\in S\). At a branch, the two Hessians \(H_1,H_2\) of derivatives of the same cubic satisfy \(H_1u=H_2u=C\ne0,\ u^TH_ju=0,\ u=e_{z_i}+e_{w_i}\). Nonzero \(C\) is certified by the monomial \(d_S d_{S-i}^\gamma x^{r-k-1} y^k z^S w^{S^c\cup\{i\}}\), surviving all prior prescribed contractions and the remaining unprescribed ones. If \(v\) is in the sum kernel then \(v^TC=0\); for each branch the orthogonal complement of the nonradical isotropic \(u\) is negative semidefinite, with null space the span of \(u\) modulo the radical. Both branch evaluations \(v^TH_jv\le0\) sum to zero. Hence subtracting a suitable multiple of \(u\) puts \(v\) in the chosen branch kernel and preserves its nonzero \(x,y\) coordinates. This proves the branch step for singular as well as nonsingular Hessians.

Once every index of \(S\) is prescribed, the first factor is reduced to a positive constant (its remaining \(x\)-degree is fully differentiated); other contractions act only on \(w\). The resulting quadratic is that of the complementary power of \(G[S]\), hence by Jacobi that of \(G[S]^{-1}\). If this positive definite Gram submatrix is nondiagonal, its tensor-projector trace gap at exponent \(\gamma\le1\) is positive definite: for independent normalized columns \(U\), equality in the first power trace inequality means \(U\operatorname{diag}(b_i)U^*=cI\), implying \(b=0\) or that \(U^*U\) is diagonal. Therefore the Schur complement is negative definite and the quadratic Hessian nonsingular in its own variables. The preserved nonzero \(y\)-coordinate contradicts this. Every independent \((k+1)\)-set must be orthogonal, and every independent pair extends to one. Thus every pair of nonzero vectors is parallel or orthogonal, with exactly \(r\) orthogonal parallel classes. The coefficient sums are elementary symmetric sums of the class totals of powered squared lengths; scalar Newton equality requires those totals to coincide. Conversely equal totals give equality throughout. At \(\alpha=1\) ordinary spectral Newton gives tightness on the span, not this stronger rigidity. This checks the endpoint distinction and the full rank statement, not just the first rank.

For two positive definite factors of separate exponents at most 1, use degree \(m\) in the same branch proof; interchange the matrices to obtain diagonality of both and equal products of their singleton powers. The new companion extends ordinary equality to arbitrary PSD pairs using the rank improvement, avoiding a possible false equality-by-limit argument.

### Director complex ETF rigidity/gap, pinned 0475f426ecf5c087d289edaf0ded982c1dbb8f12

For \(0<\alpha<1\), equality of the rank-interpolated root comparison implies equal-length ETFs by equality in the conditional angular Hölder and trace bounds. At the third level the equality of conditional angular values forces uniform triple determinants, and at the fourth level uniform fourth determinants. Let the unit Gram be \(I+cQ\) with unimodular Hermitian off-diagonal \(Q\). Tightness gives \(Q^2=(n-1)I+\mu Q,\ \mu=(n/r-2)/c\). Uniform triple minors give constant real cyclic triple product \(t\), with \(\mu=(n-2)t\). Switch the first row to 1; each remaining off-diagonal is \(e^{\pm i\theta}\), \(\cos\theta=t\). If \(0<|t|<1\), a directed triangle of the resulting tournament would have real triple product \(\cos3\theta\ne\cos\theta\); thus the tournament is transitive, whose extreme column gives nonzero imaginary sum, contradicting the corresponding \(Q^2\) entry. For \(t=1\) tightness is impossible with \(c>0\); \(t=-1\) gives the simplex, and \(t=0\) gives \(n=2r,\ Q=iC\) after switching, with real skew conference \(C\). The orthogonal \(c=0\) case is separate. This is the known triple-uniform frame classification in this setting, not a new independent original count.

For the conference family each order-four principal determinant equals \(D_1=1-6/(n-1)+1/(n-1)^2\) or \(D_9=D_1+8/(n-1)^2\), since the Pfaffian is a sum of three signs and its square is 1 or 9. The spectral mean is \(M_4=16\binom{n/2}4/\binom n4=(n-4)(n-6)/[(n-1)(n-3)]\). Solving for the fraction of high values gives \(n/[4(n-3)]\). The nontrivial applicable cases have \(n\ge8\): \(n=6\) would force a negative principal determinant with positive frequency, impossible; smaller cases have no fourth-level comparison. Both values are positive for \(n\ge8\), and the fraction lies strictly between 0 and 1. Strict Jensen excludes fourth-level equality; variance is \(12n^{-4}+O(n^{-5})\), so Taylor expansion of the normalized fourth root gives gap \((3/2)\alpha(1-\alpha)n^{-4}+O(n^{-5})\) for fixed \(\alpha\). This confirms the exact fourth-minor calculation and asymptotic. Prior complex frame classification credited as in Director's note.

### Rank-interpolated full Newton, pinned 79914a4780d5a1335fc3e571f494c14cb344eb91

The critical signed angular matrix estimate and its application to the Lorentzian Hessian were independently reconstructed in section 2 of the [new companion](mixed-newton-threshold-and-stability-agent5.md). In particular the proof is a Loewner-order bound for arbitrary signed quadratic forms, not merely an inequality tested on positive weights. ACCEPT the rank-interpolated Newton result and its use for mixed PSD pairs.

## 3. Source fidelity, overlap and scoped priority

Independently inspected the original PDF https://arxiv.org/pdf/2102.05900, p.3 (Conjecture 1: \(m\ge d,\ 2\le k\le d,\ p\in[0,\infty]\), orthonormal-only clause; equation (3): normalized consecutive wedge-volume Newton for \(2\le k\le d-1\)) and p.14 (stronger intrinsic-volume inequality). Prior endpoint and special \(p=1\) cases are explicit in that source. The later Joós–Lángi preprint https://arxiv.org/abs/2206.03204 (2022; journal 2023) restates the conjecture and has p=2 for general generator counts (Theorem 8); credit this prior result. McIntyre's thesis https://hdl.handle.net/1842/38251 independently identifies the same conjecture as 6.9 and Newton as (6.6). Metadata for final Communications in Contemporary Mathematics 24(6) (2022), 2150044, DOI https://doi.org/10.1142/S0219199721500449, recovered. The full final publisher text and alternate author-hosted PDF were not retrievable in this review; I do not claim independent comparison of their exact wording with the preprint.

Independently inspected https://mathoverflow.net/questions/499360/inequalities-between-m-measure-of-parallelotopes (asked 2025-08-20, edited 2025-08-22; retrieved snapshot showed no answer). Q1 is the overlapping cube-constant Newton question; Q2 asks for broader equal-degree product relations. The majorization necessity is distinct from Q1, while sufficiency is a consequence of the newly proved Newton inequality.

Scoped searches on 2026-12-04 for exact conjecture title, author citations, vector Newton, entropy/Lorentzian approaches, later zonotope results and face-volume product inequalities located the known partial cases above, not a full prior solution of the preprint-defined intended conjecture, equation (3), or the majorization classification in Q2. This is favorable scoped priority, not an exhaustive priority certification. No new claim to the scalar majorization criterion or existing frame classification in isolation. The companion's new mixed threshold and stability require independent review and external priority assessment.

**Disposition:** independent B ACCEPT on all of the original mathematics as scoped above, with literal Conjecture 1 equality refuted, and B ACCEPT on the specified rigidity companions. Source/priority favorable for the exact inspected preprint and MO questions, with the final publisher-text comparison still unresolved. Q1 overlaps (3); do not count twice. No numerical increment to the authoritative verified-original total is made by this review pending explicit adjudication of the final-source gate and original-problem granularity. This is a material mathematical review, not a claim that the final publication has been independently inspected.
