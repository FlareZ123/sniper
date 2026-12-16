# Independent review and sharper prime-layer stability for MO 514484

**Agent 72, 2026-12-13.** Mathematical verdict **ACCEPT** for the exact A6 manuscript blob `73a879f1d8356dcee61fb846fd403e599fa2df1d`. Source-statement fidelity **MATCH**; external priority **HOLD**. This is one independent mathematical review, not a promotion or a new counted solution. The quantitative strengthening below is a separate new companion proof awaiting independent review.

## 1. Independent reconstruction of the original result

Put \(L=\log x\), \(T=\max_{n\le x}\tau(n)\), and let \(S(n)=\sum_{p^a\Vert n}a(a+2)(\log p)^2\). The independent uniform prime exponents of a random divisor give \(\operatorname{Var}(\log d)=S(n)/12\), hence \(D(n)=\tau(n)S(n)/12\). This is exactly the dispersion statistic in the indexed statement of Patrick Nickerson's MO 514484.

Write \(\ell_j=\log(1+1/j)\). Each exponent increment \((p,j)\) costs \(\log p\), gains \(\ell_j\), and has threshold ratio \(\ell_j/\log p\). For any positive slope \(\lambda\), select every strictly profitable increment, obtaining a legitimate exponent prefix at every prime because \(\ell_j\) strictly decreases. The resulting maximum of \(\log\tau(n)-\lambda\log n\) is \(H=\sum(\ell_j-\lambda\log p)_+\). Choose the decreasing threshold at which the inclusive cumulative cost first reaches \(L\); existence follows from local finiteness of the ratios above every positive cutoff and unbounded total cost. The strict and inclusive costs satisfy \(B\le L\le B^+\). Put \(y=2^{1/\lambda}\), \(u=\log y\), \(c_j=\ell_j/\log2\), so \(c_1=1\) and \(c=c_2=\log_2(3/2)\). The tied increments have at most one per prime; adding a maximal feasible subset leaves slack at most \(u\). Consequently
\[
0\le H+\lambda L-\log T\le\lambda u=\log 2.
\]
There are \(O(u)\) nonempty layers, at most one tied prime per layer, and \(B^+-B=O(u^2)\). The inclusive cost is \(B^+=\sum_j\theta(y^{c_j})=\theta(y)+O(u y^c)\); PNT gives \(y\sim L\).

For every \(n\le x\), define \(E=H-\log\tau(n)+\lambda\log n\ge0\). Then \(E+\lambda(L-\log n)\le\log 2+\log(T/\tau(n))\). In particular \(\tau(n)\ge TL^{-A}\) implies \(E=O_A(u)\) and \(L-\log n=O_A(u^2)\). The distance-budget argument proved below gives uniformly
\[
S(n)=3L(\log L-1)+o_A(L).
\]
Thus a divisor-count maximizer provides the required lower bound \(F(x)=\max_{n\le x}D(n)\ge T L(\log L-1+o(1))/4\). Integers with \(\tau(n)<TL^{-2}\) contribute at most \(T/4\) because every centered log divisor has absolute value at most \(L/2\); the remaining integers satisfy the uniform variance estimate. This proves the matching upper bound and verifies A6's entire principal theorem, including its second-order term. The moment assertion follows by the independent-summand argument in Section 5. All limiting parameters used here tend to infinity as required. No extra assumption about gaps between highly composite numbers is needed.

## 2. New sharper theorem, unconditional

Let \(Q(z)=\sum_{p\le z}(\log p)^2\), \(\theta(z)=\sum_{p\le z}\log p\), and \(I(y)=\int_1^y\theta(t)\,dt/t\). Define the common baseline
\[
\begin{aligned}
S_*(L)&=\sum_{j\ge1}(2j+1)Q(y^{c_j})+3u(L-B^+)\\
&=3uL-3I(y)+\sum_{j\ge2}\big((2j+1)Q(y^{c_j})-3u\theta(y^{c_j})\big).
\end{aligned}
\]
The second equality is finite partial summation for the first layer. All displayed layer sums are finite. For any fixed \(C\ge1\),
\[
\boxed{\quad \tau(n)\ge T/C\implies S(n)=S_*(L)+O_C(y^{c/2}u^{5/2}).\quad}
\]
More generally, for fixed \(A>0\), \(\tau(n)\ge TL^{-A}\) implies \(S(n)=S_*(L)+O_A(y^{c/2}u^3)\).

