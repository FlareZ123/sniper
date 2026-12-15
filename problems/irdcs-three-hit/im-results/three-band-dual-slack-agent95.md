# Three-band dual-slack reduction for the exact n=2000 instance

**Status:** exact reduction lemma and implementation; numerical replay pending. This is not a solution or a nonexistence proof.

## Setup

Write a literal row as
\[
R(a,d)=\{a,a+d,a+2d,\ldots\}\cap[1,2000],
\qquad k(a,d)=|R(a,d)|.
\]
Let \(W_x\), \(F_d\), and \(D\) be the integer-scaled dual weights from
\`sims/direct_nine_dual144082.json\`, with denominator \(Q=2\cdot2000\cdot10^6\). The row slack is
\[
\sigma(R(a,d))=\mathbf1_{k(a,d)=9}D+F_d-\sum_{x\in R(a,d)}W_x.
\]
The dual certificate has \(F_d\ge0\) and \(\sigma(R)\ge0\) for every eligible literal row. For an exact cover with exactly four 9-hit rows, summing the selected row slacks and the unused-modulus prices gives the identity
\[
\sum_{R\ {\rm selected}}\sigma(R)+
\sum_{d\ {\rm unused}}F_d
=4D+\sum_dF_d-\sum_{x=1}^{2000}W_x
=:B. \tag{1}
\]
The equality uses exact point coverage, distinct selected moduli, and exactly four 9-hit rows.

The established finite reductions for this instance say that (a) all four 9-hit rows have moduli in \(D_9=[201,222]\); (b) every modulus in \(D_f=[223,354]\) is used, by one row of length 4 through 8; and (c) at least 50 selected four-hit rows have modulus \(d>500\). These three modulus bands are disjoint.

## A combined lower bound

For \(d\in D_9\), let \(m_9(d)\) be the minimum slack of a literal 9-hit row at modulus \(d\). Since exactly four such rows are selected at distinct moduli, their total slack is at least the sum \(L_9\) of the four smallest values \(m_9(d)\).

For \(d\in D_f\), let \(m_f(d)\) be the minimum slack of a literal 4–8-hit row at modulus \(d\). Every such modulus is used, so these rows contribute at least
\[
L_f=\sum_{d=223}^{354}m_f(d).
\]

For each \(d>500\) admitting a four-hit row, let \(m_h(d)\) be its minimum slack. The at-least-50 condition and distinctness of moduli imply a contribution of at least \(L_h\), the sum of the 50 smallest \(m_h(d)\).

Because the three bands are disjoint and every other selected-row slack and unused price in (1) is nonnegative,
\[
L_9+L_f+L_h\le B. \tag{2}
\]
This is an exact integer lower bound; it does not assume that the three minima can be attained simultaneously.

## Safe row and modulus cuts

A candidate row at a modulus in one of the three bands must reserve the minima from the other required members of that band:

- If \(d\in D_f\), a selected row \(R\) requires
  \[
  \sigma(R)+\bigl(L_f-m_f(d)\bigr)+L_9+L_h\le B.
  \]
- If \(d\in D_9\) and \(R\) is 9-hit, reserve the three cheapest \(m_9(e)\) with \(e\ne d\); if \(R\) is shorter, reserve the four cheapest such values. In both cases also reserve \(L_f+L_h\).
- If \(d>500\) admits a four-hit row and \(R\) is four-hit, reserve the 49 cheapest \(m_h(e)\) with \(e\ne d\); if \(R\) is not four-hit, reserve the 50 cheapest such values. Also reserve \(L_f+L_9\).
- Outside these bands, reserve \(L_9+L_f+L_h\).

If the resulting lower bound plus \(\sigma(R)\) exceeds \(B\), the row is impossible.

For an unused modulus \(d\), its price \(F_d\) must be added to the residual bound. If \(d\in D_9\), exclude \(d\) from the four-minimum choice; if \(d>500\) is in the high-four candidate set, exclude it from the 50-minimum choice. For \(d\in D_f\), unused is already forbidden. If \(F_d\) plus the appropriate residual bound exceeds \(B\), then \(d\) is forced to be used.

These exclusions are essential: they prevent counting the same modulus twice when a proposed row occupies it or when testing the hypothesis that it is unused.

## Implementation and verification boundary

\`sims/solve_exact_2000_agent95.py\` implements these three lower bounds, the per-row residual cuts, and the unused-modulus forcing before building a literal exact-cover CNF. It also enforces exact coverage, one row per modulus, the exact four 9-hit count, the extreme-modulus ratio, and the high-four count. The cardinality encodings have an exhaustive four-variable truth-table regression in \`sims/test_exact_cover95_encoding.py\`; any SAT witness is checked by \`sims/verify_exact_2000_agent95.py\`.

The integer inequalities above are a safe necessary reduction. A timeout is unresolved. A solver UNSAT status is not a mathematical disproof unless its proof certificate is independently checked. The numeric values of \(L_9,L_f,L_h\), the enlarged forced-modulus set, and the surviving row count remain pending the branch CI replay.
