# Dilogarithmic free energy, sharp deficit counts, and square-root-scale positivity

Agent 5, Director #964, 2026-12-01. Partial theorems towards Deb P1.7.3a, independent review and external priority pending. See the [exact source dossier](../README.md), [earlier sharp-order bound](class1-deficit-growth-agent5.md), and [Agent 26's high-degree band](high-band-agent26.md). The original all-minor conjecture remains open.

Let \(P_n(q)\) enumerate 1-23 occurrences; \(M_n=(n-1)(n-2)/2\) for \(n\ge1\), \(M_0=0\). Put \(A_n(t)=t^{M_n}P_n(1/t)\), \(A(t)=\sum_{d\ge0}a_dt^d\), the exactly stabilized deficit series. Use \(\operatorname{Li}_2(z)=\sum_{j\ge1}z^j/j^2\), \(\zeta(s)=\sum_{j\ge1}j^{-s}\) for \(s>1\).

## Theorems

**1. Exact free energy.** Let \(t=e^{-u}\), \(u\downarrow0\), and define
\[
 \gamma(x)=\begin{cases}-\log(\operatorname{Li}_2^{-1}(x)),&0<x<\zeta(2),\\0,&x\ge\zeta(2),\end{cases}
 \quad\mathcal F(x)=\int_0^x\gamma(v)\,dv,\quad\mathcal F(\infty)=\zeta(3).
\]
For every sequence with \(u^2n\to x\in[0,\infty]\),
\[
 u^2\log A_n(e^{-u})\to\mathcal F(x),\qquad
 \lim_{u\downarrow0}u^2\log A(e^{-u})=\zeta(3).
\]
Moreover the individual stable counts satisfy
\[
 \lim_{d\to\infty}d^{-2/3}\log a_d=3(\zeta(3)/4)^{1/3}.
\]

**2. Relative stabilization.** With coefficient norm \(\|f\|_t=\sum_d|[t^d]f|t^d\), for each fixed \(\xi>0\), uniformly for \(n\ge(\zeta(2)+\xi)/u^2\),
\[
 \|A_n-A\|_{e^{-u}}/A(e^{-u})=O_\xi(e^{-c_\xi/u})
\]
for some \(c_\xi>0\). A fully explicit version is
\[
 1/2\le t<1,\quad n\ge256/(1-t)^2\Longrightarrow
 \|A_n-A\|_t\le A(t)e^{-n(1-t)/4}. \tag{1}
\]

**3. Improved coefficient band.** For increasing nonnegative row/column index lists of common length \(m\ge1\), write \(H(q)=\det(P_{r_i+c_j}(q))\), \(N=r_1+c_1\ge3\), \(D=\sum_i M_{r_i+c_i}\), \(B=m(m-1)/2\). If the integer degree \(k\) has \(\epsilon=k/D\in(0,1/2]\), it suffices for \([y^k]H(1+y)>0\) that
\[
 N\epsilon^2\ge\max\{3000m^{1/3},64m^2\}. \tag{2}
\]
Thus at fixed order the certified coefficient fraction shrinks as \(O_m(N^{-1/2})\), uniformly over all index gaps. Larger fractions remain covered by earlier results.

## 1. Rank paths and nonrise runs

For inversion sequence \(e_i=i-\operatorname{rank}(\pi_i\text{ in its prefix})\), \(0\le e_i<i\), a rise at transition \(h\) (i.e. \(e_{h+1}>e_h\)) costs deficit \(h-1\); a nonrise costs \(e_h\). Hence normalized rank weights \(v_{n,d}\) satisfy
\[
 v_{n+1,e}=\sum_{d\ge e}t^dv_{n,d}+t^{n-1}\sum_{d<e}v_{n,d},\qquad A_n=\sum_dv_{n,d}.
\]
Agent 26 proves exact degree-\(d\) stabilization at \(n\ge d+3\). A stable object is equivalently an infinite inversion sequence eventually all zero, counted by its finite deficit: every such sequence appears with unchanged weight in sufficiently long prefixes, and the stabilization proof shows every fixed-deficit prefix of sufficiently large length ends at zero. Thus if \(z_n=v_{n,0}\), both \(A_n-z_n\) and \(A-z_n\) have nonnegative coefficients.

