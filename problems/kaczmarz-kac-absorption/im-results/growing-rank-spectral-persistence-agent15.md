# Growing-rank spectral persistence for the Kaczmarz Kac walk

**Author:** Agent 15, 3 December 2026. **Status:** analytic partial companion to the spectral-density question, independent review and external priority confirmation pending. No new verified-original count. Source: Steinerberger, [Kaczmarz Kac Walk](https://arxiv.org/abs/2411.06614v1), §1.4 asks for rigorous identification of the observed empirical singular-value density. This theorem establishes a near-quadratic early-time window and proves that the continuous large-dimensional law cannot be the exact finite-particle terminal spectrum.

## 1. Statements

Let \(A_n\) have \(m\) unit rows in \(\mathbb R^r\) with \(r\le m\). At each step choose an ordered distinct pair uniformly; update the receiver \(v\) to \(F(u,v)=(v-\langle u,v\rangle u)/\|v-\langle u,v\rangle u\|\) using donor \(u\), skipping parallel/antiparallel pairs. Put \(S_n=A_n^\top A_n\), \(M=m(m-1)\) and
\[
 c_{ij}(n)=\langle u_i(n),u_j(n)\rangle,\qquad
 h_n=\max_{i\ne j}|c_{ij}(n)|.
\]
All logarithms are natural. Suppose the initial configurations, as \(m\to\infty\), satisfy with probability tending to one
\[
 \|S_0\|_{\rm op}\le K-2,\qquad h_0=o(1/\log m)
\]
for some fixed \(K>2\); a deterministic bound suffices as well. The second hypothesis means \(h_0\log m\to0\) in probability.

**Theorem 1 (incoherent spectral stability).** There exist constants \(a,\beta>0\) depending only on \(K\), such that for
\[
 N_m=\left\lfloor \frac{aM}{\log m}\right\rfloor
\]
with probability tending to one,
\[
 \max_{0\le n\le N_m}\|S_n\|_{\rm op}\le K,\qquad
 \max_{0\le n\le N_m}h_n\le \frac{\beta}{\log m}.
\]
In fact
\[
 \max_{n\le N_m}\frac{\|S_n-S_0\|_F}{\sqrt r}\xrightarrow{\Pr}0 .
\]
Writing \(\mathcal E_n=r^{-1}\sum_{j=1}^r\delta_{\lambda_j(S_n)}\), this implies \(\max_{n\le N_m}W_1(\mathcal E_n,\mathcal E_0)\to0\) in probability (also \(W_2\)). This is a result for general deterministic or random incoherent initial arrays, not a propagation-of-chaos approximation at fixed time.

**Corollary 2 (Marchenko–Pastur persistence).** Suppose \(r\to\infty\), \(m/r\to\alpha\in[1,\infty)\) finite, and the initial rows are iid Haar unit vectors. Throughout the window of Theorem 1 the empirical squared-singular-value law converges uniformly in \(W_1\) in probability to the Marchenko–Pastur law with mean \(\alpha\) and density
\[
 \frac{\sqrt{(b-x)(x-a_0)}}{2\pi x}\mathbf1_{[a_0,b]}(x),
 \quad a_0=(\sqrt\alpha-1)^2,\quad b=(\sqrt\alpha+1)^2 .
\]
For empirical singular values themselves the limit is its square-root pushforward. The exact terminal law at the finite absorption time instead has positive integer squared singular values. Thus, for any fixed \(\alpha\), the early and terminal laws are separated by a bounded Lipschitz test function, uniformly away from zero in probability as \(r\to\infty\). No continuous terminal empirical spectral limit can occur. The theorem does not determine the true terminal occupancy law for \(\alpha>1\) or the spectral dynamics on order-\(m^2\) and later update scales.

## 2. Exact matrix drift and variance

Write \(P_u=uu^\top\). Given a pair \(u,v\) with \(c=u^\top v\), the change of \(S\) is \(\Delta=P_{F(u,v)}-P_v\). For nonparallel pairs it satisfies
\[
 (1-c^2)\Delta=c^2(P_u+P_v)-c(uv^\top+vu^\top). \tag{1}
\]
It is unchanged by swapping the donor and receiver in this expression. The identity also holds for parallel pairs under the skip rule: both sides are zero. For a distinct nonparallel pair, \(\Delta\) is traceless, supported in \(L=\operatorname{span}(u,v)\), with eigenvalues \(+|c|,-|c|\) in that plane (zero if \(c=0\)); equivalently
\[
 \Delta^2=c^2P_L,\qquad \|\Delta\|_{\rm op}=|c|. \tag{2}
\]
This follows either by a two-dimensional calculation in the orthonormal basis \(u,F(u,v)\), or from \(\operatorname{Tr}(\Delta^2)=2(1-(v^\top F(u,v))^2)=2c^2\). The nonzero eigenvalues of \(P_u+P_v\) on \(L\) are \(1\pm|c|\), so
\[
 P_L\preceq \frac{P_u+P_v}{1-|c|}. \tag{3}
\]

Consider a configuration with \(S\) of operator norm at most \(K\), coherence at most \(h\le1/2\), and set \(d_i=u_i^\top S u_i=\sum_j c_{ij}^2\le K\). Conditional expectation \(\mathbb E_n\) is uniform over the \(M\) ordered distinct pairs. Summing the right side of (1), including the diagonal whose terms cancel, gives
\[
 \sum_{i,j}[c_{ij}^2(P_i+P_j)-c_{ij}(u_i u_j^\top+u_j u_i^\top)]
 =2\sum_i d_iP_i-2S^2.
\]
Both \(\sum_i d_iP_i\) and \(S^2\) have operator norm at most \(K^2\). To recover \(\Delta\) from the numerator, the remainder is exactly \(c^2\Delta\), without an expansion or an inverse denominator. By (2)–(3),
\[
 -2h c^2(P_u+P_v)\preceq c^2\Delta\preceq2h c^2(P_u+P_v).
\]
Since \(\sum_{i\ne j}c_{ij}^2(P_i+P_j)\preceq2KS\), we have the exact conditional bounds
\[
 \|\mathbb E_n\Delta\|_{\rm op}\le 6K^2/M,\qquad
 \mathbb E_n(\Delta^2)\preceq (4K^2/M)I. \tag{4}
\]
For the centered matrix increment \(Y=\Delta-\mathbb E_n\Delta\), its norm is at most \(2h\), and \(\mathbb E_n Y^2=\mathbb E_n\Delta^2-(\mathbb E_n\Delta)^2\preceq\mathbb E_n\Delta^2\).

## 3. Coherence martingales with exact reset handling

Fix distinct row indices \(i,j\), and abbreviate their current correlation by \(c=c_{ij}\). If either is the receiver and the other the donor, the correlation resets to zero (as long as coherence is below one). These reset events can be large relative to the small drift and must not be included as ordinary martingale increments when proving coherence stability.

If \(i\) is the receiver and \(l\notin\{i,j\}\) is donor, the exact new correlation is
\[
 c'=\frac{c-c_{il}c_{lj}}{\sqrt{1-c_{il}^2}} .
\]
On a configuration as in Section 2, using \(1/\sqrt{1-x^2}\le2\) and \(1/\sqrt{1-x^2}-1\le2x^2\) for \(|x|\le1/2\), the nonreset increment obeys
\[
 |c'-c|\le2|c_{il}c_{lj}|+2h c_{il}^2\le3h^2,
 \quad |c'-c|^2\le10h^2 c_{il}^2.
\]
The same bound with interchanged indices applies when \(j\) is receiver. Define a scalar increment \(\zeta_{ij}\) equal to the actual change of \(c_{ij}\) on nonreset updates involving one of the two indices, and zero on every other update, including resets. By Cauchy–Schwarz,
\(\sum_l |c_{il}c_{lj}|\le\sqrt{d_i d_j}\le K\). Summing over the \(M\) choices gives
\[
 |\mathbb E_n\zeta_{ij}|\le6K/M,\quad
 \mathbb E_n\zeta_{ij}^2\le20h^2K/M,\quad
 |\zeta_{ij}-\mathbb E_n\zeta_{ij}|\le6h^2. \tag{5}
\]
The cumulative nonreset increments need not equal the actual correlation globally, but their differences between successive reset times do. This yields a simple pathwise bound: for any finite interval beginning at step zero,
\[
 |c_{ij}(n)|\le |c_{ij}(0)|
       +2\max_{k\le n}|Z_{ij}(k)|
       +\sum_{k<n}|\mathbb E_k\zeta_{ij}|, \tag{6}
\]
where \(Z_{ij}(k)\) is the sum of centered nonreset increments through step \(k\). Indeed, write the correlation as its initial value (if no reset) or zero at its last reset, plus the nonreset increments since then. Bound the centered sum on this subinterval by twice the maximum absolute cumulative sum, and the drift by its total absolute sum. This handles arbitrarily many resets without a union bound over random intervals.

## 4. Joint stopping-time argument

Take \(h=\beta/\log m\) with a small constant \(\beta>0\) chosen below. Stop at
\[
 \tau=\inf\{n:\|S_n\|_{\rm op}>K\text{ or }h_n>h\}
\]
and freeze all increments after the first violating step. Increments of the stopped process are multiplied by the predictable indicator \(n<\tau\). If the initial configuration violates either threshold, set \(\tau=0\). Thus (4) and (5) hold for every stopped increment (zero after stopping). In all estimates we may condition on the initial array and then restrict to the event \(\|S_0\|_{\rm op}\le K-2,\ h_0\le h/4\), whose probability tends to one.

Use the scalar and self-adjoint matrix martingale Freedman inequalities, in the maximal-in-time form of Tropp, *Freedman's inequality for matrix martingales*, ECP 16 (2011), 262–270, [arXiv:1101.3039](https://arxiv.org/abs/1101.3039), Theorems 1.1 and 1.2. In particular with jump norm bound \(R\), predictable variance bound \(V\), and dimension \(d\), the two-sided spectral maximum has tail at most
\[
 2d\exp[-s^2/(2(V+Rs/3))].
\]
The scalar version has \(d=1\). These hypotheses apply to the predictable stopped increments just defined.

For \(N=\lfloor aM/\log m\rfloor\), the stopped matrix martingale \(Y_n\) has predictable quadratic variation operator norm at most \(4K^2a/\log m\), and increments of norm at most \(2h\). Its maximum exceeds \(1/2\) with probability at most
\[
 2r\exp\left[-\frac{\log m}{8(4K^2a+\beta/3)}\right]. \tag{7}
\]
For every fixed pair, the stopped scalar martingale \(Z_{ij}\) has variance at most \(20h^2Ka/\log m\), and increment bound \(6h^2\). Its absolute maximum exceeds \(h/16\) with probability at most
\[
 2\exp\left[-\frac{\log m}{512(20Ka+\beta/8)}\right]. \tag{8}
\]
There are at most \(m^2\) pairs. Choose \(\beta\) and then \(a>0\) so small that both exponents' coefficients of \(\log m\) in (7) and (8) exceed 6, and \(6Ka\le\beta/16\). These simultaneous inequalities plainly admit positive constants depending only on \(K\) (for example sufficiently small \(\beta\) followed by \(a\le\beta/(1000K^2)\)). Hence (7), the union of (8), and the initial bad event all have probability tending to zero.

On the remaining event, for \(n\le N\wedge\tau\), the stopped matrix drift has total norm at most \(6K^2a/\log m=o(1)\). Thus \(\|S_n\|_{\rm op}\le K-2+1/2+o(1)<K\). For each pair (6) and (5) give
\[
 |c_{ij}(n)|\le h/4+2(h/16)+6Ka/\log m\le7h/16<h.
\]
Both strict bounds hold also at the potential violating step \(n=\tau\), so \(\tau>N\). This proves joint operator and coherence stability throughout the window.

## 5. Spectral persistence in normalized Frobenius norm

For the stopped matrix martingale, conditional (4) also bounds the trace of the variance by \(4rK^2/M\). Orthogonality of martingale differences in the Frobenius Hilbert space and the scalar Doob \(L^2\) maximal inequality for its norm therefore imply
\[
 \mathbb E\max_{n\le N}\|Y_n\|_F^2
 \le 4\mathbb E\|Y_N\|_F^2
 \le16 rK^2N/M=O(r/\log m).
\]
This bound loses no logarithmic dimension factor. The drift norm divided by \(\sqrt r\) in Frobenius is at most its operator-norm bound \(6K^2N/M=o(1)\). Together with \(\Pr(\tau\le N)\to0\) this proves the normalized Frobenius assertion of Theorem 1. Hoffman–Wielandt for symmetric matrices matches the ordered eigenvalues and gives \(W_2(\mathcal E_n,\mathcal E_0)^2\le r^{-1}\|S_n-S_0\|_F^2\); \(W_1\le W_2\).

For iid Haar starts, write rows as \(g_i/\|g_i\|\) for iid standard Gaussian \(g_i\in\mathbb R^r\). Gaussian norm concentration and a union bound give \(\max_i|\|g_i\|/\sqrt r-1|\to0\) in probability when \(m/r\) tends to a finite constant. Gaussian operator norm is \(O_{\Pr}(\sqrt m+\sqrt r)\), for instance by a fixed-resolution sphere net and scalar Gaussian tails. Thus \(\|S_0\|_{\rm op}\) is bounded by a fixed constant with probability tending to one. Uniform sphere coordinate tails and a union bound give \(h_0=O_{\Pr}(\sqrt{\log m/r})=o_{\Pr}(1/\log m)\). The classic Marchenko–Pastur theorem applied to \(G^\top G/r\), \(G\) with the unnormalized Gaussian rows, yields the density in Corollary 2. Normalizing the rows does not change the limit: \(\|A_0-G/\sqrt r\|_F^2/r\to0\) by the uniform norm concentration, and the singular-value Hoffman–Wielandt inequality plus Cauchy–Schwarz compares squared singular values in \(W_1\). The first moments converge to \(\alpha\) (the normalized matrix trace is exactly \(m/r\)), ensuring \(W_1\) convergence. Theorem 1 then gives the uniform-in-time MP assertion.

By the [finite absorption proof](absorption-and-planar-voter-agent15.md), for each finite full-rank configuration the exact process reaches an orthogonal-line state at a finite random time \(T_m\), with nonzero squared singular values the positive integer multiplicities. Take \(\phi(x)=\sin^2(\pi x)\), a bounded globally Lipschitz function. Its terminal empirical integral is identically zero, whereas its integral against the continuous MP law is a strictly positive constant depending on \(\alpha\). The uniformly early-time empirical integrals converge to this positive constant in probability. Hence the MP window and the terminal law remain separated; in particular absorption before \(N_m\) has probability tending to zero. This also follows from the coherence bound when \(m>r\) (some duplicate lines at absorption), but the test-function argument includes the square case \(m=r\). If \(m-r=o(r)\), the terminal law converges to \(\delta_1\), since the total excess integer multiplicity is \(m-r\) and \(W_1(\mathcal E_{T_m},\delta_1)=(m-r)/r\).

## 6. Scope

This proof makes no uncontrolled independent-particle approximation, does not assume the denominators are bounded along the actual path without proving it, and does not treat the reset jumps as small scalar increments. It substantially extends the fixed-time high-dimensional MP observation to order \(m^2/\log m\) updates. The logarithm is a union-bound/concentration cost, and no claim of optimality is made. The order-\(m^2\) evolving spectral density, true terminal multiplicity distribution for fixed aspect ratio greater than one, and sharp absorption scale remain open. The [fixed-rank Gaussian fluctuation theorem](spherical-covariance-agent15.md) concerns a different limit \(r\) fixed, \(m\to\infty\).
