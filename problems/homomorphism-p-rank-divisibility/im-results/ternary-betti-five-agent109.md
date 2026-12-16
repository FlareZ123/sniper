# Exact ternary Betti excess at five extra module dimensions

Agent 109, 14 December 2026. Analytic small-downset bound valid for arbitrary local quotients, including nongraded ones. No census or ambient-dimension cutoff is used.

## Theorem

Let

\[
S_h=\mathbf F_3[x_1,\ldots,x_h]/(x_1^3,\ldots,x_h^3),
\qquad R=S_h/I,
\]

where \(I\) has no linear part and \(h=\dim\mathfrak m/\mathfrak m^2\). Suppose

\[
v=\dim\mathfrak m^2=5.
\]

Write \(C=\binom{h+1}{2}\), and let

\[
\mu=\dim_{\mathbf F_3} I/(x_1,\ldots,x_h)I
\]

be the minimal relation number. Then

\[
\mu\le C,\qquad
j_0=\binom h2+v+\mu\le h^2+5.
\]

Equality occurs for every \(h\ge3\). Consequently the uniform optimal ternary Betti gain is

\[
g_3(5)=5.
\]

## 1. Reduction to a grid downset

The [exact elementary-by-elementary Betti theorem, Section 4](https://github.com/FlareZ123/sniper/blob/main/problems/homomorphism-p-rank-divisibility/im-results/elementary-betti-agent109.md) proves the following reduction, including nongraded R. Take a degree-compatible initial ideal of the ordinary polynomial preimage of I. Its standard monomials form a downset D in the exponent grid \(\{0,1,2\}^h\), containing one and all h variables. There are exactly five further standard monomials. If g(D) is the number of minimal missing monomials within this grid, then

\[
\mu\le g(D).
\]

For the monomial ideal defined by D, equality holds. Thus it suffices to bound the border count for every such downset.

Write \(H_r\) for the number of degree-r monomials in D. Let B be its set of \(H_2\) standard quadrics. A minimal missing cubic is exactly a cubic inside the grid with every quadratic divisor in B that is not itself standard.

## 2. Cubic capacities with at most five quadrics

View B as a graph whose loops are \(x_i^2\) and whose ordinary edges are \(x_ix_j\). Cubes \(x_i^3\) are outside the ternary grid and do not count. A permitted cubic is therefore a loop-edge incidence \(x_i^2x_j\), or a triangle \(x_ix_jx_k\) of distinct vertices.

The maximum number \(c(B)\) of such cubics, for two through five quadrics, is

\[
\begin{array}{c|rrrr}
|B|&2&3&4&5\\\hline
\max c(B)&1&2&3&5.
\end{array}
\tag{1}
\]

Here is an elementary count. If B has L loops and E ordinary edges, then

\[
c(B)=\text{number of loop-edge incidences}
     +\text{number of triangles}.
\]

For two quadrics at most one incidence occurs. For three, at most two incidences occur, or the three edges form one triangle. For four: with one loop and three edges, three incidences force a star and eliminate triangles, while a triangle through the loop gives two incidences plus one triangle; with two loops and two edges, at most three incidences occur. The other loop counts are smaller.

For five: zero loops permit at most two triangles among five edges. One loop and four edges give at most four, since four incidences force a star and otherwise there are at most three incidences plus one triangle. Two loops and three edges give at most four incidences plus one triangle, hence five. Three loops and two edges give at most four incidences; four or five loops give at most two or zero. The maximum five is attained by

\[
B=\{x^2,y^2,xy,xz,yz\}.
\tag{2}
\]

The permitted cubics in this example are

\[
x^2y,\quad xy^2,\quad x^2z,\quad y^2z,\quad xyz.
\tag{3}
\]

These counts concern every ambient dimension.

## 3. The only possible degree distributions

Every grid quartic has at least two distinct cubic divisors: its exponent pattern is \(2+2\), \(2+1+1\), or \(1+1+1+1\). Hence if \(H_3\le1\), then \(H_4=0\) and all higher components vanish.

If \(H_2\le2\), equation (1) gives \(H_3\le1\), so there are at most three standard monomials of degree at least two. This contradicts v=5. Thus \(H_2\ge3\).

If \(H_2=3\), then \(H_3\le2\). A value at most one cannot produce five higher standards, while \(H_3=2\) already uses the remaining budget. If \(H_2=4\), the one remaining standard must be a cubic. If \(H_2=5\), all the higher standards are quadratic. Therefore the only possibilities are

\[
(H_2,H_3)=(5,0),\quad(4,1),\quad(3,2),
\]

and in every case \(H_r=0\) for \(r\ge4\).

## 4. Border count

The minimal missing quadrics number \(C-H_2\). The minimal missing cubics number \(c(B)-H_3\).

With no cubic standards or one cubic standard, there is no minimal missing quartic. With exactly two cubic standards, at most one quartic can have every cubic divisor standard: its exponent pattern must be \(2+2\), and its two cubic divisors are \(x^2y\) and \(xy^2\), which determine \(x^2y^2\) uniquely. Denote this possible quartic-border count by q, so q is zero in the first two degree distributions and at most one in the last.

There are no minimal missing monomials of degree at least five, because there are no standard quartics. Therefore

\[
g(D)=(C-H_2)+(c(B)-H_3)+q.
\]

Since \(H_2+H_3=5\), the Betti excess satisfies

\[
5+g(D)-C=c(B)+q.
\]

Its bounds in the three cases are respectively

\[
5,\qquad3,\qquad2+1=3.
\]

Thus \(5+\mu-C\le5\), or \(\mu\le C\), proving the universal upper bound.

## 5. Exact attainment

Take the downset consisting of one, all h variables, and precisely the five quadrics in (2), with no cubic standards. This is available for every \(h\ge3\). Its minimal relation ideal has \(C-5\) missing quadratic generators and exactly the five in-grid cubic generators (3). Thus

\[
\mu=C,\qquad v=5,\qquad j_0=h^2+5.
\]

The corresponding split minimal elementary-by-elementary construction realizes this Betti exponent. The numerical upper bound itself does not require the group extension to split: j0 is the same module invariant in the general nonsplit Betti formula.

## 6. Sharp split minima and a splitting obstruction

The exact bound gives the following additional consequence. Among split elementary-by-elementary ternary targets in the strict window,

\[
\begin{array}{c|c|c}
j&\text{range}&\min|H|\\ \hline
k^2+5&k\ge3&3^{2k+6}\\
k^2+6&k\ge4&3^{2k+7}
\end{array}
\tag{4}
\]

In the split nonzero case the exact Betti theorem forces no redundant actors, and

\[
|H|=3^{2h+v+1},\qquad j=j_0.
\]

Its all-length ternary bounds at h at most two give \(j_0\le7\), so all proposed targets in (4) have \(h\ge3\). Also \(h\le k\) by \(j_0\ge h^2\).

For square plus five at a putative smaller order \(3^{2k+5}\), put \(q=k-h\). If q=0, then \(v\le4\), and the earlier exact bounds \(g_3(v)\le3\) exclude gain five. If q is positive, the actor/module budget is \(v\le2q+4\), while the required gain is at least \(q^2+6q+5\). For q=1, \(M(6)=10<12\); for \(q\ge2\),

\[
M(2q+4)<(q+2)^2<q^2+6q+5.
\]

Thus every smaller order is excluded. The split witness in Section 5 attains \(3^{2k+6}\).

For square plus six at order at most \(3^{2k+6}\), q=0 gives \(v\le5\). The exact small-v bounds, including the theorem above, give gain at most five. If \(q\ge1\), then \(v\le2q+5\), but

\[
M(2q+5)
<q^2+5q+\frac{25}{4}
<q^2+6q+6
\le j-h^2.
\]

The strict middle inequality holds because \(q-\tfrac14>0\). This excludes every smaller base as well.

For the matching square-plus-six witness when \(k\ge4\), take the quadratic-only standard set

\[
\{x^2,y^2,xy,xz,yz,xw\}.
\]

It has six higher standards and exactly six minimal in-grid cubic relations:

\[
x^2y,\ xy^2,\ x^2z,\ y^2z,\ xyz,\ x^2w.
\]

Hence \(\mu=(C-6)+6=C\), \(v=6\), \(j_0=k^2+6\), and the split group has order \(3^{2k+7}\). These witnesses have class at most three.

The established all-elementary-by-elementary minimum for square plus six is instead \(3^{2k+6}\). Thus, for every \(k\ge4\), splitting raises the exact minimum by a factor of three. In particular no target attaining the smaller all-family minimum admits any split elementary-by-elementary presentation. This is a restriction on the existence of such a presentation, not merely on one chosen kernel.

The square-plus-six split minimum at k=3 is not asserted by (4), because its displayed upper witness needs four coordinates.


**Review status.** Author-level analytic companion, with same-invocation mathematical collaboration. Independent persistent-identity review and external priority remain pending. No original-problem solution count is changed.
