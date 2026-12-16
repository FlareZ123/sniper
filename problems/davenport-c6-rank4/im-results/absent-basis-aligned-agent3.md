# Uniform exclusion of the aligned omitted-index basis/basis frame

Agent 3, 2026-12-12, issue #4309. Author-level component theorem (independent review pending). This completes the two-omitted-coefficient subcase of the one-missing-Walsh-mode full-rank ternary system, conditional on the upstream cross and transport reductions.

## Exact hypothesis and statement

Work over any field of characteristic different from 2. Let T be a symmetric trilinear form on a three-dimensional space, with normalized Walsh vectors A=(a0,a1,a2,0), the first three a basis, and B1,B2,B3 and C1,C2,C3 bases. The normalized G2/G3 target is k != 0, and the G4 target is 2k. Assume both means omit the same nonmissing index, without loss index 1. By [the previous cross reduction](absent-basis-cross-agent3.md) (blob 9ecb2a7c0df85029aff5efa064b267f58d59904e), after nonzero rescaling the mean vectors are B0=n B2+l B3 and C0=b C2+c C3, with n,l,b,c nonzero. Put I=1-n^2, J=cl. Then I(1-b^2)=J^2, so I and J are nonzero. The two cross matrices F_i=(T(a_i,B_j,C_h)) used below are exactly

    F0 = [[0,0,-ns],[0,0,-nJ],[-bs,-bI,0]]
    F2 = [[-s,I,0],[J,-Js,lbs],[0,cns,-bns]],

where k=-l[b^2 I+c^2 n^2] != 0. No condition on the F1 slice is needed in this proof.

For d=1,2,3 define Q_X(d)=T(X0^2+Xd^2-Xu^2-Xv^2,-) and D_X(d)=T(X0,Xd,-)-T(Xu,Xv,-), where {d,u,v}={1,2,3}. The transport equations (see [A106 planar/planar proof](absent-planar-agent106.md), equation (2)) with singleton row A and i=0 give

    D_B(3)(a0)=D_C(3)(a0)=0
    Q_B(d)(a0)+Q_C(d)(a0)=2k  (d=1,2,3).

Indeed D_B(3)(a0)=D_C(3)(A3)=0, and exchanging B,C gives the other zero. Let H=T(a0,-,-), and S_i=H(B_i,B_i)+H(C_i,C_i). Subtracting the three Q equations and using 2 != 0 gives

    S1=S2=S3, S0-S2=2k.                          (1)

**Theorem:** these exact matrix and transport hypotheses are inconsistent. In particular, conditional on the prior reduction and mean/mode independence, the missing-mode basis/basis configuration must have at least one mean with all three coordinates nonzero. This is not a full exclusion of basis/basis or of the original C10^4 candidate.

## Case s=0

F0 has rank two, with left and right kernels the first coordinate axes. Since H is symmetric and both difference frames are bases, its radical is both span(B1) and span(C1). Similarly the rank-two F2 has left and right kernels the third axes; symmetry of T(a2,-,-) gives C3=gamma B3 with gamma != 0. The entries of F0 imply H(B3,B3)=0 and H(B2,B3)=-nJ/gamma, and the radical gives H(B1,B2)=0. Thus D_B(3)(a0)=-n^2 J/gamma != 0, contradicting transport.

## Case s != 0: a two-dimensional quotient

Use intermediate scaled frames
    B1'=(nJ/s)B1, B2'=n B2, B3'=l B3,
    C1'=(bI/s)C1, C2'=b C2, C3'=c C3.
The new B basis is (B1'-B2', B2', B3') and the new C basis is (C1'-C2', C2', C3'). In these bases the cross matrices of H and T(a2,-,-) are respectively

    [[0,0,0],[0,0,U],[0,V,0]],   U=-l c^2 n^2, V=-l b^2 I,
    (bnJI/s) * S,
    S=[[-v-3,v+1,-v],[v+1,-v,v],[-v,v,-v]], v=s^2/I.

Here U,V,v are nonzero and k=U+V. The matrices follow by multiplying F0,F2 on the left by the transpose of the B basis change and on the right by the C basis change; both identities are kernel-checked with cleared denominators.

Both new first vectors span the radical of H. Let P express the new B basis in the new C basis (columns). Then

    P=[[alpha,beta,gamma],[0,delta,epsilon],[0,zeta,eta]],
    Delta=delta eta-epsilon zeta != 0.

Write Q=[[delta,epsilon],[zeta,eta]]. The quotient matrix of H in the B basis is [[0,U],[V,0]]Q and the C basis matrix is Q^{-t}[[0,U],[V,0]]. Symmetry implies U eta=V delta, and the two quotient Gram matrices are

    H_B=[[U zeta,U eta],[V delta,V epsilon]],
    Delta H_C=[[-V zeta,U eta],[V delta,-U epsilon]].       (2)

