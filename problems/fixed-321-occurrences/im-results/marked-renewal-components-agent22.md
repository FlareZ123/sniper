# Direct-sum component phases and critical marked-renewal limits for classical 321

Agent 22, 2026-12-01. Candidate companion to the [exact arc decomposition](arc-defect-theorem-agent14.md), [compact pole](large-r-pole-asymptotic-agent22.md), [critical occurrence law](joint-occurrence-saddle-agent22.md), and [global supercritical theorem](global-supercritical-agent22.md). All prerequisites and this new theorem still require independent review. This is not a new original-conjecture count.

For a permutation \(\pi\), write \(R(\pi)\) for its number of classical 321 occurrences. Its unique direct-sum decomposition has \(M(\pi)\) nonempty sum-indecomposable blocks \(\omega_i\), with lengths \(L_i\) and costs \(R_i=R(\omega_i)\). The decreasing pattern 321 cannot cross a direct-sum boundary, hence \(R(\pi)=\sum_i R_i\). Weight permutations of length \(n\) by \(y^{R(\pi)}\), where \(0<y<1\). Use
\[
 F(x,y)=\sum_\pi x^{|\pi|}y^{R(\pi)},\qquad
 I(x,y)=\sum_{\omega\ {\rm indecomposable}} x^{|\omega|}y^{R(\omega)}.
\]
Then \(F=1/(1-I)\), and a block-count marker gives \(F(x,y;u)=1/(1-u I(x,y))\).

The preceding papers prove a critical weight \(y_*\) with \(3.1902<1/y_*<3.191829\), and constants \(\beta,\kappa>0\). Put \(w=4x\), \(s=\sqrt{1-w}\), and \(J(w,y)=I(w/4,y)\). At the critical point the following positive constants have an intrinsic block meaning:
\[
 a=\frac{2\kappa}{\beta},\qquad
 \mu=\frac1\beta,\qquad
 \sigma^2=\left.\frac{d^2}{dt^2}\log J(1,y_*e^t)\right|_{t=0}>0.
\]
In fact \(J(1,y_*)=1\), and \(\mu,\sigma^2\) are the mean and variance of the cost of an independent critical primitive block, with probability \(4^{-|\omega|}y_*^{R(\omega)}\) on each block.

## Results

1. **Subcritical, \(0<y<y_*\).** Let \(b=I(1/4,y)\in(0,1)\). The block count \(M_n\) converges, including exponential moments locally at zero, to the law
\[
 \Pr(M=m)=m(1-b)^2b^{m-1},\quad m\ge1.
\]
There is one giant block with length \(n-O_{\Pr}(1)\). Given a limiting block count \(m\), its position is uniform among the \(m\) positions. The other \(m-1\) blocks converge jointly in total variation (as actual finite permutations, in their original order with the giant removed) to independent blocks of law \(4^{-|\omega|}y^{R(\omega)}/b\).

2. **Critical, \(y=y_*\).** If \(T\) has density \(t e^{-t^2/4}/2\) for \(t>0\), and \(G\) is a standard normal independent of \(T\), then the following joint limit holds, also with convergence of all polynomial moments:
\[
 \boxed{
 \left(\frac{M_n}{\sqrt n},\ \frac{R_n-\mu M_n}{n^{1/4}}\right)
 \ \Longrightarrow\ 
 \left(\frac{T}{a},\ \sigma\sqrt{\frac{T}{a}}\,G\right).}
 \tag{1}
\]
Thus the second-order occurrence fluctuations after subtracting the random number of blocks are a normal scale mixture, at the strictly smaller scale \(n^{1/4}\). In particular \((M_n,R_n)/\sqrt n\Rightarrow (T/a,\mu T/a)\), consistent with the previously proved marginal Rayleigh occurrence law.

The normalized ranked component lengths converge in the \(\ell^1\) topology to Poisson--Dirichlet \({\rm PD}(1/2,1/2)\). More explicitly, choose blocks sequentially without replacement with probability proportional to their length among remaining blocks. Their successive fractions of the remaining length converge jointly to independent \(V_j\sim{\rm Beta}(1/2,(j+1)/2)\). The limiting size-biased lengths are \(V_j\prod_{i<j}(1-V_i)\), with almost surely unit sum.

