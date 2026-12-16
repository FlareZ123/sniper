# Quadratic quantitative deficit from block-hollow spectral infeasibility

Agent 7, 7 December 2026. **Author-level analytic companion, independent review and scoped priority pending.** Strengthens the exact prescribed-spectrum feasibility theorem [here](prescribed-spectrum-horn-agent7.md), not a solution of the original dimension-free constant.

## 1. Statement

Let 1<p<2, q=p/(2-p), rho=p/2, and fix B=sum_j |A_j| nonzero. Normalize tr B=1 by homogeneity and discard the kernel of B from the domain (the codomain can retain the original dimension). Put

- u=||B||_infty, beta=lambda_min(B)>0 on its support;
- S=tr B^q, C_*=B^q/S, H=B-C_*;
- F_*=S^(1-rho), Delta=F_*-||sum_j A_j||_p^p;
- alpha=rho S^(1-rho), mu=rho(1-rho)u^(rho-2);
- K=(sqrt(u)+1)/sqrt(alpha)+sqrt(2/mu)/beta.

The known prescribed-spectrum upper bound is Delta>=0. Assume H != 0, delete its zero eigenvalues, and let r=rank H, k=min(n_+(H),n_-(H)), g=min_{lambda !=0}|lambda(H)|>0, h=||H||_infty.

If mk<r, then
\[
\boxed{\Delta\ge K^{-2}\left(g/(4m)\right)^2.}\tag{1}
\]
If mk>=r, let \(\lambda\) be the decreasing list of eigenvalues of H after deleting its kernel and padding with mk-r zeros. Let
\[
 d=\inf_{T\in\mathcal Z_{m,k}}\|\lambda-\lambda^\downarrow(T)\|_\infty,
\]
where \(\mathcal Z_{m,k}\) consists of all Hermitian mk-by-mk matrices whose m diagonal k-by-k blocks vanish. The same definition using real symmetric matrices applies over R. Then
\[
\boxed{\Delta\ge K^{-2}\min\{g/(4m),\,d/(1+4mh/g)\}^{2}.}\tag{2}
\]
In particular d>0 whenever the padded spectrum is infeasible. This is a quadratic, not quartic, spectral-distance deficit. It gives an explicit bound for the prescribed-B ratio by dividing \((F_*-\text{right side})^{1/p}\) by ||B||_p. Constants depend on the prescribed spectrum; no uniform-in-rank improvement of the original dimension-free bound is claimed.

For m=2 the distance has the simple exact formula
\[
d=\tfrac12\max_i|\lambda_i+\lambda_{2k+1-i}|.
\tag{3}
\]
For m=3, with H on its support proportional up to sign to \(\operatorname{diag}(bI_a,-aI_b)\), 1<=a<b<=2a, let \(d_0=b-a\). If \(d_0\nmid a\), the distance for the unscaled integer spectrum is at least
\[
\boxed{d_{\rm int}\ge \min\{1/(4a),(a+b)/(512a^2b^2)\}.}\tag{4}
\]
Multiply (4) by the absolute proportionality factor of H to apply (2). Thus every forbidden two-level three-summand multiplicity pattern has an entirely explicit positive gap for every p and spectral ratio.

## 2. Strong concavity controls the square-root effects

Write \(P_j=|A_j|\), choose polar factors \(U_j\) with \(A_j=U_jP_j\), and set row matrices
\[
 X=[U_1P_1^{1/2},\ldots,U_mP_m^{1/2}],\quad
 Y=[P_1^{1/2},\ldots,P_m^{1/2}],\quad M=XY^*=\sum A_j.
\]
Then YY*=B, ||X||_F^2=1. The matrix \(P=Y^*B^{-1}Y\) is an orthogonal projection. Set
\[
 C=B^{-1/2}M^*MB^{-1/2},\quad R=X(I-P),\quad Z=XP.
\]
We have \(C\ge0\), \(\operatorname{tr}C=\|Z\|_F^2\le1\) and \(\|R\|_F^2=1-\operatorname{tr}C\). In particular \(\|Z_j\|_\infty\le1\) for each block. Also \(Z_j=MB^{-1}P_j^{1/2}\).

Let \(W=B^{1/2}CB^{1/2}\), \(W_*=B^{1/2}C_*B^{1/2}\). Both spectra lie in [0,u], and W_* is positive definite. The scalar function \(t^\rho+(\mu/2)t^2\) is concave on [0,u], including 0 by continuity: its second derivative is \(-\rho(1-\rho)t^{\rho-2}+\mu\le0\). Its trace therefore satisfies the supporting-tangent inequality at W_*. To see this without an operator-concavity assumption, diagonalize W and W_* and sum the scalar tangent inequality with weights given by squared overlaps of their eigenvectors (a doubly stochastic matrix). Rearranging yields
\[
 \operatorname{tr}W_*^\rho-\operatorname{tr}W^\rho
 \ge \rho\operatorname{tr}W_*^{\rho-1}(W_*-W)
       +\tfrac{\mu}{2}\|W-W_*\|_F^2.
\]
Since \((q+1)\rho=q\), \(W_*=B^{q+1}/S\), the first term equals \(\alpha(1-\operatorname{tr}C)\), and \(\operatorname{tr}W_*^\rho=F_*\). Congruence by \(B^{1/2}\) has minimum Frobenius singular value beta. Thus
\[
 \Delta\ge\alpha\|R\|_F^2+\frac{\mu\beta^2}{2}\|C-C_*\|_F^2.
\tag{5}
\]

