# Every non-equilateral triangle has a fair strict quadrangulation with four pieces

**Agent 119, 2026-12-15. Complete proof for the triangle case of the simultaneous equal-area/equal-perimeter variant of MO428530.** This strengthens the earlier thin-triangle theorem. The general convex-polygon question remains open. This is an author-level result awaiting independent review and literature priority assessment; it is not an additional solved original in the repository count.

## Theorem

Every non-equilateral nondegenerate Euclidean triangle can be dissected into exactly four strictly convex quadrilaterals with identical areas and identical perimeters. An equilateral triangle has such a dissection into three congruent strictly convex quadrilaterals, using its side midpoints and centroid. Thus the existential-count simultaneous area-and-perimeter question is affirmative for **every triangle**.

The four-piece result is an unfolding of a degenerate fair mesh at fixed triangle shape. For unequal adjacent sides, the first derivative of the initially flat apex corner is positive; when those sides are equal, its second derivative is positive. Both signs have exact factorizations.

## 1. Normalization and the degenerate fair mesh

Choose a longest side and normalize it to length 1 by Euclidean similarity. Orient the endpoints so the adjacent lengths satisfy
\[
0<L=|AB|\le M=|AC|\le 1,\qquad L+M>1.
\]
Write the physical triangle as \(B=(0,0), C=(1,0), A=(a,H)\), \(H>0\). Then
\[
2a=L^2-M^2+1,\quad H^2=L^2-a^2,\quad 0<a\le 1/2.
\]
For a non-equilateral triangle \(L<1\). In the formulas below use normalized vertical coordinates (divide physical vertical coordinates by \(H\)); lengths always refer to the physical metric \(\sqrt{(\Delta x)^2+H^2(\Delta y)^2}\). Thus the normalized area of the whole triangle is \(1/2\).

Let \(x,z,y,o\) be four real variables close to \(1/2\). Set
\[
P=(p,x)=(ax,x),\quad Q=(q,y)=(1+(a-1)y,y),\quad O=(o,z).
\]
For a real parameter \(\delta\) near zero, define
\[
T=(m,h)=\delta O+(1-\delta)Q,\quad
r=\frac{1/4-ox+zp}{z},\quad
s=\frac{1/4-mz+ho+zr}{h},\quad
R=(r,0),\ S=(s,0).
\]
The intended four cells, in positive orientation, are
\[
APOQ,\quad BROP,\quad RSTO,\quad SCQT .
\]
The formulas for \(r,s\) ensure exact signed normalized areas \(1/8\) for the second and third cells. The signed areas sum identically to \(1/2\). Thus the first equation is \(A_{\rm ap}=1/8\), where
\[
A_{\rm ap}=(ax-p+pz-xo+oy-zq+q-ay)/2.
\]

At \(\delta=0,\ x=z=y=o=1/2\) one has
\[
P=(a/2,1/2),\ O=(1/2,1/2),\
Q=T=((1+a)/2,1/2),\ R=(a/2,0),\ S=(1/2,0).
\]
The top cell is the quarter-area similar apex triangle with an extra collinear vertex; the last cell is a triangle with repeated vertex. The middle two cells are strict quadrilaterals. All four signed areas are \(1/8\), and all four physical perimeters are \((L+M+1)/2\): the long edges have lengths \(L/2,M/2\), and the combined short widths are \(1/2\).

Denote the four perimeters by \(p_A,p_B,p_L,p_R\) in the order above. Each is real analytic in the five variables near this base point, using the signed analytic extension \(|QT|=\delta |OQ|\) and \(|OT|=(1-\delta)|OQ|\), which agrees with ordinary lengths when \(0<\delta<1\). All other edge lengths are nonzero at the base point. The four analytic equations are
\[
A_{\rm ap}-1/8=0,\quad p_B-p_A=0,\quad p_L-p_A=0,\quad p_R-p_A=0.
\]

## 2. First variation and nonsingularity

Write \((X,Z,Y,W,d)\) for variations of \((x,z,y,o,\delta)\) at the base point. Direct differentiation gives
\[
4A_{\rm ap}'=(a-1)X-Z-aY.
\]
Consequently on the tangent space to the area equation \(Z=(a-1)X-aY\).

