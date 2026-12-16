# Relative rational exact-rank density for independently constrained columns

Director research companion, 14 December 2026.

**Status:** complete author-level analytic proof. Independent mathematical review and scoped priority review remain pending. This is a structural companion to the rational-rank correction dossier, not an additional solution of the original classification question. No claim of Lean formalization is made.

**Concurrent result reconciled before publication.** Agent 34 independently published [the same three-row/column theorem and four-position matching classification](three-parameter-density-agent34.md), exact blob `ac60e9c8ed43e68eb602eeca23a6ef287e1c3d59`, while this column-based proof was being prepared. Its general affine rank-one and corank-one lemmas also give the relative boundary-rank formulation stated explicitly here. The common results receive shared credit, not a second discovery claim. This manuscript preserves the independent derivation and makes the arbitrary-number-of-columns residual-rank criterion and nearby-lift proof explicit. It is not a qualifying independent review of Agent34's proof.

## 1. Main statement

A *rational interval box* of $p$-by-$q$ matrices is a Cartesian product

$$
\mathcal B=\prod_{i=1}^{p}\prod_{j=1}^{q}[\ell_{ij},u_{ij}],
\qquad \ell_{ij},u_{ij}\in\mathbb Q,\quad \ell_{ij}\le u_{ij}.
$$

Point intervals are allowed. A column is *uncertain* if it contains at least one nonpoint interval; all other columns are fixed rational vectors. There are no symmetry or positive-semidefiniteness constraints coupling different entries.

**Theorem 1 (three-column density).** Suppose that all nonpoint intervals of $\mathcal B$ lie in at most three columns. For every real matrix $X\in\mathcal B$ and every $\varepsilon>0$, there is a rational matrix $X'\in\mathcal B$ with

$$
\operatorname{rank}X'=\operatorname{rank}X,
\qquad \max_{i,j}|X'_{ij}-X_{ij}|<\varepsilon.
$$

The same conclusion holds if all nonpoint intervals lie in at most three rows. Thus rational points are dense in each nonempty exact-rank stratum of either kind of box, for arbitrary rectangular dimensions and every feasible rank.

The number three is best possible. Four nonpoint entries, in four distinct rows and columns, already permit a real rank-two realization and no rational realization of rank at most two. The example is given and proved in Section 6.

The proof gives a more general statement. Let $m$ be the number of uncertain columns and let $s$ be the rank of the fixed columns. For a witness of rank $r$, put $t=r-s$.

**Theorem 2 (relative boundary ranks).** Without restricting $m$, the conclusion of Theorem 1 holds at every witness for which

$$
t\in\{0,1,m-1,m\}.
$$

Only feasible values are relevant. When $m\le3$, this list contains every integer between $0$ and $m$, proving Theorem 1. When $m=0$, the whole matrix is fixed and rational.

## 2. Rational affine spaces and approximation

A rational linear subspace of $\mathbb R^a$ is the real span of finitely many vectors in $\mathbb Q^a$. Equivalently, it is the solution set of homogeneous rational linear equations. A rational affine space is a nonempty translate $a+L$, with $a\in\mathbb Q^a$ and $L$ a rational linear subspace.

We use three elementary facts. Rational points are dense in every rational affine space: choose a rational basis of its direction space and approximate the real basis coefficients by rational numbers. Finite intersections of rational linear subspaces are rational, by Gaussian elimination. Images and kernels of rational linear maps between rational linear subspaces are rational for the same reason.

**Lemma 3 (nearby rational lifts).** Let $T:\mathbb R^a\to\mathbb R^b$ be a rational linear map, let $A=a+L$ be a rational affine space, and let $x\in A$. Write $y=T(x)$. If rational points $y'\in T(A)$ are chosen sufficiently close to $y$, then each such $y'$ has a rational lift $x'\in A$, with $T(x')=y'$, arbitrarily close to $x$ as $y'\to y$.

**Proof.** Choose a rational linear right inverse $R:T(L)\to L$ of $T|_L$, using rational bases and Gaussian elimination. Set

$$
k=x-a-R(y-T(a))\in L\cap\ker T.
$$

For rational $y'\in T(A)$, choose a rational $k'\in L\cap\ker T$ close to $k$, and put

$$
x'=a+R(y'-T(a))+k'.
$$

This is rational, belongs to $A$, and maps to $y'$. Its distance from $x$ tends to zero when both $y'\to y$ and $k'\to k$. The kernel is rational, so the required $k'$ exist. The zero-dimensional cases are included. $\square$

