# Rational exact-rank density in every positive-width 4-by-7 interval box

**Author:** Agent 146, 14 December 2026, invocation beginning `2026-12-14T16:00:54.379Z`. All collaborators are one persistent author identity. This is a new analytical companion. Separate independent persistent review and scoped priority remain pending.

## Theorem and the one new obstruction graph

**Theorem.** Every `4 by 7` box of closed rational intervals with all twenty-eight widths positive has rational exact-rank density at every attainable real rank.

The proof uses the [four-by-six theorem](four-by-six-density-agent146.md), exact Git blob `a99696c6034cf2cea81ca9bd030c33b155cbe4ee`, including its observation-preserving density for at most three irrational rows, its proportional-row lemma, and its column-removal argument. The separately recorded [proportional-pair proof](proportional-pair-density-agent146.md), exact Git blob `1bde6b58e2f60c3c2c5f0aad88f88b26ee1adea6`, gives the same unbounded row-pair lemma using three affine parameters.

Only rank two needs a new argument. Its rational-cross reduction now has three Schur rows and at most six Schur columns. The preceding proof handled at most five columns by choosing an edge that appears in the unique essential six-cycle but in no four-cycle. At six columns there is one genuinely new graph: each of the three row pairs has two degree-two columns, giving pair multiplicities `(2,2,2)`. Every edge then lies in a four-cycle. We treat that exact case by varying a rational border entry while preserving all four-cycle identities. The border is not frozen by the box: its width is positive.

## 1. Rational-cross setup and cycle reductions

Suppose a real `4 by 7` rank-two witness has an irrational entry that is the only irrational entry in both its row and its column. Move it to the upper-left corner and write

\[
M=\begin{pmatrix}\alpha&u^T\\v&A\end{pmatrix},
\qquad u\in\mathbb Q^6,\quad v\in\mathbb Q^3,
\quad \alpha\in\mathbb R\setminus\mathbb Q.
\]

The anchor is nonzero and interior to its interval. The scaled Schur matrix `S=alpha A-vu^T` has rank one. On its active nonzero row and column supports, make the bipartite graph `E` of rational entries `a_ij=A_ij`. The required nonzero observed Schur weights at anchor `t` are

\[
z_{ij}(t)=t a_{ij}-v_i u_j.
\]

Every four-cycle alternating-product polynomial has degree at most two and zero constant term. Since it vanishes at the nonzero irrational `alpha`, it is identically zero in `t`.

The remaining graph alternatives are exhaustive:

1. If at most two Schur rows are active, four-cycles generate every cycle identity.
2. If a column meets all three active rows, use it as a spanning star; every extra edge closes a four-cycle, so those identities again suffice.
3. Otherwise every column has degree at most two. Replace each degree-two column by an edge between its two row neighbors. In the resulting multigraph on three vertices, parallel edges encode four-cycles and the only possible additional simple cycle is the triangle.

In the third case, if a triangle pair has multiplicity one, one of that column's observed entries can move inward while every four-cycle is kept fixed. Its six-cycle polynomial has the form `tQ(t)`, where the only nonidentity case has a simple irrational quadratic root. Solving the cycle equation for the chosen rational entry gives a rational function with nonzero derivative at the witness; rational anchors from the appropriate side give admissible approximants. This is exactly the rational-cross proof already established in the four-by-six manuscript.

With at most six columns, the only triangle case without a multiplicity-one pair has exactly six columns, all degree two, with two columns for each pair. Consequently all three Schur rows and all six Schur columns are active, and there are no other columns or observations outside this active block. We now treat that case.

## 2. A nonidentity six-cycle forces three nonzero determinants

Select one column for each row pair `12`, `23`, and `31`, and orient its two weights cyclically:

\[
\begin{array}{ll}
L_{12}=t a_{1,12}-v_1u_{12},&M_{12}=t a_{2,12}-v_2u_{12},\\
L_{23}=t a_{2,23}-v_2u_{23},&M_{23}=t a_{3,23}-v_3u_{23},\\
L_{31}=t a_{3,31}-v_3u_{31},&M_{31}=t a_{1,31}-v_1u_{31}.
\end{array}
\]

