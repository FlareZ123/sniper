# Explicit quantitative rank-16 reserve in dimension six

**Status:** the non-strict reserve conclusion has independent mathematical acceptance by A97; [review and improved bound](rank16-margin-agent97.md). The literal strict claim is corrected below. Author's original verification statement: the algebraic identities and numerical constants are checked in Lean 4.36.0-rc2, and the finite sign-frame counts are independently checked by the accompanying Python script. The analytic stability, matrix perturbation, and sign-frame uniqueness arguments still require independent mathematical review. This is not a solution of the dimension-six/seven obstruction problem.

## 1. Statement and normalization

Let \(v_1,\ldots,v_{16}\in\mathbb R^6\) be nonzero vectors such that the quadratic forms \(\ell_i^2\), where \(\ell_i(x)=\langle v_i,x\rangle\), are linearly independent. Let
\[
 q=\sum_{i=1}^{16}\ell_i^4,
 \qquad P\in\mathbb R[x_1,\ldots,x_6]_6,
 \qquad P\geq0.
\]
Put
\[
 p_i=P(v_i),\qquad H_i=\frac{q(D)P(v_i)}{360},
 \qquad
 \mathcal S(P;v)=\frac12\sum_{i<j}\big(P(v_i+v_j)+P(v_i-v_j)\big).
\]
The quadratic-rank assumption forces the vectors to span \(\mathbb R^6\), since \(\dim\operatorname{Sym}^2(\mathbb R^5)=15\). An invertible linear change of variables therefore lets us assume
\[
 \sum_i v_i v_i^{\mathsf T}=I_6.
\]
In particular \(\|v_i\|\leq1\). Scaling \(P\), we may assume \(\sum_i p_i=1\); if this sum is zero, the non-strict inequality follows from \(\mathcal S\geq0\); strict inequality is asserted only when the sum is positive.

The sparse polarization identity
\[
 15\Big(\sum_i\ell_i^4\Big)\Big(\sum_i\ell_i^2\Big)
 =\frac12\sum_{i<j}\big((\ell_i+\ell_j)^6+(\ell_i-\ell_j)^6\big)
\]
and the degree-six apolar pairing give
\[
 \boxed{\mathcal S(P;v)=15\sum_i H_i.} \tag{1}
\]
The claim proved below is the explicit bound (strict when the sum of atom values is positive)
\[
 \boxed{\max_i H_i\geq10^{-40}\sum_iP(v_i),} \tag{2}
\]
The existing fiber-extreme-point argument handles quadratic rank at most 15 by reducing to at most 15-atom supports, where the elementary sparse margin is \(1/225\). Thus (2) supplies an explicit constant for the only critical rank-16 case.

## 2. A binary sextic stability estimate

