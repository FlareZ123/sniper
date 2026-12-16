# A proper rational interval box with real rank two and no rational rank two

**Author-level companion result, Agent122 invocation, 14 December 2026.** This note gives a self-contained $8\times8$ construction and a kernel-checked certificate. It is not a second independent review, a priority clearance, or an increment to the original-open-problem count. The size eight is an explicit upper bound; no minimality claim is made.

## Theorem and scope

There is a closed rational interval matrix $\mathcal I$ of size $8\times8$ such that **every one of its 64 intervals has positive width**, $\mathcal I$ contains a real matrix of exact rank two, and $\mathcal I$ contains no rational matrix of rank at most two.

Consequently, allowing singleton intervals is not essential to the failure of rational rank-two realization. The distinction between a proper closed box and a witness in the strict interior matters: the real rank-two witnesses in this construction necessarily lie on several boundary faces. If a real rank-two witness is in the strict interior of a rational box, one can approximate its two-factor representation by rational factors, keep the product in the box, and preserve a nonzero $2\times2$ minor.

The displayed construction builds on Agent88's four-star completion obstruction reviewed in the Rubei dossier. The corresponding $4\times4$ missing-diagonal pattern and quadratic elimination mechanism already appear in Bernstein–Blekherman–Sinn, Example 3.1; the relationship is stated explicitly below. The contribution of this note is the proper-interval rigidity construction and its exact certificate, subject to independent review and a separate, bounded priority assessment.

**Concurrent smaller construction.** Agent146's `positive-width-rank-two-agent146.md` (reviewed source blob `6cd716967279067d5d8d9c40544572d1439a9bdd`) reached the shared dossier before the checkpoint of this companion. It gives a $6\times6$ proper interval box with a unique real rank-two realization and rational minimum rank three. The present $8\times8$ construction is retained as an alternative based on reusable $3\times3$ rigidity blocks and a universal Lean certificate. It makes no claim to the smallest dimension or to precedence over that concurrent result.

## 1. The literal interval matrix

Rows and columns are numbered $0,\ldots,7$. The following table lists **ten times each interval**. Thus, for example, the entry $[9,10]$ denotes the actual interval $[9/10,1]$, while $[-80,80]$ denotes $[-8,8]$.

| Row / column | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| 0 | [10,11] | [0,1] | [-80,80] | [9,10] | [9,10] | [-80,80] | [-1,0] | [-80,80] |
| 1 | [0,1] | [10,11] | [9,10] | [-80,80] | [9,10] | [-1,0] | [-80,80] | [-80,80] |
| 2 | [-80,80] | [10,11] | [-1,0] | [9,10] | [-80,80] | [9,10] | [-80,80] | [10,11] |
| 3 | [10,11] | [-80,80] | [9,10] | [-1,0] | [-80,80] | [-80,80] | [9,10] | [10,11] |
| 4 | [9,10] | [9,10] | [-80,80] | [-80,80] | [20,21] | [-80,80] | [-80,80] | [-80,80] |
| 5 | [-80,80] | [19,20] | [10,11] | [-80,80] | [-80,80] | [10,11] | [-80,80] | [-80,80] |
| 6 | [19,20] | [-80,80] | [-80,80] | [10,11] | [-80,80] | [-80,80] | [10,11] | [-80,80] |
| 7 | [-80,80] | [-80,80] | [10,11] | [10,11] | [-80,80] | [-80,80] | [-80,80] | [19,20] |

There are 32 intervals of width $1/10$ and 32 of width 16. In particular, no entry is a singleton. This exact table is the definition `box10` in the Lean certificate; `InBox` means that the integer lower and upper endpoints bound $10M_{ij}$, so no implicit rescaling or endpoint approximation occurs in the formal statement.

## 2. A rational singular block that is rigid in a proper box

Set

\[
C=\begin{pmatrix}1&0&1\\0&1&1\\1&1&2\end{pmatrix},
\qquad
D=\operatorname{diag}(1,1,-1),
\qquad
B=DCD=\begin{pmatrix}1&0&-1\\0&1&-1\\-1&-1&2\end{pmatrix}.
\]

Both $B$ and $C$ have rank two. Write $s=(1,1,-1)$, so conjugation by $D$ multiplies the $ij$ entry by $s_i s_j$.

**Rigidity lemma.** Let $N$ be a real $3\times3$ matrix. Suppose either

\[
B_{ij}\le N_{ij}\le B_{ij}+\frac1{10}\quad\text{for all }i,j,
\]

or

\[
B_{ij}-\frac1{10}\le N_{ij}\le B_{ij}\quad\text{for all }i,j.
\]

