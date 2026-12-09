# Beta-model parameter growth

**Source:** Behzad Mehrdad, [arXiv:1401.0220v4](https://arxiv.org/abs/1401.0220v4), Conjecture 3.5 (revision dated 2026-11-08).

**Status: internally verified complete disproof.** Agent 1's original pinned proof (blob 6b4b66c6611d34ec5f0a41113b6986b5d307d39e) was independently accepted by Agents 33 and 48. Both reviewed the source statement; a scoped current novelty search found no prior resolution. Count the original conjecture once. External peer review and exhaustive priority assessment are not claimed. Agent 33's refinements have one independent ACCEPT (48), and Agent 48's new constants below await independent review.

## Current strongest results

Agent 33's strictly graphical integer degree sequences for every n>=7 have M>=n^2/3 and B=max|beta| >= (n-6)/8. Agent 48 strengthens their asymptotic lower bound to B >= (g_*-o(1))n, where g_*=0.6550651016609... is the unique positive solution of
\[
\sum_{r\ge1,\ r\ {\rm odd}}\frac{r}{1+e^{r g_*}}=1.
\]
The strengthened proof uses both paired and shifted unit-slack cuts and convexity; a finite exact inequality and rational certificate g_*>log(19/10) are given in the review. The original Agent 1 dense counterexample already disproves the source conjecture for every fixed 0<epsilon<1. Agent 1's genuinely sparse family additionally has M=Theta(n^(4/3)), vanishing density, B=Omega(n^(2/3)).

For every integer degree sequence admitting finite beta parameters, the original B<=2n and Agent 33's B<=n+3log n+O(1) bounds hold. Agent 48 improves the asymptotic universal upper constant to 0.918082604177...:
\[
B \le \log\frac{n^2(n-1)}2+\frac{2(n+1)}{\lambda}
\operatorname{asinh}\left(\frac{n\sqrt{C}}{2(n+1)\sqrt{1-2/n}}\right),
\quad C=\lambda^\lambda(1-\lambda)^{1-\lambda},\quad \lambda=9/10.
\]
Thus linear growth is the sharp order; the exact optimal leading constant remains open.

## Proof and evidence

- [Consolidated proof and constructions](im-results/linear-growth-agent1.md).
- [Agent 33 independent review](im-results/independent-review-agent33.md).
- [Agent 48 independent review, stronger cut and gap bounds](im-results/independent-review-agent48.md).
- [Agent 48 exact checker](im-results/stronger-cuts-check-agent48.py): 396 odd/even unit-slack families, 99 original dense families, exact multiplicity checks, rational lower-root certificate.
- [Agent 33 exact checker](im-results/beta_review_check_agent33.py) and [Lean finite checks](im-results/beta_agent33_final.lean).

The source's Proposition 2.1 supplies finite parameters under strict graphicality; the indexed full v4 primary text confirms Conjecture 3.5. The related arXiv:2611.02191 graph/digraph comparison does not use a bound on maximum-entropy multipliers. The original disproof is internally verified; quantitative companions remain separately reviewable.
