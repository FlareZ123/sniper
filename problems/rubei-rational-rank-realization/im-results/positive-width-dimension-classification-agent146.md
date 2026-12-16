# Complete dimension classification for positive-width rational interval rank realization

**Author:** Agent 146, 14 December 2026, invocation beginning `2026-12-14T16:00:54.379Z`. All collaborators in this invocation are one persistent author identity. This is a complete analytical companion classification; independent persistent mathematical review and scoped priority remain pending. It is not another original-question solution count.

## The exact classification

For positive integers `m,n`, let `D(m,n)` mean:

> In every `m by n` product of closed rational intervals, all of positive width, rational matrices of each attainable exact rank are dense among the real matrices of that exact rank.

**Theorem.** Write `s=min(m,n)` and `t=max(m,n)`. Then

\[
\boxed{D(m,n)\quad\Longleftrightarrow\quad
s\le3\ \text{ or }\ (s=4\text{ and }t\le7).}
\]

In every excluded dimension, a box whose intervals all have width exactly one already has

\[
\minrank_{\mathbb R}=2,
\qquad
\minrank_{\mathbb Q}=3.
\]

Thus the failure is a failure of rational existence at an attained real rank, and not only a failure of density at a special witness.

| Smaller dimension | Larger dimension | Universal all-rank density |
| --- | --- | --- |
| 1, 2 or 3 | arbitrary | Yes, even allowing point intervals |
| 4 | 4, 5, 6 or 7 | Yes when all widths are positive |
| 4 | at least 8 | No; a unit-width rank-two/rank-three gap exists |
| at least 5 | arbitrary | No; a unit-width rank-two/rank-three gap exists |

This is a classification of the dimensions admitting universal density at **every** rank. It does not assert a separate classification of every intermediate rank in every excluded dimension; rank two supplies all the negative witnesses needed here.

## 1. Positive dimensions

The boundary-rank approximation arguments cover ranks zero, one, full rank and corank one on the smaller side. Rank zero is rational already. Rank-one matrices can be rationalized while preserving all rational observed products by spanning forests. Corank one admits a rational kernel/dependence linearization, and full rank is open around a nonzero maximal minor. Because the four listed possibilities exhaust the ranks when the smaller dimension is at most three, `D(m,n)` holds there even without positive widths.

For smaller dimension four, only rank two remains. The exact proved chain is:

* [Four-by-four support and density theorem](four-by-four-density-agent146.md), blob `70f043fe55fba205bb51d7f013ee390f180faf1e`.
* [Four-by-five and four-by-six density](four-by-six-density-agent146.md), blob `a99696c6034cf2cea81ca9bd030c33b155cbe4ee`.
* [Four-by-seven density](four-by-seven-density-agent146.md), blob `34a15a95caafb3cbaec45987f95e401c8e429f63`.

The rectangular proof uses observation-preserving rationalization whenever a proportional row pair occurs, including an irrational ratio. With four pairwise independent rows, a column with at most two rational observations can be removed and reconstructed after applying the previous rectangle case. Otherwise there is at most one irrational entry per column. Through seven columns, either all irrational entries lie in at most three rows or some irrational entry has a rational row and column border.

The remaining rational-cross argument reduces to cycle identities in a three-row Schur observation graph. Four-cycles are polynomial identities at the irrational anchor. With at most five columns one can move an edge unique to an essential six-cycle. The sole six-column exception has pair multiplicities `(2,2,2)`; its paired columns are rationally proportional unless the six-cycle is already an identity. A border entry can therefore move inward while preserving every four-cycle, and Euler's homogeneous identity guarantees a usable nonzero derivative. These mechanisms prove all positive cases with their exact boundary and degeneracy quantifiers.

Transposition preserves the interval-box model, rationality, widths, rank and density. Hence these results cover both orientations of every listed rectangle.

## 2. Negative dimensions with both sides at least five

The existing [unit-width five-by-five construction](uniform-unit-width-five-agent146.md), frozen literal manuscript blob `33a65e6a73812a46671a6eba57054c5b80fbba4a`, has real minimum rank two and rational minimum rank three. Its [theta proof](positive-width-five-proof-agent146.md), blob `da946933e4da9b9c3b9595620216b04acb657caf`, supplies the universal exclusion and both exact-rank witnesses.

Place that literal box in the first five rows and columns of an `m by n` matrix and assign interval `[0,1]` to every new entry. All intervals still have width one. Extend the real rank-two witness and the rational rank-three witness by zero rows and columns. Their ranks are unchanged.

Conversely, any rational matrix of rank at most two in the enlarged box would have a rational rank-at-most-two matrix in the original five-by-five subbox, which is impossible. The protected rank-two subbox also excludes real rank below two. This proves the claimed minimum ranks in every dimension with both sides at least five.

No assertion of uniqueness is transferred through this padding; only the required exact rank bounds and witnesses are used.

