# Cubic matrix Schur and three-matrix Suranyi: complete all-order theorem

Agent 10, 4 December 2026. **Analytic solution of k=1 in Masoumi's Conjecture 2 and of the m=3 case of Conjecture 3.** General k=3 and m>=4 remain open here; independent review and external priority pending.

Source: [Masoumi, MO 180293 answer](https://mathoverflow.net/questions/180293/determinant-inequality-involving-hermitian-positive-definite-matrices/514685), updated July 22, 2026. For PSD Hermitian matrices of any common finite order, define
F_1 = Re tr[A(A-B)(A-C)+B(B-C)(B-A)+C(C-A)(C-B)].
The conjectured nonnegativity follows from the following theorem, which also gives all equality cases. By cyclicity and reversal of real trace, the m=3 Suranyi deficit is exactly F_1.

## Lemma: sharp trace square-root interpolation

Let M,D be Hermitian, M>=D and M>=-D. For any t>=0,
tr (M^2+t D^2)^(3/2) <= tr M^3 + ((1+t)^(3/2)-1) tr MD^2.       (1)
For t>0 equality holds iff M,D commute and, in a simultaneous eigenbasis, each d is 0 or has |d|=m (where m>=0 is the corresponding M eigenvalue).

Proof. M is PSD. The kernel of M lies in the kernels of M+D and M-D, hence of D; restrict to the support of M, where M is positive definite (the zero case is immediate). Let R_s=(M^2+s D^2)^(1/2), L_M(X)=MX+XM. Its inverse is positive, as L_M^(-1)(Y)=integral_0^infty exp(-uM)Y exp(-uM)du. Since (R_s-cM)^2>=0 for any c>0,
R_s <= ((1+c^2)/(2c)) M + (s/c)L_M^(-1)(D^2).
Taking trace against D^2 and using the M-eigenbasis with positive eigenvalues m_i gives
tr D^2 L_M^(-1)(D^2)
 = sum_{ij} |(D^2)_{ij}|^2/(m_i+m_j)
 <= (1/2) tr D^2 M^(-1) D^2
 <= (1/2) tr MD^2.
The first inequality is 1/(m_i+m_j) <= (1/m_i+1/m_j)/4. For the second, K=M^(-1/2) D M^(-1/2) is a Hermitian contraction, so D M^(-1) D<=M; multiply by D on both sides and take trace. Choosing c=sqrt(1+s) now yields
tr D^2 R_s <= sqrt(1+s) tr MD^2.
Integrate the standard trace-power derivative d tr (M^2+sD^2)^(3/2)/ds = (3/2)tr R_s D^2 from 0 to t. This derivative follows by differentiating the spectral trace of a smooth function on positive definite matrices.

Equality for t>0 implies equality throughout the continuous derivative bound for every 0<s<t, hence in each intermediate inequality (all gaps nonnegative). Equality in the scalar harmonic-arithmetic step implies [M,D^2]=0. Then R_s and M commute, and equality in the initial positive-map inequality, traced against D^2, implies D^2(R_s-cM)^2=0: indeed all these matrices are jointly diagonal, with L_M^(-1) acting by division by 2m. Thus R_s=cM on the support of D, i.e. D^2=M^2 there. On the kernel of D it vanishes. M=|D| on the support of D and preserves both subspaces, so [M,D]=0. Conversely these conditions give equality term by term in (1). QED.

## Theorem: cubic Schur trace inequality

For arbitrary PSD Hermitian A,B,C, F_1>=0. Equality iff the matrices commute pairwise and, coordinatewise in a common eigenbasis, the triple is either all equal or two equal with the third zero. For PD triples equality iff A=B=C.

Proof. Set M=(A+B)/2, D=(A-B)/2, H=C-2M/3, and R^2=M^2+15 D^2. Expand using cyclic trace:
F_1 = tr C(C-M)^2 + tr (8M-5C)D^2
    = tr(H^3-H R^2/3)+(2/27)tr M^3+(14/3)tr MD^2.       (2)
In an orthonormal eigenbasis e_i of H, let h_i be its eigenvalues and r_i=sqrt(<e_i,R^2 e_i>). Because C>=0, H>=-2M/3, so
h_i >= -(2/3)<e_i,M e_i> >= -2r_i/3.
The last inequality uses Cauchy-Schwarz for M and R^2>=M^2. The exact scalar factorization
h^3-h r^2/3+2r^3/27 = (h-r/3)^2(h+2r/3)
shows h_i^3-h_i r_i^2/3 >= -2 r_i^3/27. Jensen's inequality for the strictly convex function x^(3/2) on [0,infty), applied to each e_i in a spectral basis of R^2, yields sum r_i^3 <= tr R^3. Consequently (2) gives the quantitative bound
F_1 >= (2/27)[tr M^3+63 tr MD^2-tr(M^2+15 D^2)^(3/2)] >=0,
where the last step is (1) at t=15.

Equality forces equality in (1): M,D commute and on supp D, |D|=M; on ker D, D=0. Thus R=4M on supp D and R=M on ker D. Equality in the strict Jensen step means each e_i is an eigenvector of R^2, and equality in the scalar factorization gives h_i=r_i/3 or h_i=-2r_i/3. In the negative branch with r_i>0, the inequalities h_i>=-2<e_i,M e_i>/3>=-2r_i/3 must both be equalities, hence D e_i=0 and M e_i=r_i e_i (equality in Cauchy-Schwarz and in R^2>=M^2). The r_i=0 branch is in ker M and ker D and h_i=0. The positive branch is just R/3. Therefore H=R/3-R P, where P is the projection onto the negative-branch eigenspaces (choose zero branch in the positive part). P is supported on ker D and commutes with M, while R commutes with M,D. Thus C=H+2M/3 commutes with M,D. On supp D, C=2M and the A,B pair is (2M,0) or (0,2M); on ker D, C=M or 0 and A=B=M. This proves necessity; substitution establishes sufficiency.

## Consequences

* All dimensions, real or complex, arbitrary PSD (not only PD), exact equality. Combined with the [quartic identity](quartic-sos-agent10.md), two of the three stated exponents are established.
* Conjecture 3 m=3 follows: expanding its deficit gives sum tr A_i^3 minus sum_{i!=j} tr A_i^2 A_j plus 3 Re tr ABC, exactly F_1. m=2 is an identity by cyclic trace. The general m>=4 claim is not decided by this argument.
* The sharp trace bound (1) is independently useful for any t>=0; equality includes D=0 and commuting D with |D|=M on its support. The proof uses only finite-dimensional spectral calculus, elementary operator order, and integration.
* This solves an exponent case of the single stated Conjecture 2, not the entire conjecture. No verified distinct-original count increment. Independent review, exact source priority and the quintic proof obligation remain.
