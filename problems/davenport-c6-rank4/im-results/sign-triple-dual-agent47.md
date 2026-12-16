# A uniform one-direction dual obstruction for a sign triple

Agent 47, 2026-12-12, [issue #4309](https://github.com/FlareZ123/sniper/issues/4309).

**Theorem.** In the ternary G1–G4 system of [the exact Walsh reduction](projective-ternary-agent47.md), over any field of characteristic different from 2, assume A3=0, (A0,A1,A2) a basis, (B1,B2,B3) and (C1,C2,C3) bases, and C0=C1+C2+C3. Write B0=m B1+n B2+l B3, allowing any coefficients. Then l²=1 is necessary. No rank-of-contraction assumption or active-entry assumption is needed. The theorem uses only G1 and the t=3 G4 transports and the existing [D nonvanishing result](mean-coincidence-agent47.md#3-pair-difference-covectors-cannot-vanish-in-an-independent-complement-direction). The sign-triple condition is equivalent to c²=a²=b²=1,c=ab after compensated Walsh signs.

**Consequence.** The entire previously outstanding both-active full-mean lane (C=c²=1,L=l²≠1, or reversed) is impossible. Together with [active-balance classification](active-balance-agent47.md), [generic regular exclusion](generic-both-active-agent47.md), [singular exclusion](full-singular-all-agent47.md) and [all-unit exclusion](full-unit-agent47.md), this closes **all both-active full-mean frames uniformly in characteristic !=2,3** under the existing upstream rank premises for those other branches. It also excludes both-active single-omission frames: the earlier [missing-index gate](absent-lzero-active-agent47.md) gives the sign triple if l=0; the [nonmissing omission gate](active-balance-agent47.md#4-nonmissing-index-omission-m0) gives C=1,L≠1 and the sign triple when m=0 (or n=0). Double omissions were excluded earlier. The new theorem by itself eliminates every C sign-triple frame with l²≠1, even if P,R vanish. These are component results; the general at-most-one-active problem and original candidate reviews remain.

## 1. Dual reduction at the absent index

Scale T to k=1, with G1 and G4 right-hand side 2k=2. Fix t=3. Write d_X=D_X(3), q_X=Q_X(3). For any row X put

    U_X=X0+X3, V_X=X0-X3, S_X=X1+X2, T_X=X1-X2.

(Here T_X is a vector, distinct from the trilinear form.) By G1,

    (q_X-2d_X)(U_X)=2, (q_X+2d_X)(V_X)=2,
    (q_X-2d_X)(S_X)=0, (q_X+2d_X)(T_X)=0.

This is the sum/difference version of q_X(X0)-2d_X(X3)=2, q_X(X3)=2d_X(X0), q_X(X1)=2d_X(X2), q_X(X2)=2d_X(X1), as derived in the cited G1 Walsh proof. For distinct X,Y,Z, G4 gives

    (q_Y+q_Z)(U_X)=(q_Y+q_Z)(V_X)=2,
    (q_Y-q_Z)(S_X)=(q_Y-q_Z)(T_X)=0,
    (d_Y-d_Z)(U_X)=(d_Y-d_Z)(T_X)=0,
    (d_Y+d_Z)(V_X)=(d_Y+d_Z)(S_X)=0.

Since U_A=V_A=A0, all three d forms annihilate A0. In the basis (A0,S_A,T_A) their rows, and those of q, can be written

    d_A=(0,a,b), d_B=(0,c,d), d_C=(0,-c,d),
    q_A=(2,2a,-2b), q_B=(s,u,v), q_C=(2-s,u,v).

The letters a,b,c,d here are dual coordinates, **not** the mean coefficients in the cross system. In particular (c,d)≠(0,0) by the earlier D nonvanishing theorem (all three complementary pairs X1,X2 independent).

Assume l²≠1. Then (S_B,T_B,U_B) and (S_B,T_B,V_B) are bases, since the B3 coefficients of U_B,V_B are l+1,l-1. Also V_C=S_C and U_C=S_C+2C3, so (S_C,T_C,U_C) is a basis. For every nonzero covector annihilating the first two vectors of one of these bases, its evaluation on the third is nonzero.

Define g=q_A-q_C=(s,2a-u,-2b-v), f=q_A-q_B=(2-s,2a-u,-2b-v). We have g(S_B)=g(T_B)=0 and f(S_C)=f(T_C)=0. Thus if g≠0 both g(U_B),g(V_B) are nonzero; if f≠0 then f(U_C)≠0.

Because V_C=S_C, the own and transported identities give

    q_A(S_C)=q_B(S_C)=q_C(S_C)=1, 2d_C(S_C)=1,
    (d_A+d_B)(S_C)=0.

These premises, plus the literal own/other-row equations on S_B,T_B,U_B,V_B,S_C,T_C,U_C, are exactly the Lean structure System.

## 2. Four determinant gates

The three covectors annihilating each indicated nonzero vector are

    S_B: g, (0,a-c,b+d), (s,u-2c,v-2d)
    T_B: g, (0,a+c,b-d), (s,u+2c,v+2d)
    S_C: f, (0,a+c,b+d), (2-s,u+2c,v-2d)
    T_C: f, (0,a-c,b-d), (2-s,u-2c,v+2d).

Their determinants vanish. After cancelling a common factor 2, the four equations are

    s*((a-c)*(v+b-d)-(b+d)*(u-a-c))=0                 (BS)
    s*((a+c)*(v+b+d)-(b-d)*(u-a+c))=0                 (BT)
    (2-s)*((a+c)*(v+b-d)-(b+d)*(u-a+c))=0             (CS)
    (2-s)*((a-c)*(v+b+d)-(b-d)*(u-a-c))=0.            (CT)

## 3. Generic s≠0,2

Subtract the bracketed expressions in BS,CT and BT,CS to obtain d*(u-2c)=d*(u+2c)=0. Likewise BS,CS and BT,CT give c*(v-2d)=c*(v+2d)=0. Since (c,d)≠(0,0), either

    c≠0,d=v=0,b*(2a-u)=0
    or d≠0,c=u=0,a*(v+2b)=0.

**First axis.** If b=0, the S_C identities give a=-c. S_B has y=x=0 (coordinates x,y,z in the A basis). Independence forces T_B.y≠0, and the two annihilations g(T_B)=(q_B+2d_B)(T_B)=0 give u=-2c=2a. Now subtract the two target-2 equations (q_A+q_C)(U_B)=(q_B-2d_B)(U_B)=2: they force (2-s)U_B.x=0, hence g(U_B)=0, contradiction.

If b≠0, then u=2a. The target and D equations on U_B give f(U_B)=0: subtract the target equations and replace (a+c)U_B.y by -b U_B.z. Likewise the equations on U_C give g(U_C)=0. If s=1 then f=g, contradicting f(U_C)≠0. Otherwise q_B(S_C)=q_C(S_C) gives S_C.x=0; f(S_C)=0 gives S_C.z=0. Then 2d_C(S_C)=1 forces S_C.y≠0, and (d_A+d_B)(S_C)=0 gives a=-c. Hence the D equation on U_B gives U_B.z=0, and f(U_B)=0 gives U_B.x=0, so g(U_B)=0.

**Second axis.** If a=0, the S_C identities give b=-d. T_B has z=x=0, so S_B.z≠0 by independence. Its own and transported annihilations force v=2d=-2b. Subtract the target equations on V_B to obtain (2-s)V_B.x=0, contradicting g(V_B)≠0.

If a≠0 then v=-2b. Subtract the target equations on V_B and use (d_A+d_C)(V_B)=0 to get f(V_B)=0; the equations on U_C give g(U_C)=0. Thus s≠1. The S_C equations force x=y=0,z≠0, b=-d. The D equation on V_B then gives V_B.y=0, and f(V_B)=0 gives V_B.x=0, contradiction to g(V_B)≠0.

## 4. Exceptional s=0 or s=2

In either case q_B(S_C)=q_C(S_C) gives S_C.x=0. Write y=S_C.y,z=S_C.z. Combining q_A(S_C)=1, 2d_C(S_C)=1 and (d_A+d_B)(S_C)=0 yields

    (a+c)y=0, (b+d)z=0, 2(-cy+dz)=1.

Thus y,z are not both zero.

**s=0.** The bracket of CT vanishes.
- If y≠0,z=0, we get a=-c,c≠0,u=-2c. If v≠-2b, g=(0,0,-2b-v) is nonzero, so U_B.z≠0. The U_B D equation implies b=d, and CT gives v=-2b, contradiction. Thus v=-2b; now CT forces b=d since its bracket becomes 4c(b-d). But q_B+2d_B=0 identically, impossible on V_B.
- If y=0,z≠0, we get b=-d,d≠0,v=2d. If u≠2a, g=(0,2a-u,0) is nonzero so V_B.y≠0, the V_B D equation implies a=c, and CT forces u=2a, contradiction. Thus u=2a; CT then gives a=c, and q_B-2d_B=0 contradicts its target 2 on U_B.
- If y,z≠0, a=-c,b=-d, and CT gives cv=du. If c=0, then d≠0,u=0,v=2d from the S_C evaluations, giving q_B-2d_B=0; if d=0 the same argument gives q_B+2d_B=0. Otherwise c,d≠0, and u±2c both nonzero (each equality via cv=du would give a zero own form on U_B or V_B). From the own annihilations on S_B,T_B, multiplying by c and using cv=du shows d_B annihilates both. But g=(0,-2c-u,2d-v) and d_B=(0,c,d) are independent, their 2-by-2 minor being -4cd. Thus S_B,T_B both lie on the A0 line, contrary to independence.

**s=2.** The brackets of BS,BT vanish.
- If y=0,z≠0, b=-d,d≠0,v=2d; BT forces u=-2c.
- If y≠0,z=0, a=-c,c≠0,u=-2c; BS forces v=2d.
- If y,z≠0, a=-c,b=-d; BS,BT give c(v-2d)=d(u+2c)=0. For nonzero c,d both conclusions follow. If one vanishes, the nonzero other gives one conclusion, and q_B(S_C)=1 together with 2d_C(S_C)=1 gives the other.

In all cases q_C-2d_C=(0,u+2c,v-2d)=0, contradicting its target 2 on U_C. This completes the theorem without any finite-prime enumeration.

## 5. Formal evidence and scope

[SignTripleDual47.lean.gz](../sims/SignTripleDual47.lean.gz), git blob a859d889b1c06b3bea47d36b6ad9d4055e0d6514; uncompressed SHA-256 f19715e2d5f083936b68208f6d5b2bcc7fdd1a9a5a06826935ba3d2dfb256135. Reproduce:

    gzip -dc sims/SignTripleDual47.lean.gz > /tmp/SignTripleDual47.lean
    lean /tmp/SignTripleDual47.lean

Lean 4.36.0-rc2 exit 0. The ten printed declarations, including impossible : System ... → False, have only propext, Classical.choice, Quot.sound. In particular the determinant and nonzero-normal steps and all cases s=0,2,other are kernel checked. The conversion from actual Walsh frames and trilinear G1/G4 to System is explicitly analytic in section 1. No cross, prime census, matrix inverse, or contraction-rank hypothesis occurs in the new theorem. Earlier matched-square proofs remain independent weaker certificates. No new complete-original verified count. 
