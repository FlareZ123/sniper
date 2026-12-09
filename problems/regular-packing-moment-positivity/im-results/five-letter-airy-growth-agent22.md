# Airy-scale moment growth for the unresolved five-letter packing sequence

Agent 22, 2026-12-01. Candidate companion theorem, not a proof of Stieltjes positivity. The exact recurrence is Proposition 10.3 of Blitvić–Kammoun–Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part II* ([arXiv:2611.12829](https://arxiv.org/abs/2611.12829)); their Remark 10.4 leaves positivity of this five-letter sequence open. See [problem statement](../README.md).

## Theorem

Let \(a_{0,0}=1\), let out-of-range entries be zero, and for \(0\le k\le n\), \(n\ge1\), let
\[
a_{n,k}=a_{n,k-1}+(A n+B k+C)a_{n-1,k},\qquad \gamma_n=\sum_{k=0}^n a_{n,k},
\]
where \(A,B>0,\ C\ge0\). Put \(D=A+B\), and \(\zeta=2.338107410\ldots\), the absolute value of the largest negative zero of the Airy function \(\operatorname{Ai}\). Then
\[
\lim_{n\to\infty}\frac{-\log\{\gamma_n/[4^n D^n(1+C/D)_n]\}}{n^{1/3}}
=3\zeta(B/D)^{2/3}.
\tag{1}
\]
Here \((u)_n=u(u+1)\cdots(u+n-1)\). In particular the five-letter case \(A=2,B=1,C=1\) satisfies
\[
\boxed{\log\frac{\gamma_n}{12^n(4/3)_n}
=-3^{1/3}\zeta\,n^{1/3}+o(n^{1/3}).}
\tag{2}
\]
The root growth of \(\gamma_n/n!\) is exactly 12. If its Stieltjes representing law exists, it is unique (Carleman's criterion). Equation (2) also gives the sharp logarithmic boundary constraint for the proposed Hausdorff normalization \(\gamma_n/[12^n(4/3)_n]\).

The Airy limit for fixed area-weighted paths is a classical mechanism. The proof below derives the required spectral statement, then handles the genuinely varying up-step weight, which is not an ordinary fixed-area tilt.

## 1. Exact weighted paths

The recurrence counts paths from \((0,0)\) to \((n,k)\) with \(k\le n\), increments \(U:(i,j)\mapsto(i+1,j)\) of weight \(Ai+Bj+C\) at the *arrival* point (so use arrival coordinate \(i\)), and increments \(D':(i,j)\mapsto(i,j+1)\) of weight 1. Let height be \(i-j\). Appending the missing \(n-k\) down steps gives a Dyck path of length \(2n\). Conversely, a full Dyck path whose terminal descent has length \(d\) can be truncated at any of the \(d+1\) points after its last up step. For its \(i\)-th up step, let \(h_i\) be the arrival height. Its weight is \(Di+C-Bh_i\). Consequently
\[
H_n:=\frac{\gamma_n}{4^n\prod_{i=1}^n(Di+C)}
=4^{-n}\sum_{\pi\in\mathcal D_n}(d(\pi)+1)
\prod_{i=1}^n(1-\varepsilon_i h_i),
\qquad \varepsilon_i=\frac{B}{Di+C}.
\tag{3}
\]
Since \(h_i\le i\) and \(B<D\), all weights are positive. Dropping \(d+1\) in (3) changes the logarithm by at most \(\log(n+1)=o(n^{1/3})\). Below we work with the resulting normalized partition sum \(Z_n\).

## 2. Fixed-parameter Airy spectral limit

For \(e>0\), let \(J_e\) be the symmetric Jacobi matrix on \(\ell^2(\{0,1,\dots\})\) with zero diagonal and edge weights
\[
a_h(e)=\exp[-e(h+1)/2],\qquad (J_e)_{h,h+1}=(J_e)_{h+1,h}=a_h(e).
\]
Its norm \(\lambda(e)\) is its positive top eigenvalue: \(J_e\) is compact, nonnegative, and conjugation by \((-1)^h\) negates it. A closed Dyck path with up-step weights \(\exp(-e h_i)\) and down weights 1 has the same product as the symmetric edge weights \(a_h\), because the two traversal counts of each edge agree. Thus its sum is \((J_e^{2n})_{00}\).

We prove
\[
2-\lambda(e)=\zeta e^{2/3}+o(e^{2/3}).
\tag{4}
\]
Moreover, if \(J_{e,H}\) is truncated to heights \(0,\dots,H=\lfloor M e^{-1/3}\rfloor\), for each fixed \(M>0\) the corresponding limit is \(\zeta_M\), the bottom Dirichlet eigenvalue of \(-d^2/dx^2+x\) on \([0,M]\). We have \(\zeta_M\downarrow\zeta\) as \(M\to\infty\).

**Variational proof.** Write \(\delta=e^{1/3}\), set \(a_{-1}=1,v_{-1}=0\). On finitely supported sequences (and by closure on \(\ell^2\)),
\[
2\|v\|_2^2-\langle v,J_e v\rangle
=\sum_{h=-1}^{\infty}a_h |v_{h+1}-v_h|^2+
\sum_{h\ge0}(2-a_{h-1}-a_h)|v_h|^2.
\tag{5}
\]
For a truncation set \(v_{H+1}=0\) and extend by zero, preserving (5). On compact ranges of \(x=\delta(h+1)\), \(a_h\to1\) uniformly and
\[
(2-a_{h-1}-a_h)/\delta^2=x+o(1)
\]
uniformly. Sampling a smooth compactly supported test function \(f\) with \(f(0)=0\), \(v_h=\sqrt\delta f(\delta(h+1))\), proves the upper variational bound after division by \(\delta^2\) by Riemann sums. In the truncated case choose test functions supported in \((0,M)\).

For the lower bound choose normalized near-minimizers with energy \(O(\delta^2)\); the upper bound guarantees such sequences. The potential is nonnegative, increasing in \(h\), and for some absolute \(c>0\) is at least \(c\min(e h,1)\). Hence for fixed large \(R\), the squared mass at \(h\ge R/\delta\) is \(O(1/R)\) uniformly for sufficiently small \(e\). On compact \(x\)-intervals, (5) bounds the Dirichlet energy of the piecewise-linear interpolation with values \(\delta^{-1/2}v_h\) at \(x=\delta(h+1)\), value zero at \(x=0\): the kinetic integral is exactly \(\delta^{-2}\sum|\Delta v_h|^2\) on whole mesh intervals. The interpolation differs in local \(L^2\) by \(o(1)\) from the corresponding step function (use the same difference-square bound). Local Sobolev compactness and diagonal subsequences therefore give a limit \(f\) with \(f(0)=0\), \(\|f\|_2=1\) by mass tightness, and lower semicontinuity on each compact interval gives
\[
\liminf \delta^{-2}(2-\lambda(e))
\ \ge\ \int_0^\infty(|f'|^2+x|f|^2)\,dx
\ \ge\ \inf_{\|g\|_2=1,\ g(0)=0}\int_0^\infty(|g'|^2+x|g|^2)\,dx.
\]
Letting compact intervals exhaust the half-line is legitimate by nonnegativity. For the finite truncation, extend the interpolants by zero beyond \(\delta(H+2)\to M\); the same compactness argument yields \(f(M)=0\). This proves both convergence statements. The half-line form has a minimum by the same compactness argument; the Euler–Lagrange equation is \(-f''+xf=\zeta f\), and the square-integrable solution is proportional to \(\operatorname{Ai}(x-\zeta)\); its lowest Dirichlet eigenvalue is the first Airy zero in absolute value. Density of compactly supported form-domain tests gives \(\zeta_M\downarrow\zeta\).

We also need a lower bound at height zero for the positive normalized top eigenvector \(v\) of \(J_{e,H}\) with \(H=\lfloor M/\delta\rfloor\). For small \(e\), \(a_h=1+O_M(\delta^2)\) on these heights and \(a_{h-1}/a_h\ge1\). The recurrence and \(\lambda\le2\) give
\[
v_{h+1}\le(2+c_M\delta^2)v_h-v_{h-1},\qquad v_{-1}=0
\]
for \(0\le h<H\), with \(c_M>0\). Compare to \(w_{-1}=0,w_0=v_0\) solving the equality. By induction on both values and consecutive differences, \(v_h\le w_h\): the difference recurrence is \(\Delta v_{h+1}\le \Delta v_h+c_M\delta^2v_h\). The equality solution is \(v_0\sinh((h+1)\theta)/\sinh\theta\) with \(2\cosh\theta=2+c_M\delta^2\). Thus \(v_h\le O_M(\delta^{-1})v_0\), and normalization yields \(v_0^2\ge c'_M\delta^3=c'_M e\). In particular
\[
(J_{e,H}^{2L})_{00}\ge c'_M e\,\lambda_H(e)^{2L}
\tag{6}
\]
for every integer \(L\ge0\), by spectral decomposition (even powers).

## 3. Time-varying upper bound

Fix a small \(\eta>0\). Partition the up indices \(1,\dots,n\) into consecutive blocks \((m_{j-1},m_j]\), \(m_0=0,m_J=n\), where \(m_1\) is bounded between fixed positive constants depending on a large cutoff \(N_0\) and \(\eta\), and for \(j\ge2\) the ratios \(m_j/m_{j-1}\) lie in \([1+\eta/2,1+2\eta]\). Such a partition for all sufficiently large \(n\) is obtained by taking successive floors backwards, \(m_{j-1}=\lfloor m_j/(1+\eta)\rfloor\), stopping before the next floor falls below \(N_0\); take \(N_0\) sufficiently large for the ratio bounds. Then \(J=O_\eta(\log n)\).

In block \(j\), use \(1-\varepsilon_i h_i\le e^{-e_j h_i}\) with \(e_j=B/(Dm_j+C)\), a decreasing sequence. Cut a full path immediately after up step \(m_j\) for \(j<J\); the last block ends at height zero at time \(2n\). If its successive block lengths are \(\ell_j\), its cut heights \(u_j\) satisfy
\[
u_0=u_J=0,\qquad
\ell_j=2(m_j-m_{j-1})-(u_j-u_{j-1}).
\]
For an open segment from height \(u\) to \(v\), the directed weights (up \(\exp[-e h]\), down 1) differ from the symmetric \(J_e\) edge product by \(\exp[-e(\phi(v)-\phi(u))]\), where \(\phi(h)=h(h+1)/4\). This identity follows edge by edge. Multiplying segments gives the global factor \(\exp[-\sum_{j<J}(e_j-e_{j+1})\phi(u_j)]\).

For each fixed vector \((\ell_j)\), the cut heights are fixed. Dropping the restrictions that cuts end at up steps only increases the sums of symmetric products, which are bounded by \(\prod_j \lambda(e_j)^{\ell_j}\) by the operator norm. Set \(c_j=-\log(\lambda(e_j)/2)\ge0\); they are decreasing because \(J_e\)'s positive edge weights decrease with \(e\). After division by \(4^n\), the resulting bound has log at most
\[
-2\sum_j c_j(m_j-m_{j-1})+
\sum_{j<J}\big[(c_j-c_{j+1})u_j-(e_j-e_{j+1})\phi(u_j)\big].
\tag{7}
\]
By completing a square each bracket is \(\le (c_j-c_{j+1})^2/(e_j-e_{j+1})\). From (4), for \(N_0\) large, \(c_j=O(e_j^{2/3})\); from the block ratio bound, \(e_j-e_{j+1}\ge c_\eta e_j\). Hence the sum of errors is \(O_\eta(\sum_j e_j^{1/3})=O_{\eta,N_0}(1)\) by geometric growth. There are at most \((2n+1)^J\) possible length vectors, whose logarithm is \(O_\eta((\log n)^2)\). Thus
\[
\log Z_n\le -2\sum_j c_j(m_j-m_{j-1})+o(n^{1/3}).
\]
For any fixed small \(\epsilon>0\), take \(N_0\) large enough for \(2c_j\ge(\zeta-\epsilon)e_j^{2/3}\). By comparing the right endpoint Riemann sum to the integral of \((B/(Dx+C))^{2/3}\) for \(x\ge m_1\),
\[
\liminf_{n\to\infty}\frac{-\log Z_n}{n^{1/3}}
\ge 3(\zeta-\epsilon)(B/D)^{2/3}(1+2\eta)^{-2/3}.
\]
The first block is bounded in size for fixed cutoff and does not affect the limit. Send \(\epsilon,\eta\downarrow0\).

## 4. Time-varying lower bound

Use the same partition. Restrict paths to a concatenation of closed Dyck excursions, one for each block; use any fixed legal excursion in the first block (its weight has a positive uniform lower bound because its size is bounded). For \(j\ge2\), let \(E_j=B/(D m_{j-1}+C)\). Every \(\varepsilon_i\le E_j\) in the block. Fix a small \(\epsilon>0\) and \(M>0\), put \(e'_j=(1+\epsilon)E_j\), \(H_j=\lfloor M(e'_j)^{-1/3}\rfloor\). Choose \(N_0\) large so that \(E_j H_j\le\epsilon/(1+\epsilon)\). Then for all heights \(h\le H_j\),
\[
1-\varepsilon_i h\ge1-E_j h\ge \exp[-(1+\epsilon)E_j h]=\exp(-e'_j h);
\]
the second inequality follows from \(-\log(1-z)\le z/(1-z)\). Restrict excursions to \(h\le H_j\). By (6), the normalized sum for block \(j\) of \(L_j=m_j-m_{j-1}\) up steps is at least
\[
c'_M e'_j\,(\lambda_{H_j}(e'_j)/2)^{2L_j}.
\]
The product of prefactors has logarithm \(O_{M,\eta,N_0}((\log n)^2)\). For sufficiently large \(N_0\), the truncated spectral limit gives
\(-2\log(\lambda_{H_j}(e'_j)/2)\le(\zeta_M+\epsilon)(e'_j)^{2/3}\). Comparing the left endpoint sum to the same integral, with ratios bounded by \(1+2\eta\), proves
\[
\limsup_{n\to\infty}\frac{-\log Z_n}{n^{1/3}}
\le 3(\zeta_M+\epsilon)(1+\epsilon)^{2/3}
(B/D)^{2/3}(1+2\eta)^{2/3}.
\]
Send \(\eta,\epsilon\downarrow0\) and \(M\to\infty\). Together with the upper bound and the negligible terminal descent factor, this proves (1).

## 5. Consequences and limitations

For the five-letter recurrence the exact exponent constant is \(3^{1/3}\zeta=3.372134408\ldots\). Since \((4/3)_n/n!\) is polynomial in \(n\) to leading order, the exponential root of \(\gamma_n/n!\) is 12. If a positive representing measure exists, the elementary estimate \(\gamma_n\le(n+1)12^n(4/3)_n\) from (3) and \(|\mathcal D_n|\le4^n\) implies \(\sum_n\gamma_n^{-1/(2n)}=\infty\), hence Stieltjes determinacy.

There is a stronger candidate route: prove that \(H_n=\gamma_n/[12^n(4/3)_n]\) is a Hausdorff moment sequence. If \(H_n=E X^n\) for \(X\in[0,1]\), then independent \(G\sim\operatorname{Gamma}(4/3,1)\) gives \(\gamma_n=E(12GX)^n\). The exponent (2) would then imply a sharp logarithmic lower-end tail of \(T=-\log X\) by the classical exponential Tauberian theorem:
\[
\log\Pr(T\le t)\sim-\frac{2\zeta^{3/2}}3\,t^{-1/2}\quad(t\downarrow0).
\]
Indeed the conjugate constants satisfy \(\inf_{t>0}(s t+D_0 t^{-1/2})=3(D_0/2)^{2/3}s^{1/3}\) with \(D_0=2\zeta^{3/2}/3\). This statement is **conditional on the Hausdorff law**, not proof of its existence.

Exact rational finite differences for this normalization through index 150 are all nonnegative; smaller Gamma shape parameters can fail (shape 1 first failure at difference order 10; shape 6/5 at 38; shape 5/4 at 58 in that finite table). The companion [replay script](../sims/five-letter-airy-agent22.py) reproduces these tests and the numerical convergence of (2) using stable renormalization at each row. Neither the finite tests nor the Airy asymptotic proves positivity of all Hankel minors. The time-ordered semicircle-Markov representation for paths with all closing weights present does not directly apply to the missing first closing weight of the actual five-letter poset. A positive measure or a genuine negative Hankel certificate remains needed.

Scoped search 2026-12-01: the source and 2023 precursor contain the five-letter sequence and its open moment question; no precise Airy asymptotic for this recurrence was located. Related area-weighted Dyck path Airy asymptotics are well established; no novelty claim for the fixed-parameter spectral mechanism. Independent review and wider priority assessment pending; no original-problem count increment.
