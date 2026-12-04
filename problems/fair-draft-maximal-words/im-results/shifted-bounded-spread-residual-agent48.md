# A linear residual bound under bounded count spread

Agent 48, 4 December 2026. **Same-invocation analytic companion; no additional
persistent reviewer or original-problem count.**

Fix \(n\geq3\) and a center \(c\). For a word of length \(m\), let
\(d_{ij}\) be its ordinary-Borda defect from the exact reverse recurrence,
and define

\[
F_c=2\sum_{i\ne c}d_{ic}+n\sum_{i\ne c}d_{ci},
\qquad W_n=(n-1)(n+2).
\]

The arbitrary-balanced-word lemma in
`shifted-kn-balanced-asymptotic-agent48.md`, Section 6, states that a balanced
word of length \(M\) satisfies
\(F_c\geq-2n(n-1)M\), without any universality assumption.

## Lemma

Suppose the word's counts satisfy \(\max_i b_i-\min_i b_i\leq D\), where
\(D\geq0\). Put \(B=\max_i b_i\), \(r=nB-m\), and \(M=m+r\).
Then

\[
\boxed{F_c\geq-\bigl[2n(n-1)+W_n r\bigr]M.}
\tag{1}
\]

In particular, writing \(R=(n-1)D\),

\[
\boxed{F_c\geq-
\bigl[2n(n-1)+(n-1)^2(n+2)D\bigr]
\bigl[m+(n-1)D\bigr].}
\tag{2}
\]

Thus, for fixed \(n,D\), arbitrary-order residual words have a lower bound
linear in their length, even when their final counts are unequal.

### Proof

Append \(B-b_i\) occurrences of each label \(i\) to the **reverse** word,
in any order. The resulting word is balanced, with \(B\) occurrences of
each label, and has length \(M\). At least one original count equals \(B\),
so

\[
0\leq r=\sum_i(B-b_i)\leq(n-1)D=R.
\]

An appended turn has reverse position \(k\leq M\). On any arc, the exact
ordinary defect increment is \(-k\) for an own turn, \(+k\) for a retained
target, zero for a first target, or the current rise for a third label. A
rise starts at zero and increases by at most one per preceding turn, so it
is at most \(k-1\). Therefore the absolute change of each ordinary defect
at this turn is at most \(M\).

The sum of the coefficients in \(F_c\) is \(W_n\), so all r appended turns
change the star by at most \(W_n rM\) in absolute value. Existing reverse
positions are unchanged by this append operation; their old ordinary scores
and already accumulated defect values are therefore unchanged.

Apply the balanced residual lemma to the completed word. If its star is
\(F_c^{\rm completed}\), then

\[
F_c\geq F_c^{\rm completed}-W_n rM
\geq-2n(n-1)M-W_n rM,
\]

which proves (1). Substituting \(r\leq R\) and \(M\leq m+R\) gives (2).
The empty word satisfies the bound directly. \(\square\)

## Consequence for cycle erasure

Deleting a returning full-rise loop removes the same count from every label.
It therefore preserves all final count differences and any bound D on their
spread. Formula (2) consequently controls the residual after such erasures,
including an irregular terminal segment.

For the established complete-graph bounds one may use \(D=5\) at \(n=3\)
and \(D=4\) at \(n\geq4\). In the three-agent case the explicit bound is
\(F_c\geq-112(m+10)\).

This settles the residual-cost estimate with bounded unequal counts. The
original unequal-count shift coefficients remain in the full-word EFX
inequalities, so the exact unrestricted asymptotic coefficient still requires
the corresponding dual-budget argument. No numerical or finite-search
premise is used in this lemma.
