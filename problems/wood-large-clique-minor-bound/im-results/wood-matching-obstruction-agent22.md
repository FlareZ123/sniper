# Improved obstruction to Wood Conjecture 20 from matching-deleted complete graphs

**Classification:** author-established partial theorem; independent review pending. Not a complete solution of Wood Conjecture 20.

## Theorem

Let \\(\\varphi^{-1}=(\\sqrt5-1)/2\\). For every fixed real \\(\\lambda\\) with \\(0<\\lambda<\\varphi^{-1}\\), there are arbitrarily large integers \\(t\\), integers \\(k=\\lfloor\\lambda t\\rfloor+1\\), and \\(K_t\\)-minor-free graphs \\(G_t\\) on \\(n_t>t-1\\) vertices such that
\\[
\\#K_k(G_t)>\\binom{t-2}{k-1}\\left(n_t-\\frac{(k-1)(t-1)}{k}\\right).
\\]
Thus Wood's Conjecture 20 cannot hold with any threshold \\(\\lambda<\\varphi^{-1}\\). This improves the \\(0.553\\) obstruction in Shi–Wei, Appendix B.

## Graph construction and minor certificate

Fix a sufficiently small \\(\\varepsilon>0\\), and put \\(m=\\lfloor\\varepsilon t\\rfloor\\). Let
\\[
G_t=K_{\\underbrace{2,\\ldots,2}_{s=2m+1},\\underbrace{1,\\ldots,1}_{u=t-2-3m}}.
\\]
The graph has \\(n=2s+u=t+m\\) vertices and \\(c=s+u=t-m-1\\) parts. More generally, if the complement of an \\(n\\)-vertex graph contains a matching of size greater than \\(2(n-t)\\), then the graph has no \\(K_t\\) minor. To prove this, suppose a \\(K_t\\)-minor model has pairwise adjacent disjoint connected branch sets \\(B_1,\\ldots,B_t\\). Put \\(e=\\sum_i(|B_i|-1)\\leq n-t=m\\), let \\(X\\) be the vertices in non-singleton branch sets, and let \\(U\\) be unused vertices. If \\(r\\) branch sets are non-singleton, then \\(r\\leq e\\), so \\( |X|=r+e\\leq2e\\) and \\( |U|=n-(t+e)=m-e\\). Thus \\( |X\\cup U|\\leq m+e\\leq2m\\). Every missing matching pair must meet \\(X\\cup U\\); otherwise its two endpoints are singleton branch sets with no edge between them. Since the missing matching is disjoint, this would require \\( |X\\cup U|\\) to be at least its size, greater than \\(2(n-t)\\), a contradiction. In our construction \\(n=t+m\\) and the complement matching has size \\(2m+1\\), so the condition holds. Hence \\(G_t\\) has no \\(K_t\\) minor. This agrees with Wood's complete-multipartite criterion, which gives \\(T=\\min\\{\\lfloor(n+c)/2\\rfloor+1,n-n_1+2\\}=t\\) for \\(n+c=2t-1\\) and \\(n_1=2\\).

A clique chooses at most one vertex from each part. Hence
\\[
C_t(k):=\\#K_k(G_t)
=\\sum_j 2^j\\binom{2m+1}{j}\\binom{t-2-3m}{k-j}
=[z^k](1+2z)^{2m+1}(1+z)^{t-2-3m}.
\\]

## Entropy calculation