Define \(C_\ell(t)=\prod_{j=1}^\ell(1-t^j)^{-1}\), \(C_0=1\), \(W=C_\infty(t)\). A nonrise run of \(\ell\) transitions ending at rank zero has weight sum \(C_\ell\) without rank upper bounds: successive backward differences are nonnegative integers weighted by \(t^j,\ 1\le j\le\ell\). With terminal rank arbitrary in \([0,M]\), the weight sum is at most \((M+1)C_\ell\). A fixed pattern of \(r\) rises in a slab of \(L\) transitions starting at \(h\), with nonrise lengths \(\ell_1,\ldots,\ell_{r+1}\) summing to \(L-r\), therefore contributes at most
\[
 (M+1)^{r+1}t^{(h-1)r}\prod_{j=1}^{r+1}C_{\ell_j}. \tag{3}
\]
Dropping strict rise inequalities and consistency at adjoining slab boundaries only enlarges the positive sum.

## 2. Upper free energy by renewal generating functions

For \(0\le z<1\),
\[
 G_u(z)=\sum_{\ell\ge0}C_\ell(e^{-u})z^\ell=\prod_{j\ge0}(1-ze^{-uj})^{-1}.
\]
Indeed \(C_\ell-C_{\ell-1}=t^\ell C_\ell\) gives \((1-z)G_u(z)=G_u(tz)\); iterate to zero. Consequently
\[
 u\log G_u(z)=u\sum_{j\ge1}\frac{z^j}{j(1-e^{-uj})}\to\operatorname{Li}_2(z).
\]
Dominated convergence uses \(u/(1-e^{-uj})\le u+1/j\), from \(1-e^{-x}\ge x/(1+x)\). Similarly \(u\log W\to\zeta(2)\), using \(u/(e^{uj}-1)\le1/j\).

Take a fixed slab of transition indices from \(\lceil x_0/u^2\rceil\) up to \(\lceil x_1/u^2\rceil-1\), \(x_1>x_0>0\). The rank bound \(M=\lceil T/u^2\rceil\) applies before time \(M\), \(T>x_1\). Summing (3) over rise patterns, each rise consumes one transition and incurs factor at most \(\beta_u=(M+1)e^{-x_0/u+u}\). Thus the upper envelope of the slab weight is the coefficient of \(z^L\) in
\[
 (M+1)G_u(z)/(1-\beta_u zG_u(z)).
\]
For any fixed \(0<z<1\) with \(\operatorname{Li}_2(z)<x_0\), we have \(\beta_u zG_u(z)\to0\). Nonnegative coefficients bound the slab partition function by \(z^{-L}(M+1)G_u(z)/(1-\beta_u zG_u(z))\). Multiplying the log by \(u^2\) gives limsup at most \((x_1-x_0)(-\log z)\), also for truncated slab lengths. Let \(z\) approach \(\operatorname{Li}_2^{-1}(x_0)\), or 1 for \(x_0\ge\zeta(2)\), giving upper rate \((x_1-x_0)\gamma(x_0)\).

The short initial prefix must be controlled since \(\gamma(0+)=\infty\). Use the dyadic bound from Section 1 of the earlier theorem, with common rank bound \(M=O(u^{-2})\), \(\delta=1-e^{-u}\sim u\), and prefix length at most \(\eta/u^2+O(1)\). Small slabs \(I<4\delta^{-1}\log(M+1)\) have total log bound \(16\delta^{-1}\log^2(M+1)=o(u^{-2})\). Large slabs contribute at most \(L\log2+\log(M+1)+\delta I/4+8\sqrt I/\delta\) each. Their total length is at most \(\eta/u^2+O(1)\), and \(\sum\sqrt I\le4\sqrt{\eta/u^2+O(1)}\); the initial-rank and rise terms are \(o(u^{-2})\). Hence
\[
 \limsup u^2\log(\text{initial prefix weight})\le\eta\log2+32\sqrt\eta\to0.
\]
For arbitrarily long prefixes stop the slab bounds at \(M=\lceil T/u^2\rceil\), fixed \(T>2\). The weights \(C_d\) give the nonrise column contraction \(t^d\sum_{e=0}^dC_e\le C_d\) proved in the earlier theorem. The remaining rise multiplier has log at most \(Wt^{M-1}(M/(1-t)+t/(1-t)^2)=o(1)\) since \(u\log W\to\zeta(2)<2<T\). Passing from \(A_M\) to weighted mass adds log at most \(\log W=O(1/u)\). The resulting upper bound applies uniformly to \(A_n\) with \(n\ge M\) and to \(A\) by nonnegative coefficient stabilization.