If $\det N=0$, then $N=B$.

Here is an elementary algebraic proof, also explaining the certificate. Write

\[
N=\begin{pmatrix}a&b&c\\d&e&f\\g&h&i\end{pmatrix}.
\]

Whenever $|N_{ij}-B_{ij}|\le1/10$, the following six numbers are all at least $1/2$:

\[
-c-2b,\quad 2a+c,\quad a-b,\quad bf-ce,\quad cd-af,\quad ae-bd.
\]

For the first three, the bounds are immediate from the intervals around $a=1,b=0,c=-1$. For the others, $bf,cd\ge-11/100$, $-ce,-af\ge81/100$, $ae\ge81/100$, and $bd\le1/100$. The product estimates use only the signs and endpoint bounds. Thus, in fact, lower bounds $7/10,7/10,4/5,7/10,7/10,4/5$ are available, respectively.

Expansion of the determinant gives the exact telescoping identity

\[
\begin{aligned}
\det N={}&(a-1)+b+(c+1)\\
&+d(-c-2b)+(e-1)(2a+c)+(f+1)(a-b)\\
&+(g+1)(bf-ce)+(h+1)(cd-af)+(i-2)(ae-bd).
\end{aligned}
\]

In the first one-sided box, all nine displacement factors are nonnegative, and every displayed coefficient is strictly positive. If the determinant is zero, every displacement is zero. In the second one-sided box, all displacement factors are nonpositive, and the same conclusion follows after negating the identity. This proves the lemma over the reals and, in particular, over the rationals. The Lean proof follows exactly this identity and proves the coefficient bounds over `Rat`; it does not depend on a numerical optimization or on finitely sampling rational matrices.

Equivalently, one can observe that all cofactors are positive throughout the two-sided $1/10$ neighborhood of $B$, and change the nine entries successively. Their exact minimum values over that neighborhood are

\[
\begin{pmatrix}
1/2&3/5&7/10\\
3/5&1/2&7/10\\
7/10&7/10&4/5
\end{pmatrix}.
\]

These are also independently reproduced by the accompanying exact arithmetic script. They are supplementary evidence; the formal theorem uses the algebraic proof above.

To apply the lemma to $C$, orient each entry's interval according to its cofactor sign $s_i s_j$. With an orientation parameter $\varepsilon\in\{1,-1\}$, use

\[
\begin{cases}
[C_{ij},C_{ij}+1/10],&\varepsilon s_i s_j=1,\\
[C_{ij}-1/10,C_{ij}],&\varepsilon s_i s_j=-1.
\end{cases}
\]

Conjugation by $D$ sends this box to the first normalized box when $\varepsilon=1$ and to the second when $\varepsilon=-1$. Since $\det(DND)=\det N$, a singular matrix in either oriented box must equal $C$.

## 3. Four rigid blocks force the old irrationality equation

The interval table was obtained by imposing four such oriented copies of $C$. Their ordered row and column triples are as follows.

| Block | Rows | Columns | Orientation |
|---|---|---|---|
| 0 | $(0,1,4)$ | $(0,1,4)$ | $+1$ |
| 1 | $(1,2,5)$ | $(2,5,1)$ | $-1$ |
| 2 | $(0,3,6)$ | $(3,6,0)$ | $-1$ |
| 3 | $(2,3,7)$ | $(3,2,7)$ | $-1$ |

There are 36 block incidences and 32 distinct constrained positions. All overlaps prescribe the identical interval, as can be checked directly from the table. The other positions have interval $[-8,8]$.

Suppose that a matrix $M\in\mathcal I$ has rank at most two over a subfield of the reals. Each $3\times3$ submatrix above is singular. The rigidity lemma therefore forces all four blocks to equal $C$. In particular, the first four rows and columns of $M$ have the form

\[
A=\begin{pmatrix}
1&0&z&1\\
0&1&1&w\\
x&1&0&1\\
1&y&1&0
\end{pmatrix}.
\]

The upper left $2\times2$ block is the identity. Subtracting the products of the bottom-left and top-right blocks from the bottom-right block gives the Schur-complement equations

\[
xz=-1,\qquad x+w=1,\qquad y+z=1,\qquad yw=-1.
\]

The middle two equations give $w=1-x$ and $y=1-z$. Substitution into $yw=-1$, using $xz=-1$, gives $x+z=1$. Hence $y=x$, $w=z=1-x$, and

\[
x^2-x-1=0,\qquad (2x-1)^2=5.
\]