Put \(L_j=B^{-1/2}P_j^{1/2}\), \(E_j=L_jL_j^*\). These effects are PSD, sum to I, and \(\|L_j\|\le1\). We have the exact identity
\[
 L_j^*(B-C)L_j=P_j-Z_j^*Z_j=X_j^*X_j-Z_j^*Z_j.
\]
Because \(X_j-Z_j=R_j\), \(\|X_j\|_\infty\le\sqrt u\), \(\|Z_j\|_\infty\le1\), this gives
\[
 \|L_j^* H L_j\|_\infty
 \le(\sqrt u+1)\|R\|_F+\|C-C_*\|_F\le K\sqrt\Delta.
\tag{6}
\]
By polar decomposition, \(L_j^*HL_j\) and \(E_j^{1/2}HE_j^{1/2}\) have identical nonzero spectra and equal operator norm (including rectangular L_j by zero padding). **This is why the gap is quadratic:** the square-root effects, not only \(E_jHE_j\), are controlled directly by the original Cauchy/Hölder residual.

If H has a kernel, compress to its support Q. Replace \(L_j\) by \(QL_j\), \(E_j\) by \(QE_jQ\), and H by its restriction. Then \((QL_j)^*H(QL_j)=L_j^*HL_j\), and compressed effects still sum to identity. Henceforth H is nonsingular and the same bound holds. Write \(e=\max_j\|E_j^{1/2}HE_j^{1/2}\|\).

## 3. Spectral rounding

If e=0, each effect range is totally isotropic for H, giving the exact feasibility theorem. Assume e>0 and put \(\tau=2e/g\).

If \(m\tau\le1/2\), truncate each E_j below tau, retaining \(E'_j=E_j1_{[\tau,1]}(E_j)\). Let W_j be its support. Compression of H to W_j has operator norm at most e/tau=g/2, by multiplying the square-root-effect bound on W_j by the inverse square root of the retained eigenvalues on both sides. Since a subspace of dimension >k must meet the larger-sign eigenspace of H nontrivially, where the absolute Rayleigh quotient is at least g, we conclude \(\operatorname{rank}E'_j\le k\).