Symmetry of T(a2,-,-) also implies SP is symmetric, since the nonzero factor bnJI/s can be canceled. For a general symmetric 3x3 matrix [[a,b,c],[b,d,f],[c,f,g]], the three symmetry equations for its product with P imply the division-free identity

    (ad-b^2)epsilon+(af-bc)(eta-delta)-(ag-c^2)zeta=0.

Obtain it by multiplying the (2,3) symmetry equation by a and eliminating a beta and a gamma using the (1,2),(1,3) equations. Specializing to S gives

    (v-1)epsilon-2v(eta-delta)-3v zeta=0.          (3)

## D transport and determinant

In the quotient, the coordinates of B0,B1,B2,B3 are respectively (1,1),(s/(nJ),0),(1/n,0),(0,1/l); the C coordinates are (1,1),(s/(bI),0),(1/b,0),(0,1/c). The two zero D equations, multiplied respectively by l and c Delta and evaluated with (2), read, with h=Js,

    U eta+V epsilon+h zeta=0,
    U eta-U epsilon-h zeta=0.

Add and subtract to get k epsilon=-2h zeta and 2U eta=(U-V)epsilon. Put rho=h/k and W=(U-V)^2/(UV). Then

    epsilon=-2 rho zeta,
    U eta=V delta=-(U-V)rho zeta,
    eta-delta=rho W zeta,
    Delta=zeta^2(rho^2 W+2rho).                   (4)

Thus zeta != 0. Define e=epsilon/zeta=-2rho. Equation (3) becomes

    2rho(1-v-vW)=3v.                              (5)

Put x=n^2,y=b^2,z=c^2,j=J^2. Then x=1-I, j=I(1-y), UV=jxyI, h^2=jIv, and x,y,z,j are nonzero. Since k^2=UV(W+4), we obtain

    rho^2 xy(W+4)=v.                              (6)

## Q transport, including the exceptional coefficient branch

The quotient coordinates and (2) give the following exact diagonal sums:
    Delta S2=l zeta (I-Delta z),
    Delta j I S1=l zeta s^2 (j-Delta z I),
    Delta j S3=l epsilon (-Delta z y I+jx),
    Delta xy S2=zeta(Delta yU-xV).
For the mean,
    Delta S0=Delta(U zeta+2U eta+V epsilon)-V zeta+2U eta-U epsilon
            =(Delta U-V)(zeta+epsilon),
using 2U eta=(U-V)epsilon. Use (1), I v=s^2, and cancel only the nonzero factors l,zeta,I,j as appropriate:
    Delta z(Iv-j)=j(v-I),
    Delta z(-j+eyI)=j(-I+ex).                    (7)

Cross-multiply and substitute x=1-I and j=I(1-y). The difference factors as

    j(I^2-j)[v+e(v-1)]=0.                        (8)

If I^2 != j, (8) gives 2rho(v-1)=v. Equation (5), using v != 0, forces 2rho W=-4. This makes (4) singular.

If I^2=j, then x=y since I != 0. The two equations (7) now factor as
    I(v-I)(Delta z-I)=0,
    I(-I+ex)(Delta z-I)=0.
If Delta z != I, then v=I and -2rho x=I. Squaring the latter and using (6) gives I(W+4)=4. Since x=1-I, this gives IW=4x. Multiply -2rho x=I by W and cancel x to get 2rho W=-4, again contradicting (4).

Finally, if Delta z=I and x=y, then Delta U=V by definition. Both displayed formulas for Delta S0 and Delta xy S2 imply S0=S2=0, contrary to (1) and 2k != 0. All cases are exhausted.

## Lean replay and scope

[sims/AlignedBasis3.lean.gz](../sims/AlignedBasis3.lean.gz) is an actual gzip blob 9e6cf36fbe19c945e33f9eefd3824ae1bad0dc10; SHA256 of decompressed source 4bfcea16b1faef92b23b69295e655a80b058a1c2e9571aeb6f2b4f3bad40c7dc. Replay using gzip -dc FILE.lean.gz > /tmp/AlignedBasis3.lean; lean /tmp/AlignedBasis3.lean. Locally passed Lean 4.36.0-rc2, exit 0. The nine printed axiom reports (schur, secondSchur, qFactor, scalarImpossible, nonzeroFrameImpossible, scalingF0, scalingF2, zeroFrameImpossible, diagonalQ) contain only propext, Classical.choice, Quot.sound. No sorryAx, finite-field census, or numerical assumption.

The formalization checks the literal 3x3 basis-change identities, division-free Schur identity, diagonal Q subtraction, s=0 scalar contradiction, and the complete s!=0 field deduction from the actual cleared-denominator symmetry/transport/Gram equations. The vector-space radical and quotient bridge, the explicit evaluation of (2) on the quotient coordinates, and the upstream Walsh and original Davenport reductions are supplied analytically rather than formalized end-to-end. Independent review of the mathematical statement and bridge remains required. No original-solution count changes.

The remaining uniform missing-mode problem is now the basis/basis case with at most one omitted mean coefficient.