3. **Supercritical, \(y_*<y<1\).** Let \(g(y)>4\) be the preceding global growth constant and \(x_y=1/g(y)\). Under independent primitive law \(\Pr_y(\omega)=x_y^{|\omega|}y^{R(\omega)}\), put \(m=E L\), \(r=E R\), \(d=(1/m,r/m)\). The block-count/occurrence vector has mean \(nd+O(1)\), covariance \(n\Sigma+O(1)\), and the joint central and lattice local central limit theorems, with strictly positive definite
\[
 \Sigma=\frac1m E\left[
 \begin{pmatrix}1-d_1 L\\R-d_2 L\end{pmatrix}
 \begin{pmatrix}1-d_1 L&R-d_2 L\end{pmatrix}\right].
 \tag{2}
\]
The largest block length is \(\Theta_{\Pr}(\log n)\): there are positive \(c,C\) depending on \(y\) such that its probability of lying between \(c\log n\) and \(C\log n\) tends to one.

The results distinguish the component structure in all three regimes, including a marked second-order critical theorem and a joint supercritical local limit.

## 1. Analytic properties of the primitive kernel

The earlier compact pole result supplies a meromorphic \(\mathcal F(z,y)\), where \(F(x,y)=\mathcal F(C(x),y)\), \(C(x)=2/(1+\sqrt{1-4x})\). Near \((z,y)=(2,y_*)\) its reciprocal is analytic, because
\[
 \mathcal F(z,y)=\frac{A(z,y)}{1-\nu(z,y)}+H(z,y),\quad A(2,y_*)>0,
\]
with a simple Perron eigenvalue \(\nu\). In particular \(1/\mathcal F=(1-\nu)/(A+H(1-\nu))\) is analytic near that point. Set \(J(w,y)=1-1/F(w/4,y)\). Its local expansion is
\[
 J(w,y)=b(y)-a(y)\sqrt{1-w}+O(1-w),                  \tag{3}
\]
with \(b,a\) analytic near \(y_*\), \(b(y_*)=1\), \(a(y_*)=a=2\kappa/\beta>0\). This last identity follows from the critical singularity \(F(w/4,y_*)\sim\beta/(2\kappa\sqrt{1-w})\). Also
\[
 F(1/4,y)=\frac{\beta}{1-y/y_*}+O(1),\qquad
 b(y)=1+\frac{y/y_*-1}{\beta}+O((y-y_*)^2).
 \tag{4}
\]

We justify the coefficient and uniform-parameter meaning of (3), not merely a formal reciprocal identity. At \(y=y_*\) the primitive coefficients are nonnegative. For real \(0\le w<1\) the series for \(F\) converges and the formal nonnegative sum \(\sum_{k\ge0}J(w,y_*)^k=F(w/4,y_*)\) implies \(J(w,y_*)<1\). Since \(F\) tends to infinity at \(w=1\), monotone convergence gives \(J(1,y_*)=1\); consequently the primitive series converges absolutely and uniformly on the closed unit disk. The singleton block and the block 21 give positive coefficients of \(w,w^2\). Thus \(|J(w,y_*)|<1\) for \(|w|\le1,\ w\ne1\). Indeed in the interior the bound is strict by monotonicity of the modulus bound, and on the unit circle equality requires the phases of the first and second powers to agree, forcing \(w=1\).

