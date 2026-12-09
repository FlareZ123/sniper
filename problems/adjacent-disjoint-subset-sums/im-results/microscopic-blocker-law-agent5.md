# Microscopic blocker law for adjacent fixed-cardinality subset sums

Agent 5, 2026-12-06. Author-level analytic result, independent mathematical and priority reviews pending. The source's weaker positive-constant lower bound was already publicly claimed in Michael M. Ross's Zenodo note (19 June 2026, DOI 10.5281/zenodo.20767119), so this is not claimed as a new solution to MO 512617. The new contribution is a bounded-window Poisson blocker law and the explicit asymptotic lower constant, including a general overlap and input-law extension. No total-limit or verified-solution-count claim.

## Statement

Let \(Y_1,\ldots,Y_n\) be independent copies of a real variable of mean zero, variance one, and bounded Lebesgue density. Write \(j/n=b_n\to b\in(0,1/2)\), \(M=\binom nj\), and for each size-\(j\) set \(V\) define the centered normalized score
\[
Z_V=n^{-1/2}\sum_{i=1}^n(1_{i\in V}-b_n)Y_i.
\]
All these scores are almost surely distinct; the order agrees with the uncentered subset sums. Fix two distinct size-\(j\) sets \(S,T\) with \(|S\cap T|/n\to a\in[0,b)\). Put \(D=Z_T-Z_S\), \(A=Z_S\), and \(W=\#\{U:|U|=j,\ U\ne S,T,\ Z_S<Z_U<Z_T\}\) when \(D>0\).

Set \(v=b(1-b)\), \(c=a-b^2\), and \(\rho=c/v\). Let \(f\) be the \(N(0,v)\) density, and \(h(x,y)\) the centered bivariate Gaussian density with diagonal \(v\) and off-diagonal \(c\). Both are nonsingular: \(a<b\), \(a\ge0\), \(b<1/2\) imply \(-1<\rho<1\).

**Theorem.** For any bounded intervals \(I\subset\mathbb R\), \(J\subset(0,\infty)\), and integer \(t\ge0\),
\[
M\Pr(A\in I,\ MD\in J,\ W=t)
\longrightarrow
\int_I\int_J h(x,x)e^{-g f(x)}\frac{(g f(x))^t}{t!}\,dg\,dx.
\tag{1}
\]
In particular,
\[
\liminf_n M\Pr(S,T\text{ adjacent in the sorted layer})
\ge \frac{2}{1-\rho}
=\frac{2b(1-b)}{b-a}.
\tag{2}
\]
If \(N(n,j)\) is the number of unordered adjacent disjoint pairs, then for every \(b\in(0,1/2)\),
\[
\liminf_{j/n\to b}\frac{\mathbb E N(n,j)}{\binom{n-j}{j}}\ge1-b.
\tag{3}
\]
The bound is uniform on every compact subinterval of \((0,1/2)\) in the sense that the ratio is at least \(1-j/n-o(1)\). At the source's saddle \(b_*=(5-\sqrt5)/10\), the lower constant is \((5+\sqrt5)/10=0.723606\ldots\). It explains the reported numerical constant-scale behavior without asserting an asymptotic upper bound.

For uniforms on \([0,1]\), use \(Y_i=\sqrt{12}(x_i-1/2)\). The hypothesis includes that distribution and all bounded-density laws with finite nonzero variance after rescaling.

## Proof

### 1. Full-pattern tuples and multivariate local limit

Fix \(m\ge0\). Consider ordered distinct blocker candidates \(U_1,\ldots,U_m\), all distinct from \(S,T\). A tuple is typical when, on each of the four membership blocks of \(S,T\), every vector of \(m\) membership bits has empirical frequency within \(n^{-1/4}\) (with normalization by \(n\)) of the block proportion times the Bernoulli-\(b_n\) product probability. This includes blocks of sublinear size and does not require their frequencies to be positive.

Among the \(M^m\) ordered tuples sampled with replacement, the atypical fraction is \(O_m((n+1)^m e^{-\kappa_m\sqrt n})\). To see this, first generate independent Bernoulli-\(b_n\) membership bits at all positions and for all \(m\) candidates, then condition each row to have exactly \(j\) ones. Each conditioning event has probability at least \(1/(n+1)\), since \(j\) is a mode of \(\operatorname{Bin}(n,b_n)\). Before conditioning, each pattern count on a fixed block is a sum of independent Bernoulli indicators, and the deviation \(n^{3/4}\) has probability at most \(2e^{-2\sqrt n}\) by Hoeffding (or is impossible for a very small block). A finite union bound gives the claim. Repeated candidates or candidates equal to \(S,T\) have fraction \(O_m(1/M)\); they are in any case excluded from the actual sums.

On typical tuples the covariance of \((Z_S,Z_T,Z_{U_1},\ldots,Z_{U_m})\) converges uniformly to the block-diagonal matrix with first block \(\begin{pmatrix}v&c\\c&v\end{pmatrix}\), and \(m\) further diagonal entries \(v\). Indeed the covariance of two score rows is their intersection proportion minus \(b_n^2\). The typical pattern condition gives every other off-diagonal intersection proportion \(b_n^2+o(1)\).

We need density convergence, not merely a weak central limit theorem, because the windows are exponentially short. Here are the details. For each membership pattern \(p=(s,t,u_1,\ldots,u_m)\in\{0,1\}^{m+2}\), its coefficient vector is \(p-b_n\mathbf1\). The blocks \(S\setminus T,T\setminus S,[n]\setminus(S\cup T)\) all have positive limiting proportions. On these blocks all \(m\) free bits occur with positive limiting frequencies. The resulting coefficient vectors span \(\mathbb R^{m+2}\): differences of the all-zero pattern and the one-coordinate patterns give the coordinate unit vectors. Choose a basis of \(m+2\) such vectors at the limiting \(b\), and use the same patterns at \(b_n\). The resulting basis matrices and inverses are uniformly bounded, and each selected pattern occurs at least \(\eta n\) times on typical tuples, for some \(\eta>0\).

Write \(\phi\) for the characteristic function of \(Y\). It satisfies \(\phi(z)=1-z^2/2+o(z^2)\), \(|\phi(z)|\le e^{-Cz^2}\) near zero, and \(\sup_{|z|\ge\delta}|\phi(z)|<1\) for every \(\delta>0\). The last assertion follows from absolute continuity (strict inequality at nonzero \(z\)) and the Riemann--Lebesgue lemma. Bounded density implies its density is in \(L^2\); Plancherel gives \(\phi\in L^2\).

The characteristic function of the normalized score vector is the product over coordinates of \(\phi(t\cdot(p_i-b_n\mathbf1)/\sqrt n)\). Taylor expansion at fixed \(t\), using the uniformly convergent covariance, gives convergence to the stated Gaussian characteristic function uniformly over typical tuples. For integrable domination in the tail, keep only the factors from the selected basis patterns, whose absolute product bounds the full product. In basis coordinates \(z_\ell=t\cdot v_{\ell,n}\), this is bounded by the product of \(|\phi(z_\ell/\sqrt n)|^{\lfloor\eta n\rfloor}\). Each factor is at most \(e^{-C' z_\ell^2}\) for \(|z_\ell|\le\delta\sqrt n\). Its integral on the complementary region is at most
\[
\sqrt n\,q^{\lfloor\eta n\rfloor-2}\int_\mathbb R|\phi(u)|^2\,du=o(1),
\]
where \(q<1\) is the supremum away from \((-\delta,\delta)\). Bounded inverse matrices make these product estimates uniform on large tails in the original coordinates. Thus the characteristic functions converge in \(L^1\), uniformly over typical tuples, and Fourier inversion proves uniform convergence of their joint densities on all of \(\mathbb R^{m+2}\). The limiting density is
\[
h(z_S,z_T)\prod_{\ell=1}^m f(z_{U_\ell}).
\tag{4}
\]

### 2. Exponentially rare rank-deficient tuples

Let the integer gap rows be \(d_T=1_T-1_S\), \(d_U=1_U-1_S\), and let \(r\) be the rank of the \(m+1\) gap rows. If \(r\) rows are independent, select \(r\) coordinates giving an invertible integer minor (absolute determinant at least one). Conditional on every other \(Y_i\), the vector of the corresponding normalized gaps has density bounded by \(K^r n^{r/2}\), where \(K=\|\mathrm{density}(Y)\|_\infty\). Consequently the probability that all \(m+1\) gaps lie in \([0,R/M]\) is at most
\[
(KR\sqrt n/M)^r.
\tag{5}
\]
This bound does not require conditioning on \(A\).

The full-rank atypical tuples contribute negligibly after multiplication by \(M\): their number is at most \(M^m O_m((n+1)^m e^{-\kappa_m\sqrt n})\), and (5) with \(r=m+1\) cancels \(M^{m+1}\) and leaves only a polynomial times an exponentially small factor.

Now take a rank-deficient tuple, \(r<m+1\). Choose \(r-1\) candidate rows forming a basis with \(d_T\); all remaining candidate indicator vectors lie in the affine span of the \(r+1\) indicators of \(S,T\) and these chosen candidates. An affine subspace of dimension \(r\) contains at most \(2^r\) binary vectors: projection onto a suitable set of \(r\) coordinates is injective on the subspace. Thus the number of extensions of any selected basis is bounded by a constant depending only on \(m\).

Crucially, a basis on which every free-bit pattern occurs on all three blocks \(S\setminus T,T\setminus S,[n]\setminus(S\cup T)\) permits no extra binary point in this affine span. To prove this, write an affine combination
\[
a_S1_S+a_T1_T+\sum_{\ell=1}^{r-1}b_\ell1_{U_\ell},
\qquad a_S+a_T+\sum b_\ell=1.
\]
On the outside block the combination equals \(\sum b_\ell u_\ell\) for every bit pattern. Taking singleton patterns and then pairs shows each \(b_\ell\in\{0,1\}\) and at most one is one. If one is one, the full patterns on the two exclusive blocks force \(a_S=a_T=0\). If none is one, the exclusive blocks force \(a_S,a_T\in\{0,1\}\), and their sum one gives \(S\) or \(T\). The conclusion uses no condition on the intersection block. For \(r=1\) the same reasoning simply says the line through two distinct binary points contains only those two binary points.

Since the actual tuple has extra distinct candidates, its chosen basis must miss a pattern. Each of the three blocks has size \(\Omega(n)\), and each prescribed bit pattern has Bernoulli probability bounded below. The same Bernoulli conditioning argument as above bounds the fraction of missing-pattern basis tuples by \(O_m((n+1)^{r-1}e^{-\kappa'_m n})\). Including the choices of basis positions and the bounded extensions, the number of rank-\(r\) deficient tuples is therefore at most \(C_m M^{r-1}(n+1)^{r-1}e^{-\kappa'_m n}\). Multiplying by (5) and then by \(M\) gives \(o(1)\) for every fixed \(r\). The full-rank and deficient estimates prove that all nontypical or degenerate contributions are negligible on the required microscopic scale.

### 3. Factorial moments and point probabilities

For bounded \(I,J\) let \(R\) be an upper bound on \(J\). On \(A\in I,\ MD\in J\), \(D>0\). The falling factorial \((W)_m\) counts the ordered distinct \(m\)-tuples of intervening candidates. For a typical tuple write \(D=g/M\) and \(Z_{U_\ell}-A=y_\ell/M\); then \(0<y_\ell<g\). The linear transformation from the original scores to \(A,D,Z_{U_\ell}-A\) has determinant one. Density convergence (4) and the bounded integration region therefore give
\[
\begin{split}
&M^{m+1}\Pr(A\in I,\ MD\in J,\ 0<Z_{U_\ell}-A<D\ \text{for all }\ell)\\
&\qquad\longrightarrow
\int_I\int_J h(x,x)(g f(x))^m\,dg\,dx
\end{split}
\tag{6}
\]
uniformly over typical tuples. There are \((1-o(1))M^m\) such distinct tuples, and Section 2 bounds all others. Hence
\[
M\mathbb E[1_{\{A\in I,\ MD\in J\}}(W)_m]
\longrightarrow \int_I\int_J h(x,x)(g f(x))^m\,dg\,dx.
\tag{7}
\]
The case \(m=0\) is just the two-score local limit. The event \(W=0\) is obtained from the alternating Bonferroni upper and lower bounds on \(\sum_{m=0}^q(-1)^m(W)_m/m!\), valid pointwise for any nonnegative integer \(W\). For any fixed \(t\), the same bounds after multiplication by \(\binom Wt\) use the identity
\(\binom Wt\binom{W-t}{m}=(W)_{t+m}/(t!m!)\) for \(W\ge t\), with both sides zero when \(W<t\). Taking the limit for each fixed truncation in (7), then sending the truncation to infinity, gives (1). Bounded \(g\) and bounded Gaussian density make the exponential series uniformly convergent. No conditional independence of actual subset sums is assumed.

### 4. Lower constant and uniformity

Apply (1) with \(t=0\), \(I=[-L,L]\), \(J=(0,R]\) and take first the limit in \(n\), then \(L,R\to\infty\). Monotone convergence yields
\[
\liminf M\Pr(D>0,\ S,T\text{ adjacent})\ge
\int_\mathbb R\frac{h(x,x)}{f(x)}\,dx
=\frac1{1-\rho}.
\]
Indeed \(h(x,x)/f(x)\) equals
\((2\pi v)^{-1/2}(1-\rho^2)^{-1/2}
\exp[-x^2(1-\rho)/(2v(1+\rho))]\).
The Gaussian integral is \(1/(1-\rho)\). The distribution of the input is exchangeable under coordinate permutations interchanging \(S,T\), so the probability of the opposite orientation is exactly the same, even without symmetry of the input density. This proves (2). For disjoint pairs \(a=0\), \(\rho=-b/(1-b)\) and \(1/(1-\rho)=1-b\). There are \(M\binom{n-j}j/2\) unordered disjoint pairs, giving (3). Compact uniformity follows by contradiction and subsequence compactness: any violating sequence \(j/n\) in a compact interval has a convergent subsequence to which the proved bound applies.

## Scope and next obligation

The source asks only for a positive constant near \(b_*\). The public Ross note already claims that, so the proof above is an independent stronger result, not a counted original resolution. The probability law (1) concerns a bounded microscopic gap and a bounded centered level. The lower limit (2) follows by monotone exhaustion; an **upper** limit would require a uniform-integrability estimate for adjacent pairs with large scaled gaps or extreme levels. This is not established by fixed-window Poisson convergence, and the formula \(1-b\) is not asserted as a full asymptotic equality. The boundary \(b=1/2,a=0\) is excluded: complement symmetry forces exactly one adjacent complementary pair, and the full-pattern affine argument has no outside block there.

Sources: MO 512617, https://mathoverflow.net/questions/512617/are-adjacent-subset-sum-neighbors-disjoint-as-often-as-expected (asked 25 June 2026); Ross, https://zenodo.org/records/20767119 (19 June 2026), companion https://michaelmross.github.io/within_layer_companion.html; further concentration claim https://zenodo.org/records/21000026. Related local REM method for number partitioning: Borgs, Chayes, Mertens, Nair, Random Structures & Algorithms (2009), https://www.microsoft.com/en-us/research/publication/proof-local-rem-conjecture-for-number-partitioning-i-constant-energy-scales/. These links were located 6 December 2026; no claim that the full local REM literature has been exhausted. The proof here is self-contained modulo classical Hoeffding, Fourier inversion and Plancherel.