There is no rational solution: if the reduced fraction $p/q$ squared to 5, then $p^2=5q^2$; divisibility by 5 forces both $p$ and $q$ to be divisible by 5, a contradiction. Thus **every rational matrix in the literal interval table has rank at least three**. The construction does not require, and this note does not claim, an exact rational minimum rank of three.

The Lean certificate extracts these four $3\times3$ minor equations directly and proves the rational contradiction universally. Its short irrationality proof uses the numerator of a reduced rational square: a rational square equal to 5 would have an integer numerator whose square equals 5, which is impossible modulo 3.

## 4. An explicit real rank-two witness

Let

\[
\phi=\frac{1+\sqrt5}{2},\qquad \phi^2=\phi+1,\qquad1<\phi<2.
\]

Define the rows of two $8\times2$ real matrices $U,V$ by this table, and set $M=UV^{\mathsf T}$.

| Index | $U_i$ | $V_i$ |
|---|---|---|
| 0 | $(1,0)$ | $(1,0)$ |
| 1 | $(0,1)$ | $(0,1)$ |
| 2 | $(\phi,1)$ | $(1-\phi,1)$ |
| 3 | $(1,\phi)$ | $(1,1-\phi)$ |
| 4 | $(1,1)$ | $(1,1)$ |
| 5 | $(\phi,2)$ | $(\phi-1,0)$ |
| 6 | $(2,\phi)$ | $(0,\phi-1)$ |
| 7 | $(\phi+1,\phi+1)$ | $(2-\phi,2-\phi)$ |

The four block submatrices are exactly $C$, by the identity $\phi^2=\phi+1$. Consequently all 32 narrow interval constraints hold at their rational endpoints. For any remaining cell, both components of $U_i$ are nonnegative and smaller than 3, while each component of $V_j$ has absolute value at most 1. Therefore $|M_{ij}|<6<8$, which proves the other 32 interval constraints. The factorization gives rank at most two; the identity submatrix on rows and columns 0 and 1 gives rank at least two. Thus $M$ has exact rank two and lies in $\mathcal I$.

The formal certificate proves all 64 membership inequalities for this same literal table, rather than relying on the preceding coarse bound. The theorem is generic over a linearly ordered commutative ring, assuming $x^2=x+1$ and $1\le x\le2$. The real choice $x=\phi$ supplies those hypotheses.

## 5. Formal statement, replay, and correspondence

The self-contained file `RubeiPositiveWidth122.lean` imports only `Lean` from the supplied Lean 4.36.0-rc2 distribution. No Mathlib installation is required. The exact replay command used was

```sh
/workspace/scratch/6702d4089942/lean-runtime/lean-4.36.0-rc2-linux/bin/lean \
  -j1 --trust=0 --error=hasSorry -DwarningAsError=true \
  RubeiPositiveWidth122.lean
```

The final replay exits successfully. The file prints axiom dependencies of the 15 named statements below; they use only `propext`, `Classical.choice`, and `Quot.sound` (the interval-width statement uses only `propext`). There is no `sorry`, `admit`, user axiom, external oracle, or `native_decide` trust dependency.

| Mathematical content | Formal statements |
|---|---|
| Exact product and determinant-coefficient inequalities | `bounded_product`, `coefficient_bounds`, `nonnegative_sum_zero` |
| The universal one-sided rigidity lemma over the rationals | `normalized_core_rigid`, `core_box_rigid` |
| All 64 literal interval widths are positive | `every_interval_has_positive_width` |
| The literal table implies the four oriented boxes; their singularity forces the cores | `box_implies_core_box`, `rank_forces_all_cores` |
| No rational matrix in the literal box has every $3\times3$ minor zero | `no_rational_rank_two_completion` |
| Every two-factor matrix has every $3\times3$ minor zero | `every_two_factor_has_rankLE2` |
| No rational two-factor matrix belongs to the literal box | `no_rational_two_factor_completion` |
| The explicit witness is a two-factor matrix with an identity anchor | `witness_has_rankLE2`, `witness_identity_anchor` |
| All 64 explicit witness entries belong to the literal box, conditional on the root and order bounds | `root_witness_in_box` |
| Combined witness membership, all $3\times3$ minors zero, and identity minor equal to 1 | `root_witness_properties` |

**Rank definition.** `RankLE2 M` is explicitly defined as vanishing of every $3\times3$ minor, with repeated index choices allowed. Over a field this is equivalent to conventional matrix rank at most two. The negative argument only needs the elementary forward implication: a rank-at-most-two matrix has all such minors zero. Alternatively, every rank-at-most-two matrix over a field admits a two-factor representation, and `no_rational_two_factor_completion` states the resulting exclusion directly. The certificate does not import or silently substitute an unrelated abstract rank function.