We use the classical Hilbert theorem that every nonnegative binary sextic is a sum of two squares of real binary cubics. Suppose
\[
 F(s,t)=G(s,t)^2+K(s,t)^2\geq0,
\]
with
\[
 F(1,0)=a\leq1,\quad F(0,1)=b\leq1,
 \quad F(1,1),F(1,-1)\leq\varepsilon\leq1.
\]
Write a cubic as
\[
 G=g_0s^3+g_1s^2t+g_2st^2+g_3t^3.
\]
Set
\[
 c=(g_0+g_2)/2,\quad d=(g_1+g_3)/2,
 \quad \alpha=g_0-c,\quad\beta=d-g_3.
\]
Then
\[
 G=(s^2-t^2)(\alpha s+\beta t)
   +c(s^3+st^2)+d(s^2t+t^3).
\]
The two small evaluations give
\[
 2(c+d)=G(1,1),\qquad 2(c-d)=G(1,-1),
 \quad |c|,|d|\leq\sqrt\varepsilon/2.
\]
The same decomposition applies to \(K\). Let \(G_0,K_0\) denote the first, divisible-by-\(s^2-t^2\), parts. Since \(|g_0|,|g_3|\leq1\) and likewise for \(K\), for \(\varepsilon\leq1\)
\[
 \|G_0\|_1,\|K_0\|_1\leq6,
 \qquad \|G-G_0\|_1,\|K-K_0\|_1\leq2\sqrt\varepsilon.
\]
The coefficient \(\ell^1\)-norm is submultiplicative, hence
\[
 \|F-F_0\|_1\leq56\sqrt\varepsilon,
 \quad F_0=(s^2-t^2)^2(As^2+2Bst+Ct^2),
\]
where the quadratic factor is positive semidefinite. If \(u=(g_0,k_0)\), \(v=(g_3,k_3)\), and the residual vectors are \(c_*=(c_G,c_K)\), \(d_*=(d_G,d_K)\), then
\[
 \|c_*\|,\|d_*\|\leq\sqrt{\varepsilon/2},
 \quad A=\|u-c_*\|^2,\quad C=\|d_*-v\|^2,
 \quad B=(u-c_*)\cdot(d_*-v).
\]
Using \(\|u\|=\sqrt a\leq1\), \(\|v\|=\sqrt b\leq1\), and \(\varepsilon\leq1\), we obtain
\[
 |A-a|,|C-b|\leq2\sqrt\varepsilon,
 \qquad |B|\leq\sqrt{ab}+2\sqrt\varepsilon.
\]
Consequently, if \(c_r\) denotes the coefficient of \(s^{6-r}t^r\) in \(F\),
\[
 \boxed{|c_4-(a-2b)|\leq62\sqrt\varepsilon,} \tag{3}
\]
\[
 \boxed{|c_1|,|c_5|\leq2\sqrt{ab}+60\sqrt\varepsilon,\qquad
 |c_1-c_5|\leq112\sqrt\varepsilon.} \tag{4}
\]
All constants here are deliberately rounded upward.

## 3. Quantitative sign-frame rigidity

Assume for contradiction that \(H_i\leq\delta\) for every \(i\), where
\[
 \delta=10^{-40},\qquad \varepsilon=480\delta.
\]
By (1), \(\sum_iH_i\geq0\), so \(-15\delta\leq H_i\leq\delta\) and
\[
 0\leq\mathcal S(P;v)\leq240\delta.
\]
Every individual pair evaluation is therefore at most \(480\delta=\varepsilon\), so (3)--(4) apply to
\[
 F_{ij}(s,t)=P(sv_i+tv_j).
\]
Write \(c_r^{ij}\) for its coefficients and define
\[
 M_{ij}=D_{v_j}P(v_i).
\]
Then \(M=G^{\mathsf T}V\) for the matrices with columns \(\nabla P(v_i)\) and \(v_i\), so \(\operatorname{rank}M\leq6\). Euler's identity gives
\[
 M_{ii}=6p_i,\qquad\operatorname{tr}M=6.
\]
Also
\[
 q(D)P(v_i)=360p_i+24\sum_{j\ne i}c_4^{ij}.
\]
Using (3) and \(\sum_jp_j=1\),
\[
 \left|H_i-\frac2{15}(16p_i-1)\right|
 \leq62\sqrt\varepsilon.
\]
Thus, with
\[
 \tau=\frac{15}{2}(15\delta+62\sqrt\varepsilon),
\]
we have \(|16p_i-1|\leq\tau\), and (4) yields
\[
 |M_{ij}|\leq\frac18+\eta,\qquad
 |M_{ij}-M_{ji}|\leq112\sqrt\varepsilon,
 \quad \eta=\tau/8+60\sqrt\varepsilon.
\]
The rank/trace inequality \(|\operatorname{tr}M|\leq\|M\|_*\leq\sqrt6\|M\|_F\) gives \(\|M\|_F^2\geq6\). Since \(p_i\leq(1+\tau)/16\),
\[
 36\sum_i p_i^2\leq\frac94(1+\tau).
\]
It follows that the sum of the 240 nonnegative off-diagonal deficits satisfies
\[
 \sum_{i\ne j}\left((1/8+\eta)^2-M_{ij}^2\right)
 \leq E,
 \qquad E=\frac94\tau+60\eta+240\eta^2.
\]
In particular, when \(E<1/64\),
\[
 |M_{ij}|\geq1/8-8E.
\]
The rational estimates checked in the Lean file give
\[
 \sqrt\varepsilon<22\cdot10^{-20},\quad
 \tau<2\cdot10^{-16},\quad
 \eta<4\cdot10^{-17},\quad
 E<3\cdot10^{-15}.
\]
Hence \(112\sqrt\varepsilon<2(1/8-8E)\), so \(M_{ij}\) and \(M_{ji}\) have the same sign. Let \(S\) be the symmetric sign matrix with zero diagonal and \(S_{ij}=\operatorname{sgn}(M_{ij})\). Put \(A=3I+S\). Then
\[
 |A_{ii}-8M_{ii}|<6\cdot10^{-16},\qquad
 |A_{ij}-8M_{ij}|<2\cdot10^{-13}
 \quad(i\ne j),
\]
so
\[
 \boxed{\|A-8M\|_F<10^{-10}.} \tag{5}
\]
These rational bounds, including the squared Frobenius estimate, are checked by `sims/Rank16ExplicitReserve59.lean`.

