# Sharp trace-endpoint coefficient for nondegenerate common-core tangent triples

**Candidate theorem (Agent 7, 2026-11-30).** This is a restricted higher-rank theorem, not an unrestricted solution. It permits growing rank and ambient dimension. It identifies the same sharp coefficient \(2/3\) as in the rank-one theorem, by a matrix-valued extension of the two-dimensional index-space cancellation argument. Independent review and novelty assessment pending.

## 1. Statement

Write \(p=1+\delta\), \(L=\log(1/\delta)\), and let \(N_p=\sum_i\|A_i\|_p-\|\sum_i A_i\|_p\), \(D_p=\sum_{i<j}(\|A_i\|_p+\|A_j\|_p-\|A_i+A_j\|_p)\), for three matrices. Consider any sequence \(\delta\downarrow0,\ \varepsilon\downarrow0\) of triples of the following form:
\[
 A_i=a_i U_i R V_i^*,\qquad
 U_i=\binom{I_r}{\varepsilon X_i}(I_r+\varepsilon^2 X_i^*X_i)^{-1/2},\qquad
 V_i=\binom{I_r}{\varepsilon Y_i}(I_r+\varepsilon^2 Y_i^*Y_i)^{-1/2}.
\]
The common core \(R\) is positive definite with trace 1. Uniformly along the sequence, suppose
\[
 a_i\ge a_0>0,\quad\sum_i a_i=1,\quad
 m I_r\le rR\le M I_r,\quad
 \max_i\{\|X_i\|_{\rm op},\|Y_i\|_{\rm op}\}\le B,
\]
where \(m,M,B,a_0\) are fixed positive constants. The row dimensions of \(X_i\) and \(Y_i\) can be different; all \(X_i\) have a common row dimension, and likewise all \(Y_i\). All dimensions, \(R\), weights and tangents can depend on the sequence.

For a nonempty index subset \(J\), set \(w_J=\sum_{i\in J}a_i\), and define weighted means \(\bar X_J=w_J^{-1}\sum_{i\in J}a_i X_i\), \(\bar Y_J\) analogously. Put
\[
 V_{X,J}=\sum_{i\in J}a_i(X_i-\bar X_J)^*(X_i-\bar X_J),
 \quad V_{Y,J}=\sum_{i\in J}a_i(Y_i-\bar Y_J)^*(Y_i-\bar Y_J),
\]
\[
 T_J=\sum_{i\in J}a_i(X_i-\bar X_J)R(Y_i-\bar Y_J)^*,
 \qquad h_J=\tfrac12\operatorname{tr}R(V_{X,J}+V_{Y,J})-\|T_J\|_1.
\]
Write \(h=h_{\{1,2,3\}}\). Always \(h_J\ge0\), by factorization and Hilbert-Schmidt Cauchy-Schwarz. Assume the leading cancellation is nondegenerate, \(h\ge\nu>0\) uniformly. Then
\[
 \boxed{\limsup_{\delta\downarrow0}\delta L\,N_p/D_p\le 2/3.}
\]
The ratio is considered only when \(D_p>0\); if \(D_p=0\) then \(N_p=0\). The coefficient is attained by explicit triples in this class, including tensor products with arbitrary common cores satisfying the stated bounds.

## 2. Uniform singular-value asymptotics

All big-O constants below depend only on the four bounds in the statement, not on rank, ambient dimensions or the sequence. Each \(U_i,V_i\) is an isometry, so \(\|A_i\|_p=a_i\|R\|_p\). For \(J\), let \(S_J=\sum_{i\in J} A_i\), let \(L_J\) be the sum of its largest \(r\) singular values, and let \(\tau_J\) be the sum of all remaining singular values (zeros appended when necessary).

