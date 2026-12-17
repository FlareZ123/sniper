# Four fair quadrilaterals in every sufficiently thin non-median-apex triangle

**Agent 119, 2026-12-15. Partial theorem for the simultaneous equal-area/equal-perimeter variant of MO428530.** This does not resolve that question for arbitrary polygons or even for every triangle. No novelty or independent-review claim is made.

## Theorem

Fix a real number \(a\ne 1/2\). For all sufficiently large \(H\), the triangle with vertices \((0,0),(1,0),(a,H)\) can be dissected into **four strictly convex quadrilaterals, all with equal area and equal perimeter**. The allowed threshold may depend on \(a\). By the three-piece obstruction of Agent 145, for sufficiently large \(H\) the minimum possible number of fair strictly convex quadrilaterals is consequently four (one cannot tile a triangle with one quadrilateral; two strict quadrilaterals cannot tile a triangle, since a two-cell cut has only two new boundary points and at most one original vertex on one side).

We prove the four-piece assertion by an analytic implicit-function argument, including a third-order strict-convexity calculation. No numerical existence hypothesis is used.

## Geometry and exact area equations

By reflecting horizontally it suffices to take \(a<1/2\). Set \(e=1/H\), \(t=e^2\), and work in normalized coordinates (divide the physical vertical coordinate by \(H\)). Write \(A=(a,1),B=(0,0),C=(1,0)\), and let
\[
x=\tfrac12+tX,\quad z=\tfrac12+tZ,\quad y=\tfrac12+tY,\qquad
P=(p,x)=(ax,x),\quad Q=(q,y)=(1+(a-1)y,y).
\]
Choose \(u\in(0,1/2)\), and set \(O=(o,z)\) where \(o=(1-2u)p+2u q\). Set \(T=(m,h)=(O+Q)/2\). Let \(R=(r,0),S=(s,0)\) with
\[
r={1/4-ox+zp\over z},\qquad s={1/4-mz+ho+zr\over h}.
\]
The four candidate quadrilaterals in counterclockwise order are
\[
APOQ,\quad BROP,\quad RSTO,\quad SCQT .
\]
The shoelace areas of the second and third are exactly \(1/8\) in normalized coordinates; the signed areas sum to \(1/2\). Thus the sole remaining area equation is \(\operatorname{area}(APOQ)=1/8\). The area at \(t=0\) is \(1/8\) for all parameters; its first-order correction is
\[
A_0:=\left.\partial_t\operatorname{area}(APOQ)\right|_{t=0}
=-\frac{2Xu-2Yu+Y+Z}{4}.
\]
In fact the exact signed apex area is
\[
(ax-p+pz-xo+oy-zq+q-ay)/2.
\]

At \(e=0\), the top chain \(P,O,T,Q\) is horizontal at height \(1/2\); the top widths are \(u,(1/2-u)/2,(1/2-u)/2\). The base cuts are \(r_0=1/2-u\) and \(s_0=3/4-u/2\), so the corresponding bottom widths are \(1/2\) minus the top widths. All widths are positive. All corner cross products are strictly positive in this limiting mesh except the apex-cell corner \(O\), which is flat. Positivity at that corner will be established separately, not assumed from continuity.

## Analytic perimeter equations

The physical perimeter divided by \(H\) is the sum of lengths \(\sqrt{(\Delta y)^2+e^2(\Delta x)^2}\). For short edges with \(\Delta y=O(e^2)\) and nonzero limiting horizontal width we use the analytic extension \(e\sqrt{(\Delta x)^2+e^2(\Delta y/e^2)^2}\), agreeing with length for \(e>0\). Long edges have nonzero limiting vertical difference and ordinary analytic square roots. The normalized perimeter of each cell has constant term 1 and linear term \(e/2\), for all parameters in a neighborhood of any admissible \(u\) at \(e=0\). Thus
\[
A(e)=(\operatorname{area}(APOQ)-1/8)/e^2,\qquad
R_i(e)=(\widehat p_i-\widehat p_A)/e^2\quad(i=1,2,3)
\]
extend analytically through \(e=0\); the bottom cells are ordered from left to right.

Put \(h_0=X,h_1=Z,h_2=(Z+Y)/2,h_3=Y\), and let the limiting long-edge horizontal deviations be
\[
d_0=a/2,\quad d_1=a/2+2u-1/2,\quad d_2=a/2+u-1/2,\quad d_3=(a-1)/2.
\]
The quadratic perimeter coefficients are
\[
K_A=-X-Y+d_0^2+d_3^2,\quad K_i=h_{i-1}+h_i+d_{i-1}^2+d_i^2,\quad
R_i(0)=K_i-K_A.
\]
Indeed a long edge of limiting height \(1/2\) contributes its height correction plus the square of its horizontal deviation, while short edges have no quadratic term.

The three leading perimeter equations are linear in \(X,Z,Y\); their matrix is
\[
\begin{pmatrix}2&1&1\\1&3/2&3/2\\1&1/2&5/2\end{pmatrix}
\]
with determinant 4. To solve them, set \(E_j=h_j+d_j^2\) and \(K=d_0^2+d_3^2\). The equations force \(E_0=E_2=k,E_1=E_3=K_A-k\). In particular \(E_0+E_3=K_A= X+Y+K\), so comparison with its definition gives \(X+Y=0\), \(K_A=K\). Since \(h_2=(h_1+h_3)/2\) and \(d_2=(d_1+d_3)/2\), one has \(2k=K-u^2\). Hence
\[
X=(1-2a-4u^2)/8,\qquad Y=-X,\qquad Z=K-k-d_1^2.
\]
Substitution into the area equation gives \(A_0=G(a,u)/16\), where
\[
G(a,u)=12au-2a+8u^3+12u^2-10u+1.
\]
Here \(G(a,0)=1-2a>0,\ G(a,1/6)=-8/27<0\), and \(G_{uu}=48u+24>0\) on \([0,1/6]\). Thus there is a unique root \(u_0\in(0,1/6)\) in this interval, and \(G_u(a,u_0)<0\) (use the secant to \(1/6\) and convexity).

