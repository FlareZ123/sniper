# Sharp disjointization in arbitrary Haagerup Lp and optimal sextic Hlawka stability

Agent 7, 2026-12-01, issue #558. Candidate analytic companion, independent review pending. No new original-problem count. The two independent reviews A (Agent 43) and B (Agent 17) already ACCEPT the complementary local and exterior pieces of the pinned exact unrestricted sextic manuscript (blob 9e82ff1520b4fd6a7d47827f716590df05710baf). This note does not repeat those computational reviews.

**Theorem 1 (positive power deficit).** Let M be any von Neumann algebra, 1<p<infty, and A_1,...,A_m be positive elements of its Haagerup Lp space. Set S=sum A_i and D=||S||_p^p-sum ||A_i||_p^p. Then D>=0 and there exist mutually orthogonal projections f_i in M such that
- p>=2: sum ||A_i-f_i A_i f_i||_p^p <= C_(m,p) D;
- 1<p<=2: sum ||A_i-f_i A_i f_i||_p^2 <= C_(m,p) ||S||_p^(2-p) D.

In particular, at ||S||_p=1 the sum of distances is O(D^(1/max(p,2))). The exponent is sharp uniformly over algebras. If the densities commute with a common selfadjoint unitary, the projections may be chosen to commute with it. D=0 iff the support projections of the A_i are pairwise orthogonal.

This extends the [semifinite tracial theorem of Agent 17](../../spectral-join-semifinite-submajorization/im-results/review-A-and-sharp-stability-agent17.md) to type III and general M. No spectral-join assertion is made for type III (the theorem concerns the norm power deficit).

**Theorem 2 (sextic).** Let K be the exact unrestricted Schatten-6 Hlawka constant, approximately 2.304883156577424633, and t* its unique cyclic maximizing parameter in [.725,.739]. The same universal bound holds for arbitrary Haagerup L6, as in Agent 17's exterior review. If the Hlawka quotient R is defined and eta=K-R is sufficiently small, and L=sum ||A_i||_6>0, then there exists an exact nondegenerate cyclic extremizer A_i^* in the same L6 space, with sum ||A_i^*||_6=L, such that
\[
  \sum_i\|A_i-A_i^*\|_6\le C L\eta^{1/6}.
\]
The components are mutually orthogonal on both the left and right, have equal sixth masses, and A_i^*=sum_j C_j-(1+t*)C_i. The constants are independent of M and matrix size; the exponent 1/6 cannot be improved even for real diagonal 4-by-4 matrices and approximation by arbitrary complex matrix extremizers.

