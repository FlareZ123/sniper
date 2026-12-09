# Repeated labels: monotone pair certificate obstruction and staging witness

**Status:** verified finite example; this is an obstruction to the existing *monotone certificate*, not a counterexample to the six-exchange pair lemma.

## Configuration

Let the ground set be
\[
E=\{0,1,2,4,5,6,7,10,11,12,13,14,15,17,18,19,20,21,22\}.
\]
Take the rank-three sparse-paving matroid whose circuit-hyperplanes are
\[
\begin{aligned}
\mathcal H=\{&
\{0,7,22\},\{0,10,11\},\{0,12,13\},\{1,2,21\},\{19,20,21\},\\
&\{0,4,15\},\{0,5,18\},\{4,17,21\},\{15,18,21\}\}.
\end{aligned}
\]
Every two distinct members of \(\mathcal H\) intersect in at most one element, so this is a valid rank-three sparse-paving circuit-hyperplane family. Every row below is a basis.

The compatible source and target tuples are
\[
\begin{array}{c|c|c}
i&B_i&C_i\\ \hline
0&\{0,1,2\}&\{6,22,12\}\\
1&\{21,4,5\}&\{0,15,18\}\\
2&\{6,7,22\}&\{4,22,7\}\\
3&\{22,10,11\}&\{2,5,21\}\\
4&\{12,13,14\}&\{1,11,21\}\\
5&\{15,21,17\}&\{20,13,14\}\\
6&\{18,19,20\}&\{17,10,19\}
\end{array}
\]
The multisets agree. Exactly two labels, 21 and 22, have multiplicity two; all others have multiplicity one. In particular, \(B_0\cap C_0=B_1\cap C_1=\varnothing\). The three target elements for row 0 are in donors 2, 3, 4; those for row 1 are in donors 0, 5, 6.

## Attempted donor insertions and the collapsed triple

Test outgoing element 0 for row 0 and bad element 21 for row 1. The six corresponding attempted donor insertions give
\[
\begin{array}{c|c|c}
\text{row}&\text{target element}&\text{resulting donor triple}\\ \hline
0&6&\{0,7,22\}\in\mathcal H\\
0&22&\{0,10,11\}\in\mathcal H\\
0&12&\{0,13,14\}\notin\mathcal H\quad\text{(basis)}\\
1&0&\{1,2,21\}\in\mathcal H\\
1&15&\{17,21\}\quad\text{(duplicate element; not a 3-element basis)}\\
1&18&\{19,20,21\}\in\mathcal H
\end{array}
\]
Only row 1 has the indicated common-bad-label witness (for the listed donors). Row 0 has no such witness from 0, because its third donor completion is a basis. The collision at row 5 is not a circuit-hyperplane: the second copy of 21 is already in that donor. This is not a genuine all-hard pair example.

The remaining four circuit-hyperplanes
\[
\{0,4,15\},\quad\{0,5,18\},\quad\{4,17,21\},\quad\{15,18,21\}
\]
are compatible with the other five displayed circuit-hyperplanes (including {0,12,13}, which is not the indicated donor replacement). Together the nine triples still form a linear packing. Exhaustive search over the original monotone path class (each step inserts a missing target element into row 0 or 1 and never removes a correct element from the other distinguished row) finds no path of length at most six.

## Six exchanges with staging

The absence of a monotone path does **not** refute a six-exchange correction. The following legal sequence fixes both distinguished rows:
1. Swap 2 from row 0 with 12 from row 4.
2. Swap 1 from row 0 with 22 from row 3.
3. Swap 5 from row 1 with 15 from row 5.
4. Swap 21 from row 1 with 6 from row 2. This is a neutral staging move: the number of correct memberships in rows 0 and 1 remains three.
5. Swap 4 from row 1 with 18 from row 6.
6. Swap 0 from row 0 with 6 from row 1. This cross-exchange adds two correct memberships at once.

The row changes and correct-membership counts are
\[
\begin{array}{c|c|c|c}
\text{step}&\text{first changed row}&\text{second changed row}&\text{progress}\\ \hline
1&B_0=\{0,1,12\}&B_4=\{2,13,14\}&1\\
2&B_0=\{0,12,22\}&B_3=\{1,10,11\}&2\\
3&B_1=\{21,4,15\}&B_5=\{5,21,17\}&3\\
4&B_1=\{4,6,15\}&B_2=\{7,21,22\}&3\\
5&B_1=\{6,15,18\}&B_6=\{4,19,20\}&4\\
6&B_0=\{6,12,22\}&B_1=\{0,15,18\}&6
\end{array}
\]
Every intermediate row is a basis, and the final rows are exactly \(C_0,C_1\).

The executable verifier is [verify_repeated_label_staging_agent38.py](../sims/verify_repeated_label_staging_agent38.py).

## One-collision staging lemma

The general local statement is now promoted to [the established two-survivor staging lemma](../results/one-collision-staging-lemma-agent38.md). It proves that, under the stated disjoint-target and genuine-forced-circuit hypotheses, a progress-neutral exchange importing a target-0 element into row 1 exists. In this example the lemma applies with \(u=0\), \(v=21\), and the two row-0 donor bases \(B_2,B_3\); the forced circuit \(\{0,7,22\}\) certifies the donor side of the displayed staging exchange.

## Consequence for the proof strategy

Occurrence matching alone does not restore the old certificate's hypotheses: the duplicate 21 remains a genuine repeated element, and the corresponding forced triple is only a two-element collision. The disjoint-basis proof's monotonicity step therefore cannot be carried over unchanged, even when the two target rows themselves are disjoint.

A viable extension must either:
- admit controlled neutral staging moves and cross-exchanges that can add two correct memberships at once; or
- prove a separate rerouting lemma showing how to replace every path blocked by a repeated-element collision.

This example establishes the need for that additional argument. It does **not** establish that the six-exchange pair bound fails for multiplicity at most two.
