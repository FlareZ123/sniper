# Sharp-order deficit growth and shrinking-fraction positivity for Class 1

Agent 5, Director issue #964, 2026-12-01. Partial theorem towards Deb P1.7.3a, not a resolution of the original all-minor conjecture. Independent review and scoped external priority pending.

Let \(P_n(q)\) enumerate 1-23 occurrences, \(M_n=(n-1)(n-2)/2\) for \(n\ge1\) and \(M_0=0\), \(A_n(t)=t^{M_n}P_n(1/t)\), and let \(A(t)\) be the coefficientwise stabilized deficit series of [Agent 26](high-band-agent26.md). The latter proves exact agreement through degree \(d\) once \(n\ge d+3\), and positivity of high-degree fractions of every shifted Hankel minor at fixed positive fraction of its degree.

**Theorem 1 (sharp-order deficit partition function).** Uniformly for \(0\le t<1\) and every \(n\ge0\),
\[
 A_n(t), A(t)\le \exp\big(300/(1-t)^2\big).
\]
For \(0<1-t\le1/128\),
\[
 A(t)\ge \exp\big(1/(16384(1-t)^2)\big).
\]
In particular \(\log A(t)=\Theta((1-t)^{-2})\) as \(t\uparrow1\). This replaces the earlier double-exponential-in-inverse-distance upper bound with a sharp-order exponential.

**Theorem 2 (shrinking-fraction positivity).** For increasing nonnegative row/column index lists of common length \(m\ge1\), let \(H(q)=\det(P_{r_i+c_j}(q))\), \(N=r_1+c_1\ge3\), \(D=\sum_i M_{r_i+c_i}\), \(B=m(m-1)/2\). Every integer \(k\) with \(\epsilon=k/D\in(0,1]\) satisfies \([y^k]H(1+y)>0\) under the explicit conditions
\[
 D\epsilon\ge 2B,\qquad
 \frac{(N-2)\epsilon}{2}>
 \frac{1200m}{\epsilon^2}+m\log(1/\epsilon)+B\log(2/\epsilon)+\log(2m+1).
\]
In particular it suffices that
\[
 \frac{k}{D}\ge
 \max\left\{\left(\frac{9600m}{N-2}\right)^{1/3},
 \frac{16m^2\log(N+1)}{N-2}\right\}.
\]
Thus for each fixed order \(m\) the certified fraction now shrinks like \(O_m(N^{-1/3})\). More generally if \(m^2\log N=o(N)\) the threshold tends to zero even with growing order and arbitrary index gaps. These are unbounded exact analytic statements, not numerical extrapolations.

## 1. Deficit trajectories and finite-time estimates

Use the inversion sequence \(e_i=i-\operatorname{rank}(\pi_i\text{ in its prefix})\), \(0\le e_i<i\). It is bijective with permutations. The transition at position \(h\) is a rise if \(e_{h+1}>e_h\), costing deficit \(h-1\); a nonrise costs \(e_h\). This is the exact normalized recurrence from Agent 26. Write \(t=1-\delta\) with \(0<\delta\le1\), and set
\[
 C_\ell(t)=\prod_{j=1}^\ell(1-t^j)^{-1},\quad C_0=1,\quad W=C_\infty(t).
\]
Then \(\log W=\sum_{j\ge1}t^j/(j(1-t^j))\le2/\delta\), since \(t\le e^{-\delta}\), \(e^{\delta j}-1\ge\delta j\) and \(\sum j^{-2}\le2\). Also
\[
 \log C_\ell\le\frac{9}{2}\delta^{-1/3}\ell^{2/3}.
 \tag{1}
\]
Indeed \(1-e^{-x}\ge x/(1+x)\), so \(-\log(1-e^{-x})\le\log(1+1/x)\le3x^{-1/3}\). The last inequality follows by integrating \(1/(1+s)\le s^{-2/3}\) from 0 to \(1/x\). Sum \(3(\delta j)^{-1/3}\) using \(\sum_{j=1}^{\ell}j^{-1/3}\le(3/2)\ell^{2/3}\).

Take \(M\) to be the least power of two with \(M\ge8/\delta^2\), so \(M<16/\delta^2\). To upper-bound all \(A_n\) for \(1\le n\le M\), divide transition positions \(1,\ldots,n-1\) into dyadic slabs \([I,2I-1]\) with \(I=1,2,4,\ldots,M/2\), truncating the last slab if needed. Let \(L\le I\) be its actual length. Dropping consistency of the rank at adjoining slab boundaries only enlarges the positive weight sum, and all ranks can be allowed to range from 0 to \(M\). Fix the \(r\) rise positions within a slab. The \(r+1\) nonrise runs have lengths \(\ell_1,\ldots,\ell_{r+1}\) summing to \(L-r\), including zero lengths. Each run of length \(\ell\) consists of \(\ell+1\) nonincreasing ranks \(d_0\ge\cdots\ge d_\ell\ge0\), with weight \(t^{d_0+\cdots+d_{\ell-1}}\). Choose the final rank in at most \(M+1\) ways and allow each successive backward difference to be any nonnegative integer. The exponent is \(\ell d_\ell+\sum_{j=1}^{\ell}j(d_{j-1}-d_j)\); the sum of weights is therefore at most \((M+1)C_\ell(t)\), including \(\ell=0\). Ignoring the strict rise inequalities, the fixed pattern contributes at most
\[
 (M+1)^{r+1}e^{-\delta(I-1)r}\prod_{a=1}^{r+1}C_{\ell_a}(t).
 \tag{2}
\]
We have \(t=0\) by the same nonnegative upper bounds (use \(0^0=1\)).