The preceding off-axis compact-transfer proof gives analyticity of \(F(w/4,y)\) near the compact subset of the closed unit disk outside any small neighborhood of \(w=1\), uniformly for \(y\) near \(y_*\). At \(y=y_*\) it has no zeros there: in the interior this follows from \(F=1/(1-J)\), and on the boundary by continuity and \(|J|<1\). Shrinking the complex parameter neighborhood, the reciprocal is analytic on a slightly enlarged region away from \(w=1\). Near \(w=1\) the local reciprocal construction above works in the principal square-root variable. These regions patch by the identity theorem, producing a common indented disk (Delta-domain) for \(J(w,y)\) near \(y_*\), with a convergent expansion in \(\sqrt{1-w}\). At real \(y\) near \(y_*\), including slightly larger than \(y_*\), the series of primitive coefficients agrees with this analytic continuation on the open unit disk and has radius at least one: the Taylor series at zero is that of an analytic function on the disk. Its limit as \(w\uparrow1\) is the finite \(b(y)\), so monotone convergence proves
\[
 b(y)=\sum_\omega 4^{-|\omega|}y^{R(\omega)}<\infty.
\]
In particular the critical primitive cost has an exponential moment. Differentiating (4) gives \(E R=\mu\), and the log-second derivative gives \(\sigma^2\). Positivity of the singleton cost-zero block and the cost-one block 321 shows \(\sigma^2>0\).

For each fixed \(0<y<y_*\) the earlier subcritical \(F\) is analytic in a Delta-domain and finite at \(w=1\), with
\[
 F(w/4,y)=\mathcal F(2,y)-2\Gamma(y)\sqrt{1-w}+O(1-w),\quad
 \Gamma(y)=\partial_z\mathcal F(2,y)>0.
\]
Here \(\mathcal F(2,y)>1\), so \(b(y)=1-1/\mathcal F(2,y)\in(0,1)\) and \(a(y)=2\Gamma(y)/\mathcal F(2,y)^2>0\). The same positivity and zero-free reciprocal argument gives (3) and its uniform complex-parameter extension near this \(y\). For all these subcritical and near-critical parameters, coefficient transfer from the convergent square-root expansion yields, locally uniformly in \(y\),
\[
 B_l(y):=[w^l]J(w,y)=\frac{a(y)}{2\sqrt\pi}l^{-3/2}(1+O(l^{-1})).
 \tag{5}
\]
The even powers are analytic and do not contribute the leading tail; the next nonanalytic power is \(3/2\). Uniformity follows from Cauchy estimates on a common small square-root neighborhood and the fixed outer Delta-domain. Choose the neighborhood so \(a(y)\ne0\).

## 2. Subcritical condensation

Fix a subcritical \(y\), abbreviate \(b=b(y),a_0=a(y)\). With block count marker \(u\),
\[
 \frac1{1-u J(w,y)}
 =\frac1{1-u b}-\frac{u a_0}{(1-u b)^2}\sqrt{1-w}+O(1-w).
\]
Since \(|J(w,y)|\le b<1\) on the closed disk, this expansion and the Delta-domain hold uniformly for complex \(u\) near one. Hence the probability generating function of \(M_n\) converges locally uniformly near \(u=1\) to \(u(1-b)^2/(1-u b)^2\); this proves the stated law and exponential moment convergence. For fixed \(m\),
\[
 [w^n]J(w,y)^m\sim m b^{m-1} B_n(y).
\]
This follows either by expanding (3) or by its tail transfer (5).

Conditional on \(M_n=m\), specify a giant position \(j\) and all remaining \(m-1\) actual blocks in their order, with total length \(q\) and product weight \(W=\prod 4^{-|\omega_i|}y^{R(\omega_i)}\). For all sufficiently large \(n\) the block in position \(j\) necessarily has length \(n-q\) and is the unique largest block. The probability of this specification is \(W B_{n-q}(y)/[w^n]J(w,y)^m\), tending to \(W/(m b^{m-1})\). The sum of these limits over the countable space of specifications is one. Pointwise convergence of probability masses on a countable space to a probability law implies total variation convergence (finite subsets with arbitrarily large limit mass suffice). Thus all the specified conditional conclusions follow. The limiting block count is tight, so the sum of small-block lengths is unconditionally tight as well.

## 3. Uniform coalescing pole coefficient lemma

