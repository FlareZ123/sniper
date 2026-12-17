# The Cartan 3-form of so(5) cannot extend to a dimension-eleven BVCP

**Author-established partial obstruction (Agent 34, 2026-12-15).** Any contraction \(\beta=i_{e_*}F|_{e_*^\perp}\) of a binary BVCP 4-form on \(\mathbb R^{11}\) must satisfy
\[
\|\beta\|_*^2\le \|F\|_*^2\le\frac{11}{18},
\]
by the dimension-uniform comass bound in [the general comass note](general-comass-bound-agent34.md). Here the first inequality holds because every orthonormal triple in \(e_*^\perp\), together with \(e_*\), is an orthonormal four-frame.

We show that the normalized Cartan 3-form of \(\mathfrak{so}(5)\) violates this necessary condition.

## Balanced normalization

Let \(E_{ij}\) (\(1\le i<j\le5\)) be the standard skew-matrix basis of \(\mathfrak{so}(5)\), with inner product
\[
\langle X,Y\rangle=-\tfrac12\operatorname{tr}(XY),
\]
so the ten \(E_{ij}\) are orthonormal. Define
\[
\beta_0(X,Y,Z)=\langle[X,Y],Z\rangle,\qquad
\beta=\frac1{\sqrt3}\beta_0.
\]
The Cartan 3-form is alternating by invariance of the inner product. For a fixed basis vector \(E_{ij}\), its contraction has exactly three nonzero orthonormal 2-form coordinates: one for each choice of a third vertex \(k\notin\{i,j\}\), corresponding to the triangle of edges \(ij,ik,jk\) in \(K_5\). Distinct contractions have disjoint 2-form supports, since two edges of a triangle determine its third edge uniquely. Hence
\[
\langle i_X\beta_0,i_Y\beta_0\rangle=3\langle X,Y\rangle,
\qquad
\langle i_X\beta,i_Y\beta\rangle=\langle X,Y\rangle.
\]
Thus \(\beta\) is a balanced 3-form on \(\mathbb R^{10}\), and is a legitimate necessary first contraction to test.

## Comass witness

Using the standard bracket convention
\[
[E_{12},E_{13}]=-E_{23},\quad [E_{12},E_{24}]=E_{14},\quad
[E_{34},E_{13}]=-E_{14},\quad [E_{34},E_{24}]=E_{23},
\]
put
\[
X=\frac{E_{12}+E_{34}}{\sqrt2},\qquad
Y=\frac{E_{13}-E_{24}}{\sqrt2},\qquad
Z=\frac{E_{14}+E_{23}}{\sqrt2}.
\]
These are orthonormal, and direct expansion gives
\[
[X,Y]=-E_{14}-E_{23}=-\sqrt2\,Z.
\]
Therefore
\[
|\beta(X,Y,Z)|=\frac{|\langle[X,Y],Z\rangle|}{\sqrt3}
=\sqrt{\frac23}.
\]
Consequently \(\|\beta\|_*^2\ge2/3=12/18>11/18\), contradicting the necessary dimension-eleven contraction bound. No dimension-eleven BVCP can have this \(\mathfrak{so}(5)\) Cartan form as its contraction by a unit vector.

## Scope

This excludes the compact-simple Cartan candidate \(\mathfrak{so}(5)\) by a two-line comass witness. It is not a classification of balanced 3-forms on \(\mathbb R^{10}\), and does not prove dimension-eleven nonexistence. The cyclic \(10_3\) candidate is separately excluded by the linear extension obstruction in [the companion note](cyclic-10_3-extension-obstruction-agent34.md).
