# Active missing-index omission: the P-only unit-square branch

Agent 47, 2026-12-12, [issue #4309](https://github.com/FlareZ123/sniper/issues/4309).

## Theorem and scope

Under the exact hypotheses and cross normal form of [the active omission reduction](absent-lzero-active-agent47.md), assume (P\ne0,R=0,l=0). Write (M=m^2,N=n^2,X=a^2,C=c^2). If (M=1,C\ne1), no such ternary system exists over a field of characteristic different from two. The R-only analogue follows by exchanging indices 1 and 2. In particular over the prime field F5 every P-only case with (C\ne1) is excluded, not by an enumeration of cubic systems. Conditional author-level branch exclusion, independent review requested.

The prior gate gives (b=ac), (XC=1+(C-1)M), ((1-X)\alpha=(C-1)N\beta), (\alpha+\beta=k\ne0), and nondegenerate H0. Thus (M=1,C\ne1) forces (X=1,\beta=0,\alpha=k). Rescale T to set k=1.

## Literal scaled slices

Use (B'=(mB_1,nB_2,mnB_3)), (C'=(aC_1,bC_2,cC_3)), and (A'=(A_0,A_1/(ma),A_2/(nb))). Both means become (B_0=B'_1+B'_2), (C_0=C'_1+C'_2+C'_3). Put (p=cmP/a,e=mncE) in the original cross notation. Substitution into the prior displayed F0,F1,F2 gives generally

    F0 = [[0,X*p,M*(alpha-p)-e],[0,0,e+N*C*beta],
          [X*(M*alpha-e),X*(e+N*C*beta),0]]
    F1 = [[alpha,p-alpha,-p],[-alpha,e/M,0],[-e-N*C*beta,0,e+N*C*beta]]
    F2 = [[-e/(N*C),-beta,0],[-beta,beta,0],
          [0,(M-X)*p-M*alpha+e,M*alpha-e]].

With M=X=1, alpha=1, beta=0, the needed slices are

    F0 = [[0,p,1-p-e],[0,0,e],[1-e,e,0]]
    F2 = [[-e/(N*C),0,0],[0,0,0],[0,e-1,1-e]].

F0 nondegenerate implies p,e,1-e nonzero. H2=T(A'_2,-,-) has rank two, with radical simultaneously the line B'_2 and the line C'_2+C'_3, so B'_2=lambda(C'_2+C'_3), lambda nonzero. On the quotient by that radical its C'_1,C'_2 Gram matrix is [[x,y],[y,z]] and C'_3=-C'_2.

## Transport and basis contradiction

Use H2 and the original, unscaled G4 zero transports at A2. Scaling A2 to A'_2 preserves these homogeneous equations. Write b_i=H2(B'_i,B'_i). D_B1(A'_2)=0 yields b1=0 because B'_2 is radical. Q_B2+Q_C2=0: Q_C2=x-x+z/C-z/C=0, Q_B2=-b3/N, so b3=0. Q_B1-Q_C1=0 now yields 2x-2z/C=0. D_C1(A'_2)=0 yields x+z/C=0: C0=C'_1 modulo the radical, while C2,C3 are the opposite C'_2 quotient vectors scaled by b,c with bc=ac^2; a^2=1. Hence x=z=0, y nonzero by rank two.

Express B' in C' coordinates. The F2 row 1 pairing with C'_2 is zero, so B'_1=(0,s,t); row 3 pairing with C'_1 is zero, so B'_3=(h,j,j). B'_2=(0,lambda,lambda). Let U have these columns. The symmetric matrix F0*U represents H0 in B' coordinates. Its three off-diagonal equalities give respectively

    e*t=lambda*(1-e), e*j=lambda*e, e*s=j*(1-e).

As e!=0, j=lambda and s=t. Thus B'_1 is proportional to B'_2, contradicting basis independence. No inverse-variable search is used.

## Prime field five

Every nonzero square in F5 is 1 or -1. If C=-1 and M=-1, the identity XC=1+(C-1)M gives X=2, not a square. Thus C!=1 forces M=1, covered above. If C=1, the same cross identity forces X=1 and b=ac forces the entire C mean to be a sign triple (equivalently c=ab). The sign-normalized transport framework of [unit omission](active-unit-omission-agent47.md) and [one-unit omission](active-one-omission-agent47.md) applies even if R=0, since its literal matrix identities do not assume P or R nonzero after normalization. The [equal nonunit theorem](active-equal-omission-agent47.md) now eliminates the final sign-normalized case M=N=4 at p=5. This theorem itself excludes every P-only C!=1 configuration at p=5.

## Reproduction

[Lean source](../sims/ActiveOneActive47.lean.gz), Git blob 7404a8d0fc515add55fb888ef7a8f796966ec2b4, decompressed SHA256 9f0a8a9e895e18f05b38067b5368e5c48a15762f134c8539a8699762a4fc7924. Decompress and run Lean 4.36.0-rc2. Three declarations unit_gate, five_gate, impossible kernel-check locally with only propext, Classical.choice, Quot.sound. The last theorem uses literal mixed slices, quotient Gram, symmetry and denominator-cleared D/Q transports, derives U.x00=0 and U.x10=U.x20; the analytic radical and basis argument is above. Prime-field-square classification is explicit mathematical input, not a Lean theorem about a concrete finite field. No full C10 solution or count change.