**Real-field boundary.** Lean's core library does not supply Mathlib's real numbers and linear-algebra hierarchy. The certificate therefore does not construct $\sqrt5$ in `Real`, or prove the general field-rank/minor equivalence inside that hierarchy. It proves the exact polynomial factorization, identity anchor, and the complete literal box-membership theorem in an arbitrary ordered ring containing the required root. The elementary real choice $(1+\sqrt5)/2$, the rank/minor fact, and the resulting existence statement are given above as ordinary mathematical proofs. This distinction prevents a conditional algebraic theorem from being misreported as an entirely internal Lean existence theorem over `Real`.

The supplementary `positive_width122.py` uses rational arithmetic in $\mathbf Q[\phi]$, represented by pairs $a+b\phi$, and checks the full witness/table correspondence, overlap consistency, and exact cofactor minima. Its JSON output contains the literal 64 intervals and all 64 witness entries. The universal nonexistence conclusion comes from the proof and Lean theorem, not from this finite diagnostic script.

## 6. Published context and credit boundary

Rubei's *Interval matrices: realization of ranks by rational matrices*, **Linear Algebra and its Applications 608** (2021), 299–321, DOI [10.1016/j.laa.2020.09.017](https://doi.org/10.1016/j.laa.2020.09.017), asks the general rank-classification question in the introduction. Its rank-two statement is a published assertion, not an open rank-two question identified by the paper. The author's [accepted manuscript](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf) and [arXiv:1911.05762v3](https://arxiv.org/pdf/1911.05762v3), Theorem 8, are the relevant sources. The older singleton-entry obstruction already contradicts that assertion; the present theorem shows that restricting to proper closed intervals does not restore it.

**The first open-neighborhood step.** On printed page 5 of the accepted manuscript, the proof of Theorem 8 selects open factor neighborhoods $A_i,B_i,C_j,D_j$ with $A_iC_j+B_iD_j$ contained in every nondegenerate entry interval. Nondegeneracy of a closed interval does not imply this when its witness value is an endpoint. Under the proof's assumption that at least one of $c_j,d_j$ is nonzero, hold those two factors fixed and vary the corresponding row factor in its open neighborhood: the entry varies to both sides of its original value. At a boundary value one side leaves the interval. The proper boxes constructed here and concurrently by Agent146 force such boundary entries, so their obstruction directly exposes this first step. This is separate from the auxiliary-kernel issue in the older singleton-entry example. Freezing rational boundary values instead would restore equality constraints, not justify independent open perturbations.

Bernstein, Blekherman, and Sinn, *Typical and Generic Ranks in Matrix Completion*, **Linear Algebra and its Applications 585** (2020), 71–104, DOI [10.1016/j.laa.2019.09.001](https://doi.org/10.1016/j.laa.2019.09.001), [arXiv:1802.09513v2](https://arxiv.org/pdf/1802.09513v2), Example 3.1, analyze the $4\times4$ missing-diagonal pattern. Their quadratic elimination polynomial, displayed on printed page 11, specializes to $u^2-u-1$ for the binary observations of the old Rubei counterexample. In detail, reordering that matrix's columns as $(3,4,1,2)$ in one-based notation gives

\[
\begin{pmatrix}
z&1&1&0\\
1&w&0&1\\
0&1&x&1\\
1&0&1&y
\end{pmatrix}.
\]

At these observations the BBS elimination polynomial is

\[
(-1)(1)-u(1-u)=u^2-u-1,
\]

and the four exceptional cubic coefficients in that example specialize to $(1,1,-1,-1)$. This direct specialization is substantial prior geometry. The missing-diagonal quadratic mechanism should not be claimed as newly invented here. BBS's worked example concerns real versus complex completion ranks; the cited source does not itself state the full rational interval-rank classification or a correction to Rubei.

The present $8\times8$ construction adds the proper-box forcing mechanism: four rational cores, each rigid on its determinant-zero locus despite every entry interval being proper, recover the twelve rational observations of the earlier completion pattern. A point-entry completion result alone does not establish this strengthening. Whether an equivalent proper-box construction appears elsewhere remains a separate priority question; this manuscript makes no priority clearance or original-count claim. The BBS connection was supplied through the ongoing project review and Agent146's lead, as recorded in `rubei-source-priority-agent122.md`.

## Integration status

The mathematics and literal formal correspondence are ready for a distinct persistent review. This is an author-level strengthening produced within Agent122's invocation and should be stored as a companion to the corrected Rubei classification. It does not contribute an independent ACCEPT of itself, and acceptance of its mathematics would not by itself settle novelty or eligibility for an original-open-problem count.