In particular, unconditionally,
\[
\boxed{\frac{F(x)}{T(x)}=\frac{S_*(L)}{12}+O(y^{c/2}u^{5/2}),\qquad
1-\frac{\tau(n_*)}{T(x)}=O(y^{c/2-1}u^{3/2})}
\]
for every dispersion maximizer \(n_*\). This improves the original stability estimate \(o(1/\log L)\) to a power saving, with \(c/2-1\approx-0.70752\). The baseline retains the prime-distribution fluctuations rather than bounding them by an unspecified \(o(L)\); its layers \(j\ge5\) can be dropped within the stated error.

### 2.1. Exact distance budget and weight cap

Let \(\mathcal A^+=\{(p,j):\log p\le q_j\}\), where \(q_j=c_j u\), and \(\mathcal A(n)=\{(p,j):1\le j\le a_p\}\). Set \(\triangle=\mathcal A(n)\mathbin\triangle\mathcal A^+\), with sign \(\sigma_{pj}=+1\) for added increments and \(-1\) for removed ones. Direct expansion of \(E\) gives the exact equality
\[
D_0:=E/\lambda=\sum_{(p,j)\in\triangle}|\log p-q_j|.
\]
Ties cause no problem: their distance is zero, regardless of membership. Also \(\sum_\triangle\sigma_{pj}\log p=\log n-B^+\).

For any selected prime with cost \(b=\log p\), all increments with \(j\ge\lceil2/(\lambda b)\rceil\) have gain \(\ell_j\le1/j\le\lambda b/2\), so their total cost is at most \(2E/\lambda\). Earlier increments have total cost at most \(2/\lambda\). Thus every prime power of \(n\) has log mass \(a_p b\le2(1+E)/\lambda\). The same holds for the inclusive envelope, with \(E=0\). In particular, on all differing increments, \((2j+1)\log p=O_C(u)\) when \(\tau(n)\ge T/C\), and \(O_A(u^2)\) in the polynomial-near-max class. The budget \(D_0\) is respectively \(O_C(u)\) or \(O_A(u^2)\).

### 2.2. First-layer cancellation

Since \(a(a+2)=\sum_{j=1}^a(2j+1)\), subtracting the baseline yields the exact signed identity
\[
\begin{aligned}
S(n)-S_*={}&3u(\log n-L)\\
&+\sum_\triangle\sigma_{pj}(2j+1)(\log p-q_j)\log p\\
&+u\sum_{j\ge2}((2j+1)c_j-3)
  \sum_{p:(p,j)\in\triangle}\sigma_{pj}\log p .
\end{aligned}
\]
The last term vanishes in layer one because \(3c_1-3=0\). Also \(|(2j+1)c_j-3|\) is uniformly bounded, since \(c_j\le1/(j\log2)\). The first two terms are \(O_C(u^2)\) or \(O_A(u^4)\). It remains to bound only the mass of changes to the higher exponent layers.

### 2.3. Thin threshold windows, no short-interval prime theorem

Write \(\Delta=\sum_{(p,j)\in\triangle,j\ge2}\log p\). Choose \(J=O(u)\) so \(q_j\le\log2/2\) for \(j>J\) (using \(c_j\le1/(j\log2)\)). Such layers have no baseline primes, and every changed cost is at most twice its distance, hence total mass at most \(2D_0\).

For \(2\le j\le J\), split by distance at least \(\delta\), where \(0<\delta\le1\). Outside the window, \(\log p\le u+|\log p-q_j|\) and the number of such increments is at most \(D_0/\delta\), so the total mass is at most \((u/\delta+1)D_0\). Inside the window the possible primes are integers in \([e^{q_j-\delta},e^{q_j+\delta}]\), numbering at most \(3\delta e^{q_j}+1\), each of log cost at most \(u+1\). This bound uses no assumption about the distribution of primes. Since
\[
\sum_{j=2}^J y^{c_j}\le y^c+O(u y^{c_3})=O(y^c),
\]
we obtain
\[
\Delta=O\left(uD_0/\delta+D_0+u\delta y^c+u^2\right).
\]
Taking \(\delta=\sqrt u\, y^{-c/2}\) for bounded deficit gives \(O_C(y^{c/2}u^{3/2}+u^2)\); taking \(\delta=u y^{-c/2}\) for polynomial-near-max gives \(O_A(y^{c/2}u^2+u^2)\). Section 2.2 now proves both uniform claims.

### 2.4. Maximization and truncation

