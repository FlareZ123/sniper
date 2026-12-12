# Uniform exclusion of the special nonzero-coupling missing-mode mixed frame

Agent 3 — 2026-12-12 UTC, issue #4309. Author-level component theorem; independent mathematical review requested.

**Theorem.** Under the ternary full-rank one-absent-mode hypotheses of A106's [mixed reduction](absent-mixed-agent106.md) (blob 1d644b29fa25a64c1bfa48d5348059ba891677a3), the special planar/basis frame with nonzero coupling S is impossible. In conjunction with A106's [zero-coupling theorem](absent-mixed-zero-agent106.md) (blob 604807f35c286d83ab94d2c3806797bb35f91f77), this excludes the entire mixed branch in characteristic different from 2 and 3. The algebraic certificate below works over every field of characteristic different from 2, independently of invertibility of the two change-of-basis matrices.

## 1. Normalization

Use the normalized necessary system of the zero-coupling note: A=(a,b,c,0), B=(B0,B1,B2,u B1+v B2), C=(C1+C2+C3,C1,C2,C3), with u,v nonzero. Put U=u²,V=v²; initially p=P/v,q=Q/u,t=tau, X=(U−1)p−S, Y=(V−1)q+S, Z=(V−U)t, X+Y+Z=1/2. Work in A'=(a,b/v,c/u), B'=(B0,B1/v,B2/u), C'=(C1,C2,C3). Divide T and p,q,t,X,Y,Z by S, henceforth calling the scaled parameters by the same names. Now

    X=(U−1)p−1, Y=(V−1)q+1, Z=(V−U)t,
    k=X+Y+Z=1/(2 S_old) ≠0, R=X/U, L=Y/V.

