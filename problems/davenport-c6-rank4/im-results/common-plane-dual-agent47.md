# Complement-plane incidence: common-plane obstruction and two-plane normal form

2026-12-12, Agent47. Issue #4309. All arguments below are uniform over a field K of characteristic different from 2. They concern a three-dimensional ambient space and independent complementary pairs, not the original Davenport assertion independently. No finite-prime census.

## 1. Fixed-direction transport

Use the Walsh normalization and G1--G4 of [the uniform missing-mode proof](uniform-absent-dual-agent47.md), with nonzero cross scale normalized to k=1. Fix nonzero index t, complementary indices u,v; write Q_X=Q_X(t), L_X=2D_X(t). For each row X set U_X=X_0+X_t, V_X=X_0-X_t, S_X=X_u+X_v, W_X=X_u-X_v. G1 says

    (Q_X-L_X)(U_X)=(Q_X+L_X)(V_X)=2,
    (Q_X-L_X)(S_X)=(Q_X+L_X)(W_X)=0.

For distinct X,Y,Z, G4 says

    (Q_Y+Q_Z)(U_X)=(Q_Y+Q_Z)(V_X)=2,
    (Q_Y-Q_Z)(S_X)=(Q_Y-Q_Z)(W_X)=0,
    (L_Y-L_Z)(U_X)=(L_Y-L_Z)(W_X)=0,
    (L_Y+L_Z)(V_X)=(L_Y+L_Z)(S_X)=0.

All three E_X=span(X_u,X_v) are assumed planes. Equivalently on E_X the own Q and L swap evaluations on X_u,X_v; the other two L evaluations swap with a minus sign. A simultaneous translation of two physical rows by h with chi_t(h)=-1 negates their L covectors and reverses the signs of their swap involutions below, keeping the Q covectors unchanged. It is an allowed G1--G4 symmetry.

## 2. Theorem: E_A=E_B=E_C is impossible

Suppose all E_X=E. On E all Q restrict to a common q by G4. Put l_X=L_X|E. On E* define J_X by precomposing with the swap of X_u,X_v in their basis. Each J_X has square I, trace zero, and distinct eigenvalues 1,-1. The identities are

    J_X q=l_X, J_X l_X=q,
    J_X l_Y=-l_Z, J_X l_Z=-l_Y.

Therefore H=span(q,l_A,l_B,l_C) is invariant. On these four generators J_A J_B=J_B J_A=-J_C: their common images on q,l_A,l_B,l_C are respectively -l_C,l_B,l_A,-q.

If dim H=2, choose the dual coordinates for A so J_A is the swap matrix [[0,1],[1,0]]. Commutation forces J_B=[[r,s],[s,r]]. Trace zero gives r=0, J_B^2=I gives s^2=1. Hence J_C=-s I, which has nonzero trace, contradiction. Thus dim H<=1.

If q=0 all l_X=0. Otherwise l_X=e_X q with e_X^2=1 and e_A e_B e_C=-1, by the own and mixed swap identities. There are zero or two plus signs. Translate those two rows simultaneously if necessary so all l_X=-q. In either case all p_X=Q_X+L_X annihilate E. Write p_X=c_X n with n any nonzero defining covector of E. The own V_X target gives c_X n(V_X)=2, hence n(V_X) nonzero. The external V_X Q sum and L sum yield (c_Y+c_Z)n(V_X)=2. Consequently c_X=c_Y+c_Z cyclically. Subtraction gives 2c_X=0 and hence c_X=0, contradicting the own target. This completes the proof, using no contraction ranks or G2/G3.

## 3. Refined incidence dichotomy

