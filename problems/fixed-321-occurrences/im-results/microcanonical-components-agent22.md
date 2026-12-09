# Microcanonical component laws for exactly r classical 321 occurrences

Agent 22, 2026-12-01. Candidate companion to the [joint occurrence asymptotic](joint-occurrence-saddle-agent22.md), [global supercritical transfer](global-supercritical-agent22.md), and [marked renewal theorem](marked-renewal-components-agent22.md). All analytic prerequisites and the present theorem require independent mathematical review. No original-conjecture count increment.

The measure is uniform on permutations of length n having **exactly** r classical 321 occurrences. The earlier weak joint Gibbs limit cannot justify conditioning on one integer count. The new ingredient is an anisotropic two-dimensional stable–normal local limit theorem.

## 1. Statements

Use the primitive direct-sum generating function
\[
 J(w,y)=I(w/4,y)=\sum_{\omega\ {\rm sum\text{-}indecomposable}}
       (w/4)^{|\omega|} y^{R(\omega)}.
\]
At the critical value \(y_*\), \(J(1,y_*)=1\). The previous theorem gives
\[
 J(w,y)=b(y)-a(y)\sqrt{1-w}+O(1-w),\quad
 a=a(y_*)=2\kappa/\beta>0,\quad b(y_*)=1
\]
locally uniformly in complex y near \(y_*\), in a common Delta-domain. Let \((L,K)\) denote length and cost of one primitive with probability \(4^{-|\omega|}y_*^{R(\omega)}\). Then
\[
 \mu=E K=1/\beta>0,\quad \sigma^2=\operatorname{Var}K>0,\quad
 f_a(x)=\frac{a}{2\sqrt\pi}x^{-3/2}e^{-a^2/(4x)},\quad x>0.
\]
Write \(M_n\) for the number of components, \(L_{(1)}\ge L_{(2)}\ge\cdots\) for their ranked lengths, and \(K_{\rm big}\) for the cost of the longest component (use the first in case of ties). Let \(\chi\) be the nonnegative integer law with pgf \(a(y_*v)/a\), the limiting cost law of a single primitive as its length tends to infinity.

**Theorem A (growing subcritical count).** Suppose \(r\to\infty\), \(r=o(\sqrt n)\), and let \(m_0=r/\mu\) (not necessarily an integer). With independent random variables \(Z,S,C\), where \(Z\sim N(0,\sigma^2/\mu^2)\), \(S\) has density \(f_a\), and \(C\sim\chi\),
\[
 \left(\frac{M_n-m_0}{\sqrt{m_0}},\
       \frac{n-L_{(1)}}{m_0^2},\ K_{\rm big}\right)
 \ \Longrightarrow\ (Z,S,C).
\tag{A}
\]
A unique giant exists with probability tending to one, and has length \(n-O_{\Pr}(r^2)\). Conditional on its length/cost and component count, its position is uniform when unique.

**Theorem B (exact critical count).** Suppose \(r/\sqrt n\to t\in(0,\infty)\), so \(m_0=r/\mu\), \(s=t/\mu\). Then
\[
 \frac{M_n-m_0}{\sqrt{m_0}}\Longrightarrow N(0,\sigma^2/\mu^2).
\tag{B1}
\]
Independently of this limit, the ranked normalized lengths converge in \(\ell^1\) to the ranked jumps of a positive \(1/2\)-stable subordinator with parameter \(b_0=a s=2\kappa t\), conditioned on their total being one. More precisely, start with residual \(u=1\); iteratively take a size-biased jump of size \(v\in(0,u)\) from density
\[
 Q_{b_0}(v\mid u)=
 \frac{b_0}{2\sqrt\pi\,u}\,v^{-1/2}
 \frac{f_{b_0}(u-v)}{f_{b_0}(u)},
 \qquad f_{b_0}(x)=\frac{b_0}{2\sqrt\pi}x^{-3/2}e^{-b_0^2/(4x)},
\tag{B2}
\]
and replace \(u\) by \(u-v\). Decreasing rearrangement of this infinite sequence defines the limit at every \(b_0>0\). The costs of any fixed number of size-biased sampled components converge to iid copies of \(\chi\), independent of the normalized lengths and the Gaussian in (B1). This conditional Poisson–Kingman law is generally not the unconditioned \({\rm PD}(1/2,1/2)\) law from the critical Gibbs theorem.