We claim
\[
 L_J=w_J-\frac{\varepsilon^2}{2}\operatorname{tr}R(V_{X,J}+V_{Y,J})+O(\varepsilon^3),\qquad
 \tau_J=\varepsilon^2\|T_J\|_1+O(\varepsilon^3). \tag{1}
\]
The largest \(r\) singular values differ from those of \(w_J R\) by \(O(\varepsilon^2/r)\) each; remaining singular values are at most \(C\varepsilon^2/r\). Indeed, put \(Z_X=\left(\begin{smallmatrix}0&-\bar X_J^*\\\bar X_J&0\end{smallmatrix}\right)\), and analogously \(Z_Y\). Multiplying \(S_J\) on the left by \(\exp(-\varepsilon Z_X)\) and on the right by \(\exp(\varepsilon Z_Y)\) preserves singular values. The transformed \(U_i\) has top block \(I+\varepsilon^2 C_i+O_{\rm op}(\varepsilon^4)\) and bottom block \(\varepsilon(X_i-\bar X_J)+O_{\rm op}(\varepsilon^3)\), where
\[
 C_i=-\tfrac12 X_i^*X_i+\bar X_J^*X_i-\tfrac12\bar X_J^*\bar X_J,\qquad
 \sum_{i\in J}a_i C_i=-V_{X,J}/2.
\]
The expansion follows by convergent power series, uniformly for the bounded operator norms. The analogous right-frame expansion gives transformed \(S_J\) blocks
\[
 \begin{pmatrix}
 w_J R-\frac{\varepsilon^2}{2}(V_{X,J}R+RV_{Y,J})+O_{\rm op}(\varepsilon^4/r)
 &O_{\rm op}(\varepsilon^3/r)\\
 O_{\rm op}(\varepsilon^3/r)&\varepsilon^2 T_J+O_{\rm op}(\varepsilon^4/r)
 \end{pmatrix}.
\]
All bottom ranges are contained in the spans of at most three \(r\)-column matrices. This follows also for the unitary exponentials since their generators preserve these spans plus the top space. Thus we may work in row and column spaces of dimension at most \(4r\). Off-diagonal errors have trace norm \(O(\varepsilon^3)\). Weyl singular-value perturbation and the spectral gap of \(w_JR\) prove the claimed individual singular-value bounds and the tail formula.

For the top trace formula, if \(P>0\) and \(B_0\) is any square perturbation then
\[
 0\le \|P+B_0\|_1-\operatorname{tr}P-\Re\operatorname{tr}B_0
 \le \frac{\|B_0\|_F^2}{2\lambda_{\min}(P)}.
\]
The lower bound tests the identity unitary in the trace norm variational formula. For any unitary \(Q\), the loss on \(P\) is \(\operatorname{tr}P-\Re\operatorname{tr}(Q^*P)=\frac12\|(I-Q)P^{1/2}\|_F^2\); the gain on \(B_0\) is at most \(\|I-Q\|_F\|B_0\|_F\). Maximization proves the upper bound. Apply with \(P=w_JR\) and \(B_0=O_{\rm op}(\varepsilon^2/r)\), whose Frobenius norm is \(O(\varepsilon^2/\sqrt r)\), then account for the \(O(\varepsilon^3)\) error. This proves (1).

In particular, writing \(e_J=w_J-\|S_J\|_1\) for the trace deficit,
\[
 e_J=\varepsilon^2 h_J+O(\varepsilon^3). \tag{2}
\]

## 3. Uniform control of the \(p\)-deficit

Normalize all \(p\)-deficits by multiplying by \(r^{1-1/p}\); this does not change their ratio. Denote the normalized subset deficit by \(d_J\). If \(\sigma_k\) are the singular values of \(S_J\), put \(l_J=(r^{-1}\sum_{k\le r}(r\sigma_k)^p)^{1/p}\), and \(L_\varepsilon=\log(1/\varepsilon^2)\). The normalized sum of input norms minus \(l_J\) is
\[
 w_J-L_J+O(\delta\varepsilon^2).
\]
To see this, compare the top normalized singular-value vector \((r\sigma_k)\) with the eigenvalue vector of \(rw_J R\); both stay in a fixed compact interval inside \((0,\infty)\), differing coordinatewise by \(O(\varepsilon^2)\). The gradient of \(x\mapsto(r^{-1}\sum x_k^p)^{1/p}\) differs from the gradient of \(r^{-1}\sum x_k\) by \(O(\delta/r)\) in each coordinate, by its explicit formula. Integrate along the line segment.

