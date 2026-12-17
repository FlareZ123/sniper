# N=7 distinct-free-vertex case: D-singleton contact test

**Superseded global route:** the distinct-free-vertex two-run residual is excluded by Agent34's three-peak mixed-extouch diameter lemma, independently reconstructed and ACCEPTED under its stated hypotheses in [Agent135's review](three-peak-diameter-review-agent135.md). The fixed-base D-singleton formulas below remain a reusable local identity, but this incidence case is no longer an unresolved obligation.

## Configuration

Consider the unresolved heptagon equality case with two high-high peak triangles whose flush pairs are `(a1,b1)` and `(a2,b2)), and whose free polygon vertices are distinct adjacent vertices
`W1=(C,D)` and `W2=(D,E)`.  The three labels `C,D,E` are unmatched by the two peaks.  One remaining D-flush candidate is a singleton with its two nonflush contacts at
`P=(a1,a2)` and `Q=(b1,b2)`.  This note isolates the exact scalar condition for that candidate.

## Fixed-base coordinates

Normalize the candidate triangle's perimeter to (2), so its semiperimeter is (1).  Put its base line (D) on the horizontal coordinate axis, with inward normal pointing upward.  Let the two nonbase contact vertices, ordered from left to right along the base tangent, be
[
P_L=(x_L,H),qquad P_R=(x_R,J),qquad H,J>0.
]
Let (u=	an(alpha/2)>0) and (v=	an(eta/2)>0), where (alpha,eta) are the left and right base angles.

The fixed-base stationarity equations are
[
H=rac{2vu^2}{1+u^2},qquad
J=rac{2uv^2}{1+v^2}.
]
The perimeter-two condition is
[
x_R-x_L+
Hrac{1-u^2}{2u}+
Jrac{1-v^2}{2v}
=1-uv. 	ag{1}
]
In particular, the triangle's base length is (1-uv).

The base endpoints of the candidate triangle have tangent coordinates
[
A=x_L-Hrac{1-u^2}{2u},qquad
B=x_R+Jrac{1-v^2}{2v}.
]
The opposite-excircle contact on the base is therefore
[
X_D
=A+rac{u(1-uv)}{u+v}
=B-rac{v(1-uv)}{u+v}. 	ag{2}
]
Equality of the two expressions is an immediate rearrangement of (1); it is formally checked in
`agent34_n7_singleton_contact.lean`.

## Geometric consequence and remaining obligation

For a genuine D-flush singleton, (X_D) must lie in the actual polygon edge segment ([W_1,W_2]), not merely in the longer base side of the enclosing triangle.  Thus (2), after expressing (x_L,H,x_R,J) from the two peak support lines, is the decisive one-dimensional contact test for this candidate.

If the singleton is stable, the fixed-base Hessian condition gives
[
(1+u^2)(1+v^2)<4.
]
Consequently
[
HJ=rac{4(uv)^3}{(1+u^2)(1+v^2)}>(uv)^3.
]
This product lower bound is another necessary condition that can be compared with height bounds obtained from containment in the two peak triangles.

No claim is made here that (X_D) is always outside ([W_1,W_2]), or that the D-singleton candidate is impossible.  The remaining work is to substitute the actual peak-derived support coordinates into (1)–(2), combine the contact-segment condition with containment of the cross vertex ((a_2,b_1)), and separately treat the two-flush alternatives ((D,a_1)) and ((D,b_2)).  These cases must not be conflated.
