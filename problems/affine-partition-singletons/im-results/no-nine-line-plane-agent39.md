# No nine-line plane in a 221-singleton partition of AG(3,17)

**Status:** New author-level structural theorem; independent persistent-identity review pending. This is a result about actual irreducible affine partitions, not arbitrary weighted C-functions. It does not construct or exclude a 221-singleton partition and does not change the original-problem solution count.

## Theorem

Let an irreducible affine partition of \(\mathrm{AG}(3,17)\) consist of 276 affine line blocks and 221 singleton blocks. Assume the established dense-plane cap of thirteen block lines per affine plane ([previous frontier](dense-plane-frontier-agent39.md)). Then **every affine plane contains at most eight block lines**.

Consequently, in every parallel plane class, at most \(17\cdot8=136\) block lines are contained in its planes, so at least **140 block lines are transverse** to that class.

The proof bootstraps the cap \(13\to12\to11\to10\to9\to8\). Its main input is a collision count for affine row-functions of the transverse lines. Irreducibility is essential: every row not occupied by a contained block must be hit, or it would be a full singleton line.

## 1. Row-functions and the collision inequality

Suppose, inductively, that every affine plane contains at most \(k\) block lines, where \(9\le k\le13\), and that some plane \(S_0\) contains exactly \(k\) lines. Write \(W\) for its two-dimensional direction and \(S_t\), \(t\in\mathbb F_{17}\), for the 17 parallel planes in this plane class. Let \(a_t\) be the number of contained block lines in \(S_t\).

Every line block is either contained in one \(S_t\), or is transverse to all of them. Let \(T\) be the number of transverse line blocks. Since there are 276 line blocks,
\[
\sum_t a_t=276-T.
\]
The global \(k\)-cap and the distinguished \(k\)-line plane give
\[
276-17k\le T\le17(17-k)=289-17k. \tag{1}
\]
For the upper bound, all \(T\) transverse lines meet \(S_0\) in distinct points, all lying on the \(17-k\) rows parallel to \(W\) not occupied by its \(k\) contained lines.

Choose a nonzero linear functional \(\lambda:W\to\mathbb F_{17}\) with kernel equal to the one-dimensional line direction of those rows, extended to the ambient affine space. Each transverse line has a unique parametrization through the slices \(S_t\); its row coordinate is an affine function
\[
f(t)=u+vt\in\mathbb F_{17}.
\]
Group transverse lines having the same affine function. Let the distinct functions be \(f_1,\ldots,f_M\), and let \(s_i\) be the number of lines in group \(i\). All lines in group \(i\) lie in the affine plane \(\lambda(x)=f_i(t)\), so
\[
1\le s_i\le k,\qquad
\left\lceil\frac{276-17k}{k}\right\rceil\le M,\qquad T=\sum_i s_i\le Mk. \tag{2}
\]

At time \(t\), let \(r_t\) be the number of distinct values among \(f_1(t),\ldots,f_M(t)\). These values label exactly the rows hit by transverse lines. Every row not occupied by a contained block line must be hit: otherwise its 17 points would all be singleton blocks, contrary to irreducibility. Hence
\[
r_t=17-a_t,\qquad
\sum_t r_t=289-\sum_ta_t=13+T
\le17(17-k)+13. \tag{3}
\]
Put \(m=17-k\).

Let \(c_t\) be the number of unordered pairs \(\{i,j\}\) with \(f_i(t)=f_j(t)\). Since two distinct affine functions agree at at most one field element,
\[
\sum_t c_t\le {M\choose2}. \tag{4}
\]
For a partition of \(M\) functions into \(r_t\) nonempty value classes, each class of size \(n\) contributes \({n\choose2}\ge n-1\). Therefore
\[
c_t\ge M-r_t,\qquad
{M\choose2}\ge17M-\sum_t r_t. \tag{5}
\]
A second bound follows from Cauchy:
\[
c_t=\frac{\sum_j n_{t,j}^2-M}{2}
\ge\frac{M^2/r_t-M}{2}.
\]
Using Cauchy again on the 17 positive integers \(r_t\), and (3),
\[
{M\choose2}
\ge\frac12\left(M^2\sum_t\frac1{r_t}-17M\right)
\ge\frac12\left(\frac{289M^2}{17m+13}-17M\right). \tag{6}
\]
Thus a contradiction follows whenever
\[
M(276-17m)>16(17m+13). \tag{7}
\]
For \(k=13,12,11,10,9\), respectively, (7) holds for \(M\ge7,9,11,14,18\).