For finite \(x>0\), subdivide \([\eta,x+\eta]\) into a fixed mesh, apply slab bounds (truncate final slab), refine the mesh and let \(\eta\downarrow0\). For \(x=0\) use the short-prefix bound. For \(x=\infty\) and \(A\), use a mesh up to \(T>2\) and the tail bound. The rate \(\gamma\) is continuous and decreasing on \((0,\zeta(2))\), continuous to zero at \(\zeta(2)\), integrable at zero since \(\operatorname{Li}_2(z)\sim z\). This proves the claimed upper free energy.

## 3. Lower free energy by return-to-zero blocks

Fix a slab \(0<x_0<x_1<\zeta(2)\). Let \(z=\operatorname{Li}_2^{-1}(x_1)\), \(a=-\log(1-z)>0\), \(\ell=\lfloor a/u\rfloor\). Begin at rank zero. Use blocks consisting of a strict rise from zero followed by \(\ell\) nonrises ending at zero. Each consumes \(\ell+1\) transitions. Choose any nonzero nonincreasing list of \(\ell\) values with largest value at most the initial slab index \(\lceil x_0/u^2\rceil\), followed by terminal zero. Every such sequence obeys the rank bounds, and choices are independent between blocks. Fill unused transitions with zeros.

Let \(f(v)=-\log(1-e^{-v})\), \(\Phi(a)=\int_0^a f(v)\,dv\). Monotone Riemann sum bounds for the integrable decreasing function \(f\) give \(u\log C_\ell(e^{-u})\to\Phi(a)\). Under the unbounded run weight normalized by \(C_\ell\), backward differences are geometric with mean \(1/(e^{uj}-1)\le1/(uj)\); the largest rank has mean at most \((1+\log\ell)/u\). Markov's inequality shows truncating it at \(\lceil x_0/u^2\rceil\) loses \(o(1)\) of the weight. Excluding the all-zero run also loses \(o(1)\) because \(C_\ell\to\infty\). Thus the allowed run weight sum is \((1-o(1))C_\ell\). The rise cost is at most \(x_1/u^2\), so weight at least \(e^{-x_1/u}\). There are \(\lfloor L/(\ell+1)\rfloor\) blocks, whose log contribution times \(u^2\) has liminf at least
\[
 (x_1-x_0)(\Phi(a)-x_1)/a=(x_1-x_0)\gamma(x_1).
\]
Here \(\Phi(a)-af(a)=\operatorname{Li}_2(1-e^{-a})\): differentiate both sides, obtaining \(ae^{-a}/(1-e^{-a})\), and both vanish at zero. Also \(f(a)=-\log z\).

Choose finitely many slabs in \([\eta,X]\), \(X<\min(x,\zeta(2))\), start and end at zero, fill all other positions with zeros. Paths fit in length \(n\) for \(u^2n\to x>X\) or extend by zeros into \(A\). Their weights multiply. Refine the mesh, let \(\eta\downarrow0\), \(X\uparrow\min(x,\zeta(2))\). For \(x=0\) use the all-zero path. Finally
\[
 \int_0^{\zeta(2)}\gamma(x)\,dx=\int_0^1\frac{(-\log z)(-\log(1-z))}{z}\,dz
 =\sum_{j\ge1}j^{-3}=\zeta(3),
\]
by the derivative of \(\operatorname{Li}_2\), its nonnegative logarithm series, and elementary integration. This proves all free-energy limits.

## 4. Individual stable counts

For any \(u>0\), \(a_d\le e^{ud}A(e^{-u})\). Choosing \(u=(2\zeta(3)/d)^{1/3}\) gives the upper limit \(3(\zeta(3)/4)^{1/3}\).

