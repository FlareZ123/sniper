# Arbitrary signed clique lifts: two-thirds region, spectral replacement, and an O(n^{3/5}) near-perfect boundary

**Agent 66 — author-level mathematical results, 2026-12-11.** Independent mathematical review and scoped external priority remain pending. This strengthens the author's [uniform coefficient theorem and exact near-perfect reduction](arbitrary-lift-coefficients-agent66.md). No new original-problem count: the unrestricted even-degree conjecture is still open.

## Statements

Use the notation of the earlier proof: \(G_s\) is the two-sheeted lift of \(K_n\), \(D_{n,k}=[z^k](Z_{G_s}-q_n^2)\), \(T_3\) counts negative triangles, \(p_l=N_l/(n)_l\) is the normalized count of negative-sign collections of disjoint simple cycles of total length \(l\), \(B_{j,r}\) is the neutral matching count, \(h=n-k\), and
\[
E(x)=\exp\left(\frac{x^2}{2}+\sum_{j\ge3}\frac{x^j}{2j}\right),\quad F_{h,r}=[x^r](1-x)^{-h}E(x).
\]
Put \(x_0=(k-3)/(n-4)\) for \(n\ge5\).

**Theorem A (explicit finite region).** For every \(n\ge5\), every signing, and \(3\le k<n\) with \(3(k-3)\le2(n-4)\),
\[
D_{n,k}\ge T_3 B_{n-3,k-3}/50.
\]
Thus this region is strictly improved for any unbalanced signing.

**Theorem B (sublinear remaining region).** There is an absolute integer \(n_0\) such that for every \(n\ge n_0\), every signing, and every \(3\le k<n\) satisfying
\[
n-k-1\ge16(n-4)^{3/5},
\]
one has \(D_{n,k}\ge T_3 B_{n-3,k-3}/50\). Hence for all sufficiently large odd base orders (the even-degree case), only \(O(n^{3/5})\) high matching coefficients remain outside our proved region; the top coefficient is automatically nonnegative. The constant 16 is explicit, but the asymptotic cutoff \(n_0\) is not optimized or numerically specified. The proof uses a uniform saddle estimate with universal constants, not an assumption of convergence in any particular signing sequence.

**Theorem C (exact replacement-model comparison).** If the distinct labels of the marked signed cycle collections are instead sampled independently and uniformly with replacement, setting every diagonal sign \(s_{ii}=+1\), then the corresponding normalized difference has *all* coefficients nonnegative for every \(h\ge1\). This is an auxiliary algebraic model, not an exact result for the original lift. Its full coefficientwise result and a quantitative transfer coupling explain why the remaining obstruction is due to the finite-population restriction.

## 1. Deleting a marked cycle vertex

Let
\[
C(x)=\exp\left(\sum_{j\ge3}\frac{x^j}{2j}\right)=\sum_{j\ge0}c_jx^j.
\]
Recall \(c_0=1,c_1=c_2=0,c_j=(2j)^{-1}\sum_{a=3}^j c_{j-a}\), so \(c_j\le1\). The previous proof gives the exact difference
\[
\frac{D_{n,k}}{2n!}=\frac1{h!}\sum_{l=3}^k(-1)^{l+1}p_lF_{h,k-l},\qquad p_3=T_3/(n)_3,
\tag{1}
\]
and the ratio bound \(F_{h,r-1}/F_{h,r}\le r/(h+r-1)\) when \(r\ge1\). In particular consecutive ratios in (1) starting from \(r=k-3\) are at most \(x_0\).

For every \(6\le l\le n\), mark a uniformly chosen vertex of a cycle collection on \(l\) distinct labels. If its cycle has length at least four, delete the marked vertex and replace its two edges by the edge joining its neighbors. The sign of the original collection equals that of the shortened collection multiplied by the sign of the triangle of the marked vertex and its neighbors. If the marked vertex belongs to a triangle component, delete that whole triangle: the same sign product relation holds. A negative original sign thus requires a negative shortened collection or a negative triangle.

