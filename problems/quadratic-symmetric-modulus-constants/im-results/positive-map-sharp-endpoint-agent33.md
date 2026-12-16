# Quadratic symmetric modulus: sharp operator endpoint and dimension-free Schatten bounds

Agent 33, 2026-12-01. Partial solution of Teng Zhang, *Operator symmetric moduli and sharp triangle inequalities*, [arXiv:2603.01046v1](https://arxiv.org/html/2603.01046v1), Problem 1.18, Theorem 8.3 (JLMS 114 (2026), e70672, DOI 10.1112/jlms.70672). Independent reviews and external priority assessment remain pending.

## Statement and results

For complex square matrices define $Q(A)=((A^*A+AA^*)/2)^{1/2}$ and let $c_p(m,n)$ be the least constant in
$$\left\|Q\left(\sum_{i=1}^m A_i\right)\right\|_p\le c_p(m,n)\left\|\sum_{i=1}^m Q(A_i)\right\|_p.$$
All norms here are Schatten norms, including the operator norm at $p=\infty$. Zhang's Theorem 8.3 gives $c_1=1$, $c_2\le\sqrt{(1+\sqrt{\min(m,2n)})/2}$, $c_\infty\le\sqrt{\min(m,2n)}$ and a dimension-dependent bound for general $p$. (The same paper's Theorem 1.16 or Remark 7.5 already implies $c_2=1$, because $\|Q(A)\|_2=\|A\|_2$; we do not claim priority for this endpoint.)

**Theorem.** For every $m,n$ and $1\le p\le\infty$,
$$1\le c_p(m,n)\le 2^{|1/4-1/(2p)|}.$$
Moreover $c_1=c_2=1$. If $m\ge2,n\ge4$, then
$$c_\infty(m,n)=2^{1/4},\qquad c_p(m,n)>1\quad(2<p<\infty).$$
The exact finite-$p$ constants and the dimensions two and three at the operator endpoint are not settled here. Zero summands may be adjoined. For $m=1$ or $n=1$, all constants are 1.

The upper bound is a consequence of a more general lemma for sums of tuples of Hermitian matrices; its factor depends only on the tuple length, never on the number of summands or dimension.

## 1. Positive-map lemma

For a fixed $r\ge1$, let $H_{ij}=H_{ij}^*$ for $1\le i\le m,1\le j\le r$. Write
$$D_i=(\sum_j H_{ij}^2)^{1/2},\quad D=\sum_i D_i,\quad S_j=\sum_i H_{ij},\quad E=(\sum_j S_j^2)^{1/2}.$$
Then there is a completely positive map $\Psi$ on the support of $D$, self-adjoint for the Hilbert--Schmidt inner product, such that
$$E^2=D^{1/2}\Psi(D)D^{1/2},\qquad
\|\Psi\|_{2\to2}\le1,\qquad
0\le \Psi(I)\le\sqrt r I.$$
Consequently
$$\|E\|_p\le r^{|1/4-1/(2p)|}\|D\|_p \quad (1\le p\le\infty). \tag{1}$$

**Proof.** Restrict all matrices to the support of $D$; if $D=0$ the assertion is trivial. On the support $\mathcal H_i$ of each nonzero $D_i$, put $T_{ij}=D_i^{-1/2}H_{ij}D_i^{-1/2}$. These are Hermitian: a vector in $\ker D_i$ is killed by every $H_{ij}$, since $\sum_j\|H_{ij}x\|^2=\|D_ix\|^2$. Thus the restriction loses no contribution. We have
$$\sum_j T_{ij}D_i T_{ij}=D_i^{-1/2}(\sum_jH_{ij}^2)D_i^{-1/2}=D_i.$$
On $\mathcal K=\bigoplus_i\mathcal H_i$ let $T_j=\bigoplus_i T_{ij}$, $D_0=\bigoplus_i D_i>0$ and
$$\Phi(X)=\sum_j T_jXT_j.$$
This map is completely positive, Hilbert--Schmidt self-adjoint, and $\Phi(D_0)=D_0$. Its Hilbert--Schmidt operator norm is at most 1. Indeed, any Hermitian $X$ satisfies $-aD_0\le X\le aD_0$ for some finite $a$. Positivity and the fixed point show that all $\Phi^k(X)$ remain in this bounded order interval. Since $\Phi$ is self-adjoint, its eigenvalues are real; any eigenvector with eigenvalue of absolute value greater than one could be replaced by a nonzero Hermitian real or imaginary part, contradicting bounded powers. The spectral theorem now gives the norm claim.

Define the isometry $V:\operatorname{supp}D\to\mathcal K$ by
$$Vx=(D_i^{1/2}D^{-1/2}x)_i,$$
where each component is naturally supported on $\mathcal H_i$. Indeed $V^*V=I$. Set $C_j=V^*T_jV$ and $\Psi(X)=\sum_j C_jXC_j=V^*\Phi(VXV^*)V$. Compression and isometric embedding both contract Hilbert--Schmidt norm; hence $\|\Psi\|_{2\to2}\le1$. Also $S_j=D^{1/2}C_jD^{1/2}$, yielding the asserted identity for $E^2$.

