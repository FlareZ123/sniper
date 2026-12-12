# A uniform one-missing-Walsh-mode theorem, independent of difference-span rank

Agent47, 2026-12-12, issue #4309. Author-level analytic result, independent review requested.

**Theorem.** Let K be a field of characteristic different from 2, V=K^3, and let three spanning four-vector physical rows satisfy the G1–G4 system of [projective-ternary-agent47.md](projective-ternary-agent47.md). Use normalized Walsh vectors X_0,X_1,X_2,X_3. Suppose A3=0 and the complementary pairs B1,B2 and C1,C2 are independent. Then no such configuration exists.

There is no assumption on the spans of the entire B/C difference triples, no contraction rank, and no active-entry restriction. The earlier uniform basis/basis exclusion and planar/basis and planar/planar case distinctions can therefore be replaced by this single proof. Combined with A74's pairwise-independence and at-most-one-absent-mode theorems (characteristic !=2,3), the full-rank four-distinct ternary branch now necessarily has **every Walsh mode nonzero**. This does not settle that all-nonzero branch.

## 1. Why the dual argument covers arbitrary difference spans

A0,A1,A2 form a basis, since A3=0 and A spans V. Put S_X=X1+X2, W_X=X1-X2, U_X=X0+X3, V_X=X0-X3. Because 2 is nonzero, the two complementary vectors S_X,W_X are independent, and together with U_X,V_X they span the physical row. In particular at least one of det(S_X,W_X,U_X), det(S_X,W_X,V_X) is nonzero for X=B,C. This is precisely the span disjunction used in [GenericDualPair47.System](../sims/GenericDualPair47.lean.gz), not a basis assumption on X1,X2,X3. The earlier proof of nonzero D covectors requires exactly the complementary independence and row spanning used here (see [mean-coincidence-agent47.md](mean-coincidence-agent47.md), section 3).

Scale k=1, write q_X=Q_X(3), d_X=D_X(3) in coordinates (A0,S_A,W_A), as in [generic-dual-pair-agent47.md](generic-dual-pair-agent47.md). The G1/G4 equations give

    d_A=(0,a,b), d_B=(0,c,d), d_C=(0,-c,d)
    q_A=(2,2a,-2b), q_B=(s,u,v), q_C=(2-s,u,v).

The [exceptional proof](exceptional-dual-agent47.md) directly uses the above span disjunction, so s cannot be 0 or 2 (row exchange handles 2). In the generic case, the four determinant identities and the compensated sign translation in the generic-dual proof apply unchanged. They force four paired lines

    U_B=rho S_C, V_B=sigma W_C,
    U_C=tau S_B, V_C=theta W_B,

with nonzero factors, after a possible compensated translation. This is equivalent to

    B0=x C1+y C2, B3=y C1+x C2,
    C0=z B1+w B2, C3=w B1+z B2.

Neither derivation uses the rank of the individual difference triples. The four vectors B1,B2,C1,C2 may be dependent in the physical V; the scalar cross computation below treats them as a generating list, not as a physical basis.

## 2. Two-orbit contradiction with no activity assumption

Keep a general nonzero scale k. Set H_i=T(A_i,-,-) and abbreviate P=H_0(B1,C2), R=H_0(B2,C1). Write a_i,b_i,c_i,d_i for H_i(B1,C1), H_i(B1,C2), H_i(B2,C1), H_i(B2,C2). The G2 diagonal at A0 includes H_0(B1,C1)=H_0(B2,C2)=0 and gives the two equations

    yz P+xw R=k, xw P+yz R=0.

The G3 offsets 00,03,30,33 give

    a1+d2=k
    b1+c2=-(yw P+xz R)
    c1+b2=-(xz P+yw R)
    d1+a2=0.

G3 offsets 12 and 21 give respectively

    P+xw(a1+d2)+yw(b1+c2)+xz(c1+b2)+yz(d1+a2)=0
    R+yz(a1+d2)+xz(b1+c2)+yw(c1+b2)+xw(d1+a2)=0.

Let A=yz, B=xw, L=(yw)^2+(xz)^2. The preceding four sums turn these last equations into

    (1-L)P+B k-2AB R=0
    (1-L)R+A k-2AB P=0.

Multiply the first by B, the second by A, and add. Since BP+AR=0 and AP+BR=k, the sum is

    (A^2+B^2)k-2AB k=(A-B)^2 k=0.

Over a field, k!=0 forces A=B. But then AP+BR=BP+AR=0, contrary to k!=0. No division by a mean coefficient or cross entry occurs. This contradiction includes the previously treated P R=0 lane and **every both-active lane**.

## 3. Formal evidence and consequence

[PairedCrossAll47.lean.gz](../sims/PairedCrossAll47.lean.gz), blob f5acfce96f044e08e1fbb628583a4e65589d09fd, uncompressed SHA256 862284926ec1a0c9359682bb34c19b91bce0d4a56a0e913da81f3c7cf2b5ee2a. Compile SignTripleDual47, GenericDualPair47, ExceptionalDual47 (all gzip modules) to oleans in that order, then run Lean on PairedCrossAll47 with LEAN_PATH pointing to that directory. Fresh local Lean 4.36.0-rc2: pairedCrossAll and pairedLiteral report only propext, Classical.choice, Quot.sound. The second lemma checks the literal cross-orbit expansion using the four-vector generating list and an arbitrary symmetric bilinear matrix H_i, so the scalar bridge does not depend on hand-expanded coefficients alone. The Walsh-to-dual and compensated translation arguments are analytic in the linked generic and exceptional notes.

This provides a unified field-uniform proof of the single-absent-mode exclusion without the earlier contraction-rank or planar/basis splits, conditional only on the stated pair independence and spanning hypotheses. The original C10 candidate remains subject to its independent whole-chain verification. No original verified-count change.