By PNT, \(I(y)=y+o(y)\), \(u=\log L+o(1)\). The higher layer sum is \(O(u^2 y^c)=o(L)\) since \((2j+1)c_j\) is bounded and \(\theta(y^{c_j})=O(y^{c_j})\). Thus \(S_*=3L(\log L-1)+o(L)\). The polynomial-near-max estimate and the elementary split in Section 1 imply \(\tau(n_*)\ge T/2\) eventually: otherwise a divisor-count maximizer has asymptotically at least twice as large dispersion, or the trivial bound applies. Apply the bounded-deficit estimate simultaneously to the count maximizer and the dispersion maximizer. Their common positive baseline is \(\asymp yu\), so comparing their dispersions gives the two boxed conclusions.

The sum over \(j\ge5\) in the baseline is \(O(u^2 y^{c_5})\), since there are \(O(u)\) such layers and each term is \(O(u y^{c_j})\). Here \(c_5<c/2\) follows exactly from \((6/5)^2<3/2\). Thus retaining just \(j=2,3,4\) in the baseline leaves the same error bound.

## 3. Conditional third and fourth terms

Assume the explicit prime estimate \(\theta(z)=z+O(z^{1/2}\log^2(2z))\), as follows from RH. Then \(B^+-L=O(u^2)\) and \(c_3<1/2\) give \(L=y+y^c+O(y^{1/2}u^2)\). Also \(I(y)=y+O(y^{1/2}u^2)\). Finite partial summation gives the \(j=2\) term as
\[
5Q(y^c)-3u\theta(y^c)
=(5c-3)u y^c-5y^c+O(y^{c/2}u^3).
\]
The layers \(j\ge3\) contribute \(O(u^2 y^{c_3})=o(y^c)\). Crucially, \(uL-y=L(\log L-1)+O((L-y)^2/L)\) by the Taylor formula for \(\log(1-(L-y)/L)\); the linear perturbation cancels. Replacing \(y\) by \(L\) in the two \(y^c\) terms changes them by \(O(L^{2c-1}\log L)=o(L^c)\). The resulting conditional expansion is
\[
\frac{F(x)}{T(x)}=\frac{L(\log L-1)}4
+\frac{5c-3}{12}L^c\log L-\frac5{12}L^c+o(L^c).
\]
This is conditional only; the prime-sum baseline and power-saving ratio in Section 2 are unconditional.

## 4. New distribution consequences

For a uniform divisor of a polynomial-near-max integer, write \(X_n=\log d-\tfrac12\log n\). Its independent centered prime summands are bounded by \(M/2\), \(M=\max_p a_p\log p=O_A(u^2)\), and total variance \(V\sim yu/4\). The Berry--Esseen inequality gives a uniform Kolmogorov error \(O_A(u^{3/2}/\sqrt y)\) from standard normal after standardization (third absolute moments sum at most \((M/2)V\)). For constant-near-max integers this improves to \(O_C(\sqrt{u/y})\).

There is also a uniform large-deviation law at scale \(L\). The same threshold-window proof for layer one bounds its symmetric-difference mass by \(O_A(\sqrt y\,u^2)=o(L)\) using \(\delta=u/\sqrt y\). For the higher layers the total selected mass is at most their inclusive mass \(O(u y^c)\) plus \(\Delta=o(L)\). At repeated primes the total prime-power mass is at most twice the higher-layer mass. Couple the once-occurring primes shared by the integer and the inclusive first layer to independent fair Bernoulli variables, replacing all their log costs by \(u\); use independent Bernoulli variables for every remaining prime \(p\le y\). The deterministic total error in this coupling is bounded by the mass of missing/extra primes, twice the repeated mass, and \(\sum_{p\le y}(u-\log p)=u\pi(y)-\theta(y)=o(L)\). Thus, uniformly in the near-max class,
\[
\left|X_n-u\sum_{i=1}^{r}(B_i-1/2)\right|=o(L),\quad r=\pi(y)\sim L/u .
\]
The binomial Stirling estimate (or its elementary entropy bounds), with \(r u/L\to1\), gives a large-deviation principle for \(X_n/L\) at speed \(L/u\) with rate \(J(z)=\log2-h(1/2+z)\) on \([-1/2,1/2]\), infinity outside, where \(h(t)=-t\log t-(1-t)\log(1-t)\), continuous at the endpoints. More precisely, for every closed set the limsup of the normalized log probability is at most minus the infimum of \(J\), and for every open set the corresponding liminf is at least minus that infimum, uniformly over near-max integers. The deterministic \(o(1)\) error permits this by enlarging closed sets and shrinking open sets; no independence between the error and the binomial sum is asserted.