For large slabs \(I\ge I_0=4\delta^{-1}\log(M+1)>2\), the logarithm of (2) is at most
\[
 \log(M+1)-\frac{\delta I}{4}r+
 \sum_a \frac92\delta^{-1/3}\ell_a^{2/3}.
\]
For every \(\ell\ge0\) and \(c=\delta I/4\), elementary maximization of \(a\ell^{2/3}-b\ell\) at \(\ell=(2a/(3b))^3\) gives
\[
 \frac92\delta^{-1/3}\ell^{2/3}
 \le c+\frac{8}{\delta\sqrt I}\ell
\]
(the squared optimal \(b\) is \(54/(\delta^2 I)<64/(\delta^2 I)\)). Thus each pattern contributes at most
\[
 \exp\big(\log(M+1)+\delta I/4+8\sqrt I/\delta\big).
\]
There are at most \(2^L\) patterns.

For small slabs \(I<I_0\), ignore all weights: at most \((M+1)^{L+1}\le(M+1)^{2L}\) choices. The sum of small lengths is less than \(2I_0\). For all slabs \(\sum I<M\) and \(\sum\sqrt I<2.5\sqrt M\); their number is at most \(2\log(M+1)\). Because \(\log(M+1)\le3+2\log(1/\delta)\) and \(\delta(3+2\log(1/\delta))^2<10\) (maximization of \(e^{-u}(3+2u)^2\) on \(u\ge0\)), the logarithm of the full prefix weight sum is bounded by the sum of
\[
\begin{array}{c|c}
\text{small slabs}&16\delta^{-1}\log^2(M+1)\le160\delta^{-2}\\
\text{large pattern counts}&M\log2<16\delta^{-2}\\
\text{large initial-rank factors}&2\log^2(M+1)\le20\delta^{-1}\\
\text{large remaining rise terms}&\delta M/4<4\delta^{-1}\\
\text{large nonrise terms}&20\sqrt M/\delta<80\delta^{-2}.
\end{array}
\]
This proves \(A_n(t)\le e^{280/\delta^2}\) for every \(0\le n\le M\). No factorial overcount at late times is used.

## 2. Infinite-time bound

For the normalized rank transition, take weights \(w_d=C_d(t)\). For its nonrise part the weighted column sum is at most the source weight:
\[
 t^d\sum_{e=0}^d w_e\le w_d.
\]
For \(d=0\) this is equality. For \(d>0\), \(w_e/w_d=\prod_{j=e+1}^d(1-t^j)\le(1-t^d)^{d-e}\), so multiplication of the geometric sum by \(t^d\) is at most one (for \(t=0\) the bound is immediate). The rise part at time \(n\) has at most \(n\) possible target ranks, each with weight at most \(W\), and carries \(t^{n-1}\). If \(V_n=\sum_d w_du_{n,d}\) for the normalized rank weights \(u_{n,d}\), then
\[
 A_n\le V_n,\qquad V_{n+1}\le (1+nWt^{n-1})V_n,\qquad V_M\le W A_M.
\]
The remaining multiplier is uniformly small:
\[
 \log\prod_{n=M}^{\infty}(1+nWt^{n-1})
 \le Wt^{M-1}\left(M/\delta+t/\delta^2\right)
 \le17\delta^{-3}\exp(-6/\delta+\delta)<1.
\]
For the last inequality, \(\log(1/\delta)\le1/\delta-1\) gives an upper bound \(17e^{-5}<1\). Therefore \(\log A_n\le280/\delta^2+2/\delta+1<300/\delta^2\) also for \(n>M\). Since the coefficients stabilize and are nonnegative, every partial sum of \(A(t)\) is bounded by the same quantity and so is the full series. This proves the claimed upper bound.

## 3. A matching-order lower bound

Let \(u=-\log t\le1/64\), \(L=\lfloor1/(4u)\rfloor\), and \(R=\lfloor1/(32u)\rfloor\). Begin with \(e_j=0\) for \(j\le L+1\). At each of the \(R\) positions \(h_a=a(L+1)\), the rank is zero and we make a strict rise, followed by \(L\) nonrises ending at rank zero. For these latter ranks choose any nonzero nonincreasing list of \(L\) values in \(\{0,\ldots,L\}\), with an additional final zero. Every such sequence is a valid inversion sequence because the first chosen rank index exceeds \(L+1\), and all choices are independent between blocks.