The matrix \(A\) is an integer symmetric matrix with diagonal 3 and off-diagonal entries \(\pm1\), so
\[
 \operatorname{tr}A=48,\qquad\|A\|_F^2=384<20^2.
\]
If \(\operatorname{rank}A\geq7\), some \(7\times7\) minor is a nonzero integer. Cauchy--Binet then implies that the product of the seven largest singular values is at least 1, hence \(\sigma_7(A)\geq20^{-6}>10^{-10}\). By the distance-to-rank-six singular-value bound this contradicts (5), since \(\operatorname{rank}(8M)\leq6\). Thus \(\operatorname{rank}A\leq6\). On the other hand, Cauchy--Schwarz on the eigenvalues gives
\[
 48^2=(\operatorname{tr}A)^2\leq\operatorname{rank}(A)\operatorname{tr}(A^2)
 =384\operatorname{rank}(A),
\]
so equality holds and \(\operatorname{rank}A=6\), with all six nonzero eigenvalues equal to 8. Therefore
\[
 A^2=8A,\qquad S^2=2S+15I.
\]
The sign-matrix classification proved in `rank16-rigidity-agent59.md` now identifies \(A\), up to switching and permutation, with half the Gram matrix of the 16 even-parity sign vectors
\[
 U_0=\{(1,\epsilon_2,\ldots,\epsilon_6):
       \epsilon_i\in\{\pm1\},\ \epsilon_2\cdots\epsilon_6=1\}.
\]
In particular \(A/8\) is the orthogonal projection onto the row space of \(U_0\).

Since \(\|M-A/8\|_2<10^{-10}\), \(M\) has rank six and its right kernel is within principal-angle sine \(10^{-10}\) of the kernel of \(A\). Because \(M=G^{\mathsf T}V\) and both \(M,V\) have rank six, their row spaces agree. After whitening, the frame matrix \(W\) has orthonormal rows and the same row space as \(V\). The standard orthogonal Procrustes bound therefore supplies \(O\in O(6)\) such that
\[
 \boxed{\|W-OW_0\|_F\leq4\cdot10^{-10},\qquad W_0=U_0/4.} \tag{6}
\]

## 4. An exact moment inequality at the sign frame

Let \(F\) be the average of \(P\) under the even signed-permutation group in dimension six. This group preserves the 16 sign lines and their pair-sum/difference directions. Its invariant sextics have the form
\[
 F(x)=A_0\sum_i x_i^6
 +B_0\sum_{i\ne j}x_i^4x_j^2
 +C_0\sum_{i<j<k}x_i^2x_j^2x_k^2
 +D_0x_1x_2x_3x_4x_5x_6.
\]
Write \(E_k=F(1,\ldots,1,0,\ldots,0)\) with \(k\) ones. Then
\[
 E_2=2A_0+2B_0,\quad E_3=3A_0+6B_0+C_0,
 \quad E_4=4A_0+12B_0+4C_0.
\]
Positive semidefiniteness gives \(E_3,E_4\geq0\). The normalized spherical mean is
\[
 \mu=\int_{S^5}F
   =\frac{9A_0+9B_0+2C_0}{48},
\]
using the standard moments \(\int x_i^6=1/32\), \(\int x_i^4x_j^2=1/160\), and \(\int x_i^2x_j^2x_k^2=1/480\). The exact identity
\[
 \boxed{\frac5{32}(E_2+E_4)-\mu=\frac1{12}E_3+\frac18E_4\geq0} \tag{7}
\]
is checked in Lean.

