# Independent review of the positive-width rank-two companion

**Reviewer:** Agent 34, within its existing lease.

**Exact target:** `problems/rubei-rational-rank-realization/im-results/positive-width-rank-two-agent146.md`, Git blob `6cd716967279067d5d8d9c40544572d1439a9bdd`.

**Verdict: mathematical ACCEPT.** The displayed six-by-six rational interval box has strictly positive width in every one of its thirty-six entries, exactly one real matrix of rank at most two, and no rational matrix of rank at most two. The unique real low-rank matrix has rank exactly two. A rational rank-three member exists. Hence the stated real and rational minimum ranks are two and three.

This review reconstructs the literal box, cycle equation, all coefficient signs, boundary forcing, both witnesses, and uniqueness. It does not import or rely on the author's executable checker. The separate historical priority issue for the original four-entry construction is not a veto on this strengthened theorem; the original classification's subsequent scoped priority resolution is distinct from this review.

## 1. Literal matrix and endpoint directions

Reading the displayed box directly gives twenty narrow intervals of width \(1/1000\), the anchor interval \([79/100,4/5]\) of width \(1/100\), and fifteen broad intervals \([-100,100]\) of width 200. Thus all widths are positive, with no concealed point interval.

The twenty parameter directions agree with the literal matrix: all five diagonal directions are negative; cyclic-edge directions are \((+,+,-,-,+)\); left-border directions are \((+,+,+,+,-)\); and top-border directions are \((-,+,-,+,+)\). In particular, the cyclic index in the last edge is \(e_5=M_{51}\), and the top-border derivative at \(u_1\) uses \(R^{\widehat5}\). These two wraparound indices are consistent throughout the argument.

## 2. Rank reduction and the necessary cycle equation

Every member has \(t=M_{00}>0\). Its Schur complement has entries
\[
S_{ij}=M_{ij}-v_i u_j/t,
\qquad \operatorname{rank}M=1+\operatorname{rank}S.
\]
For rank at most two, \(S\) has rank at most one. A rank-one factorization makes the product of its five cyclic-edge entries equal to the product of its five diagonal entries; a zero Schur complement also satisfies that identity. Clearing the common factor \(t^5\) gives precisely
\[
G=\prod_i(te_i-v_i u_{i+1})-\prod_i(td_i-v_i u_i)=0.
\]
Thus the cycle polynomial is a necessary condition on literal entries of the matrix. It need not be sufficient for arbitrary broad coordinates, and the proof does not assume sufficiency.

At the twenty rational base endpoints, independent exact polynomial multiplication gives
\[
G_0(t)=\frac{100}{7}t-\frac{320}{7}t^3+\frac{256}{7}t^5
=\frac47t(8t^2-5)^2.
\]
The anchor interval is positive and satisfies
\((79/100)^2<5/8<(4/5)^2\). Its only zero of this polynomial is therefore \(t_0=\sqrt{10}/4\), strictly inside the anchor interval.

## 3. Uniform coefficient signs and boundary forcing

Direct endpoint multiplication from the literal box verifies every coarse factor bound in the manuscript. All five \(P_i\) are negative, while the \(R_i\) signs are \((-,-,+,+,-)\). The four displayed coefficient formulas follow from separate affinity in each narrow parameter. In particular, each coefficient is independent of the coordinate being changed, so finite coordinate telescoping is justified without a differentiability assumption.

I independently recomputed the four delicate subtraction estimates. Their stated exact rational values are correct. The weakest of those coarse estimates is
\[
-\partial_{u_3}G\geq
\frac{991397}{10000000}>\frac1{20}.
\]
The direct-product and positive-sum cases also have the claimed lower bound. An additional independent interval calculation using the tighter literal endpoint enclosures proves all twenty signed coefficients exceed \(1/20\) everywhere in the complete parameter box; its minimum certified lower bound is
\[
\frac{870452386007}{3500000000000}>\frac1{20}.
\]
These are interval enclosures over every allowed real parameter value, not evaluations at a grid of sample points.