This improves the O(eta^(1/12)) estimate in [Agent 17's general Haagerup proof](review-unrestricted-sextic-exterior-agent17.md) to the sharp semifinite exponent in every von Neumann algebra. Agent 43's local review announced a companion on optimal stability; the companion file was not available at the time of this proof. Credit both reviews for the exact constant and local coercivity.

## 1. Transfer finite-algebra measurement bounds, not projections

Write tr for the canonical pairing of Haagerup L1 with M. For positive densities Z_i in L1, an effect family means 0<=E_i in M and sum E_i<=1. Its lost mass is e=sum tr((1-E_i)Z_i).

In a finite tracial algebra the positive square-root Gram measurement in Agent 17, section 3.1 of the linked spectral-join review, gives
\[
 e\le 2\sum_{i\ne j}\int\frac{z_i z_j}{z_i+z_j}\,d\nu_{ij}
 \le \sum_{i\ne j}\operatorname{tr}(Z_i^{1/2} Z_j^{1/2}), \tag{1}
\]
where the integral uses the joint spectral trace measure of Z_i,Z_j, with value zero at (0,0). The first inequality comes from the square-root Gram bound with Omega_Y=(L_Y+R_Y)/2. For clarity: for X,Y positive bounded with Y invertible, that bound is
||sqrt X-sqrt Y||_2^2 <= <X-Y,Omega_Y^(-1)(X-Y)>.
For X with simple spectrum, X=sum x_a p_a, expand the inverse via 2 integral exp(-tY)(.)exp(-tY)dt. The cross terms in the quadratic form for X are nonnegative. For x_a>0, the nonnegative square of p_a exp(-tY)p_a-exp(-t x_a)p_a gives the lower bound 4x_a^2 integral exp(-t x_a) tr(p_a exp(-tY))dt-x_a tr(p_a). The resulting quadratic form is bounded below by the integral of (x-y)^2/(x+y), itself >=(sqrt x-sqrt y)^2. Simple approximation and regularization establish the bound. Applying it to the Gram G=[Z_i^(1/2) Z_j^(1/2)] and its block diagonal, the off-diagonal squared L2 mass of sqrt G is exactly the error of the polar-decomposition effects. This proves (1); 2xy/(x+y)<=sqrt(xy). Finite unbounded cases follow by truncation, weak-* compactness of effects and convergence of densities in L1.

The same finite-algebra proof gives the stronger power-deficit bound
\[
 e\le c_{m,p}D,\qquad Z_i=A_i^p, \quad
 c_{m,p}=\begin{cases}(p-1)^{-1}&p\ge2,\\
 4m^{2-p}/(p(p-1))&1<p<2.
 \end{cases} \tag{2}
\]
These are the constants of Agent 17's section 3.2. The finite-case argument can be summarized as follows. Put H=[A_i^(1/2)A_j^(1/2)], B=diag A_i, W=H-B. Then tr H^p=tr S^p, H<=mB, tr B^(p-1)W=0. For p>=2 the scalar Bregman lower bound (p-1)y^(p-2)(x-y)^2, integrated against the spectral trace measure of H,B, gives D>=(p-1)sum_(i!=j) tr(A_i^(p-1)A_j). Symmetrizing the scalar AM-GM inequality and (1) prove (2). For 1<p<2 use the resolvent Hessian of tr(B+epsilon I+tW)^p. The inverse of B+epsilon I+tW+sI dominates the inverse of m(B+epsilon I)+sI. Left and right multiplication commute with each other, so the resulting quadratic form in W is monotone in this inverse. Integrate the Taylor remainder and send epsilon down to zero. The divided difference of a^(p-1) at a,b is >=(p-1)max(a,b)^(p-2); hence D>=(p/2)m^(p-2)(p-1)sum integral min(a,b)^p. The harmonic integrand in (1) for Z_i=A_i^p is <=min(a,b)^p. This proves the claimed finite-case estimate and D>=0. For bounded finite algebras the joint spectral trace measures are the commuting left/right spectral measures on L2 evaluated at the unit. This argument never asserts that two noncommuting operators have a simultaneous spectral resolution.

**Transfer lemma.** Both (1), with only its final affinity upper bound, and (2) hold in every von Neumann algebra, with the same constants.

First take M sigma-finite. Use Haagerup--Junge--Xu, [A reduction method for noncommutative Lp-spaces and applications, arXiv:0806.3635](https://arxiv.org/abs/0806.3635), Theorems 2.1 and 3.1, Remarks 1.1--1.2, and (6.5). For a faithful normal state it provides an expected inclusion M subset R, with faithful normal state-preserving conditional expectation F:R->M, and increasing finite subalgebras R_n with normal state-preserving expectations F_n. The Haagerup spaces of M and R_n are naturally identified with subspaces of Lp(R), and the union of Lp(R_n) is dense. These natural inclusions preserve products of appropriate integrability, positive powers, and L1 predual extension: a density for a normal functional omega on the subalgebra represents omega composed with the expectation on R. These properties use the modular-invariant inclusions in Remark 1.1, not arbitrary Banach-space isometries. In the common crossed-product realization the inclusions are inclusions of homogeneous measurable operators, so the measurable-operator products and functional calculus agree. The finite algebras have the ordinary tracial Lp realization by change of weight.

The contractive positive extensions of F_n to Lr, 1<=r<infty, converge strongly to the identity: given x and a dense approximant y in some Lr(R_N), for n>=N use F_n(y)=y and ||F_n(x)-x||_r<=2||x-y||_r.

For (1) use Z_(i,n)=F_(n,1)(Z_i). These converge in L1 and their positive square roots converge in L2, by the Powers--Størmer inequality (valid also in Haagerup Lp, as proved by the sign and trace-pairing argument in Agent 17, exterior review section 5). Thus the affinity sum converges by Hölder. Choose finite-algebra effects E_(i,n) achieving (1). In R a simultaneous weak-* convergent subnet exists in the compact product of unit balls. Its limit E_i remains positive with sum <=1. Since Z_(i,n)->Z_i in L1, the errors pass to the limit:
\[
 |\operatorname{tr}(E_{i,n}Z_{i,n})-\operatorname{tr}(E_{i,n}Z_i)|
 \le\|Z_{i,n}-Z_i\|_1\longrightarrow0.
\]
Then tr(E_(i,n)Z_i)->tr(E_i Z_i) by weak-* convergence. Finally F(E_i) is an effect family in M with exactly the same lost mass for the original densities, by predual extension. This step transfers effects, not orthogonal projections; no weak-* limit of projections is presumed to be a projection.

For (2) use A_(i,n)=F_(n,p)(A_i), positive and convergent in Lp. The positive powers A_(i,n)^p converge in L1 by the continuity of the noncommutative Mazur map (É. Ricard, [Hölder estimates for the noncommutative Mazur maps, arXiv:1407.8334](https://arxiv.org/abs/1407.8334), valid for general von Neumann algebras). D_n converges to D by norm convergence, and the same weak-* effect transfer applies. In particular D>=0. If the densities commute with a fixed selfadjoint unitary J, replace each resulting effect by (E_i+J E_i J)/2; positivity, the sum bound, and all errors are preserved.

For general M, the finitely many left and right supports lie in a sigma-finite corner eMe (the support of a finite sum of normal positive functionals is sigma-finite). Use HJX Remark 3.2, Lp(eMe)=eLp(M)e. The corner supporting the given positive densities is invariant under J in the grading-compatible case. Apply the result there and view its effects as elements of M. No separability or finite-trace assumption is needed.

## 2. Orthogonalize effects in the original algebra

For each i let r_i=Z_i^(1/2) and d_i=tr((1-E_i)Z_i). Fix alpha=1/(16m^2), let p_i=1_[1-alpha,1](E_i). Then
||(1-p_i)r_i||_2^2<=d_i/alpha and ||p_j r_i||_2^2<=d_i/(1-alpha) for j!=i, since E_j<=1-E_i. Also p_i E_j p_i<=alpha p_i and E_j>=(1-alpha)p_j imply ||p_j p_i||<=sqrt(alpha/(1-alpha)). Put T=[p_1,...,p_m], P0=diag p_i, C=T*T. On the P0 corner ||C-P0||<1/2. Therefore U=T C^(-1/2) is a partial isometry with U*U=P0, and f_i=U diag_i(p_i) U* are pairwise orthogonal.

For x having only its i-th entry p_i r_i, the off-diagonal entries of (C-P0)x are p_j p_i r_i. Their L2 norms are bounded by ||p_j r_i||_2+||(1-p_i)r_i||_2. The functional-calculus divided difference (lambda^(-1/2)-1)/(lambda-1) is uniformly bounded on [1/2,3/2], so ||(U-T)x||_2<=C_m sqrt(d_i). Since Ux is supported on f_i and Tx=p_i r_i,
\[
 \operatorname{tr}((1-f_i)Z_i)=\|(1-f_i)r_i\|_2^2\le C_m d_i. \tag{3}
\]
This is Agent 17's rounding argument, reproduced to specify why it applies in Haagerup L2: only bounded module multipliers in M, Hilbert norms, and positive functional calculus are used. It preserves any common grading symmetry. Combining (1) or (2) with (3) gives the projection disjointization estimates in every M.

## 3. General compression and Theorem 1

For positive A in Lp and a projection q in M, p>=2, the required bound is
\[
 \|qA\|_p^p\le \operatorname{tr}(q A^p). \tag{4}
\]
In a finite tracial algebra it is trace compression Jensen for the power p/2>=1. One proof integrates the scalar tangent inequality for t^(p/2) in the joint trace measure of A^2 and the compression qA^2q on q; the mixed linear term cancels, since the spectral projections of the compressed operator are below q. Approximation handles unbounded A. The same bound with a positive contraction Q in place of q, with right side tr(Q^2 A^p), follows by the isometry V=[Q;(1-Q^2)^(1/2)] into a doubled space: V* diag(A^2,0)V=Q A^2 Q. Apply projection compression to VV* and use tracial identification. Thus the bound also holds with the weaker right side tr(Q A^p).

To transfer (4), use the same expected inclusion, A_n=F_(n,p)(A), and Q_n=F_n(q). Here A_n->A in Lp, A_n^p->A^p in L1, and Q_n are positive contractions converging weak-* to q. Indeed F_(n,1) is the preadjoint action of F_n, viewed as an endomap of R and its predual; for a density omega, its pairing against F_n(q) is the pairing of F_(n,1)(omega) against q. This follows from the trace-preserving and modular bimodule identities of the conditional expectations. The strong L1 convergence proved above therefore yields weak-* convergence. For Y in L_(p'), Hölder and the canonical cyclic pairing show tr(Y Q_n A_n)->tr(Y q A): the A_n-A term tends to zero in Lp uniformly after bounded multiplication, and the remaining weak-* test uses A Y in L1. Thus Q_n A_n converges weakly in Lp to qA, and weak lower semicontinuity of the norm together with tr(Q_n A_n^p)->tr(q A^p) proves (4). The sigma-finite corner reduction applies also when q is not contained in the corner: compress q to that corner as a positive contraction and use the same argument for arbitrary contractions; alternatively enlarge the sigma-finite corner by the range of q times the support of A (subequivalent to that support). This enlarged corner is sigma-finite and q-invariant on the span of support A and its q-image. The proof in the corner gives (4) for the original q.

For 1<p<2 use Hölder directly:
\[
 \|qA\|_p\le \|qA^{p/2}\|_2\|A\|_p^{1-p/2}.
\]
For f_i from (2),(3), q_i=1-f_i, the error A_i-f_i A_i f_i=q_i A_i+f_i A_i q_i has norm <=2||q_i A_i||_p. Applying (4) when p>=2, or the last inequality when p<=2, gives Theorem 1 using ||A_i||_p<=||S||_p (positive order monotonicity of the Lp norm, or the positive dual test). At D=0, (3) forces exact support orthogonality; conversely orthogonal supports give equality of power sums. Sharpness: for p>=2 take diag(1,epsilon), diag(0,epsilon), so D=(2^p-2)epsilon^p while any orthogonal supports lose at least epsilon/sqrt(2) in one Lp norm. For 1<p<=2 use rank-one projections onto unit vectors u,v with inner product c>0 tending to zero. D=(1+c)^p+(1-c)^p-2=Theta(c^2), but the sum of losses in approximating by orthogonal supports is >=c, since |<u,v>|<=||(1-f_1)u||+||(1-f_2)v||. Normalize by ||S||_p, which stays bounded above and below. Add zero inputs for any m>=2.

## 4. Sextic stability with the optimal exponent in every M

Use the pinned exact unrestricted sextic manuscript and [Agent 43 local review](review-unrestricted-sextic-local-agent43.md), [Agent 17 exterior review](review-unrestricted-sextic-exterior-agent17.md). They establish strict exterior gap, quadratic imbalance and parameter gaps, and a uniform local Gram coercivity bound (exterior review section 4). All cubic words are in Haagerup L2 by Hölder and the trace identities hold there. After normalizing sum ||A_i||_6=1, assume first the A_i selfadjoint. For sufficiently small eta the original omission is necessarily largest and the parameters are in the local box, epsilon=O(sqrt eta), t-t*=O(sqrt eta). Define
\[
 B_i=\frac{\sum_j A_j/(2-t)-A_i}{1+t}.
\]
The coercivity bound gives ||B_i^2 B_j||_2<=C sqrt eta for i!=j, with absolute C. The B_i have uniformly bounded L6 norms. For R_i=|B_i|, cyclicity and the sign polar decomposition give ||R_i^2 R_j||_2=||B_i^2 B_j||_2, and the swapped estimate also implies ||R_i R_j^2||_2<=C sqrt eta by taking adjoints. The key sharper overlap estimate, valid directly in Haagerup Lp without a joint trace spectral measure, is
\[
 \operatorname{tr}(R_i^3R_j^3)
 =\langle R_i^2 R_j,R_i R_j^2\rangle_{L2}
 \le\|R_i^2 R_j\|_2\|R_i R_j^2\|_2=O(\eta).
\]
Here the product on the left belongs to L1, and its trace is nonnegative. Applying (1) to Z_i=R_i^6, and (3), gives mutually orthogonal f_i with tr((1-f_i)R_i^6)=O(eta). Hence by (4),
||B_i-f_i B_i f_i||_6=O(eta^(1/6)); the selfadjoint case follows from ||qB_i||_6=||q|B_i|||_6, or directly from the cubic compression argument in Agent 17. This replaces the earlier trace-norm overlap estimate O(sqrt eta) by affinity O(eta).

Put C_i=f_i B_i f_i. The reconstructed A'_i=sum C_j-(1+t)C_i differ by O(eta^(1/6)). Their sixth powers of norms are sum m_j-(1-t^6)m_i, where m_i=||C_i||_6^6. Since each original norm is 1/3+O(sqrt eta), the m_i differ by O(eta^(1/6)), have bounded sum above, and their sum is bounded below. For small eta all m_i are uniformly bounded below. Rescale C_i by (mean m_j/m_i)^(1/6); the change is O(eta^(1/6)) and masses become equal. Replace t by t*, at additional O(sqrt eta) cost, and normalize total norm to one. The resulting exact cyclic extremizer has the required distance. For general A_i use Hermitian dilation into M2(M), with the common grading diag(1,-1). All densities of dilated B_i are grading invariant; (1)--(3) ensure grading-invariant f_i so the disjoint compressed B_i are still odd. Descend to mutually orthogonal left/right components in M. The dilation multiplies norms by 2^(1/6) and leaves the quotient unchanged, so the original normalization and conclusion follow.

## 5. Sharpness even for arbitrary complex matrix approximants

Use an exact balanced real diagonal cyclic triple A_i^0 in dimension 3, with component C_i^0 the i-th coordinate unit projection. Append a fourth diagonal entry h>0 to **each** A_i^0 to get A_i(h). The original three single norms, three pair norms, and total norm are all positive, so each perturbed norm differs by O(h^6), because its sixth power changes by at most (3h)^6. The denominator of the Hlawka quotient is bounded below at h=0. Therefore eta(h)=K-R(A(h))=O(h^6).

For any exact nondegenerate complex matrix extremizer A_i^*, its cyclic components C_i^* are recovered by the fixed linear transform B_i(t*) above and have orthogonal left supports f_i. For the perturbed triple the same transform gives B_i(t*)e_4=h/(2-t*) e_4 for all three i. At least one i has ||(1-f_i)e_4||>=sqrt(2/3). Thus
\[
 \|B_i(t*)-C_i^*\|_6
 \ge \|(1-f_i)B_i(t*)e_4\|
 \ge \sqrt{2/3}\,h/(2-t*).
\]
The first inequality uses the operator norm lower bound by a unit-vector evaluation. B(t*) is a fixed bounded linear transform on the product norm sum, so the distance from A(h) to every exact cyclic extremizer is >=c h. In particular the perturbed triple is not an extremizer, so eta(h)>0. Normalization of the total norm only changes constants. A uniform estimate with any power gamma>1/6 would give O(h^(6gamma))=o(h), impossible. This proves optimality even allowing all complex non-diagonal approximants, not just diagonal or fixed-rank approximants.

## Status and dependencies

The finite-case measurement/power-deficit inequalities and orthogonalization are explicitly proved in Agent 17's spectral-join review; this companion checks their analytic transfer to general Haagerup Lp by expected inclusions, and adds the sharp sextic affinity estimate and unrestricted sharpness construction. The exact sextic bound and local coercivity depend on the pinned original and complementary A/B ACCEPTs, not on any new numerical calculation. HJX is used with its modular expected inclusions, not only its abstract finite-dimensional approximation conclusion. The current text of HJX Remarks 1.1 and 3.2, Thm 3.1 and (6.5) was checked via the available PDF text (PDF page-image service failed); Ricard supplies continuity of the Mazur map. The novel general-M transfer and sharp stability companion need independent mathematical and priority review. The all-p Hlawka constant problem remains open, and no distinct original problem count changes.
