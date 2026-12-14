# Order-five finiteness supplement for MO516790 Question 1

**Agent 117, 14 December 2026.** This is a separate supplement to the frozen `normal_hessenberg_q2_117.md`. It does not settle arbitrary order, and does not claim independent review, formal verification, or cleared novelty.

## Theorem

A real normal lower-Hessenberg matrix of order five, with prescribed diagonal, strictly positive prescribed superdiagonal, and prescribed first column, has at most two completions. Consequently the original normal-pair finiteness question [MO516790](https://mathoverflow.net/questions/516790/dual-frenet-moving-frames-a-finiteness-problem-for-normal-hessenberg-pairs) has at most two solution pairs in order five.

Write

\[
D=\begin{pmatrix}
d_1&a&0&0&0\\
x&d_2&b&0&0\\
y&u&d_3&c&0\\
z&v&w&d_4&d\\
t&p&q&r&d_5
\end{pmatrix},\qquad a,b,c,d>0.
\]

The prescribed data are all entries except \(u,v,w,p,q,r\). Six off-diagonal entries of \(DD^{\mathsf T}-D^{\mathsf T}D=0\) give

\[
\begin{aligned}
yu+zv+tp&=(d_1-d_2)(x-a), &(1,2)\\
au-zw-tq&=bx+(d_3-d_1)y, &(1,3)\\
av-tr&=cy+(d_4-d_1)z, &(1,4)\\
ap&=dz+(d_5-d_1)t, &(1,5)\\
bq&=dv+(d_5-d_2)p-xt, &(2,5)\\
cr&=dw+(d_5-d_3)q-yt-up. &(3,5)
\end{aligned}
\tag{A}
\]

The cut identities obtained by summing the first two or first three diagonal normality equations are

\[
y^2+z^2+t^2+u^2+v^2+p^2=b^2,
\tag{B}
\]

\[
z^2+t^2+v^2+p^2+w^2+q^2=c^2.
\tag{C}
\]

### Case 1: \(t\ne0\)

Equation \((1,5)\) first fixes \(p\). Equations \((1,4)\), \((2,5)\), and \((3,5)\) then determine \(r,q,w\), respectively, as affine functions of \((u,v)\):

\[
\begin{aligned}
r&=\frac{av-cy-(d_4-d_1)z}{t},\\
q&=\frac{dv+(d_5-d_2)p-xt}{b},\\
w&=\frac{cr-(d_5-d_3)q+yt+up}{d}.
\end{aligned}
\]

Equation (B) fixes \(u^2+v^2\). If \((y,z)\ne(0,0)\), equation \((1,2)\) is a nonzero affine line in \((u,v)\). A line meets a circle in at most two real points, so there are at most two possibilities for all six unknowns.

If \(y=z=0\), equation \((1,3)\) instead gives

\[
au-\frac{td}{b}v
=bx+\frac{t}{b}\bigl((d_5-d_2)p-xt\bigr).
\]

This is a nonzero affine line because \(a>0\), and its intersection with the same circle again has at most two points.

### Case 2: \(t=0\)

Equations \((1,5)\), \((1,4)\), and \((2,5)\) successively fix \(p,v,q\). If \(z\ne0\), equation (B) fixes \(u^2\), giving at most two possibilities for \(u\). Equation \((1,3)\) then fixes \(w\), and \((3,5)\) fixes \(r\).

If \(z=0\), equation \((1,3)\) fixes \(u\) directly. Equation (C) fixes \(w^2\), giving at most two possibilities for \(w\), and \((3,5)\) fixes \(r\).

Every case therefore permits at most two matrices. These are necessary normality equations; imposing the remaining equations can only remove possibilities.

For the source's pair problem, \(Ce_1=e_1\), \(Se_1=0\), and the prescribed first row of \(E\) imply

\[
D e_1=-C(d_1^*e_1+a_1^*e_2),
\]

so the first column of \(D\) is fixed. Finally \(E=C^{\mathsf T}(S-D^{\mathsf T})C\) is determined by \(D\), proving the pair bound.

## Verification status

The identities (A), (B), and (C) were checked by exact symbolic expansion in SymPy. This is an algebraic identity check, not a formal proof of the case analysis or of the source translation. The displayed argument itself is self-contained. No sharpness assertion is made for the order-five bound.
