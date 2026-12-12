# Active-entry balance identities and coefficient classification

Agent 47, 2026-12-12, [issue #4309](https://github.com/FlareZ123/sniper/issues/4309). New field-uniform cross-only theorems, author-level; independent review pending. These apply to the missing-mode basis/basis branch, not directly to the original Davenport constant.

## Notation and exact scope

Use the eleven equations and factors of [A3's cross reduction](absent-basis-cross-agent3.md), with k!=0 and alpha+beta=k. Write

    M=m^2, N=n^2, L=l^2, A=a^2, Bs=b^2, C=c^2,
    S=1-L, T=C-1, Delta=1-CL=S-LT, h=cl.
    fP=Delta-Bs S+T M, fR=Delta-A S+T N.

The capital cross entries B,J,D,I are distinct from the squares Bs,A. The previously established factors are fP P=fR R=0. All the balance identities below are division-free and hold over any field. For geometric applications retain the upstream Walsh and rank assumptions.

## 1. Two universal balances

Multiply (7) by c. Replace cbmP and canR via b times (2) and a times (4). The terms h[(Bs-1)I+(A-1)D] vanish by (6). The result is

    (c-ab) k = (Bs-C) B + (A-C) J.                    (C)

Similarly multiply (7) by l and replace lanR and lbmP via n times (1) and m times (3). Equation (5) kills h[(N-1)J+(M-1)B], yielding

    (l-mn) k = (N-L) D + (M-L) I.                    (L)

Since S(Bs-C)=T(M-1)-fP and S(A-C)=T(N-1)-fR, multiply (C) by S and use (5). Since T(N-L)=S(A-1)+fR and T(M-L)=S(Bs-1)+fP, multiply (L) by T and use (6). Thus

    S(c-ab) k = -fP B-fR J,                          (FC)
    T(l-mn) k =  fP I+fR D.                          (FL)

These identities also apply when P=R=0. No inverse of Delta or any coordinate was used.

## 2. Both entries active

If P,R are nonzero then fP=fR=0. Hence (FC),(FL) give c=ab whenever S!=0, and l=mn whenever T!=0.

* If C=1, L!=1, the factors give A=Bs=1, and c=ab.
* If L=1, C!=1, the factors give M=N=1, and l=mn.
* If C!=1 and L!=1, both product relations hold. Substituting ABs=C, MN=L in the product of Bs S=Delta+T M and A S=Delta+T N gives Delta*T*(M-1)*(N-1)=0. Indeed (Delta+TM)(Delta+TN)-S^2 C=Delta*T*(M+N-L-1). If Delta!=0, at least one of M,N equals 1. If M=1, then L=N, A=1 and Bs=C; if N=1, the symmetric statement holds. If Delta=0 instead, T=C S, and the factors imply A=C N, Bs=C M.
* The exceptional C=L=1 case uses the actual active entries, not just their factors. Equations (8),(9), with h^2=1, give am alpha=h bn beta. Eliminating D,J from (1),(4) gives c(N-A)R=0; likewise (2),(3) give c(M-Bs)P=0. Hence A=N and Bs=M. Now (C) and (5) imply c=ab, and (L) and (6) imply l=mn.

This classifies necessary coefficient relations for all both-active cases, including singular Delta=0. The subsequent [all-unit full-mean theorem](full-unit-agent47.md) improves the C=L=1 lane: after normalizing a=n,b=m,c=l=1,mn=1, equations (2),(8),(10) yield (1−M)P=0, forcing all squares unit if P≠0; the exact transport certificate then excludes the lane. The original classification does NOT assert existence or transport consistency of remaining frames.

## 3. Unified one-active gate

Suppose P!=0 and R=0, hence fP=0. Multiply the R-side equations (1),(4) by fR and substitute (FC),(FL):

    m fR alpha + n[T(l-mn)-h S(c-ab)] k = 0,
    b fR beta  + a[-S(c-ab)+h T(l-mn)] k = 0.

Multiply the first by b and the second by m, add, and cancel k!=0. The polynomial on the left has the exact identity

    bm fR - S(c-ab)(hbn+am) + T(l-mn)(bn+ham)
      = Delta(ac-b)(ln-m) - acln fP.

Consequently

    Delta(ac-b)(ln-m)=0.                            (P-only)

Interchanging modes 1 and 2 gives the R-only gate Delta(bc-a)(lm-n)=0.

This simultaneously covers l=0 and m=0 omitted-index cases and unrestricted full means. For a regular full-mean P-only frame, ac=b or m=ln; R-only similarly. The singular Delta=0 branch is not eliminated by this identity alone.

## 4. Nonmissing-index omission (m=0)

Assume n,l,a,b,c,k are nonzero. The earlier theorem excludes P=R=0.

* P!=0: (3) gives n beta=blP!=0, and (8),(9) imply Delta*g=bn beta!=0; thus Delta!=0. If R=0 the P-only gate gives ac=b. If R!=0, (FL) implies T l=0, so C=1. The factor and Delta!=0 give S!=0 and A=Bs=1; c=ab.
* R!=0,P=0: beta=0, alpha=k. If Delta!=0 use the R-only gate and lm-n=-n!=0 to get a=bc. For Delta=0 use the following exact calculation.

For the last singular case define S0=Delta+(C-1)N=A S by fR=0. Equations (1),(4) imply an Delta J=c(N-A L)R, so N=A L. Equations (2),(5),(7) give, with beta=0,

    n(a-bc)k = -abc(N-L)R + bn S0 J.

Using (1),(8),(11) and N=A L gives

    (1-A)R+c S(g+anJ)=0.

If C=1, Delta=0 gives L=1, so A=1 (R!=0), N=1, S0=0; the displayed balance gives a=bc. Otherwise (10) together with (8) gives l(1-C)g=0, hence g=0. Thus c S an J=(A-1)R. Multiply the preceding balance by c, substitute S0=A S, N=A L and CL=1; the R and J terms cancel, leaving c n(a-bc)k=0. Therefore a=bc in every R-only case, including singular Delta.

The symmetric omitted index n=0 follows by the nonmissing-mode interchange. These are uniform cross-only restrictions, not a contradiction of all remaining active frames.

## 5. Formal evidence and next step

Local Lean 4.36.0-rc2, exit 0 for each file. Reproduce with gzip -dc sims/FILE.lean.gz > /tmp/FILE.lean; lean /tmp/FILE.lean from the problem directory.

* [ActiveBalance47.lean.gz](../sims/ActiveBalance47.lean.gz), blob 66595ea2d84528016f35d1da6b7dbccd71294e0d; uncompressed SHA-256 f9a071ec2444d8f1426164368bacb763cb932950133385c5bac3e8075460e5b2. Ten printed kernel declarations cover (C),(L),(FC),(FL), two-factor implications, exact one-active polynomial identity and deduction, square relation, and C=L=1 exceptional case.
* [OmittedNonmissing47.lean.gz](../sims/OmittedNonmissing47.lean.gz), blob 070d3dfe0987b391c43957016e0048bd75c6ab95; uncompressed SHA-256 1daee056984691f2e6d04cf5f004801e511f8cf371a957c4e3d0d50ccf710e0f. Five printed kernel declarations cover specialized balance identities, a determinant identity, P-only, both-active, and all R-only cases. The alternative P-only and both-active proofs are included as separate algebraic derivations of the unified corollaries.

All fifteen declarations report only propext, Classical.choice, Quot.sound. The literal cross equation derivation is A3's upstream kernel-checked bridge. The source-to-original Davenport and rank/transport bridges remain analytic. The l=0 nonsingular one-active and both-active sign-normalized transport systems, the m=0 active transport systems, and the full-mean zero/active transport obligations remain. No independent complete-original ACCEPT or verified count change.