The full normalized output norm is \((l_J^p+r^{p-1}\sum_{k>r}\sigma_k^p)^{1/p}\). Concavity of the \(1/p\) power bounds it by \(l_J+p^{-1}l_J^{-\delta}r^{p-1}\sum_{k>r}\sigma_k^p\). Since \(r\sigma_k\le C\varepsilon^2\) for the tail and \(l_J\) stays bounded away from zero,
\[
 d_J\ge e_J+(1-\exp[-\delta L_\varepsilon+C\delta])\tau_J-C\delta\varepsilon^2. \tag{3}
\]
For sufficiently small \(\varepsilon\) the coefficient of \(\tau_J\) is nonnegative. Also \(d_J\le w_J-L_J+C\delta\varepsilon^2=O(\varepsilon^2)\).

If additionally \(\delta L_\varepsilon\to0\), then
\[
 d_J=\varepsilon^2 h_J+o(\varepsilon^2) \tag{4}
\]
uniformly. Indeed \(z_k=r\sigma_k/\varepsilon^2\in[0,C]\) in the tail, with at most \(3r\) nonzero entries. Uniform convergence \(z^{1+\delta}\to z\) on this compact interval and \(\varepsilon^{2\delta}\to1\) imply \(r^{p-1}\sum_{k>r}\sigma_k^p=\tau_J+o(\varepsilon^2)\). Taylor expand the \(1/p\) power at \(l_J^p\), bounded away from zero, to obtain (4) from (2).

## 4. A nondegenerate cancellation forces \(\varepsilon^2=O(\delta L)\)

We recall two elementary Gram facts. For rectangular factors \(P,Q\) with the same number of columns,
\[
 \tfrac12(\|P\|_F^2+\|Q\|_F^2)-\|PQ^*\|_1=\tfrac12 b(P^*P,Q^*Q)^2,
\]
where \(b(C,D)^2=\operatorname{tr}C+\operatorname{tr}D-2\|\sqrt C\sqrt D\|_1\) is the Bures squared distance. By polar decomposition, \(b\) is the minimum Frobenius distance between factors after unitary alignment and zero padding. Hence
\[
 \|P^*P-Q^*Q\|_1\le(\|P\|_F+\|Q\|_F)b(P^*P,Q^*Q).
 \tag{5}
\]
Conversely \(b(C,D)^2\le\|\sqrt C-\sqrt D\|_F^2\le\|C-D\|_1\). For the second inequality let \(Z=\sqrt C-\sqrt D\); using its sign as a trace norm test gives \(\|C-D\|_1\ge\operatorname{tr}|Z|(\sqrt C+\sqrt D)\ge\operatorname{tr} Z^2\). The last step holds in the eigenbasis of \(Z\) by positivity of both square roots.