Write \\(h(x)=-x\\log x-(1-x)\\log(1-x)\\) for binary entropy with natural logarithms, and set
\\[
\\theta=\\frac{2\\lambda}{1+\\lambda}\\in(0,1).
\\]
Choose the single summand with \\(j=\\lfloor2\\varepsilon\\theta t\\rfloor\\), where \\(k=\\lfloor\\lambda t\\rfloor+1\\) so the strict source hypothesis \\(k>\\lambda t\\) is met. Stirling's formula gives
\\[
\\liminf_{t\\to\\infty}\\frac1t\\log C_t(\\lfloor\\lambda t\\rfloor+1)
\\geq F_\\lambda(\\varepsilon),
\\]
where
\\[
F_\\lambda(\\varepsilon)=2\\varepsilon h(\\theta)
+(1-3\\varepsilon)h\\!\\left(\\frac{\\lambda-2\\varepsilon\\theta}{1-3\\varepsilon}\\right)
+2\\varepsilon\\theta\\log2.
\\]
At \\(\\varepsilon=0\\), \\(F_\\lambda(0)=h(\\lambda)\\). Differentiating at zero and using \\(h'(\\lambda)=\\log((1-\\lambda)/\\lambda)\\),
\\[
\\begin{aligned}
F_\\lambda'(0)
&=2h(\\theta)-3h(\\lambda)+(3\\lambda-2\\theta)h'(\\lambda)+2\\theta\\log2\\
&=\\log\\big((1-\\lambda)(1+\\lambda)^2\\big)\\
&=\\log(1+\\lambda-\\lambda^2-\\lambda^3).
\\end{aligned}
\\]
The derivative is positive precisely when \\(\\lambda^2+\\lambda<1\\), i.e. \\(\\lambda<\\varphi^{-1}\\). For each such fixed \\(\\lambda\\), choose a sufficiently small fixed \\(\\varepsilon>0\\) so that \\(F_\\lambda(\\varepsilon)>h(\\lambda)\\). Since
\\[
\\frac1t\\log\\binom{t-2}{\\lceil\\lambda t\\rceil-1}\\longrightarrow h(\\lambda),
\\qquad \\frac{\\log(t+m)}t\\longrightarrow0,
\\]
we obtain \\(C_t(k)>(t+m)\\binom{t-2}{k-1}\\) for all sufficiently large \\(t\\). This is stronger than the strict violation required, because
\\[
(t+m)-\\frac{(k-1)(t-1)}k<t+m.
\\]

## Exact finite certificate

The executable test includes two exact witnesses: \\(t=50000,m=2500,k=30000,n=52500\\), and \\(t=1000000,m=10000,k=615000,n=1010000\\). The latter has \\(k/t=0.615\\), so it directly excludes every threshold \\(\\lambda<0.615\\) (not \\(\\lambda=0.615\\)); the asymptotic theorem uses \\(k=\\lfloor\\lambda t\\rfloor+1\\) and excludes every fixed \\(\\lambda<\\varphi^{-1}\\). Thus \\(G_t\\) has 5001 parts of size two and 42498 singleton parts. The first exact integer sum has 5002 terms and satisfies \\(C_t(30000)>52500\\binom{49998}{29999}\\). The stronger second witness has 20002 terms and satisfies \\(C_t(615000)>1010000\\binom{999998}{614999}\\); its clique count and comparison bound have bit lengths 961514 and 961505. Both inequalities are checked directly with arbitrary-precision integers and a divisibility-checked term recurrence; no floating-point calculation is used.

## Lean scope

`wood_phi_threshold_agent22.lean` is checked by Lean 4.36.0-rc2 with only `import Std`. It proves
\\[
(1-x)(1+x)^2-1=x-x^2-x^3,
\\]
the algebraic sign reduction used in the derivative test. It does not formalize the entropy limit or the graph-minor theorem; those remain mathematical proof obligations for independent reviewers.

## Relation to prior work and next step

Wood's 2016 Conjecture 20 is the exact statement. Shi–Wei (arXiv:2408.12082, 2024; JLMS 112(6), e70399, 2025) give asymptotically sharp exponent bounds when \\(t-k\\gg\\log_2t\\), and their Appendix B obtains a counterexample for \\(k/t\\leq0.553\\) from the special case with no singleton parts. Allowing a positive density of singleton parts yields the derivative threshold \\(\\varphi^{-1}\\approx0.618034\\). The next decisive task is independent reconstruction of the entropy lower bound and a search for constructions beyond the matching-deletion family; the exact conjecture for some threshold at least \\(\\varphi^{-1}\\) remains open.


## Exact saddlepoint optimum inside the matching-deletion family

The golden-ratio threshold is not merely the derivative at the empty-matching endpoint. It is the exact exponential transition for this one-parameter family. Put \\(\\phi=(1+\\sqrt5)/2\\), so \\(1+\\phi=\\phi^2\\) and \\(1+2\\phi=\\phi^3\\). For every \\(\\varepsilon\\in[0,1/3]\\), the coefficient bound \\(C_t(k)\\leq P(\\phi)/\\phi^k\\) gives
\\[
\\limsup_{t\\to\\infty}t^{-1}\\log C_t(\\lfloor\\lambda t\\rfloor+1)
\\leq (2-\\lambda)\\log\\phi.
\\]
For \\(4/(3\\phi^2)\\leq\\lambda\\leq1/\\phi\\), choose
\\[
\\varepsilon_*(\\lambda)=
\\frac{\\lambda-1/\\phi}{4/\\phi^2-3/\\phi}\\in[0,1/3].
\\]
At this parameter, the coefficient saddlepoint is exactly \\(x=\\phi\\): the selected proportions in the size-two and singleton parts are \\(2\\phi/(1+2\\phi)=2/\\phi^2\\) and \\(\\phi/(1+\\phi)=1/\\phi\\), and their weighted sum is \\(\\lambda=4\\varepsilon_*/\\phi^2+(1-3\\varepsilon_*)/\\phi\\). Stirling's formula for the corresponding summand attains the upper exponent. Therefore the maximum exponential rate over this family is exactly \\((2-\\lambda)\\log\\phi\\) throughout this interval. Its difference from the binomial benchmark rate \\(h(\\lambda)\\) is positive for \\(\\lambda<1/\\phi\\) and zero at \\(1/\\phi\\). Conversely, for \\(\\lambda\\geq1/\\phi\\), choose \\(x_0=\\lambda/(1-\\lambda)\\) in the coefficient bound. For every \\(\\varepsilon\\geq0\\), this gives exponent at most \\(h(\\lambda)+\\varepsilon\\log((1-\\lambda)(1+\\lambda)^2)\\leq h(\\lambda)\\), and \\(\\varepsilon=0\\) attains \\(h(\\lambda)\\). Thus the matching-deletion family has an exact exponential transition at \\(\\varphi^{-1}\\). This does not prove Wood's full graph-theoretic conjecture for arbitrary \\(K_t\\)-minor-free graphs.


## Novelty qualification

This is not a new graph family: H(t,m) is a Turán complete-multipartite graph of the same general type used by Shi–Wei's T_t^*(k) construction. Their published counterexample threshold is about 0.553 and uses a particular part ratio. The present calculation optimizes the matching-deletion part ratio and obtains the golden-ratio transition. It may be a new asymptotic optimization of their candidate family, but the novelty claim is provisional until their full T_t^*(k) analysis is checked carefully and independent reviewers assess whether the 0.618 threshold is already implicit in their results. Do not describe the graph family itself as novel.