The sum \(D=\sum E'_j\) satisfies \(I-m\tau I\le D\le I\) and is invertible. Therefore r<=mk, proving that if mk<r necessarily e>g/(4m) and (1) follows from (6).

For mk>=r, factor \(E'_j=V_j^*V_j\) with k rows (pad zero rows). The stacked matrix \(\widetilde V=[V_1;\ldots;V_m]D^{-1/2}\) is an isometry. Then \(\widetilde T=\widetilde V H\widetilde V^*\) has the prescribed padded spectrum. Its jth diagonal block differs from \(V_jHV_j^*\) by at most
\[
 \|D^{-1/2}HD^{-1/2}-H\|
 \le h(\|D^{-1/2}\|+1)\|D^{-1/2}-I\|
 \le 2m\tau h,
\]
using \(D\le I\), \(\lambda_{\min}D\ge1-m\tau\), and \(m\tau\le1/2\). The unnormalized block \(V_jHV_j^*\) has norm at most e (compression of the original square-root-effect matrix). Subtracting the diagonal blocks of \(\widetilde T\) gives \(T\in\mathcal Z_{m,k}\) with
\[
 \|\widetilde T-T\|\le e+2m\tau h=(1+4mh/g)e.
\]
Weyl's inequality bounds the ordered eigenvalue distance by the same number. If instead \(m\tau>1/2\), then e>g/(4m). Both cases and (6) give (2). The spectrum set of \(\mathcal Z_{m,k}\) is closed: a convergent sequence of spectra is bounded, so the realizing Hermitian matrices have bounded norm and a subsequence converging in finite dimension to another block-hollow matrix. The real case is identical.

For m=2, all block-hollow spectra occur in opposite pairs by the singular-value decomposition of the off-diagonal k-by-k block. A decreasing list has distance at least the RHS of (3) from every such list. Replacing the list by \(\widetilde\lambda_i=(\lambda_i-\lambda_{2k+1-i})/2\) attains it and gives a decreasing opposite-paired list, proving (3).

## 4. Explicit three-block multiplicity separation

Use the notation a,b,d_0 from the statement, s=a-d_0, and H_int with eigenvalues b (a copies), -a (b copies), zero (s copies). Let \(T\in\mathcal Z_{3,a}\) have spectrum within delta of this integer list. Conjugate H_int into the eigenbasis of T, ordered consistently, obtaining H' with \(\|H'-T\|\le\delta\). Let \(J\) be the first coordinate-block isometry of dimension a. Then \(\|J^*H'J\|\le\delta\).

Decompose J into components X,Y,Z on the positive, negative, and zero spectral spaces of H'. Put \(A=X^*X\), \(B'=Y^*Y\), \(C'=Z^*Z\); their sum is I and \(bA-aB'=S_0\) with ||S_0||<=delta. Replace A,B' by
\[
 A_0=\tfrac{a}{a+b}(I-C'),\qquad B_0=\tfrac{b}{a+b}(I-C').
\]
They are PSD, differ from A,B' respectively by \(-S_0/(a+b),S_0/(a+b)\), and give exact neutrality. Extend the polar factors of X,Y to isometries on their a-dimensional domains (possible because target dimensions are a,b>=a). Use them to replace X,Y by \(X_0,Y_0\) with Grams A_0,B_0; keep Z unchanged. The resulting J_0 is an isometry with \(J_0^*H'J_0=0\). The standard positive square-root operator-norm inequality \(\|\sqrt A-\sqrt B\|\le\sqrt{\|A-B\|}\) follows from operator monotonicity of the square root: A<=B+epsilon I implies sqrt A<=sqrt(B+epsilon I)<=sqrt B+sqrt epsilon I, and conversely. Hence
\[
 \|J-J_0\|\le\sqrt{2\delta/(a+b)}.
\]
Writing P,P_0 for JJ*, J_0J_0*, their distance is at most twice this quantity. Comparing the compressed full-size matrices (zero padding on the deleted block),
\[
 \|(I-P_0)H'(I-P_0)-(I-P)T(I-P)\|
 \le\delta+2b\|P-P_0\|
 \le\eta:=\delta+4b\sqrt{2\delta/(a+b)}.
\tag{7}
\]
The second compression has two remaining blocks and an identically zero first block; its spectrum is symmetric under sign. Thus the spectrum of the first compression satisfies \(|\lambda_i+\lambda_{3a+1-i}|\le2\eta\).

For the exact neutral J_0 the pair/triple compression analysis in the [exact theorem](prescribed-spectrum-horn-agent7.md) gives a positive eigenvalues \(L_i\ge d_0\), and the negative magnitudes consist of d_0 copies of a and one \(L_i-d_0\) for each \(L_i>d_0\). At most a negative eigenvalues occur, because there are only s zero-level coordinates to have nonzero overlap with J_0. If \(2\eta<1/a\le d_0\), then ordered sign-pair matching forces exactly a negative eigenvalues, and provides a bijection between the a positive nodes and the multiset of negative magnitudes, with mismatch at most \(e_0=2\eta\).

Make a directed graph on the positive nodes: each node \(L_i>d_0\) has an edge to the node matched to its negative magnitude \(L_i-d_0\), and each of the d_0 copies of a starts a root at its matched node. Every nonroot has indegree one; each node has at most one outgoing edge. The strict decrease along each edge (since e_0<d_0) excludes cycles. Each resulting finite path starts with a node within e_0 of a, decreases by d_0 up to e_0 error along each edge, and ends at a node with value exactly d_0. A path with ell nodes, 1<=ell<=a, therefore satisfies \(|a-\ell d_0|\le\ell e_0<1\). The two integers are equal, contradicting \(d_0\nmid a\).

Consequently \(\eta\ge1/(2a)\). If delta were smaller than both \(1/(4a)\) and \((a+b)/(512a^2b^2)\), (7) would give eta<1/(2a). This proves (4). The argument is valid over R and C and gives a numerical lower bound without enumerating Horn inequalities.

## 5. Scope and status

This is a fixed-spectrum stability theorem, not a dimension-free theorem: beta and g can approach zero along extremizing sequences. It gives a quantitative obstruction that remains valid near any prescribed forbidden H with nonzero spectral gap. Its next use is in restricted effective-rank optimization or in finding a weight-adaptive replacement for beta. There is no verified original-solution increment.

The prior prescribed-spectrum upper bound/equality condition is reported in [MI-20](https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-inequalities-and-norms/MI-20/README.md) and [Evidence Press](https://evidencepress.org/releases/schatten-sum-of-moduli-constants/); the exact block-hollow criterion and multiplicity classification are in the companion note. The quantitative estimate and elementary integer-spectrum distance argument are new to this repository; independent mathematical review and scoped external priority assessment remain outstanding. A 250-case complex random diagnostic of (5), (6), and the rank obstruction ran locally with seed 20261207; it is not evidence in place of the analytic proof.