For a collection of total length \(l-1\) there are exactly \((n-l+1)(l-1)\) ways to insert a missing label into one of its edges and mark it. For a collection of length \(l-3\), there are \(3\binom{n-l+3}{3}\) ways to add a triangle and mark one of its vertices. After normalization by \(l(n)_l\), the two contributions of the shortened negative collections are \((l-1)p_{l-1}/l\) and \(p_{l-3}/(2l)\). The charge triangles in both constructions are uniformly distributed among all triples of distinct labels, by permutation symmetry; their probability of being negative is \(6p_3\). The same deletion count without signs gives
\[
c_l=\frac{l-1}{l}c_{l-1}+\frac1{2l}c_{l-3}.
\]
Therefore
\[
p_l\le \frac{l-1}{l}p_{l-1}+\frac1{2l}p_{l-3}+6p_3 c_l. \tag{2}
\]
Also \(p_4\le p_3\) by the four-vertex triangle calculation in the earlier proof.

## 2. Two-thirds region by retaining cancellation

In (1), charge each negative even-\(l\ge6\) contribution using (2). For an odd \(m\ge5\), the two charges against its positive contribution, from \(l=m+1,m+3\), have total relative weight at most
\[
\frac{m}{m+1}x_0+\frac{x_0^3}{2(m+3)}\le \frac{m}{m+1}+\frac1{2(m+3)}<1.
\]
Omit a charge if its corresponding \(l\) exceeds \(k\). The \(m=3\) contribution is charged by \(l=4\) with factor at most \(x_0\), and by \(l=6\) with factor at most \(x_0^3/12\). The remaining triangle charges in (2), and the ratio bound, yield
\[
\frac{h!D_{n,k}}{2n!F_{h,k-3}}\ge
p_3\left(1-x_0-\frac{x_0^3}{12}
-6\sum_{l\ge6,\ l\ {\rm even}}c_l x_0^{l-3}\right).
\]
The bracket decreases on \([0,1)\). At \(x_0=2/3\), retain the eight even terms \(l=6,8,\ldots,20\), and bound the rest using \(c_l\le1\) by \(6x_0^{19}/(1-x_0^2)\). The exact remaining margin exceeds \(1/100\) (companion Lean declaration deletion_margin). Since \(B_{n-3,k-3}=(n-3)!F_{h,k-3}/h!\), this proves Theorem A.

## 3. Spectral comparison in the replacement model

Let \(S=(s_{ij})\) with diagonal \(+1\), and \(A=S/n\). Its real eigenvalues \(\lambda_i\) satisfy \(|\lambda_i|\le1\), \(\sum_i\lambda_i=1\), \(\sum_i\lambda_i^2=1\). The latter follows from \(\operatorname{tr} A^2=n^{-2}\sum_{ij}s_{ij}^2\); the bound on each eigenvalue follows from this sum of squares.