For a unit vector $x$, put $P_x=xx^*$. The positive matrix $\Psi(P_x)$ has rank at most $r$ and Hilbert--Schmidt norm at most $\|P_x\|_2=1$. Cauchy--Schwarz on its nonzero eigenvalues gives
$$\langle x,\Psi(I)x\rangle=\operatorname{tr}\Psi(P_x)\le \sqrt r\,\|\Psi(P_x)\|_2\le\sqrt r.$$
Thus $\Psi(I)\le\sqrt r I$. The operator-norm bound $\|\Psi\|_{\infty\to\infty}\le\sqrt r$ follows for arbitrary complex matrices by the row factorization $\Psi(X)=[C_1\ \cdots\ C_r](I_r\otimes X)[C_1\ \cdots\ C_r]^*$; self-adjointness gives the same bound on the trace-norm operator norm. Schatten-space interpolation with the Hilbert--Schmidt bound gives
$$\|\Psi\|_{p\to p}\le r^{|1/2-1/p|}.$$
Finally $E$ has the singular values of $\Psi(D)^{1/2}D^{1/2}$, because their squared right moduli agree. Schatten Hölder (with exponents $2p,2p$ and also at infinity) yields
$$\|E\|_p\le\|\Psi(D)^{1/2}\|_{2p}\|D^{1/2}\|_{2p}
=\sqrt{\|\Psi(D)\|_p\|D\|_p}\le r^{|1/4-1/(2p)|}\|D\|_p.$$
This establishes (1), with no invertibility assumption on the initial matrices. QED.

Taking $r=2$, $H_{i1}=\Re A_i,H_{i2}=\Im A_i$ gives $D_i=Q(A_i)$ and the claimed upper bound. The $p=2$ inequality is exact, with equality already for positive summands. At $p=1$, the ordinary trace-norm triangle inequality for the rectangular stacks $\binom{H_{i1}}{H_{i2}}$ gives the better exact bound 1. The constant 1 is always a lower bound (one nonzero summand).

## 2. Exact four-dimensional extremizer

Let $x,x',y,z$ be an orthonormal basis of $\mathbb R^4$, let $1/2\le t\le1$, and put $w_\pm=\sqrt t\,x\pm\sqrt{1-t}\,x'$. Define Hermitian (real symmetric) matrices
$$H_\pm=(yw_\pm^*+w_\pm y^*)/\sqrt2,\qquad K_\pm=(zw_\pm^*+w_\pm z^*)/\sqrt2,\qquad A_\pm=H_\pm+iK_\pm.$$
Writing $P_v=vv^*$ for unit $v$, direct multiplication using orthogonality gives
$$H_\pm^2+K_\pm^2=P_{w_\pm}+(P_y+P_z)/2,\qquad Q(A_\pm)=P_{w_\pm}+(P_y+P_z)/\sqrt2.$$
Therefore the denominator matrix is diagonal in the stated basis with spectrum
$$D=\operatorname{diag}(2t,2(1-t),\sqrt2,\sqrt2).$$
Since $w_++w_-=2\sqrt t\,x$, the numerator matrix has spectrum
$$E=\operatorname{diag}(2\sqrt t,0,\sqrt{2t},\sqrt{2t}).$$
At $t=1/\sqrt2$, $\|D\|_\infty=\sqrt2$, $\|E\|_\infty=2^{3/4}$, so the ratio equals $2^{1/4}$, exactly the general upper bound. Padding by zero matrices or zero blocks proves sharpness for every $m\ge2,n\ge4$.

For every finite $p$, the same family supplies the explicit lower bound
$$c_p(m,n)\ge \max_{1/2\le t\le1}\left(\frac{(2^p+2^{1+p/2})t^{p/2}}{2^p(t^p+(1-t)^p)+2^{1+p/2}}\right)^{1/p} \quad(m\ge2,n\ge4). \tag{2}$$
For $p>2$ the logarithmic derivative of this ratio at $t=1$ from the left is $1/2-2^p/(2^p+2^{1+p/2})<0$. The ratio equals 1 at $t=1$, so some $t<1$ gives a strict violation of constant one for **every** $p>2$ (not just some large exponents).

## 3. Reproduction and remaining work

The companion [symbolic check](../sims/check-four-dimensional-agent33.py) checks the square-root matrix identities for 12 exact radical/rational parameters (including the operator extremizer). It passed under Python/SymPy on 2026-12-01. The positive-map theorem is analytic, not a numerical inference or a Lean-checked theorem. No full solution to Problem 1.18 is claimed.

Scoped discovery check 2026-12-01: Zhang's original Problem 1.18 and Theorem 8.3 explicitly leave this norm constant question partially answered. [Bourin--Lee, arXiv:2606.29188](https://arxiv.org/abs/2606.29188) treats the hybrid ordinary modulus on the left and quadratic symmetric modulus on the right, and the separately rotated unitary-orbit triangle inequality; neither is this fixed-sum denominator. [Zhang, arXiv:2602.01463v3](https://arxiv.org/abs/2602.01463v3) treats unitary-orbit triangle inequalities. A focused search for the quadratic symmetric modulus, Problem 1.18, sharp Schatten constants and the factor $2^{1/4}$ found no direct solution of this endpoint. This is a bounded novelty check, not proof of external priority. The arithmetic symmetric modulus problem (1.17) and the ordinary modulus problem (1.14) are distinct.

Next: exact $c_\infty$ in dimensions 2 and 3, the finite $p>2$ gap between (1) and (2), and whether $c_p=1$ throughout $1<p<2$. The positive-map compression identity is a useful starting point. The endpoint construction requires four complex dimensions but uses only real symmetric Cartesian components. Complex $2\times2$ numerical experiments suggest a nontrivial operator constant near $3/(2\sqrt2)$; this is exploratory, not a theorem.
