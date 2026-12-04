# Exact rank-constrained trace-endpoint coefficient and strict dimension growth

Agent 7, 4 Dec 2026. **Analytic partial theorem, independent review and external priority pending.** This strengthens the [dimension-free variational theorem](endpoint-variance-agent7.md) to every fixed matrix dimension. It does not evaluate the noncommutative variational problem in closed form when the dimension exceeds the number of summands.

## Statements

Let C_p(m,n) denote the sharp constant in
\[
 \|\sum_{i=1}^{m}A_i\|_p\le C_p(m,n)\|\sum_{i=1}^{m}|A_i|\|_p,\qquad A_i\in\mathbb C^{n\times n}.
\]
Fix a block space consisting of m copies of \(\mathbb C^n\), with pinching E. For any density matrix rho on that space set
\[
 \Phi_E(\rho)=\tfrac12\min_{B=B^*,\,E(B)=B}\operatorname{tr}\rho(\log\rho-B)^2.
\]
Use log rho only on its support, setting it to zero on the kernel. Define
\[
 G_{m,n}=\max_{\rho\ge0,\ \operatorname{tr}\rho=1,\ \operatorname{rank}\rho\le n}\Phi_E(\rho).
\]
Then:

1. The maximum exists, and the exact fixed-dimension endpoint limit is
\[
 \boxed{\lim_{s\downarrow0}\frac{\log C_{1+s}(m,n)}{s^2}=G_{m,n}.}\tag{1}
\]
2. For every m>=2 and n>=1,
\[
 0=G_{m,1}<G_{m,2}<\cdots<G_{m,n}<G_{m,n+1}<\cdots<\Gamma_m,
 \qquad G_{m,n}\uparrow\Gamma_m. \tag{2}
\]
Every maximizing density in the rank-constrained problem has rank exactly n. In particular no fixed finite matrix dimension attains the dimension-free trace-endpoint coefficient. This strengthens the preceding strict higher-rank gap and the externally reported strict dimension growth for fixed interior p: the gap already occurs in the leading coefficient.
3. For n>=2 let
\[
 V_n=\max_{x\ge1}\frac{(n-1)x(\log x)^2}{(x+n-1)^2}.
\]
Then
\[
 G_{m,n}=V_n/2\quad(m\ge n),\qquad
 G_{m,n}<V_n/2\quad(m<n).
 \tag{3}
\]
The dimension-limited rank-one answer is consistent with the previously known finite-p sharp formula. The strict comparison for m<n follows here by a signature obstruction, not by an estimate of the numerical optimizer.
4. An equivalent optimization on the physical Hilbert space of dimension at most n is a density matrix and an m-outcome positive operator valued measure (POVM), as detailed in Section 5. This gives a lower-dimensional search space and a precise conditional-information interpretation.

The constant for m=1 or n=1 is identically 1; statements of strict growth assume m>=2.

## 1. Exact rank-constrained Gram representation and compactness

Write \(A_i=W_iP_i\) by polar decomposition with \(P_i=|A_i|\) and unitary W_i. Take \(V=(P_1^{1/2},\ldots,P_m^{1/2})\) and \(U=(W_1P_1^{1/2},\ldots,W_mP_m^{1/2})\). Their Gram matrices \(X=V^*V,\ Y=U^*U\) are PSD of rank at most n, with the same block diagonal \(D=E(X)=E(Y)\). The ratio equals
\[
 \frac{\|(X^{1/2}YX^{1/2})^{1/2}\|_p}{\|X\|_p}. \tag{4}
\]
Conversely take any pair of PSD matrices on the m-block space of ranks at most n with equal block diagonals. Choose rectangular \(U,V:\mathbb C^{mn}\to\mathbb C^n\) with these Gram matrices. For the block projections F_i put \(A_i=UF_iV^*\). Then
\[
 A_i^*A_i=VF_iYF_iV^*=VF_iXF_iV^*=(VF_iV^*)^2,
\]
so the moduli are \(VF_iV^*\); their sum is \(VV^*\), and the sum of the A_i is \(UV^*\). This realizes exactly (4) in physical dimension n, even when the Gram dimension is larger.

The compact set of PSD trace-one matrices with rank <=n contains a maximizer of Phi: the objective is the infimum over block-diagonal self-adjoint B of
\[
 \tfrac12\left(\operatorname{tr}\rho(\log\rho)^2
    -2\operatorname{tr}\rho\log\rho B+\operatorname{tr}\rho B^2\right).
\]
For each fixed B this is continuous on the compact set (both x log x and x log^2 x extend continuously to zero); hence the infimum is upper semicontinuous. It is finite and nonnegative. It is harmless to discard the kernel of \(E(\rho)\) blockwise: PSD implies rho vanishes there, and compressing B to the retained blockwise support can only remove a nonnegative squared residual. Padding block dimensions up to n again preserves Phi.