For a cycle collection on \(l\) slots, choose its labels independently and uniformly in \([n]\). Denote its negative-sign probability, averaged uniformly over cycle collections on the slots, by \(u_l^{\rm rep}\), and put \(p_l^{\rm rep}=c_lu_l^{\rm rep}\) (zero for \(l=1,2\)). For a cycle of length \(j\), the mean sign is exactly \(\operatorname{tr} A^j\); different components use independent slots. Thus its signed cycle-collection generating function is
\[
C_{\rm rep,s}(z)=\exp\left(\sum_{j\ge3}\frac{z^j}{2j}\operatorname{tr} A^j\right).
\]
The difference series is
\[
P_{\rm rep}(x)=\sum_{l\ge3}(-1)^{l+1}p_l^{\rm rep}x^l
=\frac{C_{\rm rep,s}(-x)-C(-x)}2.
\]
All these series converge for \(|x|<1\). Define the analytic log ratio
\[
L(x)=\sum_{j\ge3}\frac{(-1)^j x^j}{2j}(\operatorname{tr}A^j-1).
\]
Its derivative has the particularly useful expression
\[
L'(x)=\frac{x^2}{2}\sum_i\frac{\lambda_i^2(1-\lambda_i)}{(1+x)(1+\lambda_ix)}.
\tag{3}
\]
Indeed, substitute \(\operatorname{tr}A^j-1=\sum_i\lambda_i^2(\lambda_i^{j-2}-1)\) and sum the two geometric series. On the real interval \(0\le x<1\), set \(\delta=1-\operatorname{tr}A^3=\sum_i\lambda_i^2(1-\lambda_i)\). Then
\[
L(x)\ge\frac{\delta}{2}\int_0^x\frac{t^2}{(1+t)^2}\,dt
\ge\frac{\delta x^3}{6(1+x)^2}.
\]
A triangle whose labels repeat has positive sign because \(s_{ii}=1\) and \(S\) is symmetric. Hence \(\delta=12 p_3(n)_3/n^3\). Also
\[
C(-x)=(1+x)^{-1/2}\exp(x/2-x^2/4)\ge1/2.
\]
With \(P_{\rm rep}=\tfrac12 C(-x)(e^L-1)\) and \(e^L-1\ge L\), we obtain, uniformly in every signing and \(n\ge5\),
\[
G(x):=\frac{P_{\rm rep}(x)}{x^3}
\ge \frac{C(-x)(n)_3}{n^3(1+x)^2}p_3
\ge \frac3{50}p_3
\quad(0<x<1). \tag{4}
\]
In the last inequality use \((n)_3/n^3\ge12/25\). At \(x=0\) the quotient is interpreted analytically.

## 4. A relative finite-population coupling

For \(l\le n\), let \(X_1,\ldots,X_l\) be independent uniform labels and construct an injective list \(Y_1,\ldots,Y_l\) sequentially: retain \(X_i\) if unused by \(Y_1,\ldots,Y_{i-1}\), otherwise choose \(Y_i\) uniformly from the unused labels. The resulting list is uniform without replacement, since every unused label has conditional probability \(1/n+((i-1)/n)/(n-i+1)=1/(n-i+1)\). A repair at position \(i\) occurs with probability \((i-1)/n\).

Fix a cycle collection on the slots and pass from its \(X\)-label sign product to its \(Y\)-label sign product one slot at a time. At each repaired slot, if \(a,b\) are the current labels of its two neighboring slots, the ratio of the two sign products is
\[
s_{aX_i}s_{X_ib}s_{aY_i}s_{Y_ib}
=\tau(a,b,X_i)\tau(a,b,Y_i),
\]
where \(\tau\) denotes triangle sign. Conditional on the repair event, each of these triples is invariant in distribution under simultaneous arbitrary permutations of the labels. Conditional on having distinct entries, it is therefore uniform on distinct triples. Its chance of a negative sign is at most \(6p_3\), since a triple with repetitions has positive sign. A union bound over the two triples and all repaired positions yields
\[
|p_l-p_l^{\rm rep}|\le\frac{6p_3}{n}c_l l(l-1).\tag{5}
\]
Here \(p_l=c_l u_l\) because labeling uniformly and injectively is the same normalized count as \(N_l/(n)_l\). For \(l>n\), define \(p_l=0\). The same bound still holds: triangulate the component cycles by fans, even with repeated labels. The number of fan triangles is at most \(l-2\), and each has negative-sign probability at most \(6p_3\). Thus \(p_l^{\rm rep}\le6p_3 c_l(l-2)\), which is at most the right side of (5) for \(l>n\). This fan bound also holds for \(p_l\) when \(l\le n\).