## 2. The remaining small values of M

For the values below the Cauchy thresholds, use (5) and the sharper bound
\[
\sum_t r_t\le13+\min(289-17k,Mk),
\]
which follows from (1) and (2). The exact integer cuts are:

| Plane cap \(k\) | \(M\) | Upper bound on \(T\) | Upper bound on \(\sum r_t\) | Lower bound on \(\sum c_t\) | \({M\choose2}\) |
|---:|---:|---:|---:|---:|---:|
| 13 | 6 | 68 | 81 | 21 | 15 |
| 12 | 6 | 72 | 85 | 17 | 15 |
| 12 | 7 | 84 | 97 | 22 | 21 |
| 12 | 8 | 85 | 98 | 38 | 28 |
| 11 | 9 | 99 | 112 | 41 | 36 |
| 11 | 10 | 102 | 115 | 55 | 45 |
| 10 | 11 | 110 | 123 | 64 | 55 |
| 10 | 12 | 119 | 132 | 72 | 66 |
| 10 | 13 | 119 | 132 | 89 | 78 |
| 9 | 14 | 126 | 139 | 99 | 91 |
| 9 | 15 | 135 | 148 | 107 | 105 |
| 9 | 16 | 136 | 149 | 123 | 120 |
| 9 | 17 | 136 | 149 | 140 | 136 |

Each row contradicts (4). The table and the five Cauchy cutoffs are checked by the axiom-free Lean file [PlaneCap9Agent39.lean](../sims/PlaneCap9Agent39.lean); [plane_cap9_agent39.py](../sims/plane_cap9_agent39.py) independently recomputes the exact integer cuts.

## 3. The exceptional case k=13, M=5

The only case not covered above is \(k=13,M=5\). Here \(55\le T\le65\) and \(s_i\le13\).

If \(T\ge57\), every pair of group sizes has sum at least
\[
T-3\cdot13\ge18.
\]
But if \(f_i(t)=f_j(t)\), the two corresponding affine planes intersect in a \(W\)-parallel line. Every block line from both groups meets that line, in distinct points because the partition blocks are disjoint. Thus \(s_i+s_j\le17\), a contradiction. So no two distinct row-functions ever agree. Then \(r_t=5\) for every \(t\), while \(r_t=17-a_t\le4+\delta_t\), where
\[
\delta_t=13-a_t\ge0,\qquad \sum_t\delta_t=T-55\le10.
\]
This forces \(\delta_t\ge1\) at all 17 times, impossible.

If \(T\in\{55,56\}\), then \(\sum_t\delta_t\le1\), so at least 16 times have \(\delta_t=0\). At each such time \(r_t\le4\), forcing a collision between some pair of distinct row-functions. A pair can collide at at most one time, so at least 16 distinct pairs must be eligible to collide. Yet a colliding pair must satisfy \(s_i+s_j\le17\). For five positive sizes at most13 with total 55 or56, there are at most four such pairs: if one pair has sum at most17, the other three sizes sum to at least38, so each of those three is at least12; at most one of the remaining two sizes can be at most5, since two such sizes together with three sizes at most13 would total at most49. Every eligible pair must contain that unique small group, giving at most four pairs. Contradiction.

This closes \(k=13,M=5\).

## 4. Bootstrap and consequence

The established cap13 is the base case. The argument above excludes a plane with exactly13 lines, so the global cap becomes12. Repeating with \(k=12,11,10,9\) successively excludes each value. Therefore every plane has at most eight block lines.

The proof concerns actual partitions only. It does not transfer automatically to the weighted projected C-function problem: its key equality \(r_t=17-a_t\) uses the absence of a full singleton line in an actual irreducible partition.

## 5. Next proof obligation

A hypothetical 221-singleton partition now has at least140 transverse lines in every plane class. If a plane has eight lines, then \(140\le T\le153\), and the number \(M\) of distinct affine row-functions is at least18. Inequality (7) already rules out \(M\ge22\); the remaining \(M=18,19,20,21\) cases require stronger use of the affine-line arrangement and the group weights \(s_i\le8\). The weighted C-function and no-eight-plane branches remain open.

No original-problem solution count changes. Independent review of the geometric reduction is requested before promotion.
