# Exact variational trace-endpoint coefficient and strict higher-rank gap

Agent 7, 4 Dec 2026. **Analytic partial theorem, independent review and external priority pending.** This strengthens [the weighted pinching theorem](pinching-near-one-agent7.md). It characterizes the exact leading coefficient, but does not yet evaluate it in closed form or solve the fixed-interior-exponent original problem.

## Theorems

Let m>=2, let p=1+s, q=(1+s)/(1-s), a_m=arcosh(sqrt m). Then

1. The improved finite-exponent bound
\[
 c_{1+s}(m)\le \cosh\!\left(\frac{s}{1-s}a_m\right)^{(1-s)/(1+s)},\qquad 0<s\le1/2
 \tag{1}
\]
holds uniformly in matrix dimension. Take the minimum with earlier interpolation bounds when useful.

2. Let E range over pinchings into m orthogonal blocks of arbitrary finite dimensions, let \(\rho\) be a positive trace-one matrix, and let \(\mathcal D_E\) denote the real vector space of self-adjoint block-diagonal matrices. Define
\[
 \Phi_E(\rho)=\frac12\min_{B\in\mathcal D_E}\operatorname{tr}\rho(\log\rho-B)^2,\quad
 \Gamma_m=\sup_{E,\rho}\Phi_E(\rho).
 \tag{2}
\]
On a singular rho, log rho is only used on its support (set it to zero on the kernel); the formula is independent of that extension. The supremum is unchanged if restricted to positive definite rho. Then the exact limit exists:
\[
 \boxed{\lim_{s\downarrow0}\frac{\log c_{1+s}(m)}{s^2}=\Gamma_m.}\tag{3}
\]
In particular the same limit holds with c-1 in the numerator.

3. For every m>=2, \(\Gamma_m>V_m/2\), where \(V_m\) is the rank-one endpoint variance in the preceding theorem. In fact every fixed positive definite rho with at least two nonempty blocks admits a one-coordinate enlargement with strictly larger Phi. The explicit two-block rational witness below proves \(\Gamma_2>0.2223\), whereas the sharp rank-one value is <0.2197. We retain the upper bound \(\Gamma_m\le a_m^2/2\).

## 1. Gram formulation and improved bound

For arbitrary matrices A_i=W_iP_i, define block rows U,V, Gram matrices X=V*V,Y=U*U as in the preceding theorem; E(X)=E(Y)=D_X, and the Schatten denominator is ||X||_p. Conversely, **any** two PSD matrices X,Y on the same finite m-block space with E(X)=E(Y) are realizable by an m-summand family in the total block-space dimension. Let V=X^{1/2}, U=Y^{1/2}, and let F_i be the orthogonal block projections. Set A_i=UF_iV*. Then
\[
 A_i^*A_i=V F_i YF_iV^*=V F_i XF_i V^*=(V F_iV^*)^2,
\]
hence |A_i|=VF_iV*, their sum is X, and the numerator is ||Y^{1/2}X^{1/2}||_p. Thus the dimension-free problem is exactly the Gram-pair problem. This realization works over the real field for real X,Y.

For any self-adjoint block-diagonal H on the support of D_X, factor UV*=(U exp(sH/2))(exp(-sH/2)V*). Schatten Holder and Araki--Lieb--Thirring (as before) give
\[
 R^2\le\frac{\operatorname{tr}X e^{sH}(\operatorname{tr}X^q e^{-sqH})^{1/q}}{(\operatorname{tr}X^p)^{2/p}}.
 \tag{4}
\]
The first factor uses E(Y)=E(X). The Gram kernel of D_X can be discarded. Put rho=X^p/tr X^p, D=E(rho); D has the same blockwise support as D_X, so is positive on the remaining space. For any positive definite block-diagonal T, choose H=(log T)/p. On the probability space with weights lambda_i(rho)|<u_i,v_j>|^2 (positive eigenvalues of rho and all eigenvalues t_j of T), define W=log(lambda_i/t_j), M(t)=E exp(tW)=tr rho^{1+t}T^{-t} for t>-1, and at t=-1 use the support projector. The identities 1/p=1-s/p and q/p=1+sq/p make (4)
\[
 R^2\le M(-s/p)M(sq/p)^{1/q}.\tag{5}
\]
Taking T=D, pinching gives rho<=mD and tr D=1. Hence M(1)=tr rho^2 D^{-1}<=m, M(-1)=tr Pi_rho D<=1. Log convexity gives M(-s/p)<=M(-sq/p)^{1/q}. The sharp scalar symmetrisation inequality of the preceding theorem with t=sq/p=s/(1-s)<=1 now proves (1).