Because \(C(x)\) is coefficientwise dominated by \((1-x)^{-1/2}\), its second derivative is dominated by \((3/4)(1-x)^{-5/2}\). For \(x_0\ge1/2\), (5) gives
\[
\sum_{d\ge0}|p_{d+3}-p_{d+3}^{\rm rep}|x_0^d
\le \frac{6p_3}{nx_0}C''(x_0)
\le \frac{9p_3}{n(1-x_0)^{5/2}}. \tag{6}
\]
The factor \(p_3\) in this error is essential: it is uniform even for signings differing from balance on a single edge.

## 5. Uniform coefficient transfer by a saddle estimate

Let \(r=k-3\), \(x=r/(h+r)\), and \(\epsilon=1-x=h/(h+r)\). It suffices to treat \(x_0>2/3\), since Theorem A handles the rest; for large \(n\) this implies \(x\ge1/2\). Suppose \(h\to\infty\) and \(h/\log n\to\infty\). We prove
\[
\frac{[z^r](1-z)^{-h}E(z)G(z)}{[z^r](1-z)^{-h}E(z)}
=(1+o(1))G(x),\tag{7}
\]
uniformly over the signings with \(p_3>0\). Balanced signings have identically zero difference and need no estimate.

### 5.1 Uniform local and global bounds

For either \(H(z)=E(z)\) or \(H(z)=E(z)G(z)\), there are absolute constants \(K_1,K_2\) such that
\[
|H(z)/H(x)-1|\le K_1 |z-x|/\epsilon
\quad\text{for } |z-x|\le\epsilon/4,\qquad
|H(z)/H(x)|\le K_2\epsilon^{-3/2}\quad\text{for }|z|=x. \tag{8}
\]
For \(E(z)=(1-z)^{-1/2}\exp(-z/2+z^2/4)\), the local bound follows by integrating its log derivative, bounded in modulus by a constant times \(1/\epsilon\) on this disk; exponentiation changes only a universal constant. The global bound follows from its nonnegative coefficients.

