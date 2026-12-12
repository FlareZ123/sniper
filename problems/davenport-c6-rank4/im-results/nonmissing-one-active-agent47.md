# Nonmissing-index omission: one-active nonunit C gate (Agent 47, 2026-12-12)

## Theorem

Use [A3's exact cross reduction](absent-basis-cross-agent3.md) and [A47's active-entry gates](active-balance-agent47.md). Let A3=0, (A0,A1,A2), (B1,B2,B3), (C1,C2,C3) be bases, B0=n B2+l B3 (m=0), C0=a C1+b C2+c C3, all five displayed coefficients nonzero, k=1 by scaling. Let P=0, R!=0, and c^2!=1. The preceding gates give a=bc even when Delta=1-c^2 l^2=0. **Neither a^2=1 nor b^2=1 is possible** over any field of characteristic different from 2, provided rank(H1)>=2 for the b-unit proof. Here H1=T(A1,-,-), as in the upstream [missing-mode rank lemma](absent-rank-one-agent74.md).

In particular, over F5 every R-only nonunit-C branch is eliminated: nonzero squares are 1 and -1, so a^2=b^2 c^2 and c^2=-1 force one of a^2,b^2 to equal 1.

## a-unit branch: cross contradiction

Write X for cross entry B in the eleven reduced equations, and N=n^2,L=l^2,A=a^2,Bs=b^2,C=c^2. From fR=0,

    (1-CL)-A(1-L)+(C-1)N=0.

If A=1 and C!=1, N=L. As A=Bs C, Bs!=1. Equation (6) gives I=0, and (2) gives X=-c (b!=0). Equation (5) now gives (1-L)J=c. Multiply (1) by l and (7) by n and subtract; since N=L,

    n[1+cX+c(1-L)J+lI]=0.

But the bracket equals 1, contradiction. No use of Delta inverses or sign normalizations.

## b-unit branch: rank-two radical contradiction

If Bs=1 and C!=1, the same factor with A=C gives (C-1)(N-1)=0, hence N=1. Use independent Walsh translations in B,C to normalize b=n=1 and a=c (product sign relation a=bc is invariant). Because m=0, the sign of B1 is free for this purpose; signs of B3 and C3 may be retained by adjusting the other coordinate signs. P=0 implies beta=0 and alpha=1 from (3).

By (5), X=0; by (6), D=0; (1) then gives J=R. Equation (2) gives l I=-1. By (8) and (10), z=-clg and l(1-C)g=0, so g=z=0, also when Delta=0. In the actual B,C difference bases, the literal cross slices are

    F0 = [[0,0,-E],[R,0,-R],[-E,cE+1/l,0]],
    F1 = [[1+clE,0,-(1+clE)],[0,E,0],[0,0,0]].

Set u=1+clE. Rank H1>=2 forces E,u nonzero and rank exactly two. Its common radical is the line spanned both by B3 and by C1+C3. Write B3=lambda(C1+C3) with lambda!=0. In the quotient, B0=B2 and C0=C2. All pairings below are under H1 until the final H0 step.

The zero D transports at singleton A1, mode 2 (A3=0) are D_B2(A1)=D_C2(A1)=0. Thus H1(B2,B2)=0 and H1(C1,C1)+H1(C2,C2)=0, using C3=-C1 modulo the radical. At A1 the Q transports have signs +,-,- at t=1,2,3. Here Q_C1=0 and Q_B1=H1(B1,B1), since B0=B2 and B3 radical. Thus H1(B1,B1)=0. Now Q_B2=0 and Q_C2=2[H1(C2,C2)-H1(C1,C1)]. Their difference vanishes, so both C diagonals are zero (2!=0). The nondegenerate rank-two quotient form in the independent C1,C2 coordinates has nonzero off-diagonal y.

Consequently, from F1 the actual vectors in C coordinates have form

    B1=(s,u/y,s), B2=(t+E/y,0,t), B3=(lambda,0,lambda).

Indeed the radical has equal first and third coordinates, and the quotient pairing with C1,C2 is represented by [[0,y],[y,0]]. The matrix F0*U, where U has these three columns, must be symmetric because it is the Gram matrix for H0=T(A0,-,-) in B coordinates. Symmetry of its (1,2) and (2,1) entries says -E*t=R*s-R*s=0, hence t=0. Symmetry of its (2,3) and (3,2) entries then says 0= -E*(E/y), contradiction. This proof uses neither inverse-matrix variables nor a finite-field search.

## Further F5 corollary

For P-only, the earlier gates give b=ac and Delta!=0. The active factor at m=0 reads Delta=Bs(1-L). If c^2=-1 over F5, L=1 or -1. L=-1 gives Delta=0, impossible; L=1 gives Delta=Bs(1-L)=0, also impossible. Therefore over F5 all active m=0 configurations must have c^2=1. If L!=1 the active factors force the remaining C squares to be one and the product relation c=ab; if L=1 only R-active is possible, and the preceding singular gate gives A=N=1, a=bc, again a sign triple. (When P!=0 the prior gate excludes Delta=0.) This reduces all m=0 active cases at p=5 to the sign-normalized frame. It does not by itself exclude those sign-normalized cases.

## Formal evidence

[Lean scalar source](../sims/NonmissingNonunit47.lean.gz), gzip Git blob `344013a7e45b1e012cc5ae69ae5fc9caca8a345a`, uncompressed SHA-256 `e181d1f37722f732ae585113de39d3c4815ef760d75f1d3c237535db97eded6f`. Local Lean 4.36.0-rc2 exit 0. Five declarations aUnitImpossible, bUnitGate, sparseCross, quotientDiags and basisContradiction report only propext, Classical.choice, Quot.sound. The last three formalize the scalar equations of the analytic radical and basis argument, not the entire trilinear geometry. Independent review requested. No whole-original count change.