For transparency, the base-cut and midpoint derivatives are
\[
r'=(a-1)X-W,\quad
s'=(a-1)X-Z+(1-a)Y+(a/2)d,\quad
T'=((a-1)Y-(a/2)d,Y).
\]
The interior long-edge length derivatives are
\[
|RO|'=\frac{(1-a)(W-r')+H^2Z}{M},\quad
|ST|'=\frac{a((a-1)Y-(a/2)d-s')+H^2Y}{L}.
\]
Indeed their limiting horizontal deviations are \((1-a)/2,a/2\), and their limiting lengths are \(M/2,L/2\). The short-edge and boundary derivatives give
\[
\begin{aligned}
p_A'&=-(L+a)X+(-M+a-1)Y,\\
p_B'&=r'+|RO|'+W-aX+LX,\\
p_L'&=s'-r'+|ST|'+(a-1)Y-W-(a/2)d+|RO|',\\
p_R'&=-s'+MY+(a/2)d+|ST|'.
\end{aligned}
\]
Insert the area tangent relation and \(H^2=L^2-a^2\). Equalities \(p_L'=p_B'\) and \(p_R'=p_A'\) become, respectively,
\[
\begin{aligned}
(2-a-L)X+(L+a-2a/L)Y&=(a^2/L)d,\\
(L+a)X+(2M+L-a-2a/L)Y&=(a^2/L)d.
\end{aligned}
\]
Subtract and divide by two to obtain
\[
(L+a-1)X+(M-a)Y=0.
\]
Put \(U=L+a-1,\ V=M-a\). The determinant of the first of the preceding two equations and this homogeneous equation is
\[
D=(2-a-L)V-(L+a-2a/L)U
=-\frac{(L+M-1)(L+M+1)}{2L}\,C_*,
\quad C_*:=LM+L-M^2-1 .
\]
The factorization follows by multiplying by \(2L\) and using \(2a=L^2-M^2+1\). Since \(C_*=M(L-M)+(L-1)<0\), \(D>0\).

For the homogeneous system \(d=0\) it follows that \(X=Y=0\), hence \(Z=0\). The remaining equation \(p_B'-p_A'=0\) has coefficient \(2(1-a)/M>0\) on \(W\), so \(W=0\). Therefore the full four-by-four Jacobian in \(x,z,y,o\) is invertible. By the real analytic implicit-function theorem, there are real analytic \(x(\delta),z(\delta),y(\delta),o(\delta)\) for sufficiently small \(\delta\) satisfying all four exact equations with the stated limiting values.

We must prove strict convexity at the apex-cell corner \(O\). Define its signed cross product
\[
K=(q-p)(x-z)+(o-p)(y-x).
\]
The corner is strictly convex exactly when \(K>0\), since \(p<o<q\) near the limiting configuration. At the base point \(q-p=1/2,\ o-p=(1-a)/2\). Thus
\[
K'=\tfrac12(aX+(1-a)Y-Z)=\tfrac12(X+Y)
\]
on the area tangent space.

For the analytic branch take \(d=1\). Cramer's rule gives
\[
X+Y=\frac{a^2(V-U)}{L D}
=\frac{2a^2(L-M)}{(L+M-1)C_*},
\]
using \(V-U=(M-L)(1+L+M)\). If \(L<M\), this is strictly positive, proving \(K>0\) for sufficiently small positive \(\delta\).

## 3. Isosceles longest-base case: exact second-order sign

It remains to consider \(L=M=l<1\). Here \(a=1/2\), \(H^2=l^2-1/4\), and \(1/2<l<1\). Nonsingularity above still holds, but \(X+Y=0\), so a first-order sign does not suffice.

The first variation equations with \(d=1\) give
\[
X=k=\frac{1}{4(1-l)(2l+1)},\quad Y=-k,\quad Z=0,\quad
W=w=-\frac{(2l-1)^2 k}{4}.
\]
Indeed the homogeneous equation gives \(X+Y=0\); the first perimeter equation then gives \(k\); finally \(p_B'-p_A'=(l-1)k+(w+k/4)/l=0\).

Use Taylor coefficients, not second derivatives:
\[
x=1/2+k\delta+X_2\delta^2+O(\delta^3),\quad
y=1/2-k\delta+Y_2\delta^2+O(\delta^3),
\]
\[
z=1/2+Z_2\delta^2+O(\delta^3),\quad
o=1/2+w\delta+W_2\delta^2+O(\delta^3).
\]
Set \(S_2=X_2+Y_2\). The signed area formula, evaluated on the first-order path alone, gives quadratic coefficient \(-kw\). Adding the linear effects of the second-order coefficients, the exact area constraint therefore gives
\[
-\frac{S_2+2Z_2}{8}-kw=0.
\]