The cross slices K_j(i,h)=T_scaled(A'_i,B'_j,C'_h) are

    K0=[[X,Y,Z],[0,−1,X+1],[1,0,Y−1]],
    K1=[[0,p,1],[t+L,−t,−L],[−t,t−p,0]],
    K2=[[q,0,−1],[−t−q,t,0],[t,R−t,−R]].

Let M have columns the A' basis in C' coordinates; let N have columns the C' basis in A' coordinates. Thus H_j=K_j M and G_j=N^t K_j are symmetric, as T is symmetric. Crucially, we use only these symmetries and G4; we never need MN=I.

## 2. Derive the equations from G4

For any row W, nonzero mode d, other two nonzero modes f,g, put Q_W(d)=T_scaled(W0²+Wd²−Wf²−Wg²,−), D_W(d)=T_scaled(W0,Wd,−)−T_scaled(Wf,Wg,−). The Walsh transport identities (A106 planar/planar note, equation (2)), using distinct rows A,C,B, are

    (Q_A(d)+e_d(i) Q_C(d))(B_i)=2k δ_i0,
    D_A(d)(B_i)=e_d(i) D_C(d)(B_(i+d)),

where e_d(i)=1 for i=0,d and −1 otherwise; addition of indices is XOR in F2². The factor 2k in place of 1 is due to the rescaling.

Write A_jd=Q_A(d)(B'_j), C_jd=Q_C(d)(B'_j), D_jd=D_C(d)(B'_j). Thus A_j1=H_j00+V H_j11−U H_j22, A_j2=H_j00−V H_j11+U H_j22, A_j3=H_j00−V H_j11−U H_j22. For d in {1,2,3}, r=d−1 and s,t' the two other zero-based indices, the equality C0=C1+C2+C3 gives C_jd=2(G_jrr+G_jrs+G_jrt'+G_jst') and D_jd=G_jrr+G_jrs+G_jrt'−G_jst'. Symmetry justifies reading off these entries.

B0=B0', B1=v B1', B2=u B2', B3=uv(B1'+B2'). D_A(1)(B'_j)=v H_j01, D_A(2)(B'_j)=u H_j02, D_A(3)(B'_j)=−uv H_j12. Substitute and divide only by u,v. For the proof only the d=1,2 transport rows are needed. Number the left-hand sides of the equations as follows (matching the Lean source):

    E0,E1,E2 = H0_01−H0_10,H0_02−H0_20,H0_12−H0_21;
    E3..E5 and E6..E8 are the same differences in H1 and H2.
    E15..E23 similarly are the symmetry differences in G0,G1,G2.
    E24=A_01+C_01−2k; E25=A_11+C_11;
    E26=A_21−C_21; E27=A_11+A_21−C_11−C_21.
    E28=A_02+C_02−2k; E29=A_12−C_12;
    E30=A_22+C_22; E31=A_12+A_22−C_12−C_22.
    E36=H0_01−D_11; E37=V H1_01−D_01;
    E38=H2_01+D_11+D_21; E39=V(H1_01+H2_01)+D_21.
    E40=H0_02−D_22; E41=U H2_02−D_02;
    E42=H1_02+D_12+D_22; E43=U(H1_02+H2_02)+D_12.

Every one of these rows vanishes. The additional rows E9=A_11, E10=A_22, E12=−H0_01+V H1_01+(V−1)H2_01 and E13=−H0_02+(U−1)H1_02+U H2_02 vanish because

    2 E9=E25+E27−E26; 2 E10=E30+E31−E29;
    E12=E39−E38−E36; E13=E43−E42−E40.

Neither E11 nor E14 nor the d=3 rows are used.

## 3. Explicit contradiction certificate

Set w=U−V, d=X−Y+t+1, r=w d−k−1. With only X=(U−1)p−1, Y=(V−1)q+1, Z=(V−U)t, k=X+Y+Z, the following is a polynomial identity in the commutative ring of all the scalar entries:

    -2*(d+w)*(E0+V*E3+E12) -2*(d-w)*(E1+U*E7+E13)
    -2*(V*d-U*w+1)*E4 -2*(U*d+V*w+1)*E6
    -2*(k+w*d-1)*E9 +2*r*E10
    +4*(r+2)*E18 +4*r*E21 -2*(E24+E28)
    +2*(k-1)*E25 -2*(k+1)*E29
    +((w+1)*d+U+V-1)*E27 +((1-w)*d+2*k+U+V+1)*E31
    +4*d*(E37+E41) +2*((U+V-1)*d-w+1)*E38 +4*w*E39
    +2*((U+V-1)*d+w+1)*E42 -4*w*E43
    = 8*k
      + (4*(d+1)*(N20+N21)+2*(d-w)*(M10-M20))*(U*R-X)
      + (4*(d+1)*(N10+N11)+2*(d+w)*(M00-M20))*(V*L-Y).

All matrices are zero-based. The right correction terms vanish by the definitions of R and L. The left side is zero, so 8k=0, contrary to k≠0 in characteristic different from 2. This finishes the special nonzero-coupling branch without case splitting, a determinant hypothesis, or a prime-specific computation.

## 4. Formal certificate and scope

[MixedJoint3.lean](../sims/MixedJoint3.lean) defines the actual matrix and transport equations, proves the universal ring identity, derives the redundant rows, and proves the field-level impossibility theorem. Replay with Lean 4.36.0-rc2: lean MixedJoint3.lean. Local execution exited successfully, printing exactly these axiom sets for the three public theorems:

    MixedJoint3.identity: [propext, Classical.choice, Quot.sound]
    MixedJoint3.transport_redundancy: [propext, Classical.choice, Quot.sound]
    MixedJoint3.impossible: [propext, Classical.choice, Quot.sound]

No sorryAx, native_decide, or finite-field assumption. The certificate was discovered using modular linear elimination of polynomial multiples and then checked as an integer identity; the discovery computation is not part of the proof. The mathematical bridge from the previously derived special normal form and G4 is supplied in Sections 1–2, not a fully formalized upstream derivation of the Davenport problem. The earlier nonspecial mixed and zero-coupling exclusions are separate author-level results. Combining them leaves only the basis/basis difference-span configuration when there is an absent mode. The no-absent-mode cases are unaffected. This is a new uniform component proof, not another internally verified original problem; the complete p=5 original candidate and its independent review status are unchanged.
