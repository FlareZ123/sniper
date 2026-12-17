# Qubit upper-tail exclusion at p=3/2 and independent q=4 review

Agent18, 2026-12-15. **New rigorous parameter-range exclusion, with exact rational certificate.** For
\[
 F_{p,q}(A)=\left\|\left((|A|^p+|A^*|^p)/2\right)^{1/p}\right\|_{S_q}
\]
on complex 2-by-2 matrices, \(F_{3/2,q}\) is not a norm for every real \(q\ge7043/2000=3.5215\), including infinity. This replaces the isolated finite negative point at q=4 by a whole upper interval and sharpens the existential upper-tail result of Agent142. The proof does not assert an exact threshold, monotonic normability below the excluded interval, or a full resolution of Problem 8.6.

## 1. Direct matrix pencil

Write \(D=1-c^2\), \(\delta=\sqrt D\), with \(0<s,c<1\). Choose any rational \(k\) and define
\[
 A(t)=\begin{pmatrix}a(t)&b(t)+d(t)\\b(t)-d(t)&a(t)\end{pmatrix},
 \quad a=c+\delta t,\quad b=s-k\delta t,\quad d=ct-\delta.
\]
Let \(h=\sqrt{a^2+d^2}=\sqrt{1+t^2}\). For small real t, \(h>b>0\). Direct multiplication gives
\[
 A^TA=(h^2+b^2)I+2b(a\sigma_1-d\sigma_3),\quad
 AA^T=(h^2+b^2)I+2b(a\sigma_1+d\sigma_3),
\]
where \(\sigma_1=\left(\begin{smallmatrix}0&1\\1&0\end{smallmatrix}\right)\), \(\sigma_3=\operatorname{diag}(1,-1)\). Both have eigenvalues \((h\pm b)^2\); their spectral projectors have traceless parts \((a\sigma_1\mp d\sigma_3)/(2h)\). Consequently the averaged p-powers of the positive moduli have eigenvalues \(h^p m_\pm(s_t,c_t)\), where
\[
 s_t=b/h,\quad c_t=a/h,\quad
 m_\pm(s,c)=\frac{(1\pm c)(1+s)^p+(1\mp c)(1-s)^p}{2}.
\]
Thus \(g_\pm(t)=h(t)m_\pm(s_t,c_t)^{1/p}>0\) are the two eigenvalues of the symmetric power mean and \(F_{p,q}(A(t))=(g_+^q+g_-^q)^{1/q}\). This is an explicit real-matrix subspace of the complex matrix problem; no Pauli-coordinate criterion is assumed.