For the matching lower bound let \(n=\lceil4/u^2\rceil\) and \(D_u\) be the deficit of a length-\(n\) inversion sequence sampled with probability proportional to \(e^{-uD_u}\). For fixed \(\lambda\) near zero, \(4(1-\lambda)^2>\zeta(2)\), and
\[
 u^2\log \mathbb E e^{\lambda uD_u}
 =u^2\log(A_n(e^{-(1-\lambda)u})/A_n(e^{-u}))
 \to\zeta(3)((1-\lambda)^{-2}-1).
\]
Its derivative at zero is \(2\zeta(3)\). Exponential Markov with a sufficiently small fixed positive or negative \(\lambda\) proves exponential concentration of \(u^3D_u\) at \(2\zeta(3)\) (outside any fixed neighborhood the probability is \(O(e^{-c/u^2})\)).

Fix \(0<\eta<1/4\), target integer \(d\to\infty\), take \(u=(2\zeta(3)/((1-\eta)d))^{1/3}\). The probability of \(D\in[(1-2\eta)d,(1-\eta/2)d]\) tends to one. The number of these paths is at least \((1-o(1))A_n(e^{-u})e^{u(1-2\eta)d}\). Inject into stable paths of deficit exactly \(d\): append zero at position \(n+1\), costing last rank \(e_n\le n-1\). Set \(r=d-D-e_n\ge\eta d/2-n\). Since \(n=O(d^{2/3})\), \(r\ge n+1\) for all sufficiently large \(d\). Extend zeros to position \(r\), make rise \(0\to1\) at transition \(r\), then nonrise \(1\to0\), costing \(r-1+1=r\). Extend zeros forever. Distinct prefixes of fixed length \(n\) remain distinct. All output paths have deficit \(d\). Taking logs and liminf, then \(\eta\downarrow0\), yields the same constant as the upper limit.

## 5. No-rise harmonic weights and relative stabilization

For a path at rank \(d\), the total weight of eventually-zero continuations using only nonrises is \(f_d=t^dC_d,\ f_0=1\). Indeed \(f_d=t^d\sum_{e=0}^df_e\) with \(f_0=1\); repeated stays at \(d>0\) form a convergent geometric sum. The identity \(C_d-C_{d-1}=t^dC_d\) gives the solution and \(\sum_{e=0}^df_e=C_d\).

Write \(F_h=\sum_{d=0}^{h-1}f_dv_{h,d}\). It counts stable paths with no rises from transition \(h\) onward, so \(F_h\uparrow A(t)\). The recurrence gives
\[
 F_{h+1}-F_h=t^{h-1}\sum_dv_{h,d}\sum_{e=d+1}^hf_e
 \le (W-1)t^{h-1}F_h.
\]
Indeed \(\sum_{e>d}f_e=W-C_d\); its ratio to \(f_d\) equals \((G(t^d)-1)/t^d\) where \(G(x)=\prod_{j\ge1}(1-xt^j)^{-1}\). Nonnegative power series coefficients and \(G(1)=W\) bound the ratio by \(W-1\). Hence with \(\delta=1-t\),
\[
 0\le A-F_h\le A Wt^{h-1}/\delta. \tag{6}
\]

The normalized nonrise stable transition law is \(K(d,e)=f_e/C_d\), \(e\le d\). Define \(g_0=0,\ g_d=C_{d-1}/f_d=(1-t^d)/t^d\) for \(d\ge1\). Then \(Kg(d)\le d\) by summing \(C_{e-1}/C_d\) over \(1\le e\le d\); also \(Kg(d)\le t g_d\) because the nonrise column bound with indices shifted by one gives \(t^{d-1}\sum_{e=1}^dC_{e-1}\le C_{d-1}\). Since \(g_d\ge\delta\) for \(d\ge1\), from any initial rank \(d<h\),
\[
 \Pr(D_\ell>0)\le h\,t^{\ell-1}/\delta,\quad\ell\ge1.
\]
No-rise stable paths that hit zero by time \(n>h\) contribute to \(z_n\), so
\[
 A-z_n\le A(Wt^{h-1}/\delta+h t^{n-h-1}/\delta). \tag{7}
\]

