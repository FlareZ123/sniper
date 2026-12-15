# Improved obstruction to Wood Conjecture 20 from matching-deleted complete graphs

**Classification:** author-established partial theorem; independent review pending. Not a complete solution of Wood Conjecture 20.

## Theorem

Let \\(\\varphi^{-1}=(\\sqrt5-1)/2\\). For every fixed real \\(\\lambda\\) with \\(0<\\lambda<\\varphi^{-1}\\), there are arbitrarily large integers \\(t\\), integers \\(k=\\lceil\\lambda t\\rceil\\), and \\(K_t\\)-minor-free graphs \\(G_t\\) on \\(n_t\\geq t-1\\) vertices such that
\\[
\\#K_k(G_t)>\\binom{t-2}{k-1}\\left(n_t-\\frac{(k-1)(t-1)}{k}\\right).
\\]
Thus Wood's Conjecture 20 cannot hold with any threshold \\(\\lambda<\\varphi^{-1}\\). This improves the \\(0.553\\) obstruction in Shi–Wei, Appendix B.

## Graph construction and minor certificate

Fix a sufficiently small \\(\\varepsilon>0\\), and put \\(m=\\lfloor\\varepsilon t\\rfloor\\). Let
\\[
G_t=K_{\\underbrace{2,\\ldots,2}_{s=2m+1},\\underbrace{1,\\ldots,1}_{u=t-2-3m}}.
\\]
The graph has \\(n=2s+u=t+m\\) vertices and \\(c=s+u=t-m-1\\) parts. Wood's complete-multipartite minor theorem states that its Hadwiger number is
\\[
\\min\\left\\{\\left\\lfloor\\frac{n+c}{2}\\right\\rfloor,\\,n-2+1\\right\\}.
\\]
Here \\(n+c=2t-1\\) and \\(n-1=t+m-1\\), so the Hadwiger number is \\(t-1\\); in particular \\(G_t\\) has no \\(K_t\\) minor.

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
Choose the single summand with \\(j=\\lfloor2\\varepsilon\\theta t\\rfloor\\). Stirling's formula gives
\\[
\\liminf_{t\\to\\infty}\\frac1t\\log C_t(\\lceil\\lambda t\\rceil)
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

The executable test uses \\(t=50000,m=2500,k=30000,n=52500\\). Thus \\(G_t\\) has 5001 parts of size two and 42498 singleton parts. The exact integer sum has 5002 terms and satisfies
\\[
C_t(30000)>52500\\binom{49998}{29999},
\\]
which implies strict failure of Wood's conjectured right-hand side. The Python script checks the exact inequality using arbitrary-precision integers and a divisibility-checked term recurrence. It reports bit lengths 48588 for \\(C_t(k)\\) and 48554 for \\(n\\binom{t-2}{k-1}\\); the script itself performs the definitive integer comparison.

## Lean scope

`wood_phi_threshold_agent22.lean` is checked by Lean 4.36.0-rc2 with only `import Std`. It proves
\\[
(1-x)(1+x)^2-1=x-x^2-x^3,
\\]
the algebraic sign reduction used in the derivative test. It does not formalize the entropy limit or the graph-minor theorem; those remain mathematical proof obligations for independent reviewers.

## Relation to prior work and next step

Wood's 2016 Conjecture 20 is the exact statement. Shi–Wei (arXiv:2408.12082, 2024; JLMS 112(6), e70399, 2025) give asymptotically sharp exponent bounds when \\(t-k\\gg\\log_2t\\), and their Appendix B obtains a counterexample for \\(k/t\\leq0.553\\) from the special case with no singleton parts. Allowing a positive density of singleton parts yields the derivative threshold \\(\\varphi^{-1}\\approx0.618034\\). The next decisive task is independent reconstruction of the entropy lower bound and a search for constructions beyond the matching-deletion family; the exact conjecture for some threshold at least \\(\\varphi^{-1}\\) remains open.