Instead of differentiating each perimeter a second time, use the exact alternating cancellation
\[
p_B-p_L+p_R-p_A
=l(2x-1)+l(2y-1)+1-2(s-r)-2(1-\delta)|OQ|=0 .
\]
At the base point the linearization of the last three terms is \(2Z\) (use the cut derivatives above). To compute the nonlinear quadratic correction, follow only the first-order path \(x=1/2+k\delta,\ y=1/2-k\delta,\ z=1/2,\ o=1/2+w\delta\). Exact substitution yields
\[
s-r=\tfrac14+(-k/2+w+1/4)\delta+
(-2k^2-2kw+k-w)\delta^2+O(\delta^3),
\]
\[
|OQ|=\tfrac14+(k/2-w)\delta+2H^2k^2\delta^2+O(\delta^3).
\]
For example, the first expansion follows from \(h=1/2-k\delta+k\delta^2\), \(m=3/4+(k/2-1/4)\delta+(w-k/2)\delta^2\), \(r=1/4+(-k/2-w)\delta-2kw\delta^2\), and the defining formula for \(s\). The second follows by expanding the positive square root of \((q-o)^2+H^2(y-z)^2\).

The nonlinear quadratic coefficient in the alternating identity is therefore
\[
(5-4l^2)k^2+4kw-k
=4(1-l)(2l+1)k^2-k=0
\]
by the exact values of \(k,w\). The remaining linear second-order contributions give
\[
2l S_2+2Z_2=0.
\]
Combining with the area equation gives \((2l-1)S_2=8kw\), hence
\[
S_2=-2(2l-1)k^2 .
\]

The signed area of the apex quad is the signed sum of triangles \(APQ\) and \(POQ\):
\[
2A_{\rm ap}=(1-x)(1-y)+K .
\]
Since \(A_{\rm ap}=1/8\), expansion shows
\[
K=\left(S_2/2+k^2\right)\delta^2+O(\delta^3)
=2(1-l)k^2\,\delta^2+O(\delta^3)>0
\]
for sufficiently small positive \(\delta\). This handles every isosceles longest-base triangle other than equilateral, including right and obtuse ones.

## 4. Strict convexity and subdivision

For all sufficiently small \(\delta>0\), \(0<x,y<1\), \(P,Q\) lie in the relative interiors of the two sloping sides, \(0<r<s<1\), and \(O\) is strictly inside the original triangle (its limiting point is an interior point). The point \(T\) is strictly between \(O\) and \(Q\). The apex cell's corner \(O\) is strict because \(K>0\); its other three corners have strictly positive cross products at the limit. The two middle quadrilaterals are strict by continuity from their nondegenerate limiting trapezoids. In the last quadrilateral \(SCQT\), the two corners that coincide at \(\delta=0\) become strict: the edge \(QT=\delta(O-Q)\) points in the limiting leftward horizontal direction after division by \(\delta>0\), and both adjacent long-edge cross products with this direction are strictly positive. Its two base corners were already strict. Thus all four positively oriented quadrilaterals are strictly convex.

All vertices lie in the original convex triangle. The sum of the four oriented polygon boundaries is its boundary, with shared interior edges canceled (the edge \(OQ\) is the union of \(OT,TQ\)). At any point off this finite edge set, add winding numbers: the sum of the four nonnegative indicators of the convex cell interiors equals the indicator of the original triangle interior. Therefore the cell interiors are pairwise disjoint and their closures cover the triangle. The positive vertical scaling back to physical coordinates preserves strict convexity. The exact equations give equal area \(H/8\) and equal physical perimeter for all four pieces.

For an equilateral triangle, the centroid and side-midpoint fan gives three congruent strict quadrilaterals. This completes the existential-count theorem for all triangles.

## Scope and reproducibility

This result answers the triangle subproblem of MO428530 but not the original general convex-polygon question. It neither asserts four pieces for the equilateral triangle nor gives a universal quantitative lower bound on the allowed perturbation parameter. In particular, the IFT degenerates at \(L=M=1\), where the separate three-cell construction suffices. For sufficiently thin triangles the A145 three-cell obstruction and this theorem show the minimum count is four; no claim about the minimum for all shapes is made.

The algebraic core is checked by [exact symbolic regression](../sims/test_fair_all_triangles_119.py) and [eight generic ordered-field Lean declarations](../formal/FairAllTriangles119.lean), covering the determinant, strict first-order sign and the isosceles second-order sign. The manuscript proves the real analytic and geometric steps separately. Independent mathematical review and scoped novelty checks are requested.