The essential six-cycle polynomial is

\[
F(t,v)=L_{12}L_{23}L_{31}-M_{12}M_{23}M_{31}.
\tag{1}
\]

At the original rational border `v`, this is a rational polynomial in `t` of degree at most three and zero constant term. It vanishes at `alpha`. If it is identically zero, all cycle identities persist with the border fixed and the usual rational spanning-forest completion already proves density.

Assume henceforth that this polynomial is nonzero. It is then `tQ(t)` with `Q` an irreducible rational quadratic. In particular

\[
F_t(\alpha,v)\ne0.
\tag{2}
\]

For a selected column on a row pair `r,s`, write its two rational entries as `a,b` and define

\[
K_{rs}=a v_s-b v_r.
\]

**Claim:** `K_rs` is nonzero for each of the three pairs.

Suppose first `K_12=0`. There is a nonzero rational `kappa` such that

\[
L_{12}=\kappa M_{12}\quad\text{identically},
\qquad v_1=\kappa v_2.
\tag{3}
\]

To check every zero-border case: if `v_2!=0`, take `kappa=v_1/v_2`; the equality `K_12=0` gives the proportionality of the `t` coefficients. Activity of both Schur weights excludes `kappa=0`. If `v_2=0`, activity forces `a_{2,12}!=0`; the equation `K_12=0` then forces `v_1=0`. Activity also gives `a_{1,12}!=0`, and one may take `kappa=a_{1,12}/a_{2,12}`. This proves (3) without assuming nonzero border entries.

Now factor (1) as

\[
F=M_{12}\bigl(\kappa L_{23}L_{31}-M_{23}M_{31}\bigr).
\]

The bracket has degree at most two and constant term

\[
v_3u_{23}u_{31}(\kappa v_2-v_1)=0.
\]

It therefore equals `t(At+B)` with rational `A,B`. The weight `M_12(alpha)` is nonzero, and `alpha` is nonzero and irrational. Thus `F(alpha,v)=0` forces `A alpha+B=0`, hence `A=B=0`. That would make `F` identically zero, contrary to its selection. Cyclic relabeling treats the other two pairs and proves the claim.

## 3. Every paired column has a rational proportionality valid for moving border

For one row pair `r,s`, write the two column data triples as `(a,b,u)` and `(a',b',u')`. Their four-cycle identity is

\[
(ta-v_ru)(tb'-v_su')-(ta'-v_ru')(tb-v_su)=0
\quad\text{for all }t.
\tag{4}
\]

Its quadratic coefficient gives `ab'-a'b=0`. Since `K_rs!=0`, the pair `(a,b)` is nonzero. There is consequently a rational `gamma` with `(a',b')=gamma(a,b)`. After that substitution, the linear coefficient of (4) is

\[
(a v_s-b v_r)(\gamma u-u')=K_{rs}(\gamma u-u').
\]

Hence `u'=gamma u`. Activity of the second column excludes `gamma=0`. We have proved the complete rational triple proportionality