## 2. Upper limit, including singular and varying-rank extremizers

The proof in Sections 1--3 of the preceding [variational theorem](endpoint-variance-agent7.md) gives, for any Gram pair in (4), with \(p=1+s,q=p/(2-p)\) and \(\rho=X^p/\operatorname{tr}X^p\),
\[
 \log R\le \frac{s^2(1+q)}{4p^2}(2\Phi_E(\rho)+\eta)
       +O_{m,\eta}(s^3)
\]
for every fixed eta>0. The estimate is uniform over dimensions, ranks, and condition numbers. This uses the block-diagonal clipped and modular-frequency-banded predictor constructed there; no lower bound on positive eigenvalues is required. The density rho here has rank <=n. Taking the supremum, then s->0 and eta->0, proves limsup in (1) <=G_{m,n}.

## 3. Rank-preserving lower construction

The earlier lower construction used positive definite Gram matrices. For the fixed-dimension problem this does not suffice: the block support of a rank-n Gram matrix may be strictly larger than n. We now construct an exact rank-preserving curve.

Fix any feasible rho, discard blockwise null spaces so that \(D=E(\rho)>0\), and let P be the support projection of rho, Q=I-P. Let B_0 be the best predictor of log rho. It is the unique solution on the retained blocks of
\[
 DB_0+B_0D=2E(\rho\log\rho).
\]
Put K=log rho-B_0 and \(H=K\rho+\rho K\). Projection orthogonality says \(E(H)=0\), so \(\operatorname{tr}H=0\). For all sufficiently small real s, \(I+sK\) is invertible. Define
\[
 Z_s=(I+sK)\rho(I+sK),\quad D_s=E(Z_s)=D+s^2 E(K\rho K),
 \quad R_s=D^{1/2}(D^{1/2}D_sD^{1/2})^{-1/2}D^{1/2},
 \quad Y_s=R_s Z_s R_s.
\]
Here R_s is positive definite block diagonal, \(R_sD_sR_s=D\), and \(E(Y_s)=D\) exactly. Both congruences are invertible, so \(\operatorname{rank}Y_s=\operatorname{rank}\rho\le n\). In particular (4) is realizable by n-by-n matrices for every sufficiently small s.

Because \(D_s=D+O(s^2)\), write \(R_s=I+s^2J+O(s^4)\) with J self-adjoint block diagonal. Analyticity follows from positive definite matrix functional calculus. Thus
\[
 Y_s=\rho+sH+s^2M+O(s^3),\quad M=K\rho K+J\rho+\rho J,\quad
 E(M)=0.
\]
In particular tr M=0 and \(QMQ=QK\rho KQ\).

Set \(L_s=(\rho^{1/2}Y_s\rho^{1/2})^{1/2}\), on P. Its kernel remains Q, and on P it has analytic expansion \(L_s=\rho+sL_1+s^2L_2+O(s^3)\). In an eigenbasis of the positive support with eigenvalues \(\lambda_i>0\), differentiating the squared relation gives
\[
 (L_1)_{ij}=\frac{\sqrt{\lambda_i\lambda_j}H_{ij}}{\lambda_i+\lambda_j}
             =\sqrt{\lambda_i\lambda_j}K_{ij}.
\]
Hence \(\operatorname{tr}L_1=\operatorname{tr}\rho K=0\). The second-order equation on P is
\[
 \rho L_2+L_2\rho=\rho^{1/2}M\rho^{1/2}-L_1^2,
\]
so (inverses taken only on P)
\[
 \begin{aligned}
 \operatorname{tr}L_2
 &=\tfrac12\operatorname{tr}PM-\tfrac12\operatorname{tr}(\rho|_P)^{-1}L_1^2\\
 &=-\tfrac12\operatorname{tr}\rho KQK-\tfrac12\operatorname{tr}\rho KPK
 =-\tfrac12\operatorname{tr}\rho K^2.
 \end{aligned}
\]
The first term used tr M=0 and the expression for QMQ. The second follows by summing \(\lambda_j|K_{ij}|^2\) over i,j in P. In particular the formerly missing kernel direction is accounted for by the normalization correction.

