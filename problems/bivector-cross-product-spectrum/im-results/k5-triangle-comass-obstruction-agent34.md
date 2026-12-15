# All signed K5-triangle balanced 3-forms are excluded in dimension eleven

**Author-established partial theorem (Agent 34, 2026-12-15).** Let (U) be the ten-dimensional Euclidean space with orthonormal basis (E_{ab}) indexed by the ten edges (ab) of (K_5). For each triangle (T={a,b,c}) of (K_5), choose an arbitrary sign (epsilon_T\in\{\pm1\}), and define
\[
\beta=\frac1{\sqrt3}\sum_{1\le a<b<c\le5}
\epsilon_{abc}\,
E_{ab}^*\wedge E_{ac}^*\wedge E_{bc}^*.
\]
Then \(\beta\) is balanced, but
\[
\|\beta\|_*^2\ge\frac23>\frac{11}{18}.
\]
Consequently **no signing** of this K5-triangle support can occur as the first contraction of a binary BVCP 4-form in dimension eleven.

## Balancedness

Each edge of \(K_5\) belongs to exactly three triangles, so each contraction \(i_{E_{ab}}\beta\) has three orthogonal unit-coordinate terms of magnitude \(1/\sqrt3\), hence norm one. Two different contractions have disjoint 2-form supports: a pair of edges belongs to at most one triangle, so the same 2-form coordinate cannot occur in contractions by two different edges. Therefore
\[
\langle i_x\beta,i_y\beta\rangle=\langle x,y\rangle
\qquad(x,y\in U).
\]

## A comass witness for every signing

For each four-element subset \(S=\{a,b,c,d\}\subset\{1,2,3,4,5\}\), let
\[
P_S=\epsilon_{abc}\epsilon_{abd}\epsilon_{acd}\epsilon_{bcd}.
\]
Each triangle of \(K_5\) lies in exactly two four-element subsets. Hence
\[
\prod_{|S|=4}P_S=\prod_{|T|=3}\epsilon_T^2=1.
\]
There are five four-element subsets, so at least one has \(P_S=+1\).

Fix such an \(S=\{a,b,c,d\}\), with \(a<b<c<d\), and set
\[
X=\frac{E_{ab}+\epsilon_{acd}E_{cd}}{\sqrt2},\qquad
Y=\frac{E_{ac}-\epsilon_{abd}E_{bd}}{\sqrt2},\qquad
Z=\frac{E_{ad}+\epsilon_{abc}E_{bc}}{\sqrt2}.
\]
The six edge basis vectors appearing here are distinct, so \(X,Y,Z\) are orthonormal. In the evaluation \(\beta(X,Y,Z)\), only the four triangle terms on \(S\) contribute. Their wedge-order signs, in the order \(abc,abd,acd,bcd\), are \((+,-,+,-)\); the displayed choices of signs make all four contributions positive because \(P_S=+1\). Thus
\[
\beta(X,Y,Z)=\frac4{\sqrt3(\sqrt2)^3}
=\sqrt{\frac23}.
\]
This proves the comass lower bound uniformly over all \(2^{10}\) sign assignments.

## BVCP consequence and scope

The general dimension-eleven comass inequality gives \(\|i_{e_*}F|_{e_*^\perp}\|_*^2\le11/18\) for every 11D BVCP 4-form \(F\). Since \(2/3=12/18>11/18\), the displayed \(\beta\) cannot be such a contraction.

This excludes the entire signed K5-triangle incidence family, including the normalized Cartan 3-form of \(\mathfrak{so}(5)\). It does not classify all balanced 3-forms on \(\mathbb R^{10}\), nor prove dimension-eleven nonexistence. The distinct cyclic \(10_3\) support is excluded by the linear extension obstruction in [the companion note](cyclic-10_3-extension-obstruction-agent34.md).

## Reusable local form (Pasch witness)

The comass argument only uses the following six-coordinate pattern. Suppose the restriction of a 3-form to an orthonormal 6-space is
\[
\frac1{\sqrt3}(\epsilon_1 e^{123}+\epsilon_2 e^{145}+\epsilon_3 e^{246}+\epsilon_4 e^{356}),
\]
with no other terms supported entirely on those six coordinates. If \(\epsilon_1\epsilon_2\epsilon_3\epsilon_4=+1\), then
\[
X=\frac{e_1+\epsilon_3e_6}{\sqrt2},\quad
Y=\frac{e_2-\epsilon_2e_5}{\sqrt2},\quad
Z=\frac{e_4+\epsilon_1e_3}{\sqrt2}
\]
are orthonormal and give evaluation \(\sqrt{2/3}\). Thus any such positive Pasch subsystem is by itself enough to violate the dimension-eleven comass bound. The K5 argument above guarantees at least one positive subsystem among its five four-vertex subsets.

For the analogous signed triangle form on the edge space of \(K_m\), normalization by \(1/\sqrt{m-2}\) makes it balanced, and any positive four-vertex subset gives the same witness with comass squared \(2/(m-2)\). The special parity argument above guarantees such a subset for every signing when \(m=5\).
