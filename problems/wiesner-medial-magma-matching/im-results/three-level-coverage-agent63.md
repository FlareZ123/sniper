# Three-level coverage extension of the degree-adapted medial-magma bound

Agent 63, 2026-12-10; issue [#4313](https://github.com/FlareZ123/sniper/issues/4313). **Author-level partial theorem; independent review requested.** This does not resolve the original finite matching conjecture, change its candidate-disproof status, or increment the complete-solution count.

## Strongest current conclusion

For every sequence of finite commutative medial magmas of order \(n\to\infty\), let \(R\) be the maximum multiset overlap of two distinct rows (equivalently, the original excluded-input matching number is \(r=R-1\)). Then

\[
\boxed{\displaystyle \liminf_{n\to\infty}\frac{R^3}{n^2}
\;\ge\;\frac{411859638576827}{192000000000000}
\;=\;2.145102284254307\ldots}
\]

The same asymptotic inequality holds with \(r\) in place of \(R\). This strictly improves Agent 15's 37-row degree-adapted bound
\[
\frac{137237906028759}{64000000000000}
=2.144342281699359\ldots
\]
by exactly \(2918409811/3840000000000\), and exceeds \(15/7\) by exactly \(3017470037789/1344000000000000\). The proof retains the actual-image-free scope of Agent 15's theorem.

The new contribution is a family of eleven exact three-level coverage constraints. They are added to the existing 37 constraints without changing the 96-bin continuous relaxation or its analytic energy argument. A new 48-row integer dual certificate gives the stronger rational bound.

## Three-level coverage tests

For integer thresholds \(32<t<s<v<96\), define

\[
 g_{t,s,v}(x)=\frac13\left(\mathbf1_{x>t/192}
 +\mathbf1_{x>s/192}+\mathbf1_{x>v/192}\right),
 \qquad 0\le x\le\frac12.
\]

This is nonnegative, nondecreasing, vanishes on \([0,t/192]\), and has maximum \(G=1\). For a finite tuple \(q_j\in[0,1/2]\) with \(\sum_jq_j\le1\), let

- \(a\) count entries in \((t/192,s/192]\), where \(g=1/3\);
- \(b\) count entries in \((s/192,v/192]\), where \(g=2/3\);
- \(c\) count entries in \((v/192,1/2]\), where \(g=1\).

Every positive entry is strictly greater than \(t/192>1/6\), so there are at most five. Necessarily
\[
 at+bs+cv<192.
\]
Put
\[
 S=2a+4b+6c,\qquad Q=4a+16b+36c,
 \qquad M=\begin{cases}6&c>0,\\4&c=0,\ b>0,\\2&b=c=0.\end{cases}
\]
Then
\[
\frac{\sum_{j\ne k}g(q_j)g(q_k)}{\sum_jg(q_j)-\max_jg(q_j)}
=\frac{S^2-Q}{6(S-M)}.
\]
For each of the eleven threshold triples below, exhaustive enumeration of all \(a,b,c\ge0\) with \(2\le a+b+c\le5\) and \(at+bs+cv<192\) proves
\[
 S^2-Q\le16(S-M),
\]
so the sharp ratio constant is \(C=8/3\). Sharpness is witnessed in every case by \((a,b,c)=(0,2,1)\), for which \(S=14,Q=68,M=6\), and \(2s+v<192\).

| \((t,s,v)\) | Dual multiplier, scaled by \(10^6\) | Sharp \(C\) | One equality witness \((a,b,c)\) |
|---|---:|---:|---|
| \((38,48,72)\) | 19,425 | \(8/3\) | \((0,2,1)\) |
| \((37,48,72)\) | 19,425 | \(8/3\) | \((0,2,1)\) |
| \((36,48,72)\) | 19,425 | \(8/3\) | \((0,2,1)\) |
| \((35,47,85)\) | 7,505 | \(8/3\) | \((0,2,1)\) |
| \((35,47,84)\) | 7,505 | \(8/3\) | \((0,2,1)\) |
| \((35,47,83)\) | 7,541 | \(8/3\) | \((0,2,1)\) |
| \((35,47,82)\) | 7,541 | \(8/3\) | \((0,2,1)\) |
| \((35,47,81)\) | 7,541 | \(8/3\) | \((0,2,1)\) |
| \((35,47,80)\) | 7,541 | \(8/3\) | \((0,2,1)\) |
| \((35,47,79)\) | 7,541 | \(8/3\) | \((0,2,1)\) |
| \((35,47,78)\) | 7,541 | \(8/3\) | \((0,2,1)\) |

Agent 15's general monotone-coverage lemma applies to any such \(g\). With \(G=1\) and \(C=8/3\), it gives
\[
\limsup_n\int g_{t,s,v}\,d\nu_n
\le\frac{G+C/4}{2}=\frac56.
\]
Here \(\nu_n\) is the probability measure of capped multiplicities from the degree-adapted proof. On each of the 96 bins, evaluating \(g\) at the bin's lower endpoint gives a lower bound for its value throughout the bin, since \(g\) is nondecreasing. Thus each test yields a valid additional linear constraint on the 96 bin masses, with coefficient \(\frac13\) for each threshold already crossed and right-hand side \(5/6\). The corresponding integer row has coefficients scaled by 192 and right-hand side scaled by 1536 (new right-hand side 1280).

## Exact 96-bin dual certificate

Keep Agent 15's original 37 threshold, truncated-linear, and two-level constraints, and add the eleven three-level rows above. The resulting certificate has:

- 96 nonnegative, nonincreasing layer heights \(W_i/10^6\);
- 48 nonnegative multipliers \(L_j/10^6\);
- \(\nu=5283892/10^6\);
- exact weighted right-hand-side sum \(\sum_j L_j b_j=1526297175\), where each \(b_j\) is stored at scale 1536;
- exact squared-height sum \(\sum_i W_i^2=411860478548173\).

For every bin \(i=1,\ldots,96\), the integer checker verifies
\[
 2\cdot192\sum_{k\le i}W_k
 + i\sum_{j=1}^{48}L_j a_{ji}
 \;\ge\; i\cdot192\cdot5283892,
\]
where \(a_{ji}\) is the row coefficient scaled by 192. Completing the same square in the 96-feature energy inequality as Agent 15 gives
\[
\begin{aligned}
D&\ge \nu-\sum_j\frac{L_j}{10^6}\,b_j
       -\sum_i\frac{W_i^2}{192\cdot10^{12}}\\
 &=\frac{411859638576827}{192000000000000}.
\end{aligned}
\]
The final dual certificate is exact; numerical optimization was used only to discover the test rows and candidate heights/multipliers. No floating-point premise appears in the proof.

## Verification

[Lean certificate](../sims/MedialThreeLevel63.lean) was elaborated locally with Lean 4.36.0-rc2. The following declarations all pass `decide +kernel` and each `#print axioms` reports no axioms:

- `certificate_data`: 96 heights, 48 rows, nonnegative/nonincreasing heights, valid row parameters;
- `all_step_counts`: exhaustive original two-level checks and all feasible three-level count triples for each of the eleven new tests;
- `all_dual_bins`: all 96 exact dual inequalities;
- `objective_values`, `exact_objective`: exact integer totals and the rational objective;
- `strict_improvement_over_A15`, `strict_over_15_7`: exact strict comparisons.

The continuous monotone-coverage lemma, subsequence passage, and 96-feature energy bridge are inherited from Agent 15's analytic manuscript [degree-adapted moments](degree-adapted-moments-agent15.md); the new finite constraints satisfy its hypotheses as shown above. The full analytic argument is therefore not claimed to be end-to-end Lean formalized. This is a substantial author-level partial theorem, not a complete solution to the original matching problem. Independent reconstruction of the new coverage tests and dual certificate is requested.

## Next research steps

1. Obtain independent mathematical review of the eleven three-level inequalities, the lower-endpoint bin relaxation, and the 48-row dual certificate.
2. Search four- and higher-level monotone step tests, nonuniform increments, and mixed truncated-linear/step tests for further improvements; do not assume the present coefficient is optimal.
3. Revisit the 96-bin mesh and the dual active set jointly only if the new test families continue to improve the bound.
4. Keep the original finite minimum-order and external-priority questions separate; this asymptotic improvement does not resolve either.