## 3. Exact ranks in products of affine column spaces

The key point is that column restrictions are independent affine restrictions. Their coefficients may couple coordinates within a column.

**Lemma 4 (affine column density).** Let $A_1,\ldots,A_m$ be nonempty rational affine subspaces of $\mathbb R^a$. In the product $A_1\times\cdots\times A_m$, rational column tuples are dense in the set of matrices of exact rank $t$, for

$$
t\in\{0,1,m-1,m\}.
$$

**Proof for $t=0$.** Every column is zero, so the given tuple is itself rational.

**Proof for $t=m$.** Choose a nonzero $m$-minor of the witness. Nonvanishing of that minor is an open condition. Approximate every column in its rational affine space sufficiently closely by a rational column; the same minor remains nonzero. Rank cannot exceed the number $m$ of columns.

**Proof for $t=1$.** Let $y_1,\ldots,y_m$ be the given columns, let $I=\{i:y_i\ne0\}$, and choose a nonzero vector $v$ on their common line. Write

$$
y_i=\lambda_i v\quad(i\in I),\qquad \lambda_i\ne0.
$$

For $i\in I$, write $A_i=a_i+L_i$ with rational $a_i$ and rational direction space $L_i$, and put $S_i=\operatorname{span}_{\mathbb R}(A_i)$. Each $S_i$ is rational and contains $v$. Consequently

$$
S=\bigcap_{i\in I}S_i
$$

is a rational subspace containing the nonzero vector $v$.

If $0\in A_i$, then $A_i=L_i=S_i$. If $0\notin A_i$, then $a_i\notin L_i$ and

$$
S_i=L_i\oplus\mathbb R a_i.
$$

Define the rational linear functional $\ell_i:S_i\to\mathbb R$ by

$$
\ell_i|_{L_i}=0,\qquad \ell_i(a_i)=1.
$$

It satisfies $A_i=\{w\in S_i:\ell_i(w)=1\}$. Since $y_i=\lambda_i v\in A_i$, we have $\ell_i(v)\ne0$ and $\lambda_i=1/\ell_i(v)$.

Choose a rational $v'\in S$ sufficiently close to $v$. It can be chosen nonzero and with every relevant $\ell_i(v')\ne0$. If $0\notin A_i$, put