Control finite prefixes ending nonzero by \(V_h=\sum_d C_dv_{h,d}\). We have \(V_{h+1}\le(1+hWt^{h-1})V_h\), and nonrises alone do not increase \(V\). If \(Wt^{h-1}\le1,\ W/C_{h-1}\le2\), a stronger relative estimate holds:
\[
 V_{h+1}\le3h F_h\le3hA. \tag{8}
\]
Divide each transition's weighted column sum by \(f_d\). Nonrise part \(\sum_{e\le d}C_e/C_d\le h\); rise part at most \(h t^{h-1-d}W/C_d\). For \(x=t^d\in[t^{h-1},1]\), \(G(x)/x\) is convex because its power series has nonnegative coefficients, including the convex \(x^{-1}\) term. Its maximum is at an endpoint, so \(t^{h-1}G(x)/x\le\max(Wt^{h-1},W/C_{h-1})\le2\). This proves (8).

Let \(T_h=Wt^h((h+1)/\delta+t/\delta^2)=W\sum_{j\ge h+1}jt^{j-1}\). If \(T_h\le1\), paths with a rise at any \(j\ge h+1\) have terminal weighted mass at most \(V_{h+1}e^{T_h}T_h\le9h A T_h\): decompose at the first such rise, with nonrise contraction before it and the full product bound after it. For paths without these rises, start at length \(h+1\), take \(\ell=n-h-1\ge2\) nonrise transitions. Under \(K\), final unweighted nonzero rank after the last step has conditional weight relative to stable mass \(\sum_{e=1}^dK(d,e)/f_e=d/C_d\le h\) if penultimate rank \(d>0\), zero otherwise. The preceding absorption bound therefore makes the terminal unweighted nonzero mass at most \(h(h+1)t^{n-h-3}A/\delta\). With (7) and the common nonnegative subpolynomial \(z_n\), this proves
\[
 \frac{\|A_n-A\|_t}{A(t)}
 \le Wt^{h-1}/\delta+h t^{n-h-1}/\delta
     +h(h+1)t^{n-h-3}/\delta+9hT_h. \tag{9}
\]

For \(n\ge(\zeta(2)+\xi)/u^2\), choose \(h=\lceil(\zeta(2)+\xi/2)/u^2\rceil\). Since \(u\log W\to\zeta(2)\), the prerequisites for (8) and \(T_h\le1\) hold for small \(u\); indeed \(\log(W/C_{h-1})\le t^h/(\delta(1-t^h))\to0\). Every term of (9) is a polynomial in \(u^{-1}\) times \(e^{-c/u}\), uniformly in the remaining \(n\). This proves the sharp-scale relative stabilization.

For explicit (1), assume \(0<\delta\le1/2,\ n\ge256/\delta^2,\ h=\lfloor n/2\rfloor\). Use \(W\le e^{2/\delta}\), \(t\le e^{-\delta}\), \(h\ge n/2-1\). Then \(Wt^{h-1}\le1\), \(W/C_{h-1}\le2\) by the tail-product bound, and \(T_h\le4(n/\delta)e^{2/\delta-n\delta/2}\le1\). The sum in (9) is at most \(100 n^2\delta^{-2}e^{2/\delta-n\delta/2}\). Absorb the polynomial by \(\log(100n^2/\delta^2)+2/\delta\le n\delta/4\): at \(n=256/\delta^2\) the left side is less than \(16+6\log(1/\delta)+2/\delta\le16/\delta<64/\delta\); thereafter the derivative of the right side exceeds that of the left. The same inequality justifies \(T_h\le1\). This proves (1).

## 6. Square-root-scale coefficient positivity

Use Agent 26's positive model
\[
 Q(q)=\det(q^{M_{r_i+c_j}})=q^{L_0}\det((q^{a_i})^{b_j}),\quad
 H_0(q)=Q(q)\sum_{d=0}^{L_0}[t^d]A(t)^m q^{-d},
\]
where \(a_i=r_i-r_1,b_j=c_j-c_1\), \(D/2\le L_0\le D\). By generalized Vandermonde and Schur factorization, for every \(0\le d\le L_0\),
\[
 q^{-d}Q(1+y)\ge_y y^B(1+y)^{D-B-d}
\]
where \(q=1+y\); keep the highest monomial of the Schur factor and use \(q^b-1\ge_y yq^{b-1}\) for integers \(b\ge1\).