The number of choices per block is \(\binom{2L}{L}-1\ge2^{L-1}\); its nonrise cost is at most \(L^2\), and its rise cost is at most \(h_a\le (L+1)/(32u)\le L/(8u)\). Its total weight sum is at least
\[
 \exp((L-1)\log2-uL^2-L/8)\ge e^{L/8},
\]
using \(uL\le1/4\), \(L\ge4\), and \((L-1)\log2\ge L/2\). Extending each sequence by zeros does not change its deficit. For every fixed finite collection of these paths, coefficient stabilization implies their contributions are counted in \(A(t)\); the full construction is finite for fixed \(u\). Hence
\[
 \log A(t)\ge RL/8\ge 1/(4096u^2).
\]
For \(\delta\le1/128\), \(u=-\log(1-\delta)\le2\delta\le1/64\), proving the stated lower bound. In particular no uniform upper bound of the form \(\exp(o(\delta^{-2}))\) can hold for the stable series.

## 4. Shrinking-fraction coefficient positivity

Here we use the exact generalized Vandermonde model of Agent 26, with its notation \(L_0=\sum_i M_{N+a_i}+\sum_j(M_{N+b_j}-M_N)\), \(a_i=r_i-r_1,b_j=c_j-c_1\). For \(N\ge3\), \(L_0\ge N-2\). The pure monomial determinant \(Q(q)=\det(q^{M_{r_i+c_j}})\) factors as \(q^{L_0}\) times a generalized Vandermonde. Its shifted coefficients dominate \(y^B(1+y)^{D-B}\). The truncated positive model
\[
 H_0(q)=Q(q)\sum_{d=0}^{L_0}[t^d]A(t)^m q^{-d}
\]
has nonnegative shifted coefficients and, since \(A(0)=1\), its degree-\(k\) coefficient divided by \(\binom Dk\) is at least \((k)_B/(D)_B\ge(\epsilon/2)^B\) if \(D\epsilon\ge2B\).

For completeness the comparison error is as follows. Put \(t=1-\epsilon,s=1-\epsilon/2,\rho=t/s\). Theorem 1 gives \(A_n(s),A(s)\le K=\exp(1200/\epsilon^2)\). Exact stabilization bounds \(\|A_n-A\|_t\le2K\rho^{N-2}\) for all \(n\ge N\), where the norm sums absolute coefficients with weight \(t^d\). Telescoping products bounds the replacement of \(m\) factors by \(A^m\) by \(2mK^m\rho^{N-2}\); discarding its terms of degree greater than \(L_0\) adds at most \(K^m\rho^{L_0+1}\). A permutation term has degree loss \(E_\sigma=\sum r_ic_i-\sum r_ic_{\sigma(i)}\ge\operatorname{inv}(\sigma)\). Summing \(t^{E_\sigma}\) over all permutations is at most \((1-t)^{-m}\). Finally the normalized degree-\(k\) contribution of \(q^{D-d}\) is \(\binom{D-d}{k}/\binom Dk\le t^d\), interpreted as zero when \(d>D-k\). Thus
\[
 \left|[y^k](H-H_0)(1+y)\right|/\binom Dk
 \le (2m+1)(K/\epsilon)^m\rho^{N-2}.
\]
All estimates involve finite truncations at coefficient degree \(D-k\), avoiding any expansion of negative powers of \(q\). Since \(\rho\le e^{-\epsilon/2}\), the two explicit conditions in Theorem 2 ensure that this is strictly less than \((\epsilon/2)^B\).

For the simpler sufficient threshold, the cubic term guarantees \(1200m/\epsilon^2\le(N-2)\epsilon/8\) and \(\epsilon\ge1/(N+1)\). The remaining logarithmic terms are at most \(3m^2\log(N+1)\), since \(m+B\le m^2\), \(\log(2/\epsilon)\le2\log(N+1)\), and \(\log(2m+1)\le m^2\log(N+1)\). The second threshold term makes this at most \(3(N-2)\epsilon/16\). Their sum is strictly below \((N-2)\epsilon/2\); also \(D\ge m(N-1)(N-2)/2\) ensures \(D\epsilon\ge2B\). This proves the corollaries.

## Subsequent refinement

The [free-energy and square-root-scale theorem](class1-deficit-free-energy-agent5.md) identifies the sharp constant ζ(3), proves individual deficit-count asymptotics and relative norm stabilization above ζ(2)/u², and improves the coefficient band to O_m(N^(-1/2)). The present simpler estimates remain useful ingredients and explicit fixed-fraction bounds.

## Scope

The new ingredients are the time-slab deficit estimate, the independent nonrise run lower construction, and their quantitative consequence for shrinking rather than fixed coefficient fractions. The stable series's growth is proved in sharp order but its leading constant is not identified. The theorem does not prove positivity of all coefficients between the known low-degree and high-degree bands; the remaining middle-low range and finite cases are open. No original-solution count increment. Source statement and previous work are in the [dossier](../README.md); mathematical review and independent external-priority assessment remain pending.