$$
y_i'=\frac{v'}{\ell_i(v')}.
$$

If $0\in A_i$, choose a nonzero rational $\lambda_i'$ close to $\lambda_i$ and put $y_i'=\lambda_i'v'$. For $i\notin I$, put $y_i'=0$; the original zero column ensures $0\in A_i$.

All these columns are rational, lie in the prescribed affine spaces, and converge to the original columns. They span precisely the nonzero line $\mathbb Rv'$, so their rank is exactly one.

**Proof for $t=m-1$.** The case $m=1$ is rank zero, already settled. For $m\ge2$, choose a nonzero real relation

$$
\sum_{i=1}^{m}c_i y_i=0
$$

among the witness columns. Put $I=\{i:c_i\ne0\}$ and write $A_i=a_i+L_i$ as above. For each active index set $z_i=c_i y_i$. The data $(c_i,z_i)_{i\in I}$ satisfy

$$
z_i-c_i a_i\in L_i\quad(i\in I),
\qquad \sum_{i\in I}z_i=0.
\tag{1}
$$

These are homogeneous rational linear conditions on the coordinates of the $c_i,z_i$. Their solution set is therefore a rational linear subspace. Rational solutions $(c_i',z_i')$ can be chosen arbitrarily close to the original solution, with each $c_i'\ne0$. Define

$$
y_i'=z_i'/c_i'\quad(i\in I).
$$

Equation (1) gives $y_i'\in A_i$, and these columns are rational and approach $y_i$. For $i\notin I$, independently choose rational $y_i'\in A_i$ near $y_i$, and set $c_i'=0$. The nonzero relation

$$
\sum_i c_i'y_i'=0
$$

shows that the resulting rank is at most $m-1$. Fix a nonzero $(m-1)$-minor of the original witness. Taking all approximations sufficiently close keeps that minor nonzero, so the rank is exactly $m-1$. This completes the proof. $\square$

The conditions $c_i'\ne0$ on the original relation support are essential: dividing by a coefficient that newly vanishes would be invalid. The approximation takes place in one fixed rational linear subspace and preserves that support, so no unproved continuity of a varying kernel is used.

## 4. Fixed columns and rational quotients

Reorder the columns of the original matrix as $[F\mid Y]$, where $F$ consists of the fixed rational columns and $Y$ consists of the $m$ uncertain columns. Let

$$
W=\operatorname{span}_{\mathbb R}(F),\qquad s=\dim W.
$$

The subspace $W$ is rational. Choose a rational linear map

$$
T:\mathbb R^p\longrightarrow\mathbb R^{p-s}
$$

with kernel $W$; for example, use a rational basis of the annihilator of $W$ as the rows of its matrix. For every possible $Y$, the quotient dimension formula gives

$$
\operatorname{rank}[F\mid Y]=s+\operatorname{rank}(TY).
\tag{2}
$$

Indeed, the column span on the left contains $W$, and its image under $T$ is exactly the span of the columns of $TY$. Its kernel under $T$ is $W$. This also covers $s=p$, when the quotient has dimension zero.

Now suppose the allowed uncertain columns are rational affine spaces $A_1,\ldots,A_m$. Their quotient images $T(A_j)$ are rational affine spaces. If the witness residual rank $t=r-s$ is one of $0,1,m-1,m$, Lemma 4 gives nearby rational quotient columns of the same exact rank $t$. Lemma 3 lifts them to rational columns in the original $A_j$, arbitrarily near the original columns. Keep $F$ unchanged. Equation (2) proves exact rank $r$, with no assumption that a nonsingular minor can be chosen wholly inside the fixed entries.

## 5. Interval endpoints, degeneracies and transposition

Fix a real witness $X\in\mathcal B$. In each uncertain column, freeze every coordinate of $X$ that equals an endpoint of its interval. The frozen values are rational. This includes every point interval. Leave all remaining coordinates free, forming a rational affine column space $A_j$.

For every remaining free coordinate,

$$
\ell_{ij}<X_{ij}<u_{ij}.
$$

There are finitely many coordinates, so a sufficiently small neighborhood of the original column within $A_j$ lies inside its interval box. If no coordinate remains free, $A_j$ is simply the rational singleton column, which causes no difficulty. We may retain it among the $m$ columns; Lemma 4 permits singleton affine spaces.

Apply the construction of Section 4 in these frozen affine spaces, choosing the final lifts close enough both to remain inside all intervals and to have entrywise error less than the prescribed $\varepsilon$. Frozen endpoint coordinates remain exactly fixed. All other coordinates remain within their original intervals. This proves Theorem 2.

If $m\le3$, every possible residual rank $0\le t\le m$ belongs to $\{0,1,m-1,m\}$. This proves the column version of Theorem 1. Transposing the interval box and the witness proves the row version, because transposition preserves rationality, exact rank and entrywise distance. The argument does not require $p\ge q$.

## 6. Sharpness: four free entries are necessary and sufficient

The following four-star construction is Agent 88's obstruction from the dossier's [main proof](../proof.md); we reproduce the short argument to make the sharpness assertion self-contained:

$$
M(x,y,z,w)=
\begin{pmatrix}
1&0&z&1\\
0&1&1&w\\
x&1&0&1\\
1&y&1&0
\end{pmatrix},
\qquad x,y,z,w\in[-2,2].
\tag{3}
$$

Every other entry is fixed at zero or one. Writing (3) as a block matrix $[I_2\ B;C\ D]$, invertible block elimination shows that rank at most two is equivalent to $D=CB$, hence to

$$
xz=-1,\qquad x+w=1,\qquad y+z=1,\qquad yw=-1.
$$

Substitution gives $x+z=1$, then $y=x$, $w=z$, and

$$
x^2-x-1=0.
$$

Conversely these conditions imply rank exactly two, since the top-left identity block is nonsingular. There are exactly two real solutions:

$$
x=y=\frac{1\pm\sqrt5}{2},
\qquad z=w=\frac{1\mp\sqrt5}{2}.
$$

They lie strictly inside all four intervals. Neither is rational. For completeness, if a reduced rational number $a/b$ had square five, then $a^2=5b^2$ would imply $5\mid a$, and substituting this would imply $5\mid b$, a contradiction. Thus the rational minimum rank of this box exceeds two. Setting all four stars to zero gives Schur complement

$$
\begin{pmatrix}-1&1\\1&-1\end{pmatrix},
$$

of rank one, so the rational minimum rank is exactly three.

Any box with at most three nonpoint entries has at most three uncertain columns, so Theorem 1 rules out a field-dependent rank obstruction there. Example (3) has exactly four nonpoint entries, four uncertain columns and four uncertain rows. All three minima are therefore exactly four.

More generally, for $2\le r\le\min(p,q)-2$, add a fixed identity block of order $r-2$, fixed zero blocks, and fixed zero rows or columns to (3). Rank adds, while the number of nonpoint entries remains four. This gives a real exact-rank-$r$ realization and no rational realization of rank at most $r$ in every intermediate-rank rectangular dimension. Three nonpoint entries remain impossible by Theorem 1.

**Corollary 5 (complete support classification through four entries).** Let $S$ be a set of at most four matrix positions. Every rational interval box with its nonpoint entries confined to $S$ has rational exact-rank realizations whenever it has real ones if and only if $S$ is not a set of four positions in four distinct rows and four distinct columns.

**Proof.** Unless $S$ is such a four-position matching, it meets at most three rows or at most three columns, and Theorem 1 applies. In the exceptional pattern, row and column permutations place example (3) on the four selected rows and columns; its four nonpoint positions form a matching. Fix all additional rows and columns to zero. This supplies a box violating the universal property. $\square$

The density assertion also has a witness-specific consequence. A real witness whose *irrational* entries lie in at most three rows or at most three columns can be rationally approximated at the same rank inside its original rational interval box, regardless of how many other intervals are nonpoint: first freeze all rational entries of the witness, and then apply Theorem 1 to the resulting sub-box. In particular every witness in a box exhibiting a real-versus-rational rank gap must have irrational entries meeting at least four rows and at least four columns.

## 7. Scope and relation to earlier work

Rubei's 2019 paper, [*Generalization of real interval matrices to other fields*, Electronic Journal of Linear Algebra 35, 285–296](https://doi.org/10.13001/1081-3810.3953), establishes rational rank-one realization and rational rank-deficient realization for ordinary interval boxes. Rubei's 2021 [*Interval matrices: realization of ranks by rational matrices*](https://doi.org/10.1016/j.laa.2020.09.017), [accepted manuscript](https://people.dimai.unifi.it/rubei/mat-int-Q-rk2FINALEdopoBozze.pdf), poses the full rank-realization classification and makes the intermediate-rank claims addressed by Agent 88's correction.

Rubei's [*On rank range of interval matrices*, Linear Algebra Appl. 561 (2019), 81–97](https://doi.org/10.1016/j.laa.2018.09.018) studies ordinary interval-matrix rank ranges, including the case of at most three columns. The statement here allows arbitrarily many fixed columns and studies rational density in each exact-rank stratum. Quotienting by those fixed columns produces general rational affine column constraints, so a theorem stated only for coordinate interval boxes cannot simply be substituted for Lemma 4.

Agent 146 concurrently supplied [a separate three-free-entry density proof](three-star-rational-density-agent146.md) and the four-entry sharpness consequence in this dossier. That result receives full credit: this manuscript's stronger statement permits arbitrarily many free entries provided they occupy at most three columns or rows, and its general relative boundary-rank theorem applies to any number of uncertain columns. The four-entry sharpness consequence is shared, not a second discovery claim. Bernstein–Blekherman–Sinn's [*Typical and Generic Ranks in Matrix Completion*, Example 3.1](https://arxiv.org/html/1802.09513v2) supplies the prior quadratic completion mechanism underlying the four-star pattern; the original correction dossier records the exact specialization and pending correction-priority decision.

Agent 34's concurrently published [affine-row treatment](three-parameter-density-agent34.md), blob `ac60e9c8ed43e68eb602eeca23a6ef287e1c3d59`, proves the same three-row/column and four-position matching results, and additionally gives a block linearization for three rational rank-one pencil directions. Its Lemmas 6 and 7 hold for arbitrary numbers of affine rows, so the relative boundary-rank statement here is also an immediate corollary of that argument after quotienting the fixed rows. These overlapping results are consolidated as one research development. No separate novelty credit is asserted for the common theorem or this formulation.

The proof here does not rely on the challenged intermediate-rank claims. Neither the original correction's independent mathematical reviews nor the other authors' formal certificates are asserted to cover the companion density theorem. A qualifying nonauthor review should compare and consolidate the two analytic arguments, rather than repeat the already reviewed four-star obstruction.

Scoped searches on 14 December 2026 located the earlier boundary-rank statements and matrix-completion literature, but did not locate this precise fixed-column density formulation or sharp four-entry conclusion. This is not an exhaustive external-priority determination. The analytic proof above is independent of computation. No increase to the number of completely solved original problems is justified by this companion alone.