Now expand the analytic trace function at p=1+s on the fixed positive support. The derivative of \(\operatorname{tr}L\log L\) is \(\operatorname{tr}(I+\log L)\,dL\). The two Taylor expansions yield
\[
 \begin{aligned}
 \operatorname{tr}L_s^{1+s}-\operatorname{tr}\rho^{1+s}
 &=s^2(\operatorname{tr}L_2+\operatorname{tr}L_1\log\rho)+O_\rho(s^3),\\
 \operatorname{tr}L_1\log\rho
 &=\operatorname{tr}\rho K\log\rho
 =\operatorname{tr}\rho K^2 .
 \end{aligned}
\]
The last equality uses the projection orthogonality against B_0 (the trace against log rho is real). Because tr rho=1 and p->1, it follows that
\[
 \log\frac{\|L_s\|_{1+s}}{\|\rho\|_{1+s}}
 =s^2\Phi_E(\rho)+O_\rho(s^3).
\]
This construction works for every fixed feasible rho, singular or nonsingular. Apply it to a maximizer to prove liminf >=G_{m,n}; together with Section 2 this proves (1).

## 4. Strict rank growth: every finite-dimensional coefficient is strictly below the next

For unnormalized X define Phi by normalizing tr X. As in the preceding theorem, with \(D=E(X)\) positive on the retained support and \(J_X=E(X\log X)\), the optimal predictor B solves \(DB+BD=2J_X\) and
\[
 2\operatorname{tr}X\,\Phi(X)=
 \operatorname{tr}X(\log X)^2-\operatorname{tr}J_X B. \tag{5}
\]
Scalar shifts from normalization cancel because scalar predictors are allowed.

**Case A: X singular on the support of D.** Choose any unit vector u in ker X on that support, and put \(X_\epsilon=X+\epsilon uu^*\). The rank increases by exactly one, with unchanged block space. Since u is orthogonal to the support of X, spectral calculus gives
\[
 \operatorname{tr}X_\epsilon(\log X_\epsilon)^2
 =\operatorname{tr}X(\log X)^2+\epsilon\log^2\epsilon,
 \quad J_{X_\epsilon}=J_X+\epsilon\log\epsilon\,E(uu^*).
\]
The block diagonal changes by O(epsilon) and stays positive definite. The solution B of the Sylvester equation varies by O(epsilon |log epsilon|), since the inverses of the Sylvester operators are uniformly bounded in this fixed neighborhood. The predictor term in (5) varies by O(epsilon |log epsilon|). Consequently
\[
 \Phi(X_\epsilon)-\Phi(X)
 =\frac{\epsilon\log^2\epsilon}{2\operatorname{tr}X}
  +O_X(\epsilon|\log\epsilon|)>0
\]
for sufficiently small epsilon. This improvement costs exactly one physical rank, not the whole dimension of the kernel.

**Case B: X positive definite on the block support.** Choose a nonempty block, and add one coordinate in a different block (possibly previously empty). Choose nonzero v in the first block and d>v*X^{-1}v. The preceding theorem, Section 5, proves that
\[
 X_\epsilon=\begin{pmatrix}X&\sqrt\epsilon\,v\\\sqrt\epsilon\,v^*&\epsilon d\end{pmatrix}
\]
has rank one higher and strictly larger Phi: if \(\delta=d-v^*X^{-1}v\), the leading gain is
\[
 \frac{\epsilon\delta(1-\delta/d)\log^2\epsilon}{2\operatorname{tr}X}
   +O_X(\epsilon|\log\epsilon|).
\]
The proof there applies without change if the target block was empty. Since m>=2 the different block is always available.

Now choose a maximizer for G_{m,n}. Its rank r is <=n. In either case above, construct an improved density of rank r+1. Its block support dimensions are each <=r+1: in Case A the old block support dimensions are <=r, and in Case B the total dimension becomes r+1. If r<n this is already a feasible improvement for G_{m,n}, contradiction. Thus r=n. The same construction is feasible for G_{m,n+1}, proving strict growth. For n=1, rho is a rank-one density and log rho vanishes on its support, so G_{m,1}=0. Finally every finite Gram density is feasible for some physical n after discarding its blockwise null directions and padding. Hence \(\sup_n G_{m,n}=\Gamma_m\) of the preceding theorem. Strict growth gives (2).

## 5. POVM formula on the physical space

