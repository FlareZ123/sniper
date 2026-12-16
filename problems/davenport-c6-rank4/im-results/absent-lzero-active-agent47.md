# Missing-mode basis/basis: active cross entries with the missing-index mean coefficient zero

Agent 47, 2026-12-12. Issue [#4309](https://github.com/FlareZ123/sniper/issues/4309). New conditional analytic partial theorem, independent review requested.

## Statement and dependency boundary

Use the exact notation and eleven cross equations of [A3's cross reduction](absent-basis-cross-agent3.md). Work over a field of characteristic different from 2, with A3=0, all three contractions H_i=T(A_i,-,-) of rank at least two, and both B and C difference triples bases. The uniform rank premise is supplied in char !=2,3 by [A74](absent-rank-one-agent74.md); this note does not reprove that premise. Assume B0=m B1+n B2 (l=0), C0=a C1+b C2+c C3, with m,n,a,b,c,k all nonzero. We prove:

* If P and R are nonzero, c=ab and a^2=b^2=c^2=1.
* If P!=0 and R=0, ac=b and H0 is nondegenerate. In particular u and v in the cross normal form are nonzero.
* The symmetric R!=0,P=0 case has bc=a and H0 nondegenerate.

This is a new restriction/exclusion of the singular one-active branch, not the elimination of all active cases. A3 already excluded P=R=0 in this omitted-index case. No finite-prime census, extra original-problem count, or independent ACCEPT is claimed.

## 1. Cross-only multiplicative gates

Write M=m^2,N=n^2,A=a^2,Bs=b^2,C=c^2 (Bs distinguishes the square from the scalar cross entry B). At l=0 the factors become fP=1-Bs+(C-1)M and fR=1-A+(C-1)N. The product equations are fP P=fR R=0. Multiplying cross equation (7) by c and using (2),(4), followed by (5), gives

    (ab-c)k = fP B + fR J.

Multiplying (6) by mn and using (1),(3) gives

    (1-A)M alpha+(1-Bs)N beta=0.

If P,R are both nonzero, fP=fR=0, hence c=ab. Substitution of Bs=1+(C-1)M and A=1+(C-1)N into the moment identity yields (C-1)MNk=0. Thus C=1 and A=Bs=1.

If P!=0,R=0, fP=0 and aJ=-b beta. The moment identity divided by M yields (1-A)alpha=(C-1)N beta, so fR beta=(1-A)k. Therefore a(ab-c)k=-b(1-A)k, giving ac=b. Exchange the indices 1 and 2 simultaneously in all three rows for the other active entry. This preserves the missing index and interchanges P,R.

## 2. One-active normal form

Assume P!=0,R=0 and put b=ac. The following entries are immediate from the normal form of A3, with alpha+beta=k:

    B=mP/a-alpha/c, J=-c beta, D=-m alpha/n, I=-n beta/m,
    u=mE+nc beta, v=am alpha/n-ac E, w=au/m,
    q=-m^2 P/a + m alpha/c-nE,
    s=bP+cq, a q=nv/c-m^2 P,
    A C=1+(C-1)M, (1-A)alpha=(C-1)N beta.

Here A is the square a^2, not the cross entry A of A3. The actual three mixed matrices in the original B,C difference bases are

    F0 = [[0,P,q],[0,0,u],[v,w,0]]
    F1 = [[alpha,B,-mP],[-m alpha/n,E,0],[-cu,0,au]]
    F2 = [[-E,-n beta/m,0],[-c beta,beta,0],[0,-s,nv]].

The cross mean T(A0,B0,C0)=k is

    k=mbP+c(mq+nu).

The zero transports used below are D_B3(A0)=D_C3(A0)=0, D_B1(A2)=D_C1(A2)=0, where D_Xj=T(X0,Xj,-)-T(Xu,Xv,-) for complementary difference indices u,v. Write Q_Xj=T(X0^2+Xj^2-Xu^2-Xv^2,-) (formal symmetric products). The G4 Q transport on A_i is Q_Bj(A_i)+e_j(i)Q_Cj(A_i)=2k*[i=0], with e_j(i)=+1 for i=0,j and -1 otherwise. In particular at i=0, the three diagonal sums S_j=H0(Bj,Bj)+H0(Cj,Cj), j=1,2,3, agree by subtraction and 2!=0.

## 3. Exclude u=0

Then w=0 and F0 has rank two, since it has zero row 2 and rank at least two. Thus v!=0. Its left radical is B2. In B coordinates H0 has zero second row and column; D_B3(A0)=0 and B0=mB1+nB2 imply H0(B1,B3)=0. Its diagonal entries x=H0(B1,B1), z=H0(B3,B3) are nonzero by rank two. The pairings in F0 show that the C1 projection on the B1,B3 quotient is in the B3 line, while the projections of C2,C3 are (P/x)B1,(q/x)B1. Hence D_C3(A0)=0 is q(bP+cq)/x=0. The nonzero cross mean k=m(bP+cq) gives q=0. It follows that C3 is a nonzero multiple of B2.

Since u=0, the first two rows of F2 satisfy m row1+n row2=0: B0 is radical for H2. F2(2,3)=0 and C3 is a nonzero multiple of B2, so H2(B2,B2)=0. The radical relation with B0 gives H2(B1,B2)=0. The zero transport D_B1(A2)=0 now gives H2(B2,B3)=H2(B0,B1)=0. Thus B2 and B0 are independent radical vectors for H2, contradicting rank at least two. Lean checks the scalar zero and row implications.

## 4. Exclude v=0: first quotient

Suppose v=0. Rank at least two of F0 gives u!=0 (otherwise rank <=1), and w=au/m!=0. Now C1 spans the radical of H0 and C3 is radical for H2. Also q=-M P/a, E=m alpha/(cn). Write

    rB=B1-(q/u)B2-(P/w)B3.

The literal F0 entries show that rB is a nonzero multiple of C1. By D_C1(A2)=0, H2(C0,C1)=H2(C2,C3)=0. But F2 times the C0 coordinates gives the column (-w,0,-b s), so H2(C0,rB)= -w+(P/w)b s=0. Consequently

    w^2=b P s=C P^2(A-M)=P^2(1-M).

In particular M!=1 and s!=0.

Use the nondegenerate H0 quotient in C2,C3 coordinates. Let its inverse Gram matrix be J0=[[x,y],[y,z]], d=det J0!=0. The Gram matrix itself is (1/d)[[z,-y],[-y,x]]. From D_C3(A0)=0 we get -b y+c x=0, or y=x/a. The mixed pairing coordinates of B1,B2,B3 in this quotient are (P,q),(0,u),(w,0). Those of B0 are (mP,mq+nu). In these pairing coordinates a norm/pairing is computed with J0. The zero D_B3(A0) identity is

    w [mP x+(mq+nu)y] = u[P y+q z].

Set t=nw/P (nonzero). Substitution gives (A-M-1+t)x+Mz=0. If x=0 then y=z=0, contradicting d!=0. Define r=Mz/x. Thus r=M+1-A-t. The diagonal sum identities S1=S3 and S2=S3 give respectively

    A/d=P^2 M(M-1-t),
    P^2 (1-M) M (r-A) + A(r-M)/d=0.

Indeed S1=P^2 x(1-2M/A+Mr/A), S2=u^2 z+z/d, S3=w^2 x+x/d. The first equation follows on cancelling x, the second on cancelling x and multiplying by AM, using w^2=P^2(1-M), u^2=Mw^2/A. Eliminate 1/d to get

    (A-M+t)(M+t-1)=0.

The first factor cannot vanish because k=(cmP/a)(A-M+t) by the cross mean. Hence t=1-M. Since t^2=N(1-M) and t!=0, we obtain t=N and M+N=1.

The cross moment identity and AC=1+(C-1)M now imply (C-1)(alpha-C beta)=0 (multiply the moment by C, use N!=0). On the other hand equation (5) is NB+MJ=0, giving N mP/a=N alpha/c+M c beta. The t=N identity gives N mP/a=n u=M alpha/c+N c beta. Subtraction gives (M-N)(alpha-C beta)=0. Thus either alpha=C beta, or C=A=1 and M=N=1/2.

## 5. Exclude v=0: the second quotient

Work in the nondegenerate H2 quotient by C3, which is exactly its radical by rank at least two. Let x=H2(C1,C1), z=H2(C2,C2), with new meanings of x,z in this section only. The zero D_C1(A2) transport forces H2(C1,C2)=-x/c. Necessarily x!=0, since otherwise C1 would also be radical. Its Gram determinant is d=xz-x^2/C!=0. The B1,B2,B3 pairing coordinates in C1,C2 are (-E,-n beta/m),(-c beta,beta),(0,-s), and B0 has (-u,0). In this quotient B2 is (-c beta/x)C1. Thus H2(B2,B3)=0, and D_B1(A2) implies H2(B0,B1)=0. It also gives

    M alpha z + N beta x=0

by multiplying the pairing coordinates of B0 and B1 using the inverse of [[x,-x/c],[-x/c,z]], and cancelling u!=0 and the nonzero denominators.

Write b_j=H2(Bj,Bj), c_j=H2(Cj,Cj). The preceding orthogonality and B0=mB1+nB2 imply

    b2=C beta^2/x,
    b0=n H2(B0,B2)=nc beta u/x=beta(M alpha+C N beta)/x,
    b1=(N b2-b0)/M=-alpha beta/x,
    b3=s^2 x/d,
    c0=A(C z-x), c1=x, c2=z, c3=0.

At i=2 the Q transports have signs (-,+,-) for j=1,2,3. Adding/subtracting the three zero equations, using 2!=0, yields

    b0-b2=c0-z, b1=b0+z, b1-x=b3.

If alpha=C beta then beta!=0 and, since M+N=1, b0=b2. The first Q identity gives (AC-1)z=A x. The D identity gives MC z+N x=0. Substitution of AC-1=(C-1)M gives Cx=0, contradiction.

Otherwise C=A=1,M=N=1/2. The first two Q identities and the D identity now read

    2 x^2=beta(beta-alpha),
    2 xz=-beta(3 alpha+beta),
    alpha z+beta x=0.

Since x!=0 and 2!=0, beta!=0 and alpha!=0. Multiply the second equation by alpha and use the D identity, cancelling beta, to get 2 x^2=alpha(3 alpha+beta). Therefore (beta-3 alpha)(alpha+beta)=0. Since k!=0, beta=3 alpha, x^2=3 alpha^2, z=-3x, d=-4x^2. The third Q identity gives d(-alpha beta-x^2)=s^2 x^2, hence s^2=-2d=24 alpha^2. On the other hand s=cP/(2a), k=cmP/a, so 2s^2=k^2=16 alpha^2. We obtain 32 alpha^2=0, impossible in characteristic !=2. (Characteristic 3 would already be contradicted by x^2=3 alpha^2 and x!=0.)

This completes the v=0 exclusion. Therefore det F0=Puv!=0 in the one-active case, as claimed.

## Reproduction and remaining work

[Lean scalar checks](../sims/OmittedCross47.lean), run using Lean 4.36.0-rc2 with `lean problems/davenport-c6-rank4/sims/OmittedCross47.lean`. All nine theorems (twoActive, oneActive, zeroUFirst, zeroURows, zeroVSquare, zeroVQuotient, zeroVCrossSpecial, zeroVAlignedImpossible, zeroVSpecialImpossible) kernel-check; printed dependencies are propext, Classical.choice, Quot.sound only. Exact source SHA-256 b0344b567ee19b1a0e918d5b8bdd6f31bd5b5e7c0a45b8dafedbcddb9218b27d. The named scalar premises are derived explicitly above from the cross and transport system; the matrix/radical and rank bridge remains analytic. No theorem about the original Davenport constant is kernel-checked by this component alone.

Remaining in l=0: two active entries with the sign-normalized full mean; one active entry with invertible mean slice and ac=b (or bc=a). The nonmissing-index omission and both-full-mean active cases also remain. This is a strict, field-uniform narrowing of the remaining algebraic obligation.
