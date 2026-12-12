# Pairwise distinct complementary planes: a six-cross-identity proof

2026-12-12, Agent47, issue #4309. Field-uniform theorem, not a prime census.

**Theorem.** Suppose a three-dimensional G1--G4 configuration has three spanning physical rows and independent complementary Walsh pairs at a fixed nonzero index t. In characteristic different from 2, the three complementary planes E_A,E_B,E_C are pairwise distinct.

Use the notation and cross normalization (nonzero k, scaled to 1 if desired) of [common-plane-dual-agent47.md](common-plane-dual-agent47.md). The previous theorem already excludes all three planes equal. If E_B=E_C=E distinct from E_A, the differences Q_A-Q_B and Q_A-Q_C annihilate E, hence Q_B-Q_C does too. As it also annihilates E_A, Q_B=Q_C. This argument includes the possibility that all three Q are equal. The two-plane normal form of the preceding note, section 4, applies without needing lambda!=0 (no step in the reduction uses it). In particular there are independent e1,e2 in E, and nonzero p,q,r,s, such that

    U_B=e2, V_C=e1,
    S_B=p e1, W_B=q e2, S_C=r e1, W_C=s e2.

This is the only part of that normal form needed. We use no assumptions on A's four transformed vectors.

For completeness, write F(i,j,l)=T(A_i,B_j,C_l) in Walsh coordinates. The exact cross identities are

    G2: F(i,j,i xor j)=k [i=j=0],
    G3: sum_i F(i,i xor j,i xor l)=2k [j=l=0].

Set H(i,j,l) to the cross evaluation on transformed lists (U,V,S,W), in that order. Each H is the eight-term signed expansion using U=X0+X3, V=X0-X3, S=X1+X2, W=X1-X2. The following six consequences have literal Lean proofs, and can also be verified by the indicated integer combinations of original equations (G2_ij and G3_jl denote the equations above).

    H(1,0,1)+H(3,2,3)=2k           G3_00-G3_03+G3_30-G3_33
    H(1,2,3)+H(3,0,1)=0            G3_11-G3_12+G3_21-G3_22
    H(1,2,3)+H(0,3,2)=0            2(G2_01-G2_02+G2_31-G2_32)
    H(1,3,2)+H(0,2,3)=0            2(G2_01-G2_02-G2_31+G2_32)
    H(3,0,2)-H(0,3,1)=0            2(G2_10+G2_13-G2_20-G2_23)-G3_10+G3_13+G3_20-G3_23
    H(3,3,1)-H(0,0,2)=0            2(G2_11+G2_12+G2_21+G2_22)-G3_01-G3_02-G3_31-G3_32

Put X=T(V_A,e1,e2), Y=T(W_A,e1,e2), Z=T(U_A,e1,e2). By multilinearity and symmetry in the last two tensor slots, the six identities become exactly

    X+ps Y=2k,
    ps X+Y=0,
    ps X+qr Z=0,
    qr X+ps Z=0,
    r Y=q Z,
    q Y=r Z.

The first two give (1-p²s²)X=2k !=0, so X !=0 and p²s² !=1. The third gives Z!=0, and the second and third give Y=qr Z. Substituting into the last two and canceling nonzero qZ and rZ yields r²=q²=1. Multiply the third equation by ps and the fourth by qr, subtract, and cancel X: p²s²=q²r²=1, contradiction.

This proof excludes every pair of equal complementary planes, whether the Q covectors are common at that direction or not. It uses no tensor-contraction-rank or mean-coordinate assumptions in addition to the prior plane-normal-form hypotheses. The all-nonzero four-distinct full-rank ternary branch in characteristic !=2,3 now has pairwise distinct complementary planes at all three nonzero directions; at some direction they are concurrent in a line by A74's common-Q obstruction. This distinct-concurrent incidence is the remaining uniform ternary frontier.

## Formal checks

[TwoEqualPlanes47.lean.gz](../sims/TwoEqualPlanes47.lean.gz), blob e94fb0b1a5ce348205dfc63f3f2b9b7d8230fc18, uncompressed SHA-256 527da64586550f04a57432924d84651a2310fa9d1725799b2e72a211a5ba72cc. Lean 4.36.0-rc2: e1 through e6 check the literal signed expansion from all 32 cross constraints, and scaleContradiction checks the field algebra. All seven printed declarations depend only on propext, Classical.choice, Quot.sound. Geometry and multilinearity of the trilinear evaluation are analytic bridge steps as stated. No change to original verified count.