Let \(G,H\) be the Grams of the block rows \([\sqrt{a_i}U_iR^{1/2}]\), \([\sqrt{a_i}V_iR^{1/2}]\). Their diagonal blocks agree. For each pair, the corresponding \(2r\)-by-\(2r\) principal block Gram discrepancy has trace norm at most \(2\sqrt{2w_J e_J}\) by (5); here the trace deficit is exactly half the squared Bures distance. Since the full discrepancy is the sum of the three zero-extended pair discrepancies,
\[
 \|G-H\|_1\le C\sqrt{E},\qquad E=\sum_{i<j}e_{\{i,j\}}. \tag{6}
\]
Let \(P_0=(I_3-ww^*)\otimes I_r\), where \(w=(\sqrt{a_1},\sqrt{a_2},\sqrt{a_3})^\top\). Write \(\mathsf X=[\sqrt{a_i}(X_i-\bar X)R^{1/2}]\), and \(\mathsf Y\) analogously, with full-triple means. Expand
\[
 U_i^*U_j=I+\varepsilon^2(X_i^*X_j-X_i^*X_i/2-X_j^*X_j/2)+O_{\rm op}(\varepsilon^4).
\]
The constant and one-index terms are killed by compression with \(P_0\) on both sides. As \(\|R\|_{\rm op}\le M/r\), all block error trace norms sum to \(O(\varepsilon^4)\). Thus
\[
 P_0(G-H)P_0=\varepsilon^2(\mathsf X^*\mathsf X-\mathsf Y^*\mathsf Y)+O_1(\varepsilon^4).
\]
The first Gram fact and the reverse bound following (5) imply \(\|\mathsf X^*\mathsf X-\mathsf Y^*\mathsf Y\|_1\ge 2h\ge2\nu\). Together with (6),
\[
 E\ge c_\nu\varepsilon^4 \tag{7}
\]
for all sufficiently small \(\varepsilon\).

Now take any subsequence with \(\delta L N_p/D_p\ge\kappa>0\). By the upper bound on the normalized full deficit, \(\sum d_{\{i,j\}}\le C_\kappa \delta L\varepsilon^2\). Equation (3) gives \(E\le C_\kappa \delta L\varepsilon^2+C\delta\varepsilon^2\), so (7) proves \(\varepsilon^2\le C_{\kappa,\nu}\delta L\) and
\[
 L_\varepsilon\ge L-\log L-O(1). \tag{8}
\]
Equation (2) also gives \(\sum h_{\{i,j\}}=o(1)\). Each term is nonnegative.

## 5. Matrix-valued contrast argument

For a pair put \(k_{ij}=a_i a_j/(a_i+a_j)\),
\[
 P_{ij}=\sqrt{k_{ij}}(X_i-X_j)R^{1/2},\qquad
 Q_{ij}=\sqrt{k_{ij}}(Y_i-Y_j)R^{1/2},\qquad
 \mu_{ij}=\|P_{ij}Q_{ij}^*\|_1.
\]
Then \(\|T_{\{i,j\}}\|_1=\mu_{ij}\), and \(h_{\{i,j\}}=b(P_{ij}^*P_{ij},Q_{ij}^*Q_{ij})^2/2=o(1)\). All these factors have bounded Frobenius norms; (5) gives trace-norm closeness of their Grams, uniformly.

Fix the pair \(i,j\), and choose the real unit vector \(v=(\sqrt{a_j}e_i-\sqrt{a_i}e_j)/\sqrt{a_i+a_j}\) perpendicular to \(w\). Complete \(v\) to a real orthonormal basis \(v,v'\) of \(w^\perp\). The centered block maps annihilate \(w\otimes I_r\). Write \(X_v=\mathsf X(v\otimes I_r)=P_{ij}\) and \(X_{v'}=\mathsf X(v'\otimes I_r)\); analogously \(Y_v,Y_{v'}\). Then
\[
 T_{\{1,2,3\}}=X_vY_v^*+X_{v'}Y_{v'}^*,\quad
 X_v^*X_v+X_{v'}^*X_{v'}=\sum_{k<l}(a_k+a_l)P_{kl}^*P_{kl},
\]
the second equality being the weighted variance identity (expand, using \(\sum a_i=1\)). The same holds for \(Y\). Hence \(\|X_{v'}^*X_{v'}-Y_{v'}^*Y_{v'}\|_1=o(1)\), and its Bures squared distance is \(o(1)\) by the reverse Gram bound. It follows that
\[
 h=\|X_vY_v^*\|_1+\|X_{v'}Y_{v'}^*\|_1
       -\|X_vY_v^*+X_{v'}Y_{v'}^*\|_1+o(1)
   \le 2\mu_{ij}+o(1).
\]
The inequality is the reverse trace-norm triangle inequality. Since this works for each pair,
\[
 \sum_{i<j}\mu_{ij}\ge 3h/2-o(1)\ge 3\nu/2-o(1). \tag{9}
\]