For rank r<=n, write \(\rho=T\Lambda T^*\), where Lambda is a positive definite r-by-r density and T is an isometry into the block space. The block rows T_i satisfy \(\sum_i T_i^*T_i=I_r\). Set \(M_i=T_i^*T_i\). These PSD effects form an m-outcome POVM. Polar decomposition of each T_i shows that, up to blockwise isometric embedding, the pinched density and its logarithmic moment are
\[
 D_i=M_i^{1/2}\Lambda M_i^{1/2},\qquad
 J_i=M_i^{1/2}\Lambda\log\Lambda M_i^{1/2}.
\]
Conversely any such POVM is realized by stacking \(T_i=M_i^{1/2}\), with zero padding to block size n. Thus (5) becomes the exact physical-space optimization
\[
 G_{m,n}=\max_{r\le n,\,\Lambda>0,\,\operatorname{tr}\Lambda=1,\ M_i\ge0,\ \sum_iM_i=I_r}
 \frac12\left(\operatorname{tr}\Lambda(\log\Lambda)^2-\sum_i\operatorname{tr}J_i B_i\right),
 \quad D_iB_i+B_iD_i=2J_i,
\]
where the Sylvester equation is solved only on the support of D_i. The strict-rank theorem permits r=n. This expression depends on n-by-n effects rather than a pair of mn-by-mn Gram matrices. It is the loss of the quadratic logarithmic statistic under blockwise best self-adjoint prediction.

## 6. Exact comparison with unrestricted spectral variance

Let the positive eigenvalues of rho form a probability vector lambda. Write \(\mu=\sum_i\lambda_i\log\lambda_i\). Testing the scalar predictor B=mu I yields
\[
 2\Phi_E(\rho)\le V(\lambda)=\sum_i\lambda_i(\log\lambda_i)^2-\mu^2.
 \tag{6}
\]
We prove the sharp maximum of V over probability vectors of length <=n is V_n, attained only with one large entry and n-1 equal smaller entries (up to permutation).

Existence follows by continuity on the simplex. A vector with a zero entry cannot be a maximum: add positive mass epsilon at that entry and multiply the existing entries by 1-epsilon. The variance gains \(\epsilon\log^2\epsilon+O(\epsilon|\log\epsilon|)>0\). Hence for n>=2 the maximum is interior and nonuniform. The Lagrange stationarity condition is that
\[
 (\log\lambda_i)^2+2\log\lambda_i-2\mu(\log\lambda_i+1)
\]
is constant over i. This quadratic equation permits exactly two distinct log values. If the higher value u occurs twice, perturb those two coordinates by t,-t. The second derivative of V along this direction at zero is \(4(u+1-\mu)/\lambda_i>0\), since u>mu, contradicting maximality. Thus only one entry is large. Put b=n-1 and x=large/small>1; the normalized entries are x/(x+b),1/(x+b), and the variance is \(bx(\log x)^2/(x+b)^2\). Its unique nontrivial maximum is at x>b satisfying \((x-b)\log x=2(x+b)\): the function \((x-b)\log x/(x+b)\) strictly increases from zero to infinity on x>b (for b=1 as well), and the derivative of the variance is positive before that crossing and negative after.

For m>=n equality in (6) is possible: take n one-dimensional nonzero blocks, pad the others, and let \(X=O^T\operatorname{diag}(\lambda)O\) with real orthogonal O whose first row is constant \(1/\sqrt n\). Its pinched diagonal and logarithmic moment are constant, so the scalar predictor mu I is optimal. This proves G_{m,n}=V_n/2.

If m<n, equality would require a maximizing rho of rank n with the just-described spectrum and its scalar predictor optimal. Projection orthogonality then gives
\[
 E(A)=0,\qquad A=\rho(\log\rho-\mu I).
\]
On the support P of rho, A has signature (1,n-1): the single large logarithm is above its mean and all others below it. For each block F_i, the compression of A to \(PF_i\mathcal H\) has identically zero quadratic form because \(F_i A F_i=0\). Every such totally isotropic subspace has dimension <=1: a subspace of dimension >=2 contains a nonzero vector orthogonal to the unique positive eigenvector, giving a strictly negative quadratic value. But these m projected block subspaces span P, so n<=m, contradiction. Compact attainment of G now yields strict inequality, proving (3).

## 7. Diagnostics and scope

The [floating-point diagnostic](../sims/rank_endpoint_diagnostic.py) checks 80 complex rank-preserving Gram pairs with varying block sizes and singular global Gram matrices: exact-rank numerical factorization, modulus identities, and convergence of the second-order coefficient at s=10^-4 (maximum coefficient discrepancy 4.07e-5). It also checks 30 strict rank-one kernel lifts. These are diagnostics, not the proof.

The external finite-p strict dimension-growth result and exact dimension-limited formula were already recorded in the [prior-art note](pinching-near-one-agent7.md#5-status-sources-and-follow-up); they are not claimed as new. The endpoint coefficient characterization for rank-constrained Gram states, the exact leading-order strict growth, and the signature obstruction are the new contributions here. Independent mathematical review and scoped external priority assessment remain pending. The exact numerical values G_{m,n} for 2<=m<n, the limiting value Gamma_m for fixed m, and the original full interior-p sharp constants remain open. No original-problem count increment.