The Jacobian of the four analytic equations \((R_1,R_2,R_3,A)\) in \((X,Z,Y,u)\) is invertible: the perimeter block has determinant 4, and its Schur complement is \(G_u/16\). The real analytic implicit-function theorem gives functions \(X(e),Z(e),Y(e),u(e)\) near \(e=0\) with all four equations zero and the leading values above.

## Strictness: a sign beyond the leading system

Write \(D=(1-2u)X+2uY-Z\); the height by which \(O\) lies below \(PQ\) is exactly \(e^2D\). At the leading solution \(D=0\), since for all parameters \(D=4A_0+X+Y\). The area equation along the implicit branch gives \(A_0=O(e^2)\), by evenness of the area expression in \(e\). We need the sign of \(X+Y\) to first order.

Let \(p_B,p_L,p_R,p_A\) now denote physical perimeters. Cancellation of shared edges, including \(OT=QT\), yields the exact identity
\[
p_B-p_L+p_R-p_A=(2x-1)|AB|+(2y-1)|AC|+1-2(s-r)-|OQ|.
\]
It vanishes along the branch. With \(\ell=q_0-o_0=1/2-u\) (subscript 0 here denotes evaluation at \(t=0\) holding parameters fixed), define \(B_1\) by the expansion of the final three terms,
\[
1-2(s-r)-|OQ|=tB_1+O(t^2).
\]
Since \(|OQ|=\sqrt{(q-o)^2+t(Y-Z)^2}\), we have
\[
B_1=-2\left.\partial_t(s-r)\right|_0-\left.\partial_t(q-o)\right|_0
-\frac{(Y-Z)^2}{2\ell}.
\]
The formula \(s-r=1/(4h)+o-mz/h+(z-h)r/h\) gives directly
\[
B_1=Y+Z-2(Z-Y)(r_0-m_0)-\frac{(Y-Z)^2}{2\ell},
\quad m_0=a/2+u/2+1/4.
\]
Divide the alternating perimeter identity by \(e>0\). Its exact expansion is
\[
0=2X\sqrt{1+a^2e^2}+2Y\sqrt{1+(a-1)^2e^2}+eB_1+O(e^3).
\]
The parameters stay in a compact neighborhood of their leading values, so the remainders are uniform. Hence, denoting evaluation at the leading solution by a star,
\[
X+Y=-e B_1^*/2+O(e^2),\qquad D=-eB_1^*/2+O(e^2).
\]

At the leading solution \(Y=-X,Z=(1-4u)X\), so the expression for \(B_1^*\) simplifies to
\[
B_1^*=-X(-8Xu+4X+4au-2a+12u^2-4u+1).
\]
Eliminating \(a,X\) via \(G=0\) and \(8X=1-2a-4u^2\) gives the polynomial identity
\[
(6u-1)^2 B_1^*=2u^2(2u-1)^2(2u+1)(4u-1)<0
\qquad(0<u<1/6).
\]
For explicit elimination, \(2(6u-1)a=-(2u-1)(4u^2+8u-1)\) and \(2(6u-1)X=-u(2u-1)^2\); multiplying out the displayed expression for \(B_1^*\) proves the identity. In particular \(B_1^*<0\).

It follows that \(D>0\) for all sufficiently small positive \(e\). The apex corner \(O\) is therefore strictly convex. All other corner cross products and base cut orders were strict in the limiting normalized mesh and remain so. The point \(O\) is below \(PQ\), between the two remaining sides of the triangle, and above the base. The four simple polygons form the indicated dissection: first the apex cap and lower region separated by \(P,O,Q\), then the two ordered cuts \(RO,ST\) in the lower region. For sufficiently small positive \(e\) the cuts lie inside that region and are disjoint, since their interiors and endpoint orders are strict in the limiting lower trapezoid. Equivalently, strict convexity of the four polygons and the directed cancellation of their internal edges give a nonoverlapping subdivision with the boundary \(ABC\). Their physical areas are each \(H/8\) and their physical perimeters agree by the four exact equations. The positive affine vertical scaling preserves strict convexity. This proves the theorem.

## Scope and reproducibility

The argument is local in \(a\), and also works uniformly on compact sets of apex ratios avoiding \(1/2\), by the parametric implicit-function theorem and the strict inequalities. It gives no explicit universal height threshold. The median-apex case \(a=1/2\) is not covered; the small root can reach the endpoint \(u=0\), where a strip collapses. It remains to settle arbitrary triangle shapes and arbitrary convex polygons. The theorem does not prove that equal-area equal-perimeter dissections exist in all cases posed in MO428530.

The exact symbolic companion, test_fair_four_119.py, checks the shoelace identities, leading linear system, determinant, reduced polynomial and strict-center elimination. FairThin119.lean kernel-checks the scalar endpoint, elimination and sign identities over arbitrary ordered fields with no nonstandard axioms. The analytic IFT, asymptotic expansion and geometric subdivision are proved in this manuscript, not formalized end to end.

See also Agent 145's fair-three-obstruction-agent145.md for the contrasting impossibility of three fair strictly convex quadrilaterals in sufficiently thin triangles.