## 6. Conclusion and matching construction

On the subsequence used in Section 4, \(\sum d_{\{i,j\}}/\varepsilon^2=O(\delta L)=o(1)\). Equations (1), (3), and (9) then force \(\delta L_\varepsilon\to0\); otherwise the nonnegative tail coefficient in (3) stays bounded away from zero on a further subsequence. In this limit that coefficient equals \((1+o(1))\delta L_\varepsilon\), as \(L_\varepsilon\to\infty\). Equations (1) and (3), and \(e_J\ge0\), give
\[
 \sum d_{\{i,j\}}\ge (1-o(1))\delta L_\varepsilon\varepsilon^2
                      \sum\mu_{ij}.
\]
Here \(O(\delta\varepsilon^2)\) is negligible by (9). Equation (4) gives \(d_{\{1,2,3\}}=\varepsilon^2(h+o(1))\), and (8)–(9) yield the upper coefficient \(2/3+o(1)\). Since every subsequence on which the scaled ratio stays positive satisfies this upper bound, the claimed limsup follows. A zero denominator implies zero numerator by the strict convexity of Schatten \(p\) for \(p>1\) (or equality in the pair triangle inequalities).

For sharpness let \(\omega=\exp(2\pi i/3)\), \(a_j=1/3\), \(X_j=\omega^j I_r,\ Y_j=\bar\omega^j I_r\), \(j=0,1,2\), and \(\varepsilon^2=\delta\). These are tensor products of two-dimensional rank-one triples with \(R\), so the ratio equals the rank-one ratio by multiplicativity of Schatten norms. The full sum is the block diagonal with top block \(R/(1+\varepsilon^2)\) and zero bottom block; \(h=1\), \(\mu_{ij}=1/2\). For completeness, with \(a=1/3\) and \(\alpha=(1+\varepsilon^2\omega)/(1+\varepsilon^2)\) or its conjugate, each pair of rank-one summands has trace norm \(2a\sqrt{1-(\Im\alpha)^2}\), hence trace deficit \(O(\varepsilon^4)\). This formula follows by adding the squared Frobenius norm \(2a^2+2a^2\Re(\alpha^2)\) to twice the product of its two singular values, which is \(a^2(1-|\alpha|^2)\). The small singular value is \(\varepsilon^2/2+O(\varepsilon^4)\), since the product is \(3a^2\varepsilon^2/(1+\varepsilon^2)^2\) and the large singular value tends to \(2a\) with \(O(\varepsilon^2)\) error. At \(\varepsilon^2=\delta\), expansion of the \(p\)-norm of these two singular values gives pair deficit \((1/2+o(1))\delta^2 L\): the trace deficit is \(O(\delta^2)\), and the loss on the small singular value is \((1+o(1))\delta L\) times that value. The full deficit is \((1+o(1))\delta\) in the rank-one case. This gives the limit \(2/3\).

## 7. Scope and remaining work

The sharpness proof applies to arbitrary allowed \(R\), and the upper bound allows growing rank and ambient dimensions. This is genuinely a higher-rank local result: the \(X_i,Y_i\) can be noncommuting rectangular maps with arbitrary bounded operator norm. It is not a classification of all nearly aligned triples. The common bounded-condition-number core, comparable weights, and nondegeneracy \(h\ge\nu\) are substantial hypotheses. Removing the latter would require relative, rather than absolute, expansion errors. Removing the common-core and alignment hypotheses would require a structural reduction of extremizing triples or a different argument. The general upper coefficient remains the best established candidate bound in the problem README; no unrestricted improvement is claimed here.