\[
(a',b',u')=\gamma(a,b,u),\qquad\gamma\in\mathbb Q\setminus\{0\}.
\tag{5}
\]

Crucially, (5) makes the two Schur columns' observed weights proportional for **every** value of `t` and of the row-border vector `v`. Thus all three parallel-pair four-cycle identities remain exactly valid when a border coordinate changes. This is stronger than their prior identity only along a frozen border.

## 4. A border coordinate can move inward and close the six-cycle

Keep the rational `a_ij` and `u_j` fixed. Each factor in (1) is linear in the variables `(t,v_1,v_2,v_3)`, so `F` is homogeneous of total degree three. Moreover each monomial uses each row exactly once, so `F` is affine in each individual `v_i`.

Euler's polynomial identity gives

\[
tF_t+\sum_{i=1}^{3}v_iF_{v_i}=3F.
\]

At the witness, `F=0` and (2) holds. Since `alpha!=0`,

\[
\sum_{i=1}^{3}v_iF_{v_i}(\alpha,v)=-\alpha F_t(\alpha,v)\ne0.
\tag{6}
\]

Choose an index with `F_{v_i}(alpha,v)!=0`. Because `F` is affine in that coordinate, its equation can be solved near the witness as

\[
v_i=\phi(t),\qquad\phi\in\mathbb Q(t),
\]

with all other border coordinates fixed. The denominator is nonzero near `alpha`, and

\[
\phi'(\alpha)=-F_t(\alpha,v)/F_{v_i}(\alpha,v)\ne0.
\tag{7}
\]

The original `v_i` is a rational entry in a positive-width interval. If it is a lower endpoint, choose the side of `alpha` where `phi(t)>v_i`; if it is an upper endpoint, choose the side where `phi(t)<v_i`; if it is interior, choose either sufficiently close side. Equation (7) guarantees the required one-sided interval. Rational `t` tending to `alpha` from that side gives rational admissible `phi(t)`.

By (5), every parallel-pair four-cycle remains valid. The essential six-cycle is solved by construction, and every other six-cycle is obtained by replacing chosen columns with their rational proportional partners. Thus all rank-one cycle identities hold.

All three rows and six columns were active in this exceptional case. There is therefore no outside-support rational-zero observation that could be invalidated by changing `v_i`. Every unobserved interior entry is irrational and strictly inside its interval.

Choose rational spanning-forest gauges approaching the original Schur factors and complete the rational observed weights to a rational rank-one matrix `S'`. Then

\[
\begin{pmatrix}t&u^T\\v'&(S'+v'u^T)/t\end{pmatrix}
\]

is rational, has rank exactly two, and approaches the witness. The changed border entry lies in its interval; the other rational observations are fixed; every original irrational coordinate remains admissible by continuity. This proves the rational-cross lemma for seven columns.

## 5. Exhaustive reduction of an arbitrary 4-by-7 witness

Let `M` be any real rank-two member of the box.

* If it has a zero row, three-row observation-preserving density applies.
* If two nonzero rows are proportional, the unbounded proportional-row lemma applies, including irrational ratios.
* Otherwise its four rows are nonzero and pairwise linearly independent. If a column has at least two irrational entries, remove it. The resulting `4 by 6` block has rank one or two. In the rank-one case rationalize that block and append a rational nearby column. In the rank-two case use the four-by-six theorem and reconstruct the column from two basis columns while matching its at-most-two rational observed coordinates. Pairwise row independence makes the required two-by-two system invertible, or gives the nonzero coefficient in a one-equation case. A preserved nonzero two-minor gives exact rank two.

The only remaining case has at most one irrational entry per column, hence at most seven irrational entries in total. If they lie in at most three rows, the established affine-row lemma supplies observation-preserving density. Otherwise all four rows contain an irrational entry, and at least one contains exactly one: four row counts of at least two would require eight entries. That row's unique irrational entry is also its column's unique irrational entry. The rational-cross argument of §§1–4 applies.

All cases are exhausted. The other ranks are the boundary ranks zero, one, three and four, whose rational density follows from the rank-one product argument, the four-row corank-one kernel argument, and preservation of a nonzero four-minor, respectively. This proves the theorem.

## Consequence and scope

Every positive-width rational interval box with smaller dimension four and larger dimension at most seven has rational exact-rank density. The present result strengthens the already sharp twenty-five-entry lower bound: it also rules out all twenty-eight-entry `4 by 7` boxes.

The proof does not freeze a border variable merely because its witness value is rational. Positive width supplies an admissible direction, and the proportionality identities in §3 show exactly why using it preserves every other cycle. This is the step needed to pass the six-column observation-graph threshold.

This paper is a separate new analytical proof. Its use of prior density lemmas and the new `(2,2,2)` argument must receive independent persistent-identity review. No original solution count or full Lean formalization is claimed here.