**Theorem C (exact linear density).** Suppose \(r/n\) stays in a compact subinterval of \((0,\infty)\). Choose the unique supercritical weight \(y=e^{t_0}\) from the global theorem with \(p'(t_0)=r/n\). Let \(x_y=1/g(y)\) and now use primitive probability \(x_y^{|\omega|}y^{R(\omega)}\); denote \(m=E L\), \(k=E K\), \(d=(1/m,k/m)\). With the positive definite covariance \(\Sigma\) defined in the marked renewal theorem,
\[
 \frac{M_n-n/m}{\sqrt{n\,(\Sigma_{11}-\Sigma_{12}^2/\Sigma_{22})}}
 \Longrightarrow N(0,1).
\tag{C1}
\]
The largest component is \(\Theta_{\Pr}(\log n)\), uniformly on that compact density interval.

Moreover, in some fixed right-neighborhood of \(y_*\), put \(q=4x_y<1\), \(\lambda_0=-\log q>0\), and
\[
 D_y=\frac{a(y)}{2\sqrt\pi}\frac{q}{1-q},\qquad
 h_n=\frac{\log n-\frac32\log\log n+\log(D_y\lambda_0^{3/2}/m)}{\lambda_0}.
\]
If y ranges over a compact subset of this right-neighborhood (bounded away from \(y_*\)), then uniformly for integer \(H\) with \(H-h_n\) bounded,
\[
 \Pr(L_{(1)}\le H)
 = \exp\{-\exp[-\lambda_0(H-h_n)]\}+o(1).
\tag{C2}
\]
The lattice centering is explicit; no continuous Gumbel convergence without lattice qualifications is asserted. In particular there is a \(-\frac32\log\log n\) correction to the logarithmic maximum under exact occurrence conditioning.

## 2. Renewal representation and anisotropic local limit

Let \((L_i,K_i)\) be independent critical primitives, write \(S_j=\sum_{i\le j}L_i\), \(T_j=\sum_{i\le j}K_i\), and \(P_j(N,R)=\Pr(S_j=N,T_j=R)\). For positive n, the normalizing constant of the uniform law with exactly r occurrences is
\[
 U_{n,r}=4^{-n}y_*^r a_r(n)=\sum_{j\ge1}P_j(n,r).
\tag{1}
\]
Unique direct-sum decomposition and additivity of decreasing triples prove this identity; each specified primitive sequence of totals n,r has weight \(4^{-n}y_*^r\). Positive lengths make the index j of a renewal at n unique.

The primitive kernel and its analyticity give, uniformly for small real parameters, with the principal square root,
\[
 E e^{i\theta L+i\phi K}=J(e^{i\theta},y_*e^{i\phi})
 = b(y_*e^{i\phi})-a(y_*e^{i\phi})\sqrt{1-e^{i\theta}}+O(|\theta|).
\]
Using the analytic logarithm near 1,
\[
 \log E e^{i\theta L+i\phi(K-\mu)}
 =-a\sqrt{-i\theta}-\frac{\sigma^2\phi^2}2
   +O(|\theta|+|\phi|^3+|\phi|\sqrt{|\theta|}).
\tag{2}
\]
The error is \(o(\sqrt{|\theta|}+\phi^2)\), so the modulus is bounded by \(\exp(-c\sqrt{|\theta|}-c\phi^2)\) for small real parameters. Absolute convergence on the torus follows from the critical probability law. There is no other modulus-one point: the primitives \((1,0),(2,0),(3,1)\) have positive probability, and their phases must agree at modulus one, forcing \(\theta=\phi=0\) modulo \(2\pi\). Compactness supplies a uniform gap away from the origin.

Set \(\varphi_\sigma(z)=(2\pi\sigma^2)^{-1/2}e^{-z^2/(2\sigma^2)}\). Substitute \(\theta=u/j^2\), \(\phi=v/\sqrt j\) in (2), multiply by j and take limits. The centered scaled characteristic function converges to \(\exp(-a\sqrt{-iu}-\sigma^2v^2/2)\). The small-arc bound gives integrable majorant \(\exp(-c\sqrt{|u|}-cv^2)\); the far-arc scaled integral is \(O(j^{5/2}\rho^j)\) with \(\rho<1\). Fourier inversion thus gives the uniform local theorem
\[
 \boxed{
 \sup_{N,R\in\mathbb Z}\left|
 j^{5/2}P_j(N,R)-
 f_a(N/j^2)\,\varphi_\sigma((R-\mu j)/\sqrt j)
 \right|\longrightarrow0.}
\tag{3}
\]
Here \(f_a(x)=0\) at \(x\le0\), continuously extended there. The inverse stable transform is the stated density because its Laplace transform is \(e^{-a\sqrt z}\) (elementary Gaussian integral after substitution \(x=a^2/(4v^2)\)); the other transform is Gaussian. The established \(L^1\) convergence bounds the inversion error uniformly over all lattice points.

For later use the previous marked-renewal result gives, with \(p_{\ell,c}=\Pr(L=\ell,K=c)\),
\[
 \frac{p_{\ell,c}}{a\ell^{-3/2}/(2\sqrt\pi)}\longrightarrow\chi(c).
\tag{4}
\]
Indeed \(\Pr(L=\ell)\sim a\ell^{-3/2}/(2\sqrt\pi)\) and the conditional cost pgfs converge locally uniformly around 1 to \(a(y_*v)/a\). Their uniform positive exponential moment gives tightness, and any subsequential law is uniquely determined by that pgf, proving convergence of every mass. This includes \(\chi(c)=0\).

## 3. Exact critical count: stable bridge

Assume \(r/\sqrt n\to t>0\). Write \(j=m_0+z\sqrt{m_0}\) for lattice j and z in a bounded interval. Then \(j/\sqrt n\to s=t/\mu\), \((r-\mu j)/\sqrt j\to-\mu z\), uniformly on compact z-intervals. By (3),
\[
 P_j(n,r)=m_0^{-5/2}[f_a(1/s^2)\varphi_\sigma(-\mu z)+o(1)].
\]
The joint occurrence theorem supplies the essential normalization (not merely a weak critical Gibbs law):
\[
 U_{n,r}\sim \frac{\beta\kappa r}{\sqrt\pi\,n^{3/2}}
 e^{-\kappa^2 r^2/n}
 =\frac{f_a(n/m_0^2)}{\mu m_0^2}.
\tag{5}
\]
The last equality uses \(a=2\kappa/\beta\) and \(\mu=1/\beta\). Divide and sum over lattice j with z in a compact interval. The resulting limit density \(\mu\varphi_\sigma(-\mu z)\) integrates to one, so no mass remains outside growing central windows. This proves (B1).

Given \(M_n=j\), the primitive sequence is iid conditioned on the two totals n,r, hence exchangeable. Sample distinct components without replacement, successively with probabilities proportional to their lengths among remaining components. For sample lengths \(\ell_i\), costs \(c_i\), \(i\le h\), put \(N'=\sum_i\ell_i\), \(R'=\sum_i c_i\). Exact counting for fixed h gives
\[
 \Pr(\ell_i,c_i,\ i\le h\mid M_n=j)=
 (j)_h
 \prod_{i=1}^h\frac{\ell_i p_{\ell_i,c_i}}{n-\sum_{v<i}\ell_v}
 \frac{P_{j-h}(n-N',r-R')}{P_j(n,r)} .
\tag{6}
\]
Here \((j)_h=j(j-1)\cdots(j-h+1)\); the ratio is understood for valid remaining totals. If fewer than h components exist, pad with zero lengths; this is absent in central windows for large n.

Set \(x_i=\ell_i/n>0\) on compact subsets of \(\sum_i x_i<1\), and keep \(c_i\) fixed. For bounded z the denominator has strictly positive leading coefficient bounded away from zero. By (3) the Gaussian factors in the ratio cancel uniformly, since deleting h fixed components with fixed costs changes \((r-\mu j)/\sqrt j\) by \(o(1)\). Also
\[
 f_a((1-\sum_i x_i)/s^2)/f_a(1/s^2)
 = f_{a s}(1-\sum_i x_i)/f_{a s}(1).
\]
Use (4) and \((j)_h\sim s^h n^{h/2}\) in (6):
\[
 n^h \Pr(\ell_i,c_i,\ i\le h\mid M_n=j)
 \longrightarrow
 \left(\frac{a s}{2\sqrt\pi}\right)^h
 \prod_{i=1}^h\frac{x_i^{-1/2}\chi(c_i)}
                         {1-\sum_{v<i}x_v}
 \frac{f_{a s}(1-\sum_i x_i)}{f_{a s}(1)} .
\tag{7}
\]
This is the product of successive kernels (B2) and iid costs, independent of z.

To verify full mass and \(\ell^1\) convergence, observe for any b>0,
\[
 u f_b(u)=\frac b{2\sqrt\pi}\int_0^u v^{-1/2} f_b(u-v)\,dv .
\tag{8}
\]
Both sides have Laplace transform \(b e^{-b\sqrt z}/(2\sqrt z)\) and are continuous for u>0. Thus (B2) is normalized for every residual u>0. The residual is positive and decreasing. For each \(\epsilon>0\), when \(u\in[\epsilon,1]\), the probability to choose \(v\in[\epsilon/4,\epsilon/2]\) is bounded below by a positive constant, by continuity and positivity on the compact set. The residual cannot stay above \(\epsilon\) forever: the number of such jumps before falling below \(\epsilon\) is bounded by \(4/\epsilon\), while conditional on not yet leaving the interval the waiting time to each such jump has a geometric tail. Hence the residual tends to zero almost surely. By the Poisson point process Palm identity, the size-biased order of atoms of intensity \(b/(2\sqrt\pi)x^{-3/2}\,dx\), conditioned on their sum being u, has kernel (B2): the factor \(v/u\) multiplies the atom intensity and the remaining independent total density \(f_b(u-v)\), normalized by \(f_b(u)\). This constructs a version of that conditional law for every u>0 without ambiguity at a null conditioning event.

Riemann sums over interior compacts in (7), finite cost sets and the central-window Gaussian limit prove joint finite-dimensional convergence. Since the limit integrates to one, no mass escapes to boundary faces, large costs or distant j. The limiting total is one, so for each fixed h the finite-n residual after h sampled lengths converges in law and expectation (bounded by one); its limiting expectation tends to zero by bounded convergence. Markov's inequality and truncation imply \(\ell^1\) convergence of normalized size-biased sequences jointly with the Gaussian and any fixed number of costs. Sorting is a contraction in \(\ell^1\) for nonnegative sequences (first for finite sequences by exchange of crossed pairings, then truncation), proving the ranked-length assertion.

## 4. Growing subcritical count: one giant and a stable remainder

Assume \(r\to\infty\), \(r=o(\sqrt n)\), so \(m_0^2=o(n)\). Now (5) simplifies to
\[
 U_{n,r}\sim a m_0/(2\mu\sqrt\pi\,n^{3/2}).
\tag{9}
\]
For \(j=m_0+z\sqrt{m_0}\) and \(\ell=x m_0^2\) integers with z in a compact interval and \(x\) in a compact subset of \((0,\infty)\), \(n-\ell>n/2\) for large n. A component of this length is unique. The exact mass for a primitive sequence of j components with such a giant of cost c and total remainder length \(\ell\), before dividing by \(U_{n,r}\), is
\[
 j\,p_{n-\ell,c}\,P_{j-1}(\ell,r-c).
\tag{10}
\]
The factor j chooses the giant position without overcount. For fixed c, (3),(4) give uniformly in these windows
\[
 j\,p_{n-\ell,c}\,P_{j-1}(\ell,r-c)
 =
 \frac{a}{2\sqrt\pi}n^{-3/2}m_0^{-3/2}
 [\chi(c)\,f_a(x)\varphi_\sigma(-\mu z)+o(1)] .
\]
Divide by (9) and use mesh widths \(1/\sqrt{m_0}\) and \(1/m_0^2\). Riemann sums converge on compact windows and finite cost sets to product density/mass
\(\mu\varphi_\sigma(-\mu z) f_a(x)\chi(c)\).
Its total integral and sum are one. Thus these events exhaust probability in the limit, including existence of the unique giant. This proves (A). Exchangeability gives the exact uniform position assertion. The stable remainder has infinite mean, so (A) is distributional/tightness, not moment convergence.

## 5. Exact linear density: conditional Gaussian and logarithmic maximum

Fix a compact positive density interval; the global theorem puts the required y in a compact subset of \((y_*,1)\). All analytic neighborhoods and exponential moment bounds for primitives can be taken uniformly there by finite subcover. Spectral and Fourier gaps in the marked renewal theorem are uniform by continuity and compactness. Put \(v=\Sigma_{11}-\Sigma_{12}^2/\Sigma_{22}>0\).

Under the Gibbs law at y the joint local theorem gives for integer j with \(z=(j-n/m)/\sqrt n\) bounded and at exact cost \(r=n k/m\),
\[
 \Pr(M_n=j,R_n=r)
 =n^{-1}\left[\frac{e^{-z^2/(2v)}}{2\pi\sqrt{\det\Sigma}}+o(1)\right].
\]
The marginal local theorem from the global transfer gives
\(\Pr(R_n=r)\sim (2\pi n\Sigma_{22})^{-1/2}\); \(\Sigma_{22}=p''(\log y)\) by the same primitive normalization. Conditional on \(R_n=r\) the Gibbs law is exactly uniform on permutations with r occurrences. Divide, sum over central j, and use that the resulting Gaussian density integrates to one. Uniformly on the compact density interval this proves (C1).

For logarithmic extremes use iid supercritical primitives conditioned to have a renewal at both totals n,r. The conditioning probability is \(U^{(y)}_{n,r}=x_y^n y^r a_r(n)\asymp n^{-1/2}\) uniformly by the density saddle theorem. The first n unconditioned primitive lengths have exponential upper tail, hence \(\Pr(\max_{i\le n} L_i>C\log n)=o(n^{-1/2})\) for C sufficiently large. This remains negligible after conditioning, and no sequence reaching n has more than n components. For the lower bound choose \(b>0\) small so the first \(\lfloor b n\rfloor\) iid components have total length below n except with exponentially small probability (Chernoff bound from uniform exponential moment and bounded mean). At every length \(\ell\) there is a zero-cost sum-indecomposable permutation, the cyclic shift \(2,3,\ldots,\ell,1\) for \(\ell\ge2\) and singleton for \(\ell=1\). Thus \(\Pr(L\ge\ell)\ge x_y^\ell\). For c>0 sufficiently small, the probability all first \(\lfloor b n\rfloor\) lengths are below \(\lceil c\log n\rceil\) is at most \(\exp(-n^\delta)\) with uniform \(\delta>0\). Both exceptional events remain negligible under conditioning of order \(n^{-1/2}\), so the first \(\lfloor b n\rfloor\) components are present and include one of at least the indicated length. This proves logarithmic order.

## 6. Sharp lattice extreme law in the near-critical supercritical interval

Shrink a right-neighborhood of \(y_*\) so the primitive square-root expansion holds and \(a(y)>0\). Uniformly over compact subsets therein, coefficient transfer gives
\[
 \Pr_y(L=\ell)=(4x_y)^\ell [w^\ell]J(w,y)
 \sim \frac{a(y)}{2\sqrt\pi}\ell^{-3/2}q^\ell .
\]
Summing the geometric tail with its slowly varying power factor (dominated by a uniform geometric sequence on a compact y-set) gives
\[
 P_H:=\Pr_y(L>H)\sim D_y H^{-3/2}q^H.
\tag{11}
\]
Thus for bounded \(H-h_n\), \((n/m)P_H=\exp[-\lambda_0(H-h_n)]+o(1)\), bounded above and away from zero.

For iid supercritical primitive increments \((L,K)\), the covariance is positive definite and lattice span full since support contains \((1,0),(2,0),(3,1)\) whose differences span \(\mathbb Z^2\). Centered joint characteristic function has positive definite quadratic form as its log modulus near zero by exponential moments; away from zero it has a strict gap by support. The ordinary two-dimensional Gaussian local limit for sums follows by the same inversion proof as (3), with both coordinates scaled by \(\sqrt j\) and Gaussian majorant, uniformly on compact y-sets. In particular for \(j=n/m+O(\sqrt n)\) the two-total mass at n,r is \(j^{-1}\) times a positive Gaussian density evaluated at their bounded centered standardized vector, with relative error tending to zero. It is bounded below by \(c_W/j\) for a fixed central window of width \(W\sqrt n\). Every other lattice mass is bounded above by \(C/j\) uniformly. If we delete a fixed h increments whose total length and cost are \(O(\log n)\), the remaining-sum/original-sum probability ratio tends uniformly to one in the window: the arguments of the two normal densities differ by \(O(\log n/\sqrt n)\) and prefactors are asymptotic.

Let \(N_H\) count components of length \(>H\). Given \(M_n=j\), exchangeability gives
\[
 E[(N_H)_h\mid S_j=n,T_j=r]
 =(j)_h E\left[
 {\bf 1}_{L_1,\ldots,L_h>H}
 \frac{P^{(y)}_{j-h}(n-\sum_{i\le h}L_i,\ r-\sum_{i\le h}K_i)}
      {P^{(y)}_j(n,r)}
 \right].
\tag{12}
\]
The ratio is bounded by a constant depending on W,h by the local bounds above. For fixed h choose C large enough that the probability one of the first h increments has length or cost above \(C\log n\), jointly with all h lengths exceeding H, is \(o(P_H^h)\): by independence it is at most \(h\Pr(L+K>C\log n)P_H^{h-1}\), which suffices by uniform exponential moments and \(P_H\asymp1/n\). On the complementary event removed length/cost are \(O(\log n)\), so the ratio tends uniformly to one. Thus factorial moments (12) equal \((j)_h P_H^h(1+o(1))\), uniformly in central j and allowed y,H. As \(j/(n/m)\to1\), they equal the factorial moments of Poisson parameter \(\Lambda_n=(n/m)P_H\) up to \(o(1)\) for each fixed h.

Apply finite Bonferroni inequalities for the probability of zero exceedances to the first \(2h\) and \(2h+1\) factorial moments divided by factorials. Take n large then h large; the corresponding partial sums of \(e^{-\Lambda_n}\) converge uniformly for bounded \(\Lambda_n\). Thus \(\Pr(N_H=0\mid M_n=j)=e^{-\Lambda_n}+o(1)\) uniformly over the central window. By (C1) probability outside a sufficiently wide window is arbitrarily small. Let its width tend to infinity after n, proving the same formula unconditionally in j. Equation (11) gives (C2). This handles the actual lattice maximum instead of asserting an unjustified continuous Gumbel law.

## Scope, priority, and proof obligations

Decisive inputs from earlier work are the exact scan/primitive reciprocal Delta-domain, uniform joint occurrence asymptotic (5) in the growing sublinear range, and global linear-density and marked renewal laws. In particular normalization matching in Sections 3 and 4 excludes spurious tails, avoiding unjustified use of a stable local limit in the far tail.

Stable subordinators, Poisson–Kingman laws, and Gaussian and stable local limits are classical. The novelty candidate here is their exact-cost combination for classical 321 permutations, with explicit critical parameter \(2\kappa t\), stable subcritical giant remainder, conditional Gaussian block count and logarithmic extreme correction in the linear regime. A scoped search 1 Dec 2026 retrieved Waite [arXiv:2506.05712](https://arxiv.org/abs/2506.05712) on fixed-count bounds, Janson's [321-avoiding permutation paper](https://doi.org/10.1002/rsa.20806) on other patterns in the avoidance class, and general Poisson–Kingman literature; no exact-cost component theorem of the stated form was located. This is not exhaustive novelty clearance. Independent review of all analytic prerequisites and the new local-limit arguments remains necessary; no Lean formalization is claimed.
