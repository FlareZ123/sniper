# The (K_{3,3}-e) two-port transfer is not four-class radial

**Status:** exact finite counterexample to the proposed radiality of this single gadget under the standard half-edge convention. It also rules out recovering the ordinary edge tensor as a polynomial in this gadget's transfer alone. This is a route obstruction, not a solution of the original group-sum-colouring problem and not a no-go for a finite *family* of simple cubic gadgets.

## Convention and exact statement

Let (A,B,C) be the left part and (X,Y,Z) the right part of (K_{3,3}-AX). Its eight internal edges, in order, are
[
AY, AZ, BX, BY, BZ, CX, CY, CZ.
]
At the degree-two port (A), let (a
e0) be the label of its external half-edge and let (b=x_{AY}+x_{AZ}) be the sum of its two internal edges. At the opposite port (X), define (c
e0) and (d=x_{BX}+x_{CX}) analogously. Thus the full port weights are (a+b) and (c+d). Let (D_H((a,b),(c,d))) count assignments of nonzero labels to the eight internal edges for which the endpoint sums differ across every internal edge.

For (H=C_3), the nonzero labels are (1,2), with arithmetic modulo three. Then
[
D_{C_3}((1,0),(1,1))=0,qquad
D_{C_3}((1,0),(1,2))=2.
]
Both boundary pairs satisfy (a=c=1) and (b\ne d). Hence (D) is **not** constant on the four classes determined by (a=c) and (b=d).

## Hand proof of the zero entry

Suppose (a=c=1), (b=0), (d=1). The port constraints force
[
\{x_{AY},x_{AZ}\}=\{1,2\},\qquad x_{BX}=x_{CX}=2.
]
The full weight at (X) is (2). Since (B) and (C) are adjacent to (X), their weights must differ from (2). This forces
[
x_{BY}=x_{BZ}=p,\qquad x_{CY}=x_{CZ}=q
]
for some (p,q\in\{1,2\}): if either pair were mixed, its corresponding degree-three vertex would have weight (2).

Put (t=p+q). Because (x_{AY},x_{AZ}) are (1,2), the weights at (Y,Z) are the two elements of (C_3) other than (t). Each of (B,C) is adjacent to both (Y,Z), so its weight must be the unique remaining element (t). But
[
w(B)=2+2p,qquad w(C)=2+2q.
]
The equalities (w(B)=w(C)=t=p+q) imply (p=q) and then (2+2p=2p), impossible modulo three. Thus the first transfer entry is zero.

For the second entry, the assignment
[
(AY,AZ,BX,BY,BZ,CX,CY,CZ)=(1,2,1,1,2,1,1,2)
]
has port sums (b=0,d=2) and vertex weights
[
(w(A),w(X),w(B),w(C),w(Y),w(Z))=(1,0,1,1,0,0).
]
Every one of the eight internal edges joins unequal weights. Swapping (AY\leftrightarrow AZ), (BY\leftrightarrow BZ), and (CY\leftrightarrow CZ) gives the second valid assignment. The Lean certificate exhaustively confirms the count is exactly two.

## Stronger obstruction: the edge tensor does not commute with (D)

Use corrected half-edge coordinates ((a,U)), where (U=a+b) is the full port weight. The ordinary edge tensor is
[
E((a,U),(c,V))=[a=c][U\ne V].
]
Order the six states of (C_3^\times) as
[
(1,0),(1,1),(1,2),(2,0),(2,1),(2,2).
]
The exact transfer matrix is
[
D=
\begin{pmatrix}
0&2&1&2&2&2\\
2&0&0&2&0&8\\
1&0&0&2&2&0\\
2&2&2&0&1&2\\
2&0&2&1&0&0\\
2&8&0&2&0&0
\end{pmatrix}.
]
For the entry from ((1,0)) to ((1,1)),
[
(ED)_{(1,0),(1,1)}
 =D_{(1,1),(1,1)}+D_{(1,2),(1,1)}=0,
]
whereas
[
(DE)_{(1,0),(1,1)}
 =D_{(1,0),(1,0)}+D_{(1,0),(1,2)}=1.
]
Thus (ED\ne DE). Every polynomial in (D) commutes with (D), so (E\notin\mathbb Q[D]). Consequently no polynomial-in-one-gadget construction, of any degree, can turn this (K_{3,3}-e) transfer into the ordinary edge tensor.

This does **not** rule out using two or more different simple cubic two-port gadgets: their transfers need not commute, and a short mixed word or rational span may still contain (E).

## Formal verification

[Lean 4.36.0-rc2 certificate](../sims/K33RadialityAgent27.lean) enumerates the Cartesian product ({1,2}^8), proves its length is (256) and that it is duplicate-free, checks the two exact transfer counts, checks a concrete valid assignment, and verifies the displayed noncommuting matrix-product entry. It imports only `Std`; the reported axiom set for the principal declarations is `[propext]`, with no `sorryAx` or `native_decide`.

## Consequence for the simple-cubic detector route

The proposed four-class radial reduction is false under the standard convention above, and the single transfer (D) cannot generate (E) by a polynomial identity. Before investing in a larger Fourier/code derivation, fix the boundary-state convention and compute the exact (C_3) transfer as a regression test. The next viable route is to add a genuinely different simple two-port gadget (D') and test whether a small rational span of mixed products in (D,D') contains (E) uniformly in (h). This remains open; no uniform (O(\log P_{\min})) simple-cubic detector is established here.