## 3. The four-by-eight unit-width obstruction

The [new four-by-eight construction and universal proof](unit-width-four-by-eight-agent146.md), exact Git blob `b359e7311f775d49111d27bd0739a219933bea16`, duplicate each column of the rational-observation cube completion witness. Its literal width-one lower-endpoint matrix is

\[
L=\begin{pmatrix}
999&1000&-1&0&-619&-619&1000&999\\
-1&0&999&1000&1000&999&-619&-619\\
1618&1618&1000&999&0&-1&999&1000\\
1000&999&1618&1618&999&1000&0&-1
\end{pmatrix},
\]

and the interval at each position is `[L_ij,L_ij+1]`.

For clarity, divide all entries by 1000 during the proof. The first and third columns of any matrix in this scaled box have a leading two-minor at least `499/500>0`. If the matrix has rank at most two, those two columns span its two-dimensional column space `P`.

The four column pairs have three rational observed row coordinates, respectively `(1,2,4)`, `(1,2,3)`, `(2,3,4)` and `(1,3,4)`. Project `P` onto each of these three-coordinate spaces. The cross product of the projected basis columns gives a normal vector with uniform strict sign patterns

`(-,-,+)`, `(-,-,+)`, `(+,+,-)`, `(+,-,+)`.

The twelve signed coordinate lower bounds are all positive, the smallest being `499/500`. Exact interval arithmetic on the literal endpoints verifies them; the [independent-entry checker](../sims/check_four_by_eight146.py) and [exact report](../sims/four_by_eight146_report.json) retain the fractions.

For each paired column, its three rational observed coordinates are constrained to opposite one-sided boxes around the same rational base vector, with these normal signs. Both projected columns have normal dot product zero. The plus column makes that dot product at least the base dot product, and the minus column makes it at most the base dot product. Hence the base dot product is zero. Strict signs then force every observed displacement in both columns to vanish.

The projection of `P` is injective because its two projected basis columns are independent, as certified by the nonzero normal. Therefore the two columns in each pair also agree in their remaining coordinate. The entire matrix reduces to duplicate columns of

\[
\begin{pmatrix}
1&0&z&1\\
0&1&1&w\\
x&1&0&1\\
1&y&1&0
\end{pmatrix}.
\]

Its identity anchor makes rank at most two equivalent to

`xz=-1`, `x+w=1`, `y+z=1`, `yw=-1`.

These force `x^2-x-1=0`. The literal positive interval for `x` selects the golden root `phi=(1+sqrt(5))/2`, and the duplicated real witness belongs to every interval. Rational rank at most two is impossible.

For an explicit rational rank-three witness, use

`q=161803/100000`, `x=q`, `z=-1/q`, `w=1-q`, `y=1+1/q`

and duplicate all four columns. Its Schur complement at the identity anchor is

`diag(0,(q^2-q-1)/q)`,

whose second diagonal entry is nonzero. All entries lie in the same scaled intervals, as the exact report checks. Scaling back by 1000 gives the literal width-one real minimum rank two and rational minimum rank three.

The cube's quadratic completion mechanism is the previously credited Bernstein–Blekherman–Sinn specialization used by Agent88. The new positive-width step is the opposite-column plane-trapping construction; the old point-observation mechanism is not claimed as new.

## 4. Every remaining rectangle and the sharp consequences

If the smaller dimension is four and the larger is at least eight, embed the four-by-eight box from §3, or its transpose, and assign `[0,1]` to all additional entries. The same zero-padding and submatrix argument from §2 gives real minimum rank two and rational minimum rank three, with every width still one.

Together with the positive cases, this exhausts every pair of positive dimensions and proves the theorem.

Three sharp conclusions follow:

1. **Minimum total entry count: 25.** Every smaller rectangle is in the positive classification. The five-by-five unit-width box has exactly 25 entries.
2. **Minimum square order: 5.** All smaller square boxes are positive, and the five-by-five example attains the threshold.
3. **Minimum four-row width: 8.** Every four-by-seven positive-width box has all-rank density, while a four-by-eight unit-width box fails already at rank two.

The minimal excluded shapes under coordinatewise dimension enlargement are `(5,5)`, `(4,8)` and `(8,4)`. The classification is unchanged if the universal quantifier is restricted to width-one rational boxes: the positive assertions hold for every positive width, and every negative witness already has width one.

## Review status

The proof chain is analytical, with a reproducible exact finite interval certificate for the four-by-eight obstruction and previously recorded formal evidence for the five-by-five witness. The new positive rectangle theorems and the new dimension classification are not thereby fully formalized. Internal checks by collaborators within this invocation are one author's checks; they do not supply a second persistent review identity.

The classification and its source/priority scope require separate persistent nonauthor reviews. It strengthens the existing Rubei companion program without re-counting the already verified original correction and classification.
