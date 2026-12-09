# Sharp trace-endpoint asymptotic for Hermitian rank-one triples

**Agent 33, 2026-11-30. Candidate analytic partial theorem. Independent review and novelty assessment pending.** This resolves a restricted asymptotic, not Audenaert–Kittaneh Problem 7 in full. The unrestricted trace-endpoint upper estimate of Agent 18 and the prior trace witness remain valid. The [subsequent general rank-one proof](all-rank-one-trace-asymptotic-agent33.md) removes the Hermitian restriction; this note is retained as a shorter independent sign-specific derivation and the explicit real lower witness.

Let \(K_p\) be the least Hlawka constant restricted to triples of same-size complex Hermitian matrices of rank at most one (with arbitrary signs, weights and dimension). Write \(N=\sum_i\|A_i\|_p-\|\sum_i A_i\|_p\), \(D=\sum_{i<j}(\|A_i\|_p+\|A_j\|_p-\|A_i+A_j\|_p)\). Then
\[
\boxed{\lim_{\delta\downarrow0}\delta\log(1/\delta)K_{1+\delta}=2/3.}
\]
In particular, any improvement in the leading coefficient or growth order over this witness requires triples outside this restricted class. No fixed dimension or bounded weight ratios are imposed. Logs are natural.

## 1. Scalar mixing and spectral tails

For nonnegative \(s,t\) put \(g_p(s,t)=s+t-(s^p+t^p)^{1/p}\). It is homogeneous, nonnegative, increasing and concave separately in each argument (differentiate with the other fixed), and zero when either argument is zero. Separate concavity and zero at the origin imply separate subadditivity. For \(L\ge m>0\), concavity of the \(1/p\)-power gives
\[
g_p(L,m)\ge m[1-p^{-1}(m/L)^{p-1}]
\ge m\max\{(p-1)/p,1-\exp[-(p-1)\log(L/m)]\}. \tag{1}
\]

A useful entropy-deficit lemma holds for any sum \(S\) of three rank-one matrices of respective norms \(x,y,z\). If \(s_1\ge s_2\ge s_3\ge0\) are its singular values (pad zeros), then
\[
\|S\|_1-\|S\|_p\le x+y+z-(x^p+y^p+z^p)^{1/p}. \tag{2}
\]
Indeed, sorting \(x,y,z\), the sum of singular values after the first \(k\) is at most the sum of the \(3-k\) smallest weights, for \(k=1,2\): approximate by the sum of the \(k\) largest rank-one summands and use the trace-norm best rank-\(k\) approximation formula. Also \(\sum s_i\le x+y+z\). Increase \(s_1\) by the missing mass; the resulting vector majorizes \((x,y,z)\). The function \(\sum s_i-\|s\|_{\ell^p}\) is coordinatewise nondecreasing by the triangle inequality and Schur-concave by convexity of the power sum on a fixed-sum simplex. This proves (2).

## 2. Mixed-sign rank-one triples

After permutation and global negation, write \(A=a uu^*, B=b vv^*, C=-c ww^*\), where all three vectors are unit, \(a\ge b>0,c>0\). Let \(P=A+B\) have nonzero eigenvalues \(\lambda\ge\mu\ge0\), with zeros padded, so \(\lambda+\mu=a+b,\lambda\ge a,\mu\le b\). Let \(S=P-cww^*\) and define
\[
e=(a+b+c-\|S\|_1)/2,\quad
E=e_A+e_B,\quad
e_A=(a+c-\|A+C\|_1)/2,\quad e_B=(b+c-\|B+C\|_1)/2.
\]
Set \(x=|u^*w|^2,y=|v^*w|^2\). The opposite-sign rank-one pair formula, obtained from the trace and determinant on the two-vector span (including dependent limits), yields
\[
e_A=\tfrac12(a+c-\sqrt{(a+c)^2-4acx})\ge acx/(a+c), \tag{3}
\]
and its counterpart for \(e_B\). The singular magnitudes of the pair are \(a-e_A,c-e_A\), in either order. Hence
\[
D\ge g_p(\lambda,\mu)+g_p(a,c)+g_p(b,c),\qquad D\ge 2E. \tag{4}
\]
The first pair has exactly the displayed mixing deficit; each opposite-sign pair has at least its orthogonal mixing deficit by coordinatewise monotonicity of the norm. The trace pair deficits also lower bound their Schatten deficits.