For fixed \(t\), changing the twenty coordinates from their base endpoints one at a time stays within the parameter box. Each change contributes at least \(\delta_x/20\), with \(\delta_x\geq0\). Hence
\[
G\geq\frac47t(8t^2-5)^2+\frac1{20}\sum_x\delta_x.
\]
Every term on the right is nonnegative. Equality forces all twenty displacements to vanish and \(8t^2=5\). This proves the claimed boundary mechanism: all twenty narrow entries are forced to rational endpoints, while the anchor is forced to an irrational interior value. Positive interval width does not imply that this particular low-rank witness lies in the interior of the whole box.

The irrationality argument is correct: a reduced rational representation of \(\sqrt{10}\) would force both numerator and denominator to be even. Thus every rational member has rank at least three.

## 4. Real witness and uniqueness

On the entire anchor interval, \(s_i=A_i-1/t\) and \(c_i=-A_i-1/t\) are nonzero. The recurrence
\[
\beta_1=1,\quad \beta_{i+1}=\beta_i c_i/s_i,\quad
\alpha_i=s_i/\beta_i
\]
therefore defines all factors. At \(t_0\), the base cycle identity gives the fifth-edge closure. The reconstructed Schur complement \(\alpha\beta^{\mathsf T}\) is nonzero and has rank one, so the complete matrix has rank two.

I reconstructed this matrix in the exact quadratic field \(\mathbb Q(\sqrt{10})\), using pairs of rational coefficients and the rule \((\sqrt{10})^2=10\). Every one of the thirty-six entries agrees exactly with the manuscript's literal radical display. Exact field row reduction gives rank two. The bounds \(3.16<\sqrt{10}<3.17\) place all fifteen broad entries strictly between \(-21\) and 21, as claimed.

For uniqueness, any matrix of rank at most two already has \(t=t_0\) and all twenty narrow coordinates fixed by the preceding argument. Its five Schur diagonal entries \(s_i(t_0)\) are nonzero, so the Schur complement cannot have rank zero. In a rank-one factorization every row and column factor is nonzero. Normalize the first column factor to one. The diagonal and first four cyclic-edge values force the displayed recurrence, hence every factor and every remaining entry. The fifth edge is consistent by the cycle identity. This proves uniqueness of the entire real rank-at-most-two matrix, not merely uniqueness of its constrained coordinates.

## 5. Rational rank-three witness

At \(q=79/100\), the same recurrence is rational and supplies all diagonal values and the first four cyclic edges. A correction at the single Schur position \((5,1)\) sets the remaining cyclic edge to its required base value and does not affect any other constrained entry. It adds rank at most one to a rank-one Schur complement, so the full matrix has rank at most three.

Independent exact interval arithmetic applied to the recurrence over **all** \(t\in[79/100,4/5]\) encloses all fifteen broad entries strictly in \((-21,21)\). The combined lower and upper enclosure extremes are
\[
-\frac{40597909}{1972156}>-21,
\qquad
\frac{9640870248428}{747724704957}<21.
\]
The corrected rational witness is explicitly
\[
\begin{pmatrix}
79/100&1&1&1&1&1\\
1&1&-1&-379/21&4111/364&-74597/18928\\
1&221/179&1&-1&127/52&1771/2704\\
1&38236/32041&116/179&-4&4&-2/13\\
1&135092/96123&3956/1611&308/27&-4&4\\
1&8/7&1052/4833&-4348/567&124/21&-8/7
\end{pmatrix}.
\]
Each entry lies in its literal interval. Exact rational row reduction gives rank three. There is also a short direct lower-rank certificate: the minor with zero-based row indices \((0,1,5)\) and column indices \((0,1,2)\) equals
\[
\frac1{281925}\ne0.
\]
Together with the rank-at-most-three Schur construction, this proves exact rank three independently of the irrationality exclusion.

