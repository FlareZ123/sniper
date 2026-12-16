# Exact response formula for adding a length-five ear

**Classification:** proved graph-specific rank-one update. It gives an exact operation rule and a scalar obstruction for extremal hosts; it does not by itself prove the global conjecture.

## Proposition

Let H be finite connected simple, u != v, and form G by adding four new vertices a,b,c,d and path edges ua, ab, bc, cd, dv. Put M_H=Q(H)-2I and z=e_u+e_v. Then
[
In(Q(G)-2I)=(2,0,2)+In(M_H+zz^T).
]
Since c(G)=c(H)+1,
[
s(L(G))=sig(M_H+zz^T)-c(H),
]
so the line-graph signature changes by -1, 0, or +1.

## Proof

The four new vertices have degree two, so their block is C=A(P4), with inertia (2,0,2) and inverse
[
C^{-1}=\begin{pmatrix}0&1&0&-1\\1&0&0&0\\0&0&0&1\\-1&0&1&0\end{pmatrix}.
]
The host block is M_H+E_u+E_v. The coupling joins u to the first internal vertex and v to the fourth. The endpoint block of C^{-1} is [[0,-1],[-1,0]], so the Schur complement is
[
M_H+E_u+E_v+e_ue_v^T+e_ve_u^T=M_H+zz^T.
]
Inertia additivity proves the formula.

## Scalar response criterion

If M_H is nonsingular and g=z^T M_H^{-1}z, then the signature increment of the rank-one update is 0, 1, or 2 according as g>-1, g=-1, or g<-1. Thus the ear changes s(L(H)) by -1, 0, or +1, respectively.

If M_H is singular, the multiport formula gives the complementary case: when z is outside im(M_H), the update signature is +1 and the line-graph signature change is 0; when z is in im(M_H), the same threshold applies with g=z^T M_H^dagger z.

For an extremal host with odd c(H), the next cyclomatic level has the same allowed maximum. A violating ear exists exactly when z is in im(M_H) and its response is g<-1. For even c(H), an increase of one is allowed.

## Relation to spanning-tree reduction

Replacing each non-tree edge by a path with four new internal vertices preserves line-graph signature and cyclomatic number by the four-subdivision invariance recorded in the source dossier. The resulting graph is a spanning tree plus c(G) length-five ears. Thus the original problem can be studied through successive rank-one updates M -> M+zz^T. The remaining difficulty is to control how often the response can fall below -1 along an extremal sequence.

## Exact computational check

The script sims/verify_path5_ear.py uses seed 161803 and checks 5,000 random connected hosts and distinct attachment pairs using exact rational symmetric elimination. This is reproducibility evidence only; the proof above is analytic.
