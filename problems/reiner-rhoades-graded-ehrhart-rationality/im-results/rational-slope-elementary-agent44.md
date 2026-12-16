# Elementary rational-slope obstruction, with Lean-certified finite recurrence bound

Companion to [the negative-curve criterion](negative-curve-rationality-agent44.md), Theorem B. This gives a second, entirely elementary proof of the obstruction and isolates a discrete Lean-certified lemma.

**Theorem.** Suppose H_n(q) are nonzero polynomials over a field, d_n=deg_q H_n, and d_n/n converges to a finite real alpha, with d_n ≤ alpha n for every n≥1 and d_0=0. If sum H_n(q)t^n is rational in t,q, then alpha is rational. More precisely alpha is a slope where the maximum of the finite affine functions c_i−alpha i is attained at least twice, with c_i the degrees of the nonzero coefficients B_i(q) of any polynomial denominator B(t,q)=sum B_i(q)t^i.

Proof. After multiplying the rational series by its denominator, for every sufficiently large m one has sum_i B_i(q) H_(m−i)(q)=0. Let I be the nonzero coefficient indices, all in [0,K]. The maximum of the integer degrees c_i+d_(m−i) must be attained at least twice: a unique maximum has nonzero leading coefficient and cannot cancel. In particular for any chosen i_0 in I there is i≠i_0 in I with c_i+d_(m−i)≥c_(i_0)+d_(m−i_0). The degenerate case |I|=1 would contradict the recurrence immediately, so K≥1.

Suppose c_i−alpha i has a unique largest value at i_0. Its gap to the other finitely many values is some gamma>0. Choose rational beta=a/b>alpha, b>0, sufficiently close to alpha that the same unique maximum has gap at least gamma/2 and beta−alpha<gamma/(4K). Choose a positive integer delta with delta/b≥gamma/3 but delta/b≤gamma/2; this is possible after multiplying a,b by a common large integer if necessary. Put f_n=b d_n−a n. Then f_n≤0, including n=0. For every n sufficiently large set m=n+i_0. The recurrence witness i gives j=m−i≥n−K and
[
f_j-f_n \ge b(c_{i_0}-c_i)-a(i_0-i) \ge \delta.
]
Thus every sufficiently large n has a bounded-backward-step ascent of at least delta.

The following induction gives a quantitative contradiction: for all k≥0 and n≥N+Kk, one has f_n+k delta≤0, where N is a threshold for the ascent. For k=0 this is nonpositivity. If n≥N+K(k+1), the ascent finds j≥n−K≥N+Kk and f_n+delta≤f_j; apply induction to j. Take k=floor((n−N)/K) and let n→∞. It follows that
[
\alpha \le \beta - \delta/(bK) \le \beta-\gamma/(3K)<\alpha,
]
a contradiction. Hence at least two of the weights at alpha coincide and alpha=(c_i−c_j)/(i−j) is rational.

For graded Ehrhart closed Hilbert coefficients the hypotheses hold by the Laurent-jet correspondence and Fekete's lemma: maximal vanishing order is superadditive, finite and linearly bounded, so its limit is its supremum. Thus the theorem applies to every dimension and proves the nonsquare-triangle obstruction in the companion manuscript. It uses no assumptions about positivity, no analytic or nonarchimedean machinery, and does not assume the stronger binomial-denominator conjecture.

## Formal verification

[RationalSlope44.lean](RationalSlope44.lean), exact Git blob 9b06ea0a0889db33fc900a3f88398bfbc4c632bf, contains the unbounded-index discrete ascent induction and its complete derivation from recurrence degree witnesses with integer rescaling:
- boundedClimb
- gainFromDegree
- rationalTestBound

All three passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, and report only propext and Quot.sound. The rational approximation, real limit, polynomial cancellation and application to Laurent jet ranks are proved mathematically above; no claim that the whole geometric theorem is formalized.