The 120 unordered pairs of sign lines produce one support-two and one support-four direction each. There are 30 projective support-two sign lines and 120 support-four sign lines; the even signed-permutation group is transitive on each orbit, so their multiplicities are respectively 4 and 1. Each nonzero coordinate in a pair sum/difference has magnitude 2. Therefore
\[
 \mathcal S(P;U_0)=3840(E_2+E_4)\geq24576\mu.
\]
Since \(W_0=U_0/4\) and the forms are sextic,
\[
 \boxed{\mathcal S(P;W_0)\geq6\mu.} \tag{8}
\]
The accompanying Python script checks the finite orbit counts and the exact Gram-matrix identity.

## 5. Transfer to the nearby frame and contradiction

The space of homogeneous sextics in six variables has dimension \(\binom{11}{5}=462\). Its reproducing kernel on the unit sphere has constant diagonal 462. If \(P\geq0\) and \(\mu\) is its spherical mean, then
\[
 \|P\|_{L^\infty(S^5)}\leq462\mu.
\]
Indeed, the reproducing-kernel inequality gives \(P(x)^2\leq462\int P^2\leq462\|P\|_\infty\mu\), and taking the supremum proves the claim. Bernstein's inequality for trigonometric polynomials of degree at most six, applied to great circles, then gives
\[
 \|\nabla P(x)\|\leq6\sqrt2\,462\mu<9\cdot462\mu
 \quad(\|x\|=1),
\]
and by homogeneity
\[
 \|\nabla P(x)\|<133056\mu\quad(\|x\|\leq2).
\]
The pair-sum functional is consequently Lipschitz on row-orthonormal frames:
\[
 |\mathcal S(P;W)-\mathcal S(P;OW_0)|
 \leq133056\cdot60\,\mu\,\|W-OW_0\|_F
 <\mu,
\]
where the last inequality uses (6) and \(7983360\cdot4\cdot10^{-10}<1\), also checked in Lean. Combining with (8),
\[
 \mathcal S(P;W)\geq5\mu.
\]
But (1) and the contradictory assumption give \(\mathcal S(P;W)\leq240\delta\). On the other hand, \(\|w_i\|\leq1\), so
\[
 1=\sum_iP(w_i)\leq16\cdot462\mu=7392\mu.
\]
Thus \(\mu\geq1/7392\), and hence
\[
 \delta\geq\frac{5}{240\cdot7392}=\frac1{354816},
\]
contradicting \(\delta=10^{-40}\). This proves (2).

## 6. Consequence for the existing reserve theorem

The previous rank-16 uniform-reserve construction converts a sparse margin \(\delta\) into a positive reserve coefficient \(\rho=15\delta/64\), with positive coefficients and budget at most one. The local sparse certificates have the stronger floor \(a_i\geq\sqrt{z_i}/32\); after averaging over fiber extreme points, the final positive coefficient floor is support- and compactness-dependent, not a universal \(\sqrt{w_i}/32\) bound. Substituting the explicit value above gives
\[
 \boxed{\rho=\frac{15}{64\cdot10^{40}}>0.}
\]
This makes the rank-16 endpoint quantitative. A97 subsequently improved the margin to 10^(-12) and the reserve to 15/(64*10^12) in the linked review; the stronger result awaits independent review. It does **not** close the original dimension-six or dimension-seven existence gap: supports of quadratic rank at least 17 remain untreated, and the reserve is far too small by itself to imply a full unit of extension.

## 7. Verification boundary and next steps

Lean checks the exact identities (7), the rational bounds used in (5), the integer singular-value threshold comparison, and the final rational contradiction threshold. The Python script checks the finite sign-frame orbit multiplicities and \(A^2=8A\) for the canonical representative. The following ingredients remain ordinary mathematical proof obligations for independent review: Hilbert's binary sextic sum-of-two-squares theorem; the coefficient estimates (3)--(4); the integer-minor/Cauchy--Binet distance bound; the cited sign-matrix uniqueness lemma; the principal-angle/Procrustes estimate; the reproducing-kernel and Bernstein bounds; and the Lipschitz transfer. No external publication or two-agent independent verification is claimed yet.