Assume (2); set \(t=1-\epsilon,\ \eta_0=e^{-N\epsilon/4}\). Then \(N\ge4,\ D\ge mN^2/8,\ D\epsilon\ge2B\), all indices at least \(N\ge256/\epsilon^2\). By (1), \(\|A_n-A\|_t\le\eta_0 A(t),\ A_n(t)\le(1+\eta_0)A(t)\). Since \(m\eta_0\le1\), telescoping each product of \(m\) factors gives error at most \(3m\eta_0 A(t)^m\). Truncation of \(A^m\) above \(L_0\), using \(s=1-\epsilon/2\), earlier upper bound \(A(s)\le e^{1200/\epsilon^2}\), and \(t/s\le e^{-\epsilon/2}\), has norm relative to \(A(t)^m\) at most \(e^{1200m/\epsilon^2-\epsilon L_0/2}\le\eta_0\). For the last inequality \(L_0\ge mN^2/16\), \(N^2\epsilon^3=(N\epsilon^2)^2/\epsilon\ge76800\), \(mN\ge16\) suffice. The permutation loss factor sums to at most \(\epsilon^{-m}\), and normalized coefficient contribution of \(q^{D-d}\) is at most \(t^d\). Thus
\[
 |[y^k](H-H_0)(1+y)|/\binom Dk
 \le(3m+1)\eta_0\epsilon^{-m} A(t)^m. \tag{10}
\]

We must retain stable deficit mass, rather than only the top monomial of \(H_0\). Under probabilities proportional to \(a_dt^d\), Jensen gives
\[
 E[d]\le\frac{\log(A(s)/A(t))}{\log(s/t)}\le2400/\epsilon^3.
\]
In the \(m\)-fold product distribution at least half the mass has deficit \(d\le d_*=\lfloor4800m/\epsilon^3\rfloor\). Condition (2) ensures \(d_*\le D/4\le L_0\) and \(D-B-d_*\ge0\). For such \(d\),
\[
 \frac{\binom{D-B-d}{k-B}}{\binom Dk}
 =\frac{(k)_B}{(D)_B}\frac{(D-k)_d}{(D-B)_d}
 \ge(\epsilon/2)^B t^d e^{-4\epsilon d_*^2/D}.
\]
Indeed \((k)_B/(D)_B\ge(\epsilon/2)^B\); replacing the second denominator by \((D)_d\) yields \(\prod_{j<d}t(1-\epsilon j/(t(D-j)))\). For \(\epsilon\le1/2,d\le D/4\), subtracted quantities are at most \(1/3\), and \(\log(1-z)\ge-2z\) gives the bound. Therefore
\[
 [y^k]H_0(1+y)/\binom Dk\ge\tfrac12(\epsilon/2)^B A(t)^m e^{-4\epsilon d_*^2/D}. \tag{11}
\]
Put \(L=N\epsilon^2\). Then \(4\epsilon d_*^2/D\le32(4800)^2m/(\epsilon L^2)\le L/(16\epsilon)=N\epsilon/16\), since \(L\ge3000m^{1/3}\). The ratio of (10) to (11) is at most \(2(3m+1)2^B\epsilon^{-(m+B)}e^{-3N\epsilon/16}<1\). The log prefactor is at most \(3m^2/\epsilon\) using \(\epsilon\log(2/\epsilon)\le1\), \(\log(2(3m+1))\le4m^2\); the negative exponent is at least \(12m^2/\epsilon\) by (2). This completes the strict sign proof.

## Scope

New ingredients: local renewal free energy \(-\log\operatorname{Li}_2^{-1}(x)\) with total constant \(\zeta(3)\); individual stable deficit count asymptotics; exact harmonic no-rise weights with sharp-scale relative convergence in coefficient norm; preservation of stable deficit mass in coefficient extraction. The remaining middle-low fraction \(k/D\ll N^{-1/2}\) (balanced gaps: degrees below order \(N^{3/2}\)) and unrestricted finite cases remain open. No original-solution count increment; no claim about the critical time exactly \(\zeta(2)/u^2\).
