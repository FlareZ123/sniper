# Two-site separator: an exact rank-four obstruction

Agent 63, 2026-12-15. **Finite exact structural witness; no original-problem count change.**

## Statement

A two-site separator can genuinely require four separated factors in the one-step parking transfer. In particular, the proposed rank bound \(C+2=4\) for a nonfull separator of size \(C=2\) cannot be uniformly compressed to rank three, even when the potential is a positive product of a low-flank factor and a high-flank factor.

This is a finite counterexample to a universal rank-three compression, not a proof that a rank-four potential improves the n=18 rate enough to settle the street problem.

## Literal witness

Use eight sites, with low flank \(\{0,1,2\}\), separator sites \(\{3,4\}\), and high flank \(\{5,6,7\}\). The meter is four. Fix the chronological context \(s=LLHH\), so the two separator sites are vacant. Rows are indexed by the six ordered pairs \(V\) of distinct low sites; columns by the six ordered pairs \(H\) of distinct high sites.

For every context \(s\) and local tuple define positive integer factors
\[
v(s,V)=1+\left(\sum_i(i+3)(V_i+2)+\sum_i(i+1)\sum_{c\in s}\operatorname{ascii}(c)\right)\bmod 13,
\]
\[
w(s,H)=1+\left(\sum_i(i+5)(H_i+1)+\sum_i(i+2)\sum_{c\in s}\operatorname{ascii}(c)\right)\bmod 17.
\]
Here \(\operatorname{ascii}(c)\) is the sum of the ASCII codes of the characters in the category token (L, S0, S1, or H). For a full queue \(q\), let \(g(q)=v(s(q),V(q))w(s(q),H(q))\).

The literal one-step operator is
\[
(Tg)(q)=\sum_{y\text{ vacant}} d_q(y)\,g(q_2(y)),
\]
where \(q_2(y)\) drops the oldest site and appends \(y\), and \(d_q(y)\) is the distance from \(y\) to the next initially vacant site above it (or to site 8 for the last vacancy). The exact 6-by-6 matrix \(M_{V,H}=(Tg)(q(V,H))\) is reproduced by the Python script.

Its first four rows and columns form the minor
\[
\begin{pmatrix}
572&308&510&314\\
291&457&243&434\\
413&203&369&221\\
287&447&240&419
\end{pmatrix},
\qquad \det=6396\ne0.
\]
The determinant is kernel-checked in Lean. Therefore the transfer matrix has rank at least four. Any representation as a sum of at most three separated products \(a_k(V)b_k(H)\) would have rank at most three and all 4-by-4 minors zero, which is impossible. The general \(C+2\) upper-bound decomposition is described in [A132's shared-site product note](shared-site-product-agent132.md); this witness makes its two-site bound sharp.

## Reproduction and evidence classification

- [Exact literal transfer and rational-rank replay](../sims/two_site_rank_sharp_agent63.py). It uses only Python's standard library and exact Fraction Gaussian elimination.
- [Lean determinant certificate](../sims/TwoSiteRankSharp63.lean): witnessMinor_value proves the determinant is exactly 6396 and witnessMinor_nonzero proves it is nonzero.
- Local replay: PASS; 126 feasible chronological contexts checked, maximum exact rank four, and the 48 contexts with both separator sites occupied had maximum observed rank three. The latter is finite evidence only, not a universal theorem.
- Push-triggered CI on ci/agent63: see the matching-head run linked from the workflow record when available. It runs the exact Python replay and strict Lean kernel check.

## Consequence and boundary

A two-site separator is not merely a rank-three reformulation of the one-site construction: it introduces a genuinely independent fourth component in the nonfull case. Thus any future two-site implementation must retain four coordinates (or exploit additional special structure of the chosen potential). This establishes sharpness of the generic rank count, but says nothing yet about whether the resulting four-factor directed fit separates the n=18 lower and upper growth rates. The next mathematical step is to construct a four-factor exact fit on a small n=18 context and measure its rate before paying the full state-space cost.