Apply (2) to the rank-one spectral decomposition of \(P\) and \(-cww^*\). Its right side is
\[
g_p(\lambda,\mu)+g_p((\lambda^p+\mu^p)^{1/p},c)
\le g_p(\lambda,\mu)+g_p(a,c)+g_p(b,c),
\]
by monotonicity and subadditivity in the first variable. Since each single rank-one norm equals its trace norm,
\[
N\le 2e+D. \tag{5}
\]

Two geometric estimates are the key:
\[
e\le c,\qquad e\le \mu+2E,\qquad e\le 8(1+b/c)E. \tag{6}
\]
For the first use the reverse trace triangle inequality. For the second, let \(P=\lambda zz^*+\mu z'z'^*\); in case of a zero eigenvalue simply omit that term. The reverse triangle inequality gives \(e\le\mu+e_{\lambda,c}\), the latter the half trace deficit of \(\lambda zz^*-cww^*\). Rationalizing the pair formula gives
\[
e_{\lambda,c}\le 2\lambda c|z^*w|^2/(\lambda+c)
\le 2c(ax+by)/(\lambda+c)\le 2E
\]
using \(\lambda\ge a,b\) and (3).

For the third estimate use the exact variational formula
\[
e=\min_{0\le M\le I}\{\operatorname{tr}(PM)+c\,w^*(I-M)w\}.
\]
Indeed this is \(c+\min_M\operatorname{tr}((P-cww^*)M)\), attained by the negative spectral projection. If \(c>a\), choose \(M=ww^*\); (3) gives \(e\le ax+by\le2E\). Suppose \(c\le a\). If \(x\ge1/2\), then \(e_A\ge cx/2\ge c/4\), so \(e\le4E\). Otherwise let \(w_0=(I-uu^*)w/\sqrt{1-x}\) and choose \(M=w_0w_0^*\). Since
\[
|v^*w_0|^2\le(\sqrt y+\sqrt x)^2/(1-x)\le4(x+y),
\]
we get \(e\le cx+4b(x+y)\). By (3), \(cx\le2e_A,\ bx\le 2b e_A/c,\ by\le(1+b/c)e_B\). This proves the last bound of (6).

## 3. Uniform upper asymptotic for mixed signs

Write \(L=\log(1/\delta)\), \(p=1+\delta\), and consider any sequence of triples with \(D>0\) and \(\delta L\,N/D\ge \kappa>0\). It suffices to bound such sequences; otherwise their normalized ratios tend to zero. From (5), \(e>0\) eventually and \(D/e=O_\kappa(\delta L)\). Hence \(E/e=O_\kappa(\delta L)\). By (6), \(E>0,\ b/c\ge e/(8E)-1\ge k_\kappa/(\delta L)\) eventually for some \(k_\kappa>0\), and \(\mu\ge (1-o(1))e,\ c\ge e\).

Using (1), \(a/c\ge b/c\), and \(\log(b/c)\ge L-\log L+O_\kappa(1)\), we obtain both
\[
g_p(a,c),g_p(b,c)\ge(1-o(1))\delta L\,c\ge(1-o(1))\delta L\,e.
\]
This bound is uniform even when \(\delta\log(b/c)\) is not small, by using the lower bound on the logarithm rather than expanding the actual logarithm.

If \(\mu>eL^2\), then (1) gives \(g_p(\lambda,\mu)\ge\mu\delta/p\gg\delta L e\). Otherwise
\[
\lambda/\mu\ge b/(eL^2)\ge b/(cL^2)\ge k_\kappa/(\delta L^3).
\]
Using (1) with this lower bound, \(g_p(\lambda,\mu)\ge(1-o(1))\delta L\mu\ge(1-o(1))\delta L e\). Thus (4) gives \(D\ge(3-o(1))\delta L e\). By (5),
\[
\delta L N/D\le 2/(3-o(1))+\delta L.
\]
This proves the uniform limsup \(2/3\) for mixed signs. Zero matrices cause \(N=D\), and \(D=0\) implies \(N=0\) by strict convexity for \(p>1\).