## 2. Optimal predictor and a uniform approximation lemma

Use the real Hilbert inner product <K,L>_rho=Re tr rho KL on self-adjoint matrices modulo its null seminorm. On the block-diagonal subspace it is positive definite because D>0 there, and the norm is ||B||_{2,D}^2=tr D B^2. Put K=log rho-log D. The orthogonal projection B_* of K to this subspace satisfies
\[
 (D B_*+B_*D)/2=J:=E(\rho\log\rho)-D\log D. \tag{6}
\]
This follows by testing every block-diagonal self-adjoint B and using the bimodule property of E. The projection of log rho itself is log D+B_*.

The following approximation is the important uniform step: for any eta>0 there exist constants K_0,L_0,C depending only on m,eta, such that for every rho and E there is a self-adjoint block-diagonal B with
\[
 \|B-B_*\|_{2,D}^2\le\eta,\quad
 \|B\|_\infty\le K_0,\quad
 C^{-1}D\le T:=\exp(\log D+B)\le CD. \tag{7}
\]
No dimension or condition-number restriction is imposed.

First, the relative spectral law for T=D used in (5) has E exp(W)<=m and E exp(-W)<=1. Its second moment is tr rho K^2 (expand both squares using the eigenbases of rho,D). Since w^2<=e^w+e^{-w}-2, this is <=m-1. Thus ||B_*||_{2,D}^2<=m-1.

### 2.1. Uniform integrability of the optimal predictor

For any block-diagonal orthogonal projection P, put d=tr DP. The Hilbert--Schmidt-valued analytic function
\[
 F(z)=P D^z\rho^{1/2-z}
\]
uses powers of rho on its support, zero elsewhere. At Re z=0 its HS norm is sqrt(d): D^{it}P D^{-it} is block-diagonal and tr rho against it equals tr D against it. At Re z=1/2 its norm is at most sqrt(d), since the imaginary power of rho on its support is a contraction. At Re z=-1/2 its norm is at most sqrt(m), by ||D^{-1/2}rho^{1/2}||_infty<=sqrt(m) and ||rho^{1/2}||_2=1. The three-lines theorem (apply scalar HS duality) shows that on the circle |z|=1/4, ||F(z)||_2<=m^{1/4}d^{1/4}. Cauchy's derivative estimate therefore yields
\[
 \|P K \rho^{1/2}\|_2\le4m^{1/4}d^{1/4}. \tag{8}
\]
If d=0 then P=0 on the retained support and the assertion is trivial.

Take P=1_{|B_*|>K_0}. It is block-diagonal, d<= (m-1)/K_0^2. Projection orthogonality against the self-adjoint B_*P gives
\[
 \|B_*P\|_{2,D}^2=\Re\operatorname{tr}\rho K B_*P
 \le\|P K\rho^{1/2}\|_2\|B_*P\rho^{1/2}\|_2.
\]
Thus spectral clipping of B_* to [-K_0,K_0], denoted B_c, satisfies
\[
 \|B_c-B_*\|_{2,D}^2\le16\sqrt{m(m-1)}/K_0. \tag{9}
\]
This avoids the unjustified assumption that B_* is uniformly operator bounded.

### 2.2. Uniform control of distant modular frequencies

