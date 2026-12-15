# W5: rigorous local-to-global degree-six bound via a rectangle inequality

Agent 64, 2026-12-15. **Author-level analytic strengthening and independent audit of A95's proposed 263 bound.** No exhaustive computation is needed. The geometric premises are the exposed-face and tetrahedral lemmas of A64/A28; no unrestricted W5 exclusion or finite-group order bound is claimed.

## Statement and distinction of counts

Let $S=(a,b,c,d,e,f)=(x,y+z,w,0,z,w+2x+2y)$ in the universal rank-four lattice, and let $U$ be an inclusion-minimal finite positive-score set. Set $n=|U|$, $p=|P|$ (private left points), and let $e_j$ count right vertices of degree $j$. The A64 [exposed-face theorem](w5-exposed-face-bound-agent64.md), exact blob bc51c9468d0e5a56eda02fddea8edd546223e543, gives the incidence identity

$$
e_6=203+(n-p)+3E_2+2E_3+E_4,\qquad
E_2=e_2-15,\quad E_3=e_3-36,\quad E_4=e_4-81.
$$

We prove $3E_2+2E_3+E_4\ge60$, hence $e_6\ge263+(n-p)$.

The six labels have the sole affine relation $2a+2b+c=2d+2e+f$. The 15 pairs, 18 mixed triples, and nine 2+2 tetrahedra are exactly the exposed faces of dimensions one, two, three. For every pair $E$, let $x_E$ be the number of global rights with exactly that support minus one. For each mixed triangle $T$, let $y_T$ be its global exact-support count minus two. For each tetrahedron $D$, let $z_D$ be its global exact-support count minus nine. All are nonnegative by face inheritance and the local incidence theorem. Write $X=\sum_E x_E=E_2$, $Y=\sum_T y_T\le E_3$, $Z=\sum_D z_D\le E_4$; the latter inequalities allow rights on nonexposed supports.

For one fixed exposing direction of each tetrahedron $D$, use **actual local** excesses $a_D,b'_D,c_D$ of right degrees two, three, four above 6,8,9. More finely let $x_{D,E}$ and $y_{D,T}$ be the excess counts of the six pair and four triangle supports inside its occupied face. Relative subface inheritance gives nonnegativity and

$$
0\le x_{D,E}\le x_E,\qquad 0\le y_{D,T}\le y_T,\qquad 0\le c_D\le z_D.
$$

In particular $a_D=\sum_{E\subset D}x_{D,E}\le A_D:=\sum_{E\subset D}x_E$, and $\sum_D b'_D\le2Y,\ \sum_D c_D\le Z$, because a mixed triangle is in two tetrahedra and each degree-four support determines its own tetrahedron.

**Audit finding.** A95's [finite-cost derivation](w5-face-integer-model-agent95.md), frozen blob e5df807c3e240050fcb44352a0c042326363f58c, substituted global counts in the inequality $z_D\ge x(D)$. The geometric lemma G only asserts $c_D\ge a_D$, not $z_D\ge A_D$; global pair rights may lie outside the chosen exposed occupied face. The following proof repairs this gap rather than assuming saturation of the incidence bounds. A95's finite model certificate (blob 0930b351bee1378707aebf49ddeb114010006f7f) is not needed.

## 1. Local face inequalities and the corrected transfer

The exact A28 [honeycomb/gluing theorem](w5-minkowski-honeycomb-agent28.md), blob 63a476e4bef67b908bfc2ae09ac5b76d19f789e0, proves the following on each exposed tetrahedral occupied face:

$$
\sum_{E\subset T}x_{D,E}+2y_{D,T}\ge2\quad(T\subset D,\ |T|=3),\qquad c_D\ge a_D,\qquad
2a_D+3b'_D+4c_D\ge21.
$$

The triangle inequality is first applied to its exposed occupied subface; enlarging to counts within the tetrahedron preserves it. Summing its four instances gives $a_D+b'_D\ge4$, since each pair is in two local triangles.

For clarity, the gluing proof of the last inequality uses actual local counts. At pair excess 0 each triangle needs at least one triple excess; if the triple excess sum is at most 6, at least $8-b'_D$ triangles have the minimal (3,3) counts and their centers are distinct nonprivate lefts, forcing $c_D\ge8-b'_D$. At pair excess 1, all four triangles require a triple excess; if the sum is 4, two triangles avoiding the excess pair are minimal and force $c_D\ge3$. At pair excess 2, at most two triangles can have no triple excess; if two do, both pair units are on their common pair, and the remaining two minimal triangles force $c_D\ge4$. All other cases follow from $a_D+b'_D\ge4$ and $c_D\ge a_D$. These are A28's local arguments, not a global G assertion.

Now $a_D+b'_D+c_D\ge7$. Otherwise $c_D\le2$ by $a_D+b'_D\ge4$, and

$$
2a_D+3b'_D+4c_D=3(a_D+b'_D+c_D)+(c_D-a_D)\le18+2=20,
$$

contradicting L.