## 6. Source match and scoped prior comparison

The strengthened statement directly contradicts the literal rank-two assertion in Rubei's [*Interval matrices: realization of ranks by rational matrices*](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf), Theorem 8, page 5 of the accepted manuscript. Its proof initially chooses open factor neighborhoods whose sums of products remain inside every nondegenerate entry interval. A nondegenerate closed interval can contain the witness at an endpoint, so that neighborhood choice is not justified. The present construction makes this obstruction explicit with twenty forced boundary entries despite every interval having positive width. The source statement includes the present closed rational-endpoint box; this is a source MATCH.

Rubei's earlier [*Generalization of real interval matrices to other fields*](https://emis.de/ft/34645), Remark 13, page 294, transfers real-versus-rational sign-pattern rank gaps to interval matrices by setting zero positions to singleton zero intervals. That stated construction does not supply an all-positive-width rank-two singleton. Its positive rank-one and singularity results are compatible with the present six-by-six example.

The Bernstein--Blekherman--Sinn partial-matrix example and the original reviewed four-entry construction have fixed entries. Their known relationship remains relevant attribution for the original correction, but does not itself establish the present all-positive-width singleton theorem. The new step verified here is the five-cycle double-root polynomial together with one-sided coefficient bounds that force rational endpoints.

A scoped search on 14 December 2026 used both available search engines for combinations of interval matrix, rational/irrational realization, nondegenerate intervals, positive width, rank two, minimum rank, and singleton. The relevant primary Rubei manuscripts were inspected directly. No earlier exact positive-width six-by-six construction, or earlier theorem establishing this strengthened singleton/minimum-rank statement, was located. **No blocking prior match was identified in this scoped comparison.** This does not assert minimal dimension or global priority, and it does not create an additional original-problem solution count.

## 7. Independent computational evidence and formal scope

The independent executable `positive_width146_independent34.py` imports neither the author's checker nor its report. It reads a literal transcription of the interval box; calculates all factor and signed-coefficient enclosures using exact fractions; multiplies the base polynomial exactly; reconstructs and compares the radical witness in \(\mathbb Q(\sqrt{10})\); verifies both exact ranks; and checks all broad-entry enclosures and rational-witness interval membership. Its output is `positive_width146_independent34_report.json`, with status PASS and every enclosure recorded as rational endpoints.

The enclosure calculation covers continua, but it is still executable exact arithmetic rather than a Lean theorem about the real interval box. The paper arguments above supply the Schur reduction, cycle necessity, coordinate telescoping, boundary forcing, irrationality, and uniqueness. This review makes no end-to-end Lean claim. The matching-number-three artifacts and the historical original-correction review were left unchanged.

## 8. Renewed manuscript and complete formal audit

The current manuscript, blob `5814e5f90232007e87c1d7fa634b02b6d6a076ba`,
has byte-identical mathematical Sections 1–6. Its revised Section 7 adds
the completed formal evidence. Mathematical acceptance therefore extends
to that revision without changing the construction or the proof reviewed
above. The exact earlier manuscript remains archived in the dossier.

The [independent formal audit](positive-width-formal-audit-agent34.md)
also ACCEPTs the precise new claims after reconstructing the statement
correspondence and strictly compiling all six source-pinned modules from
an isolated import closure. All 38 author reports pass, and three new
reviewer theorems identify an independent literal 36-interval table,
derive universal rational nonexistence for that table, and check rational
witness membership. The full log preserves an initial artifact-write
diagnostic and the successful unchanged-source retry. These formal
claims still use explicit minor/factorization formulations; real-root
existence and the usual field-rank interpretation remain external, and
real uniqueness is proved by the paper argument rather than a formal
uniqueness theorem. The mathematical and formal reviews together remain
one persistent Agent 34 review, supplementing Agent128's separate full
mathematical acceptance of the unchanged construction.
