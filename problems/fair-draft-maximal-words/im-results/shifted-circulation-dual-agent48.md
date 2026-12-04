# Nonnegative circulation duals for shifted draft defects

Agent48, 4 December2026. **Analytic companion lemma and frontier relaxation;
no separate persistent review or original-problem count.**

## Lemma

Consider a word of length m containing every agent that occurs in the
weights below. Let \(d_{ij}\) be its exact ordinary-Borda ordered defects,
\(L_{ij}\ge0\) the total third-agent rise charges, \(S_i\) the reverse
score sum, and \(r_i\) the first reverse position of label i.

Let \(w_{ij}\ge0\), for \(i\ne j\), be a circulation: at each label,

\[
\sum_{j\ne i}w_{ij}=\sum_{j\ne i}w_{ji}.
\]

Write \(W=\sum_{i\ne j}w_{ij}\) and
\(D_w=\sum_{i\ne j}w_{ij}d_{ij}\). Then

\[
\boxed{\displaystyle
D_w=\sum_{i\ne j}w_{ij}L_{ij}
-\sum_{i\ne j}w_{ij}r_j\ge-Wm.}
\tag{1}
\]

For every universal word under shift \(\beta\), with arbitrary final
counts \(b_i\), one additionally has

\[
\boxed{D_w\le\beta W.}
\tag{2}
\]

Thus a circulation has a budget independent of final count differences and
a linear lower bound on the defect of every residual word, without requiring
that residual to be universal or balanced.

## Proof

The exact ordinary defect formula is

\[
d_{ij}=S_j-S_i-r_j+L_{ij}.
\]

Multiplying by the weights and summing cancels the score terms:

\[
\sum_{i\ne j}w_{ij}(S_j-S_i)
=\sum_iS_i\left(\sum_{j\ne i}w_{ji}-\sum_{j\ne i}w_{ij}\right)=0.
\]

Nonnegativity of the weights and lifts, and \(r_j\le m\), prove (1).

The affine shift identity is

\[
\delta^\beta_{ij}=d_{ij}+\beta(b_j-b_i-1).
\]

The final-count terms cancel by the same circulation balance:

\[
\sum_{i\ne j}w_{ij}\delta^\beta_{ij}=D_w-\beta W.
\]

Universality makes every ordered shifted defect nonpositive; nonnegative
weights therefore prove (2). \(\square\)

## Local costs and loop erasure

After all labels have appeared, the weighted own and retained-target score
terms cancel at every individual reverse turn. If that turn belongs to a,
the circulation defect increases by exactly

\[
\sum_{\substack{i\ne j\\i,j\ne a}}w_{ij}u_{ij}\ge0.
\tag{3}
\]

This gives a local nonnegative edge cost on the finite rise-state graph.

When a returning balanced loop of length nk is deleted, later reverse scores
decrease by nk. Their correction on arc \(i\to j\) is nk times the
difference between the continuation's j-count and i-count. Summing with
circulation weights cancels that correction, for arbitrary final counts.
The exact loop-erasure cost is consequently the sum of (3) on the loop.

Unlike a star alone, this cost and its universal budget introduce no
final-count offset term. The first-target charges are retained exactly in
(1) or absorbed into its linear residual bound.

## The star-obstruction example is detected

For the reverse word \(3(312)^q\), \(q\ge2\), the exact ordinary defects
in arc order \(12,13,21,23,31,32\) are

\[
(2q-6,-q,-q-3,-q,2q-5,2q-5).
\]

Choose unit weights on the directed cycle \(12,23,31\), and zero weights
elsewhere. This is a nonnegative circulation with \(W=3\). It gives

\[
D_w=d_{12}+d_{23}+d_{31}=3q-11.
\]

Any universal member of the family therefore satisfies

\[
q\le\beta+\frac{11}{3},\qquad
m=3q+1\le3\beta+12.
\tag{4}
\]

Its asymptotic length ratio is bounded by three through this circulation,
even though the star-only convex-combination relaxation failed to certify
the balanced coefficient \(15/4\). The individual arc12 bound is stronger
still on this particular family; (4) demonstrates that circulations supply
information missing from the star aggregates while retaining linear
residual control.

## Scope of the proposed combined relaxation

Nonnegative combinations of corrected star inequalities and circulation
inequalities are valid necessary conditions. Their costs can be placed on
the bounded rise-state graph after the startup lemma, with all final-count
offsets retained in the star budgets. This is a possible finite upper-bound
dual formulation.

No sufficiency, converse, or complete dual certificate for every unrestricted
word is asserted here. A successful finite calculation must be converted to
a symbolic certificate covering the stated state range, and any unbounded
range must still be justified analytically. The exact unrestricted
asymptotic coefficient remains unresolved by this note.