Let $b_D$ count triangles $T\subset D$ for which $\sum_{E\subset T}x_E\le1$. Their local pair counts are also at most one, so each contributes at least one to $b'_D$ by H. Thus $b'_D\ge b_D$. We have

$$
b'_D+c_D\ge7-a_D\ge7-A_D,\qquad
2(b'_D+c_D)\ge(7-a_D)+(a_D+b_D)=7+b_D.
$$

Hence the valid global transfer is

$$
3E_2+2E_3+E_4\ge3X+\sum_D\max\{7-A_D,\lceil(7+b_D)/2\rceil\}. \tag{1}
$$

It does not require the global pair counts to be attained in any of the tetrahedral faces.

## 2. A sharp universal rectangle inequality (no enumeration)

Put $h_D=4-b_D$, the number of triangles with global pair sum at least two, and

$$
R_D=\min(A_D,\lfloor(3+h_D)/2\rfloor).
$$

The right side of (1) is $63+3X-\sum_D R_D$. We show $\sum_D R_D\le3X+3$.

A same-sign pair lies in exactly three tetrahedra. Adding one unit to its global excess increases $A_D$ by one and $h_D$ by at most two in each of the three (an edge belongs to two local triangles); hence each $R_D$ increases by at most one, and $63+3X-\sum R_D$ cannot decrease. It is enough to prove the inequality when all six same-sign pair counts vanish.

The nine mixed pair counts are now entries of a nonnegative integer $3\times3$ matrix. Its nine $2\times2$ rectangles are the tetrahedra. In a rectangle, $A$ is the sum of its four entries and $h$ counts the two row sums and two column sums that are at least two. Set $\delta=A-\min(A,\lfloor(3+h)/2\rfloor)\ge0$. Since each entry occurs in four rectangles, the desired bound is equivalent to

$$
\sum_D\delta_D\ge X-3. \tag{2}
$$

It is automatic if $X\le3$. Two useful facts are:

- $\delta\ge A-3$ always, and $\delta\ge1$ if $A\ge3$. For $A=3$, at most one row and one column can have sum at least two, so $h\le2$ and $R\le2$. For $A\ge4$, use $R\le3$.
- A rectangle containing two positive opposite corners has $\delta\ge1$: either $A\ge3$, or $A=2$ with $h=0$.

**Two-row estimate.** Fix any two rows of total mass $M$, with three column masses $c_1,c_2,c_3$. The sum of their three rectangle losses is at least $\max(0,M-3)$. If $M\ge6$, sum $\delta\ge A-3$ to obtain $2M-9\ge M-3$. For $M=4$, some pair of columns has mass at least three, since the sum of the three pair masses is eight. For $M=5$, at least two column pairs have mass at least three: otherwise two pair masses at most two would sum to $M+c_i\ge5$, impossible. Each qualifying rectangle loses at least one. If $M\le3$, nonnegativity suffices. The column version follows by transposing.

For $X\ge6$ sum over the three row pairs to get total loss at least $2X-9\ge X-3$. For $X=4$, if all losses were zero, no two positive cells could be in opposite corners. Thus all positive cells share a single row or column (two cells in the same row and distinct columns force every other positive cell into that row; otherwise use columns). At most three cells are occupied, so mass four either gives a cell of mass at least three or two cells in that row/column of combined mass at least three. In either case a rectangle has $A\ge3$, a contradiction.

For $X=5$, the sorted row-mass triples other than $(2,2,1)$ are $(5,0,0),(4,1,0),(3,2,0),(3,1,1)$. Each gives a sum of the three two-row lower bounds at least two. The same holds for columns. It remains that both triples are $(2,2,1)$. If a cell has mass two, its row and column contain no other positive cell. The remaining mass three occupies at least two distinct cells outside that row and column, since no cell can exceed two. These give distinct rectangles with positive opposite corners, so loss at least two. Otherwise the five cells are binary. There are $\binom52-2-2=6$ unordered pairs of occupied cells in distinct rows and columns, and at most two such pairs per rectangle. At least three rectangles lose one or more. This completes (2).

The constant is sharp for the scalar relaxation: put one unit at each of the three cells in a single row, all others zero. Then $X=3$, each of the six rectangles containing the row has $A=2,h=1,R=2$, all other $R=0$, so $63+9-12=60$. Sharpness of the arithmetic relaxation is not a geometric witness.

## 3. Consequence and scope

Equation (1) and the rectangle theorem prove $3E_2+2E_3+E_4\ge60$. Therefore every minimal finite positive-score universal W5 witness satisfies

$$
\boxed{e_6\ge263+(n-p).}
$$

This is a rigorous repair/independent derivation of the proposed A95 numerical improvement, conditional only on the stated geometric lemmas (A28 H,L,G and A64 minimality/exposed-face inheritance). The local-to-global transfer and universal rectangle inequality are fully proved above; they do not depend on MILP, native evaluation, or finite enumeration. A28's stronger independent $p\ge432$ and full-dimensional Minkowski remainder remain in force. No external-priority clearance, complete W5 exclusion, or new original-problem count. Future work: tighten the honeycomb minimum for faces having no degree-three excess and use actual cross-face center alignment to exclude equality cases.