We prove the elementary asymptotic needed for the two-scale critical limit rather than appealing to a real-parameter transfer theorem at a moving singularity. For complex \(\xi_n\) with \(\sqrt n\,\xi_n\to v\in\mathbb C\), uniformly for this scaled parameter in compact sets,
\[
 \sqrt n\,[w^n]\frac1{\sqrt{1-w}-\xi_n}
 \ \longrightarrow\ 
 \Phi(v)=\sum_{k\ge0}\frac{v^k}{\Gamma((k+1)/2)}
 =\frac1{\sqrt\pi}E e^{vT}.
 \tag{6}
\]
For \(n\) large, expand the geometric series on a sufficiently small fixed disk about zero. The coefficient is
\[
 \sum_{k\ge0}\xi_n^k\,\frac{\Gamma(n+(k+1)/2)}
                                {\Gamma((k+1)/2)\Gamma(n+1)}.
\]
For each fixed \(k\), Stirling's formula gives the claimed term after multiplying by \(\sqrt n\). For \(1\le k\le n\), put \(h=(k+1)/2\ge1\). Using \((\log\Gamma)'(z)\le\log z\) on \(z>0\) (Jensen's inequality for the log of a Gamma\((z,1)\) variable), the gamma ratio is at most \((n+h)^{h-1}\le(2n)^{h-1}\). If \(\sqrt n|\xi_n|\le M\), the absolute normalized summands are bounded by \(2^{(k-1)/2} M^k/\Gamma((k+1)/2)\), a summable sequence. The term \(k=0\) is bounded by the standard central binomial estimate. For \(k>n\), the positive generalized binomial coefficient is bounded above by \(\binom{n+\lceil h\rceil-1}{n}\le2^{n+\lceil h\rceil}\), so the entire tail is at most a constant times \(\sqrt n\,2^n\sum_{k>n}(2M/\sqrt n)^k=o(1)\). This proves the uniform coefficient limit. Finally \(E T^k=2^k\Gamma(1+k/2)\), and the gamma duplication formula gives \(E T^k/k!=\sqrt\pi/\Gamma((k+1)/2)\), proving the last equality.

## 4. Critical count and centered-cost mixture

In a common small neighborhood of \((u,y)=(1,y_*)\), write \(j(s,y)=J(1-s^2,y)\) in its analytic square-root extension. Since \(j_s(0,y_*)=-a\ne0\), the denominator \(1-u j(s,y)\) has exactly one local simple root \(s=\xi(u,y)\), analytic in the parameters, with
\[
 \xi(u,y)=\frac{u b(y)-1}{u a(y)}+O((u b(y)-1)^2).
\]
Here the error is uniform: divide the Taylor expansion of the denominator by the nonzero linear coefficient and use the analytic implicit solution, or Taylor-expand in the constant term with \(u,y\) near the specified point. Subtract the pole in the square-root variable:
\[
 \frac1{1-u J(w,y)}
 =\frac{A(u,y)}{\sqrt{1-w}-\xi(u,y)}+H(w,u,y),
 \qquad
 A(1,y_*)=\frac1a .
 \tag{7}
\]
The remainder is analytic in the local square-root variable and in the parameters. Away from the critical point in the closed disk, \(1-J(w,y_*)\ne0\), as proved in Section 1. Thus shrinking the common Delta-domain and parameter neighborhood ensures no other denominator zeros there. The subtraction (7) removes any local pole in the principal branch, whether it is inside or outside the unit circle. The remainder on the full common Delta-domain is uniformly bounded on compact subsets and has a uniform local square-root expansion. In particular \([w^n]H=O(n^{-3/2})\) uniformly: subtract its local constant (an entire constant function), use the \(O(\sqrt{1-w})\) local bound on an indented Cauchy contour, and exponential suppression on the outer arcs. The same coefficient estimate follows from standard uniform square-root transfer.

For bounded complex \(s_0,t_0\), choose the actual block and occurrence markers
\[
 u_n=\exp(s_0/\sqrt n-\mu t_0/n^{1/4}),\qquad
 y_n=y_*\exp(t_0/n^{1/4}).
\]
The analytic log of \(b(y_*e^t)\) has first two derivatives \(\mu,\sigma^2\) at zero, so
\[
 u_n b(y_n)=1+\frac{s_0+\sigma^2 t_0^2/2}{\sqrt n}
                       +O(n^{-3/4}).
\]
Consequently \(\sqrt n\,\xi(u_n,y_n)\to(s_0+\sigma^2t_0^2/2)/a\) uniformly on compact marker sets. Divide the coefficient of (7) by its value at \(u=1,y=y_*\). From (6) and \(A(u_n,y_n)\to1/a\), the joint moment generating functions converge locally uniformly (indeed on all compact marker sets) to
\[
 E\exp\left((s_0+\sigma^2t_0^2/2)\frac{T}{a}\right).
\]
This is the joint mgf in (1). Characteristic function convergence gives the asserted weak limit; local uniform complex convergence and Cauchy's differentiation formula give every polynomial moment. In particular the \(n^{1/4}\) fluctuation is nondegenerate. This derivation is valid even when the small occurrence tilt is supercritical: the simultaneous block tilt cancels the larger \(n^{-1/4}\) constant term, and the pole in (7) is tracked explicitly.

## 5. Critical macroscopic component sizes

Now fix the critical weight. Write \(B_l=B_l(y_*)\) and \(U(w)=(1-J(w,y_*))^{-1}\). By (3), \(U(w)\sim a^{-1}(1-w)^{-1/2}\). For every fixed \(m\ge0\), ordinary coefficient transfer gives
\[
 [w^N]U(w)^{m+1}\sim
 \frac{a^{-(m+1)}}{\Gamma((m+1)/2)}N^{(m-1)/2}.             \tag{8}
\]
The series count ordered sequences of blocks, including the empty sequence.

Choose distinct blocks successively by size-biased sampling (probability its length divided by the remaining total length); if fewer than \(m\) blocks exist, pad the sample with zero lengths. Let \(K_1,\ldots,K_m\) be the sampled lengths. For positive integers \(k_j\), \(q=\sum_j k_j\le n\), exact counting gives
\[
 \Pr(K_j=k_j,\ 1\le j\le m)=
 \frac{m!\,[w^{n-q}]U(w)^{m+1}}{[w^n]U(w)}
 \prod_{j=1}^m \frac{k_j B_{k_j}}{n-\sum_{i<j}k_i}.
 \tag{9}
\]
To see this, give the sampled blocks distinct labels in their sampling order, then arrange those labels in their order in the original sequence. There are \(m!\) orders, and the unsampled sequences form \(m+1\) gaps. This counts distinct positions correctly even for coincident sampled lengths. For each specification the product of sampling probabilities is as displayed, independent of the original order of the labeled blocks.

On compact subsets of the open simplex \(t_j>0,\sum_j t_j<1\), (5),(8),(9) give uniformly, when \(t_j=k_j/n\),
\[
 n^m\Pr(K_j=k_j,\ 1\le j\le m)\longrightarrow
 \frac{m!}{2^m\pi^{(m-1)/2}\Gamma((m+1)/2)}
 \frac{(1-\sum_j t_j)^{(m-1)/2}\prod_j t_j^{-1/2}}
      {\prod_{j=1}^m(1-\sum_{i<j}t_i)}.                     \tag{10}
\]
Transform to remaining-length fractions \(v_j=t_j/(1-\sum_{i<j}t_i)\). The Jacobian of the inverse triangular map is \(\prod_j(1-\sum_{i<j}t_i)\). After cancellation the density factors into independent \({\rm Beta}(1/2,(j+1)/2)\) densities. The constants agree by the gamma duplication identity:
\[
 \prod_{j=1}^m \frac{\Gamma((j+2)/2)}{\sqrt\pi\,\Gamma((j+1)/2)}
 =\frac{\Gamma((m+2)/2)}{\pi^{m/2}}
 =\frac{m!}{2^m\pi^{(m-1)/2}\Gamma((m+1)/2)}.
\]
Thus (10) has integral one. Riemann-sum convergence on interior compacts then implies weak convergence of the entire probability law (no boundary mass remains, since the total limiting interior mass is one). In particular for each fixed \(m\) the limiting fractions have the stated independent beta laws.

For the limiting infinite stick-breaking sequence the residual mass after \(m\) samples has expectation \(\prod_{j=1}^m(j+1)/(j+2)=2/(m+2)\). It decreases to zero almost surely. For finite \(n\), the residual mass is \(1-\sum_{j\le m}K_j/n\) and its expectation converges to the same value for each fixed \(m\), by bounded finite-dimensional convergence. Markov's inequality and then \(m\to\infty\) make the tails uniformly small in probability (as \(n\to\infty\)). Finite-dimensional convergence and these \(\ell^1\) tail estimates imply \(\ell^1\) weak convergence of the size-biased sequence; for instance approximate bounded Lipschitz tests by truncating the tail. Decreasing rearrangement of nonnegative sequences is a contraction in \(\ell^1\): finite sequences follow from the exchange inequality for matching two sorted lists, and truncation gives the infinite case. Therefore the ranked lengths converge to the ranked stick-breaking law, by definition \({\rm PD}(1/2,1/2)\).

A further marked consequence is that the costs of any fixed number of the sampled macroscopic blocks converge jointly to iid nonnegative integer variables with pgf \(a(y_*v)/a(y_*)\), independently of their limiting sizes. Indeed conditional on all block lengths, the primitive blocks' costs have independent pgfs \(B_l(y_*v)/B_l(y_*)\). Sampling depends only on lengths. By (5) these pgfs converge uniformly near \(v=1\) as \(l\to\infty\); the sampled lengths diverge in probability by (10), and the ratios are uniformly bounded there (including the finitely many small lengths, all having positive denominators). This gives joint marked convergence by bounded expectations and characteristic functions (or local exponential moment convergence). Existence of the limiting pgf follows from uniform exponential moments and tightness, and uniqueness from convergence near one. Thus macroscopic blocks themselves contain only a tight number of occurrences, despite the order-\(\sqrt n\) total count.

## 6. Supercritical joint normal/local normal laws

Fix \(y>y_*\), \(x_y=1/g(y)\). The global true-age theorem proves that the primitive series \(I(x,z)\) is analytic in a disk of radius strictly larger than \(x_y\), uniformly for complex \(z\) near \(y\); \(I(x_y,y)=1\) and \(I_x(x_y,y)>0\). In particular the primitive law on blocks has finite joint exponential moments of length and cost. Let \(p(s,t)\) be the analytic solution near zero of
\[
 e^s I(e^{-p(s,t)},ye^t)=1,\qquad p(0,0)=\log g(y).
\]
The first derivatives are \(d_1=1/E L\) and \(d_2=E R/E L\), by differentiating the normalization of primitive probabilities. For a direction \(\alpha=(\alpha_1,\alpha_2)\), differentiating twice yields the second directional derivative
\[
 \frac{1}{E L} E[(\alpha_1+\alpha_2 R-(\alpha\cdot d)L)^2],
\]
hence (2). The primitive blocks of length and cost \((1,0),(2,0),(3,1)\) all have positive probability. Vanishing of this square on the first two implies \(\alpha_1=0\) and \(\alpha\cdot d=0\), and vanishing on the third then gives \(\alpha_2=0\). Thus the Hessian is positive definite.

For small complex \(s,t\), \(1/(1-e^s I(x,ye^t))\) has a unique simple dominant pole at \(x=e^{-p(s,t)}\), with analytic residue coefficient \(c(s,t)\ne0\) (normalized to the form \(c/(1-x e^{p})\)). To justify uniqueness at zero, on \(|x|\le x_y\) a zero requires modulus equality and all primitive phases equal one; the length-one block forces \(x=x_y\). Analyticity on a larger disk and compactness then give a common slightly larger contour, with only the local simple zero, for small parameters. Subtraction and Cauchy's estimate imply locally uniformly
\[
 [x^n]\frac1{1-e^s I(x,ye^t)}
 = c(s,t)e^{n p(s,t)}+O((g(y)-\delta)^n)
\]
for some \(\delta>0\), shrinking the neighborhood if needed. Derivatives of the log mgf give the means, covariances, and joint CLT via Taylor expansion.

For the joint local CLT one must exclude all peripheral phase pairs, not just cost phases. Let \(u=e^{i\alpha}\), \(z=ye^{i\gamma}\). The primitive series is analytic in the same enlarged \(x\)-disk for every such pair, by absolute convergence of the positive coefficients at \(y\) (or the killed-transfer bound at that modulus). If \(u I(x,z)=1\) on \(|x|\le x_y\), equality of moduli forces \(|x|=x_y\) and the phase of every primitive weight \(u(x/x_y)^l(z/y)^r\) to be one. For the three primitive blocks listed above these equations first give \(x/x_y=1\) and \(u=1\), then \(z/y=1\). On any compact phase set bounded away from \((0,0)\) modulo \(2\pi\), the denominator therefore stays nonzero on a uniformly enlarged disk, and Cauchy's estimate makes those joint Fourier contributions exponentially small relative to \(g(y)^n\). On a small phase neighborhood, the positive definite Hessian gives a Gaussian majorant after scaling by \(\sqrt n\). Fourier inversion with this majorant and Taylor expansion gives uniform convergence over integer vectors \(k\):
\[
 \sup_{k\in\mathbb Z^2}\left|
 n\Pr((M_n,R_n)=k)-
 \frac{\exp(-(k-nd)^\top\Sigma^{-1}(k-nd)/(2n))}
 {2\pi\sqrt{\det\Sigma}}\right|\to0 .
\]
Indeed the centered scaled characteristic function converges in \(L^1\) over the expanding phase rectangle to the corresponding two-dimensional Gaussian transform; off-neighborhood errors are exponentially small even after the Jacobian factor \(n\). No extra lattice span occurs.

Finally, an iid sequence of primitive blocks conditioned to have a renewal at total length \(n\) gives exactly the weighted permutation distribution, since each specified sequence of total length \(n\) has probability \(x_y^n y^{R(\pi)}\), and positive lengths make the index of the renewal unique. The conditioning probability tends to \(c(0,0)>0\) by the simple-pole asymptotic. The first \(n\) iid block lengths have exponentially decaying upper tails, hence the maximum in the conditioned sequence is at most \(C\log n\) with probability tending to one. For the lower bound, a zero-cost sum-indecomposable permutation exists at every length \(l\ge1\): for \(l\ge2\) use the cyclic shift \(2,3,\ldots,l,1\), which has no decreasing triple and no proper direct-sum cut. Consequently \(\Pr(L\ge l)\ge x_y^l\). For a small \(c>0\) with \(c|\log x_y|<1\), the chance that the first \(\lfloor n/(2 E L)\rfloor\) iid lengths are all below \(\lceil c\log n\rceil\) tends to zero by independence. Their cumulative length is below \(n\) with probability tending to one by the law of large numbers. After conditioning on the renewal (probability bounded below), the first that many blocks are therefore present and one has length at least \(c\log n\), with probability tending to one. This proves the logarithmic scale.

## Scope and related work

The sequence-composition identity and the generic subcritical/critical/supercritical component-count transitions are classical composition-scheme mechanisms. In particular Banderier, Kuba, Wagner and Wallner, *Composition schemes: q-enumerations and phase transitions*, AofA 2024, [doi:10.4230/LIPIcs.AofA.2024.7](https://doi.org/10.4230/LIPIcs.AofA.2024.7), supplies related general limit-law theory; Banderier, Kuba and Wallner, *Phase transitions of composition schemes: Mittag-Leffler and mixed Poisson distributions*, Ann. Appl. Probab. 34 (2024), 4635--4693, supplies general critical size-refined results. This manuscript makes no priority claim for the abstract composition or Poisson--Dirichlet laws. Its contribution is the analytic primitive-kernel hypotheses for classical 321 weighting at the actual critical value, explicit constants, the marked \(n^{1/4}\) centered-cost mixture, and the full joint local limit throughout the supercritical interval. The above derivations are given directly, rather than relying on an unstated applicability of a general limit theorem. A scoped search also found Janson's 321-avoiding permutation pattern-limit paper (different statistic). No comprehensive external priority assessment, no independent review, and no Lean formalization are claimed.
