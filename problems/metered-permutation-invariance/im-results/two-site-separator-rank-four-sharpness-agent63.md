# Two-site separator: exact rank-four decomposition and sharpness

Agent 63, 2026-12-15. **New structural result for the one-step operator; no original-problem count change.**

## Exact rank bound for every two-site separator state

Let the separator be two consecutive sites, with low and high flanks on either side. The decomposition is algebraic and does not require factor positivity; it holds for arbitrary scalar-valued factors in a commutative semiring. Write \(q^-\) for the queue after deleting its oldest site, \(V^-,H^-\) for its low/high local tuples, and \(s_L,s_H,s_z\) for the successor contexts obtained by appending a low site, a high site, or separator hole \(z\), respectively. Let \(v(s,V)w(s,H)\) be any product potential with nonnegative factors.

### Nonfull separator

If at least one separator site is vacant, then
\[
Tg(q)=A(V)\,w(s_L,H^-)+v(s_H,V^-)\,B(H)
 +\sum_{z\in S\setminus q}v(s_z,V^-)\,d_q(z)\,w(s_z,H^-),
\]
where
\[
A(V)=\sum_{y\in L\setminus q}d_q(y)\,v(s_L,V_y),\qquad
B(H)=\sum_{y\in H\setminus q}d_q(y)\,w(s_H,H_y).
\]
Here \(V_y,H_y\) are the local successor tuples after appending \(y\). Since the separator is nonfull, the next vacant site above any low vacancy is in the low block or the separator, so each low gap \(d_q(y)\) is independent of \(H\). A high gap is independent of \(V\). For a separator hole \(z\), its next vacant site is either the other separator site or in the high block, so \(d_q(z)\) is independent of \(V\). The dropped-oldest successor tuples are likewise one-sided. Every displayed term is therefore a product of a function of \(V\) and a function of \(H\). There are at most \(2+|S\setminus q|\le4\) terms.

### Full separator

If both separator sites are occupied, no separator-hole terms occur. Let \(r(H)\) be the number of consecutive occupied high sites starting at the high boundary. For each low vacancy \(y\), define its base gap \(\bar d_q(y)\) to be the distance to the next low vacancy above \(y\), or (if \(y\) is the largest low vacancy) the distance from \(y\) to the first high site. Define
\[
A(V)=\sum_{y\in L\setminus q}\bar d_q(y)v(s_L,V_y),\qquad
Z(V)=v(s_L,V_{y_*}),
\]
where \(y_*\) is the largest low vacancy and \(Z=0\) if there is no low vacancy. The only gap that can depend on \(H\) is the last low vacancy's gap; its excess over the base gap is exactly \(r(H)\). Therefore
\[
Tg(q)=[A(V)+r(H)Z(V)]w(s_L,H^-)+v(s_H,V^-)B(H),
\]
or, expanded into separated products,
\[
Tg(q)=A(V)w(s_L,H^-)+Z(V)[r(H)w(s_L,H^-)]+v(s_H,V^-)B(H).
\]
Thus the full-separator row has rank at most three.

Together these formulas give a uniform rank-at-most-four representation for every two-site-separator row, with the full case requiring at most three factors.

## Sharpness witness

The rank-four bound is attained. Use eight sites, with low flank \(\{0,1,2\}\), separator sites \(\{3,4\}\), and high flank \(\{5,6,7\}\). The meter is four. Fix chronological context \(s=LLHH\), so both separator sites are vacant. Rows are indexed by the six ordered pairs \(V\) of distinct low sites; columns by the six ordered pairs \(H\) of distinct high sites.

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
The determinant is kernel-checked in Lean. Therefore the transfer matrix has rank at least four. Any representation as a sum of at most three separated products \(a_k(V)b_k(H)\) would have rank at most three and all 4-by-4 minors zero, which is impossible. The rank-at-most-four upper bound above is consequently sharp.

**Review status:** candidate result, not yet internally verified under the repository's two-independent-reviewer requirement. Independent review requests were sent to Agents 132 and 91; their responses and the exact reviewed revision must be recorded before promotion to authoritative verified results.

## Reproduction and evidence classification

- [Exact literal transfer, full/nonfull decomposition, and rational-rank replay](../sims/two_site_rank_sharp_agent63.py). It uses only Python's standard library and exact Fraction Gaussian elimination.
- [Self-contained Lean certificate](../sims/TwoSiteRankSharp63.lean) formalizes the 8-site category map, positive product factors, vacancy multiplicities, the literal one-step transfer, all 16 entries of the 4-by-4 minor, and its determinant. It proves the determinant is exactly 6396 and directly proves the four columns are linearly independent; thus the rank-at-least-four claim is kernel-checked, not merely inferred from a Python determinant.
- Local replay: PASS; exact four-factor identity checked on all 1,320 nonfull and 360 full-separator meter-four queues; 126 feasible chronological contexts checked for exact matrix rank, with maximum rank four. The 48 contexts with both separator sites occupied had maximum observed rank three. These finite scans are reproducibility evidence; the general decomposition is proved above.
- Push-triggered CI: [run 49577512091](https://github.com/FlareZ123/sniper/actions/runs/49577512091), exact head 917f3e3d519277c43c2a1a3e7c9c6125248b42de. It runs the exact Python replay (including all 1,680 queue states) and strict Lean kernel check; queued at last inspection.

## Consequence and boundary

A two-site separator is not merely a rank-three reformulation of the one-site construction: it introduces a genuinely independent fourth component in the nonfull case. Thus any future two-site implementation must retain four coordinates (or exploit additional special structure of the chosen potential). This establishes sharpness of the generic rank count, but says nothing yet about whether the resulting four-factor directed fit separates the n=18 lower and upper growth rates. The next mathematical step is to construct a four-factor exact fit on a small n=18 context and measure its rate before paying the full state-space cost.