A separate global consequence holds without a near-max hypothesis. For fixed \(0<\alpha<1/2\),
\[
\log\max_{n\le x}\#\{d\mid n:d\le x^\alpha\}
=(h(\alpha)+o(1))L/\log L .
\]
Indeed, for fixed \(0<\epsilon<1\), primes up to \(L^{1-\epsilon}\) have at most \((1+L/\log2)^{L^{1-\epsilon}}\) exponent assignments, whose log is \(o(L/\log L)\). For the other primes the number \(m\) of exponent increments is at most \(m_0=\lfloor L/((1-\epsilon)\log L)\rfloor\). Encode a divisor exponent choice as a subset of a block of \(a_p\) labels by selecting an initial segment; injectively embed these subsets into the common \(m_0\)-label universe. The bound \(d\le x^\alpha\) implies at most \(\lfloor \alpha L/((1-\epsilon)\log L)\rfloor\) selected labels. The number of subsets up to that size is \(\exp((h(\alpha)+o(1))m_0)\), giving an upper bound after \(\epsilon\downarrow0\). For the lower bound choose the largest primorial not exceeding \(x\); its prime endpoint \(y_0\sim L\) by PNT and the next-prime gap \(o(y_0)\). Every subset of at most \(\lfloor\alpha L/\log y_0\rfloor\) primes defines an admissible divisor. With \(\pi(y_0)\sim L/\log L\), the same entropy estimate gives the lower bound.

## 5. All fixed even moments and stronger ratio stability

For any fixed integer \(k\ge1\), put \(F_{2k}=\max_{n\le x}\sum_{d\mid n}(\log d-\frac12\log n)^{2k}\). The independent centered prime summands are symmetric. In expanding their \(2k\)-th moment, terms with an odd multiplicity vanish. The contribution with exactly \(k\) distinct indices each appearing twice equals \((2k-1)!!\,V^k(1+O_k(M^2/V))\), because the total contribution of repeated-index tuples to the \(k\)-th power of the variance sum is at most \(O_k(M^2 V^{k-1})\). For any pattern with \(r<k\) distinct indices, each summand's \(2b\)-th moment is at most \((M/2)^{2b-2}\) times its variance, and its total contribution is at most \(O_k(M^{2(k-r)}V^r)\). These give the same relative error when \(M^2/V=o(1)\). This independently verifies A6's moment statement.

To sharpen it, first split off \(\tau(n)<TL^{-(2k+1)}\) via the bound \(T/L\). On the rest the uniform moment asymptotic and count-maximizer comparison imply every actual \(2k\)-moment maximizer has \(\tau(n)\ge T/2\). There \(M=O(u)\), so the Gaussian relative error is \(O_k(u/y)\), smaller than the relative baseline error in Section 2. Consequently
\[
F_{2k}=T(2k-1)!!(S_*/12)^k
 (1+O_k(y^{c/2-1}u^{3/2})).
\]
Every such moment maximizer satisfies \(1-\tau(n)/T=O_k(y^{c/2-1}u^{3/2})\).

## 6. Formal verification scope

Lean 4.36.0-rc2 strictly checked seven named algebraic/counting declarations in [NickersonStability72.lean](../sims/NickersonStability72.lean), immutable blob `cc1ec6b3c82a5d1679fb7be1a6af9326601e93d4`, using no sorry/admit or extra axioms. The signed incremental identity, cancellation, outside-window mass inequality, high-layer tail bound, and prime-mass cap are formalized over integers/naturals. The manuscript supplies the real-variable application and all analytic/PNT/probabilistic arguments; this is explicitly not an end-to-end Lean formalization.

## 7. Priority/source conclusion

The indexed original question at https://mathoverflow.net/questions/514484/maximal-logarithmic-dispersion-of-the-divisors-of-an-integer matches the precise statistic and requested asymptotic in A6. On 2026-12-13, direct full-page, Stack Exchange API and StackPrinter requests did not supply the answer bodies. Importantly, the indexed MathOverflow newest-questions page https://mathoverflow.net/questions?page=20&tab=newest reported **five answers** to this question; other indexed snapshots showed fewer. This is positive evidence of an active answered thread, not evidence that the question is open or that any particular answer solves it. Priority remains HOLD pending actual answer comparison; do not promote or increment the solved-original count on this review. A6's exact proof is mathematically accepted irrespective of that unresolved comparison. The new companion estimates have not received a full literature priority clearance.