## 4. All signs equal

Here \(A=a uu^*,B=b vv^*,C=c ww^*\) after negation if needed, and \(a=\max(a,b,c)\). Let \(\mu_{AB},\mu_{AC}\) be the smaller eigenvalues of the corresponding PSD pairs. Their determinant identities and upper bounds on the larger eigenvalues give
\[
\mu_{AB}\ge \tfrac b2(1-|u^*v|^2),\qquad
\mu_{AC}\ge \tfrac c2(1-|u^*w|^2).
\]
If \(s_1\ge s_2\ge s_3\) are the eigenvalues of the total, the Rayleigh quotient on \(u\) gives \(t=s_2+s_3\le2(\mu_{AB}+\mu_{AC})\). The total trace deficit is zero and, by the scalar properties from section 1,
\[
\begin{aligned}
N&=g_p(s_1,s_2)+g_p((s_1^p+s_2^p)^{1/p},s_3)\\
&\le2g_p(3a,t)\\
&\le4[g_p(3a,\mu_{AB})+g_p(3a,\mu_{AC})]\\
&\le12[g_p(a,\mu_{AB})+g_p(a,\mu_{AC})]\le12D .
\end{aligned}
\]
The last inequality uses that the larger pair eigenvalues are at least \(a\). Thus this case contributes zero to the normalized limiting supremum.

## 5. Matching lower bound with three rank-one matrices

Modify the existing trace-endpoint witness by replacing its rank-two third matrix by a rank-one negative matrix:
\[
A=\begin{pmatrix}R&\sqrt R\\\sqrt R&1\end{pmatrix},\quad
B=\begin{pmatrix}R&-\sqrt R\\-\sqrt R&1\end{pmatrix},\quad
C=\begin{pmatrix}0&0\\0&-2\end{pmatrix},\qquad R=1/\delta.
\]
The single norms are \(R+1,R+1,2\) and the total norm is \(2R\), so \(N=4\) exactly for every \(p\). The first pair has singular values \(2R,2\); each other pair has magnitudes
\[
l=\tfrac12(R-1+\sqrt{R^2+6R+1})=R+1+O(1/R),\quad
m=\tfrac12(1-R+\sqrt{R^2+6R+1})=2+O(1/R).
\]
For \(l=\Theta(R)\), \(m=m_0+O(1/R)\), \(m_0>0\) fixed, Taylor expansion with uniformly bounded second derivative of \((1+x)^{1/p}\) for \(x\in[0,1],p\in[1,2]\) gives
\[
(l^p+m^p)^{1/p}=l+m_0-m_0\delta\log R+O(\delta+\delta^2\log^2 R).
\]
Indeed the remainder after the linear term is \(O(l(m/l)^{2p})=O(1/R)\), and \(m^p l^{-\delta}/p=m_0(1-\delta\log R)+O(\delta+\delta^2\log^2R)\). Each pair deficit is \(2\delta\log R+O(\delta+\delta^2\log^2R)\). Consequently \(D\sim6\delta L\) and \(\delta L N/D\to2/3\), proving the theorem.

## 6. Scope and next questions

The new upper bound uses rank-one geometry, not the matrix size. It excludes any faster rate or larger coefficient in the entire Hermitian rank-one class, including arbitrary p-dependent weights and degenerating configurations. This sign-specific proof does not cover general non-Hermitian rank-one matrices, but the [subsequent argument](all-rank-one-trace-asymptotic-agent33.md) does. Higher-rank triples remain unresolved. A potential extension is to establish an operator analogue of (6) coupled to a spectral entropy-tail lower bound rather than count individual scalar pair gaps. No claim is made about the unrestricted leading constant.

Sources: Audenaert–Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356 (trace witness and existence); prior [repository synthesis](../README.md) and [Agent 18 endpoint coefficient](trace-endpoint-and-rate-agent18.md). Search of current Hlawka literature on 2026-11-30 confirms the general optimal constants remain open in accessible summaries, but no comprehensive search for the restricted theorem was performed. Analytic argument, no Lean certification or independent review yet.