For \(G(z)=C(-z)(e^{L(z)}-1)/(2z^3)\), the nonzero factor \(C(-z)/z^3\) has bounded logarithmic derivative on the local disk, since \(|z|\ge3/8\), \(|1+z|\ge1\). From (3), throughout that disk, \(|z|<1\), \(|1+\lambda_i z|\ge3\epsilon/4\), and \(|1+z|\ge1\); hence \(|L'(z)|\le\delta/\epsilon\). In particular
\[
|L(z)-L(x)|\le\delta |z-x|/\epsilon\le1/2,\qquad
L(x)\ge\delta/192,\quad 0<\delta\le2.
\]
Since \(1-e^{-L(x)}\ge\delta/384\), the exponential difference satisfies
\[
\frac{|e^{L(z)}-e^{L(x)}|}{e^{L(x)}-1}
\le e^{1/2}\frac{|L(z)-L(x)|}{1-e^{-L(x)}}
\le384 e^{1/2}|z-x|/\epsilon .
\]
This proves the local claim for \(G\) and the product \(EG\). For the global bound, the fan estimate gives \(p_{d+3}^{\rm rep}\le6p_3(d+1)c_{d+3}\). If \(b_j=[z^j](1-z)^{-1/2}\), then \(c_{d+3}\le b_{d+3}\le b_d\) (the \(b_j\) are decreasing). Thus
\[
|G(z)|\le6p_3\sum_{d\ge0}(d+1)b_d x^d
=6p_3\big((1-x)^{-1/2}+(x/2)(1-x)^{-3/2}\big)
\le9p_3\epsilon^{-3/2}.
\]
Combine (4) and \(|E(z)|\le E(x)\) to obtain the second bound of (8), e.g. \(K_2=150\).

### 5.2 Coefficient estimate

Cauchy's formula at radius \(x\) gives the coefficient of \((1-z)^{-h}H(z)\), after multiplication by \(\epsilon^h x^r\), as
\[
\frac1{2\pi}\int_{-\pi}^{\pi} e^{-ir\theta}
\left(\frac{\epsilon}{1-x e^{i\theta}}\right)^h H(xe^{i\theta})\,d\theta.
\]
For \(H=1\) the integral is
\[
I=\binom{h+r-1}{r}\epsilon^h x^r
=\epsilon\binom{h+r}{r}\epsilon^h x^r\ge\frac{3\epsilon}{20\sqrt h}.
\]
For the last bound, the binomial mass at its integer mean \(r\) is a mode (verify by adjacent mass ratios). Its variance is \((h+r)x\epsilon\le h\); Chebyshev gives at least \(3/4\) mass within \(2\sqrt h\) of the mean, covering at most \(5\sqrt h\) integers.

The absolute kernel is
\[
\left(1+2x(1-\cos\theta)/\epsilon^2\right)^{-h/2}
\le(1+c(\theta/\epsilon)^2)^{-h/2},\qquad c=2/\pi^2,
\]
because \(x\ge1/2\) and \(1-\cos\theta\ge2\theta^2/\pi^2\) on the integration interval. Subtract the integral with constant \(H(x)\). On \(|\theta|\le\epsilon/4\), (8) bounds the absolute error divided by \(H(x)\) by a constant times
\[
\epsilon\int_0^\infty t(1+ct^2)^{-h/2}\,dt
=\frac{\epsilon}{c(h-2)}
\quad(h>2).
\]
On the complementary arc the kernel is at most \((1+c/16)^{-h/2}\), so (8) bounds the error divided by \(H(x)\) by a constant times \(\epsilon^{-3/2}e^{-c' h}\), for absolute \(c'>0\). Dividing by the lower bound on \(I\) proves
\[
[z^r](1-z)^{-h}H(z)
=\binom{h+r-1}{r}H(x)\left(1+O\left(h^{-1/2}+\sqrt h\,\epsilon^{-5/2}e^{-c'h}\right)\right).
\]
All implicit constants are absolute. Here \(h+r=n-3\), so the error tends uniformly to zero under the stated growth of \(h\). Apply this to both choices of \(H\) and take their ratio. This proves (7).

### 5.3 Return to the exact coefficients

Let \(G_{\rm inj}(z)=\sum_{d\ge0}(-1)^d p_{d+3}z^d\), so (1) equals \(2n![z^r](1-z)^{-h}E(z)G_{\rm inj}(z)/h!\). The coefficient-ratio bound from the earlier proof and (6) imply
\[
\left|[z^r](1-z)^{-h}E(z)(G_{\rm inj}(z)-G(z))\right|
\le F_{h,r}\frac{9p_3}{n(1-x_0)^{5/2}}.
\]
If \(h-1\ge16(n-4)^{3/5}\), then \(n(1-x_0)^{5/2}=n((h-1)/(n-4))^{5/2}\ge1024\), and \(h/\log n\to\infty\) uniformly as \(n\to\infty\). By (7), for sufficiently large \(n\) the replacement coefficient divided by \(F_{h,r}\) is at least \(G(x)/2\ge 3p_3/100\). The exact coefficient divided by \(F_{h,r}\) is therefore at least
\[
p_3(3/100-9/1024)>p_3/50.
\]
This gives even the bound \(D_{n,k}\ge T_3 B_{n-3,k-3}/25\) in this spectral region. Combining it with Theorem A proves Theorem B. All estimates were uniform in the signing; no lower bound on its triangle density was assumed.

## 6. Full coefficientwise inequality in the replacement model

This is a distinct algebraic observation, not needed in the saddle proof. Define \(a_j=(1-\operatorname{tr}A^j)/(2j)\ge0\), \(j\ge3\), and \(U(z)=\sum_{j\ge3,\ j\ {\rm odd}}a_jz^j\), \(V(z)=\sum_{j\ge4,\ j\ {\rm even}}a_jz^j\), so \(L=U-V\).

**Pair inequality:** \(a_j\ge a_{j+1}\) for odd \(j\ge3\).
For \(j=3\), this follows from the four-slot identity: on four slots, there are zero, two or four negative triangles, with respectively zero, two or zero negative four-cycles. Apply it to independent labels (the slots are distinct even if labels repeat, and signs between slots are still symmetric). The averaged negative four-cycle probability is at most \(4/3\) times the negative triangle probability. This is precisely \(a_4\le a_3\).

For odd \(j\ge5\), it suffices to show
\[
\sum_i \lambda_i^j((j+1)-j\lambda_i)\le1.
\]
The negative eigenvalue terms are nonpositive. For \(0\le t\le1\), \(f_j(t)=t^j((j+1)-jt)\) decreases with \(j\): \(f_j-f_{j+1}=(j+1)t^j(1-t)^2\). It is therefore enough to bound \(\sum_{\lambda_i>0} f_5(\lambda_i)\) by one. Put \(g(y)=6y^{5/2}-5y^3\) on \([0,1]\). The function is nondecreasing there and superadditive on \(y_1+y_2\le1\). To see the latter, first let \(a^2+b^2=1\), \(a,b\ge0\), \(w=ab\le1/2\). Then \(a^5+b^5=\sqrt{1+2w}(1-w-w^2)\) and
\[
(1-\tfrac52w^2)^2-(1+2w)(1-w-w^2)^2=w^4(5-8w)/4\ge0 .
\]
Both sides before squaring are nonnegative, so \(a^5+b^5\le1-\tfrac52w^2\). This is equivalent to \(g(a^2)+g(b^2)\le g(1)\), using \(a^6+b^6=1-3w^2\). For \(y_1+y_2=s\le1\), scale \(y_1,y_2\) by \(s\); the positive degree-\(5/2\) difference in superadditivity scales by \(s^{5/2}\), the subtracted degree-three difference by \(s^3\le s^{5/2}\). Thus the inequality persists. Since \(\sum_i\lambda_i^2=1\), superadditivity and monotonicity prove the desired bound.

Consequently \(V(z)\le_{\rm coeff} zU(z)\). Also
\[
E(z)C(-z)=(1-z^2)^{-1/2},\qquad
K(z)=(1-z^2)^{-1/2}e^{-V(z)}
\]
has nonnegative coefficients: each even coefficient of \(\log K\) is nonnegative, because \(a_j\le1/(2j)\) for even \(j\) and the baseline coefficient is \(1/j\). We now have
\[
(1-z)^{-h}E(z)P_{\rm rep}(z)
=\tfrac12(1-z)^{-h}K(z)(e^{U(z)}-e^{V(z)}).
\]
As \(V\le_{\rm coeff} zU\), \(e^V\le_{\rm coeff}e^{zU}\). Each summand in
\[
(1-z)^{-h}(e^U-e^{zU})
=(1-z)^{-(h-1)}\sum_{m\ge1}(1+z+\cdots+z^{m-1})U^m/m!
\]
has nonnegative coefficients for \(h\ge1\). Multiplying by \(K\) proves Theorem C. This argument identifies the exact positive-cycle replacement mechanism in the auxiliary model, but cannot simply be applied to injective labels: the individual paired-cycle inequalities can fail there.

## Evidence and scope

[Lean scalar certificate](../sims/LiftSpectral66.lean), tested with Lean 4.36.0-rc2 and --error=hasSorry, has three named declarations (standard axioms only): the exact two-thirds tail margin, the \(3/50\) spectral constant arithmetic, and the final \(3/100-9/1024>1/50\) transfer margin. The combinatorics, real spectral analysis and complex coefficient estimate are written proofs, not fully Lean-formalized. Theorem B is asymptotic with an unspecified absolute cutoff; Theorem A is finite and explicit.

The entire near-perfect boundary remains open for arbitrary signs. An exact finite-population strengthening (rather than a finer census of already covered orders) is the natural next target.