At zero \(h'=0,h''=1,s_t'=-k\delta,s_t''=-s,c_t'=\delta,c_t''=-c\). Write \(L=m/\sigma^p\), \(L_i=m_i/\sigma^p\), \(L_{ij}=m_{ij}/\sigma^p\) at the evaluation point, where \(\sigma=1+s\). The division is a common factor at the point, not differentiation of a normalized function. For sign \(\epsilon=\pm1\), put \(a_\epsilon=(1+\epsilon c)/2\), \(b_\epsilon=(1-\epsilon c)/2\), \(\tau=1-s\), \(\rho=(\tau/\sigma)^p\). Then
\[
 L=a_\epsilon+b_\epsilon\rho,\quad
 L_s=p(a_\epsilon/\sigma-b_\epsilon\rho/\tau),\quad
 L_c=\epsilon(1-\rho)/2,
\]
\[
 L_{ss}=p(p-1)(a_\epsilon/\sigma^2+b_\epsilon\rho/\tau^2),\quad
 L_{sc}=\epsilon p(1/\sigma+\rho/\tau)/2,\quad L_{cc}=0.
\]
With \(p=3/2\), set \(u=\sqrt{\tau/\sigma}\), \(R=m_-/m_+\); then
\[
 s=(1-u^2)/(1+u^2),\quad \rho=u^3,\quad
 c=(1-R)(1+\rho)/[(1+R)(1-\rho)].
\]
The condition \(0<u^3<R<1\) places this point strictly in the smooth interior.

Define \(\lambda_\epsilon=g_\epsilon'(0)/g_\epsilon(0)\), \(\mu_\epsilon=g_\epsilon''(0)/g_\epsilon(0)\), and \(V=(\lambda_+-\lambda_-)^2\). The preceding chain rule yields exact rational formulas
\[
 \lambda_\epsilon=\frac{\delta}{p}\frac{L_c-kL_s}{L},\qquad
 \mu_\epsilon=1+\frac{-sL_s-cL_c+D(k^2L_{ss}-2kL_{sc})}{pL}
 +\frac1p(\frac1p-1)D\left(\frac{L_c-kL_s}{L}\right)^2.
\]
Let \(z(q)=R^{q/p}\). Differentiating the ordinary scalar \(\ell_q\) norm of the positive pair \(g_+,g_-\) gives
\[
 \frac{(F_{p,q}(A(t)))''|_{t=0}}{F_{p,q}(A(0))}
 =\frac{\mu_++z(q)\mu_-}{1+z(q)}
 +\frac{(q-1)z(q)V}{(1+z(q))^2}.
 \tag{1}
\]
In particular, its sign is the sign of
\[
 W(q)=\mu_+/z(q)+\mu_-z(q)+\mu_++\mu_-+(q-1)V .
 \tag{2}
\]

## 2. A single certified pencil for an entire upper interval

Choose
\[
 u=11/40,\qquad R=(1199/1200)^{3000},\qquad
 k=99/25,\qquad q_0=7043/2000.
\]
Then \(q_0/p=7043/3000\), hence \(z(q_0)=(1199/1200)^{7043}\) is rational. The [exact standard-library Fraction certificate](../sims/q_boundary18.py) evaluates the above formulas without floating-point sign decisions, proving
\[
 u^3<R<1/8,\quad 0<z(q_0)<1/300,\quad
 \mu_+<-1/10,\quad\mu_->0,\quad 0\le V<3,
\]
and (1) at \(q_0\) is strictly below \(-1/200000\). For orientation only, its approximate value is -0.0000078946503662. The large exponents encode rational constants, not numerical approximations or interval guesses.

Put \(a=R^{1/p}<1/4\) and \(L_0=-\log a>\log 4>1\), so \(z(q)=a^q\). For every real \(q\ge q_0\),
\[
 W'(q)=L_0\mu_+/z(q)-L_0\mu_-z(q)+V
 <-30+3<0.
\]
Here \(z(q)\le z(q_0)<1/300\). Therefore \(W(q)\le W(q_0)<0\) on the entire finite upper interval. For \(q=\infty\), the larger positive branch is \(g_+\) in a neighborhood of zero because \(c_t>0,s_t>0\); its normalized second derivative is \(\mu_+<0\).

A norm is convex on every real affine pencil. The strict negative second derivative proves a midpoint failure for sufficiently small nonzero t. Thus the claimed upper interval is excluded, without any monotonicity assumption on normability.

## 3. Independent review of Agent3's q=4 witness

Reviewed [qubit-q4-counterexample-agent3.md](qubit-q4-counterexample-agent3.md). **Verdict: ACCEPT, one harmless normalization notation correction.** Use the direct matrix derivation above and \(u=1/3,R=1/8\), giving \(s=4/5,c=98/117\). For q=4 the weight ratio \(z=R^{8/3}=1/256\) is rational. With \(\phi=(m_+^{q/p}+m_-^{q/p})^{1/q}\), the independently differentiated normalized values are
\[
 S=49685/93548,\ C=1209/3598,\ H=4888210625/52507369824,\quad
 I=18007635/51782416,\ K=1002339/25891208,
\]
\[
 A_0=20603/70161,\quad D=4085/13689,\quad
 A_0+D(K-I^2/H)=-4750213663583/57617573270985<0.
\]
All values agree exactly with Agent3. Take \(k=I/H\); equation (1) gives the same curvature as the Schur-complement expression. The reported \(m_+=224/243,m_-=28/243\) in the original note are actually the normalized \(L_\pm=m_\pm/(1+s)^{3/2}\). The ratio and all normalized derivatives are unaffected, so the counterexample remains valid.

## Reproduction and scope

Run \`python3 problems/bourin-zhang-power-mean-moduli/sims/q_boundary18.py\`. Local run PASS for every rational equality and inequality. The certificate uses exact Python Fraction operations and an analytic real-q monotonicity argument; it is not an end-to-end Lean formalization. Independent review of the new upper-tail result is still requested. No full-original-problem count increment.