The block matrix [[rho,rho K],[K rho,K rho K]] is PSD. Apply the block pinching E to each of its four entries (complete positivity). Its top right entry is J, so the Schur complement gives J D^{-1}J<=E(K rho K). Write C_0=D^{-1/2}JD^{-1/2}; hence
\[
 \|C_0\|_{2,D}^2=\operatorname{tr}J D^{-1}J\le m-1.
\]
In a block-respecting eigenbasis of D with positive eigenvalues d_i, the solution of (6) is
\[
 (B_*)_{ij}=\operatorname{sech}((\log d_i-\log d_j)/2)(C_0)_{ij}.
 \tag{10}
\]
For L>0 define the Schur multiplier S_L by the kernel f_L(t)=max(1-|t|/L,0) applied to t=log d_i-log d_j. This kernel is positive definite: its entries are Gram inner products of normalized indicators of length-L intervals translated by log d_i. Thus S_L is a unital completely positive map, operator-norm contractive; it is also a contraction in ||.||_{2,D} by its entrywise multipliers of modulus <=1. Since |1-f_L(t)|<=|t|/L and |t|sech(t/2)<=4/e,
\[
 \|S_L(B_*)-B_*\|_{2,D}^2\le16(m-1)/(e^2 L^2).
 \tag{11}
\]
Set B=S_L(B_c). It is self-adjoint block-diagonal, ||B||_infty<=K_0, and B_{ij}=0 if |log d_i-log d_j|>L. From (9),(11) the squared distance to B_* is <=32 sqrt(m(m-1))/K_0 +32(m-1)/(e^2 L^2). Choose fixed K_0,L sufficiently large for eta.

### 2.3. Exponentiating the predictor without losing relative order

A bounded additive perturbation of log D alone would NOT imply a uniform relative order bound on its exponential. The preceding modular frequency cutoff is needed. It gives
\[
 \|D^t B D^{-t}\|_\infty\le K_0 e^{L|t|},\quad t\in\mathbb R. \tag{12}
\]
For t>=0, consider G(z)=exp(-Lz)D^zBD^{-z}; on Re z=0 the norm is <=K_0, and on every vertical line Re z>=0 its entries, hence its norm, are bounded by a fixed finite (possibly dimension-dependent) constant independent of Re z, by the frequency support. Apply three-lines on [0,R], then let R->infinity. This proves (12) on the positive half-line, and the negative half-line follows by reversing the signs. The final bound is dimension independent.

Let H_0=log D+B and A(t)=exp(tH_0)D^{-t}. Then A'=A D^t B D^{-t}, A(0)=I, and (A^{-1})'=-D^t B D^{-t}A^{-1}. Gronwall with (12) bounds the norms of A(1/2) and its inverse by exp(K_0 integral_0^{1/2} exp(Lt)dt). Since A(1/2)*A(1/2)=D^{-1/2}exp(H_0)D^{-1/2}, (7) follows for C=exp(2K_0 integral_0^{1/2} exp(Lt)dt). This completes the uniform approximation lemma.

## 3. Upper direction of the exact limit

For the T constructed in (7), the relative spectral law W (rho,T) has M(1)<=Cm and M(-1)<=C, by rho<=mD and C^{-1}D<=T<=CD. For |t|<=1/2, M and its first three derivatives are uniformly bounded in terms of C,m (use |w|^k e^{tw}<=constant_k(e^w+e^{-w})), and M(t) is uniformly bounded away from zero by Jensen and the first absolute moment. Therefore
\[
 \log M(t)=t\mathbb E W+\frac12 t^2\operatorname{Var}W+O_{m,\eta}(|t|^3)
\]
uniformly over all sizes and rho. Apply (5): the mean terms cancel exactly, giving
\[
 \log R\le \frac{s^2(1+q)}{4p^2}\operatorname{Var}W+O_{m,\eta}(s^3).
\]
Also Var W<=E W^2=tr rho(log rho-H_0)^2<=2Phi_E(rho)+eta, by orthogonal projection and (7). Thus the limsup of log c/s^2 is <=Gamma_m+eta/2, since p,q->1. Let eta->0. This proof applies even to varying, highly singular, growing-rank extremizing sequences. It is not a fixed-dimension Taylor argument.