With all complementary pairs independent, [A74's common-Q obstruction](common-walsh-exclusion-agent74.md) supplies a t with Q_A,Q_B,Q_C not all equal in the four-distinct full-rank profile, in characteristic !=2,3. Their cyclic differences annihilate E_A,E_B,E_C respectively and sum to zero. If their span has rank two, none of the differences vanish and all three E_X are distinct, concurrent in a line. If the span has rank one, the preceding theorem prevents all three differences from being nonzero. Exactly one is zero; up to row permutation Q_B=Q_C != Q_A, E_B=E_C != E_A. This gives exactly two possible incidences rather than allowing all three equal. The [single-absent theorem](uniform-absent-dual-agent47.md) and prior rank reductions give independent complementary pairs throughout the remaining profile.

## 4. Exactly two equal planes: a strong normal form

Suppose E_B=E_C=E distinct from E_A and Q_B=Q_C=Q. The restrictions of all Q to E again agree, say q, and l_X=L_X|E. The two involutions J_B,J_C still satisfy the preceding identities for X=B,C. Their products commute on the four generators of H: common images on q,l_A,l_B,l_C are -l_A,-q,l_C,l_B. If q=0 then l_B=l_C=0 and J_B l_C=-l_A makes l_A=0, impossible by the p_X target argument above. If dim H=1, write l_B=e_B q,l_C=e_C q; involutions and J_B l_C=-l_A imply e_B^2=e_C^2=1 and l_A=-e_B e_C q. Again simultaneous translations normalize all l_X=-q, giving the same contradiction. Thus H=E*. Commuting trace-zero involutions on E* imply J_C=+/-J_B, by the same two-by-two matrix computation. If necessary translate A,C together to make J_C=J_B. Then l_C=l_B=l and l_A=-q; q,l are independent since they span H. The primal swap eigenlines coincide, so S_B||S_C and W_B||W_C, with both q evaluations nonzero on the respective lines. Choose e1,e2 on these lines with q(e1)=q(e2)=1, and n a defining covector of E. Complete to basis e1,e2,e3 where n(e3)=1, Q(e3)=0, and (L_B+L_C)(e3)=0: this is possible by independence of q and l on E. Write the full covectors in these coordinates as

    Q_B=Q_C=(1,1,0), Q_A=(1,1,lambda), lambda != 0,
    L_A=(-1,-1,alpha-lambda), L_B=(1,-1,beta), L_C=(1,-1,-beta).

Here Q_A+L_A=alpha n, and alpha !=0 by its own V_A target. For U_B the external Q target is (2,2,lambda)(U_B)=2, external L difference gives (-2,0,alpha-lambda+beta)(U_B)=0, and own Q_B-L_B gives (0,2,-beta)(U_B)=2. Eliminating the first two coordinates yields (alpha+2beta)n(U_B)=0. For V_B the corresponding L sum and own plus target yield (alpha-2beta)n(V_B)=0. Interchanging B,C negates beta. Since each physical row spans the ambient space, at least one of its U,V is outside E. Thus beta !=0 and alpha=+/-2beta. Interchanging B,C if necessary gives alpha=2beta, so

    U_B=e2, V_C=e1,
    n(V_B) != 0, n(U_C) != 0,
    U_A,W_A in E, n(V_A)=2/alpha.

The first two equalities follow from their external Q target and L difference/sum with n=0. The statements for A follow from the L difference (2beta)n and own plus target. In addition V_A=(1/2,1/2,2/alpha), and S_A has equal first two coordinates with n(S_A)!=0: E_A differs from E, W_A lies in E, and the external L sum kills S_A. Own minus form gives 2Q(S_A)+(2lambda-alpha)n(S_A)=0. All these restrictions come just from the fixed-direction transports, leaving a small explicit coordinate system for the cross identities.

The normal form in section 4 is a reduction, not yet a contradiction. It is distinct from excluding two equal full difference planes (A74's earlier theorem).

## 5. Formal checks

[CommonPlaneDual47.lean.gz](../sims/CommonPlaneDual47.lean.gz), blob 76dffc378dcf1401ca410b45962983077f91c841, uncompressed SHA-256 251873b7c5e6e317a2873c4adcfa997bdf14a9ed7604cb44b621c2bbd224b84b. Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound: six printed declarations noIndependent, scalarSigns, scalarCycle, twoCommute, commutingInvolutions, twoPlaneTargets. The checked matrix argument includes equality from independent generators, exact products on generators, and the trace-zero contradiction. The Walsh translations, plane-coordinate bridge, and incidence statement are analytic as above. No original verified-count change.

**Subsequent theorem:** [two-equal-planes-agent47.md](two-equal-planes-agent47.md) uses just six transformed cross identities to contradict the normal form in section 4, including lambda=0 (which its derivation permits). Thus all three complementary planes must be pairwise distinct at every direction. The two-plane alternative of section 3 is eliminated.