## 4. Lower direction of the exact limit

Take a fixed positive definite trace-one rho. Let B_0=log D+B_* be the best predictor of log rho, K_0'=log rho-B_0, H=rho K_0'+K_0' rho. By (6), E(H)=0 and tr H=0. For sufficiently small s, Y_s=rho+sH is positive definite and E(Y_s)=E(rho). Use the Gram realization in Section 1.

Let L_s=(rho^{1/2}Y_s rho^{1/2})^{1/2}=rho+sL+s^2 M+O(s^3). In the eigenbasis of rho, differentiation of the squared relation gives
\[
 L_{ij}=\sqrt{\lambda_i\lambda_j}H_{ij}/(\lambda_i+\lambda_j),\quad
 \rho M+M\rho=-L^2.
\]
Thus tr L=tr H/2=0 and tr M=-(1/4)sum_{i,j}|H_{ij}|^2/(lambda_i+lambda_j), using symmetry in i,j. Expand tr L_s^{1+s} by writing it as tr L_s+s tr L_s log L_s+(s^2/2)tr L_s(log L_s)^2+O(s^3), and subtract tr rho^{1+s}. The differential of tr Z log Z is tr (I+log Z)dZ, so
\[
 \log\frac{\|L_s\|_{1+s}}{\|\rho\|_{1+s}}
 =s^2\left(\tfrac12\operatorname{tr}H\log\rho-
 \tfrac14\sum_{ij}|H_{ij}|^2/(\lambda_i+\lambda_j)\right)+O_\rho(s^3).
\]
Both tr H log rho and the displayed sum equal tr H K_0'=2 tr rho(K_0')^2: the first because E(H)=0, the second because H_ij=(lambda_i+lambda_j)(K_0')_ij. Hence the coefficient equals Phi_E(rho). This proves the lower limit >=sup Phi over positive definite rho.

To include singular rho, first restrict to the support of D blockwise; rho vanishes on its complement. Then D>0 and rho can be approximated by (rho+epsilon I)/tr(rho+epsilon I). In fixed dimension, rho log rho and rho(log rho)^2 extend continuously to zero eigenvalues. The predictor solves the invertible Sylvester equation (6) (or the same equation with E(rho log rho) for B_0), hence Phi is continuous at the singular rho on this support. So the two suprema coincide. This proves (3). Formula (1) gives Gamma_m<=a_m^2/2.

## 5. Strict growth of the variational coefficient under a one-coordinate extension

Work temporarily with any fixed positive definite X, not necessarily trace one. Interpret Phi(X) by normalizing the trace, equivalently
\[
 2\Phi(X)\operatorname{tr}X
 =\operatorname{tr}X(\log X)^2
   - 2\!\!\sum_{i,j\ {\rm in\ same\ block}}\frac{|[E(X\log X)]_{ij}|^2}{d_i+d_j}, \tag{13}
\]
in a block-respecting eigenbasis of D=E(X). The formula follows from the predictor Sylvester equation and orthogonal projection; adding a scalar to log X is absorbed by the block-diagonal predictor.

Choose a new coordinate in one of the m blocks, a fixed nonzero vector v supported in other blocks, and d>v*X^{-1}v. Put delta=d-v*X^{-1}v>0 and
\[
 X_\epsilon=\begin{pmatrix}X&\sqrt\epsilon\,v\\\sqrt\epsilon\,v^*&\epsilon d\end{pmatrix}.
\]
It is positive definite by the Schur complement, its pinching is diag(D,epsilon d), and tr X_epsilon=tr X+epsilon d. The unique small eigenvalue l satisfies
l=epsilon[d-v*(X-lI)^{-1}v]=epsilon delta+O(epsilon^2);
its normalized eigenvector is proportional to (-sqrt(epsilon)(X-lI)^{-1}v,1). The contributions of all old, positive eigenvalues to the functions X_epsilon log X_epsilon and tr X_epsilon(log X_epsilon)^2 are analytic in t=sqrt epsilon near 0 by spectral calculus on the separated positive cluster. Conjugation by diag(I,-1) sends t to -t: old-old and new-new entries have even expansions, old-new entries odd. Thus old-old entries differ by O(epsilon), new-new entry is O(epsilon), old-new entries O(sqrt epsilon). These claims do not require simple old eigenvalues.

The small eigenvalue contribution to tr X_epsilon(log X_epsilon)^2 is epsilon delta log^2 epsilon+O(epsilon |log epsilon|). Its contribution to X_epsilon log X_epsilon has new-new entry epsilon delta log epsilon+O(epsilon), old-old entries O(epsilon^2 |log epsilon|), old-new entries O(epsilon^{3/2}|log epsilon|). Insert into (13): old-old terms of the predictor sum change by O(epsilon), old-new terms contribute O(epsilon) (the denominator has a fixed old d_i>0), and the new-new term is epsilon delta^2/d log^2 epsilon+O(epsilon |log epsilon|). Consequently
\[
 \Phi(X_\epsilon)-\Phi(X)=
 \frac{\epsilon\delta(1-\delta/d)\log^2\epsilon}{2\operatorname{tr}X}
   +O_X(\epsilon|\log\epsilon|).
\]
Since 0<delta<d, this is strictly positive for all sufficiently small epsilon. The construction is real whenever X,v are real.

For the optimal rank-one lower family of the preceding theorem, take m one-dimensional blocks and X=Q^T diag(x,1,...,1)Q/(x+m-1), with Q first row all 1/sqrt(m), x the maximizing V_m ratio. Its pinching is I/m and the pinching of X log X is constant diagonal; hence its optimal predictor is scalar and Phi(X)=V_m/2. Enlarge one block by one coordinate as above. The result is a fixed (m+1)-dimensional positive definite Gram matrix with Phi>V_m/2, so the leading coefficient of the unrestricted constant is strictly larger for every m. The external strict-growth theorem for interior p alone did not establish this leading-order gap.

## 6. Reproducible concrete two-summand gap

Use the real positive definite trace-one matrix
\[
 X=10^{-4}\begin{pmatrix}4984&4124&149\\4124&4985&0\\149&0&31\end{pmatrix}
\]
with block sizes 1,2. Its diagonal blocks are diagonal already. The exact [Fraction-only certificate](../sims/variance_certificate.py) isolates its three eigenvalues by rational sign bisection, encloses the spectral projectors via the Lagrange product, and bounds logs with the rational atanh series and geometric tail. It evaluates (13) with interval arithmetic. The same script encloses the unique rank-one maximizing x solving (x-1)log x=2(x+1). The certified comparisons are Phi(X)>2223/10000, V_2/2<2197/10000, and gap>26/10000. Approximate values 0.2223221871378689 and 0.2196144199453226 are only displayed for intuition.

[Float64 diagnostic](../sims/variance_diagnostic.py) checks 50 complex random Gram realizations, lower second-order expansions and strict-growth extensions. All pass. The analytic theorem does not depend on these tests.

## 7. Remaining obligations

The exact fixed-m variational value Gamma_m is unresolved; (3) reduces the endpoint problem to a static conditional-variance optimization. For m=2 the certified lower 0.2223 is better than the rank-one 0.2196; the bound arcosh(sqrt2)^2/2 is about 0.3884. Preliminary numerical optimization (not a proof) gives about 0.2258 by larger block Gram matrices, suggesting a nontrivial infinite-size extremum.

No external claim of the variational coefficient theorem, its uniform approximation argument or its leading-order gap was located in the scoped searches; [prior literature and scope](pinching-near-one-agent7.md#5-status-sources-and-follow-up) remain as recorded. Independent A/B review and external priority assessment are required. No original-problem count increment.
