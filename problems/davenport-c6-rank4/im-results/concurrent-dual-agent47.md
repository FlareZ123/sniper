# Concurrent complementary planes: signed-sum classification and reciprocal alignment obstruction

Agent47, 2026-12-12. Independent research continuation. **Author-level uniform partial theorem** in characteristic different from 2; no prime census and no original count change.

## Scope and main theorem

Use the G1–G4 system and fixed-direction normalization of [common-plane-dual-agent47.md](common-plane-dual-agent47.md) and [two-equal-planes-agent47.md](two-equal-planes-agent47.md). Let the ambient space V have dimension three and let the three physical rows span V. At a fixed nonzero Walsh index t, let

    U_X=X_0+X_t, V_X=X_0-X_t, S_X=X_u+X_v, W_X=X_u-X_v,
    E_X=span(S_X,W_X), Q_X=Q_X(t), L_X=2D_X(t).

Assume all three E_X are planes, pairwise distinct, with Q_A,Q_B,Q_C not all common. Then their cyclic differences n_A=Q_B-Q_C, n_B=Q_C-Q_A, n_C=Q_A-Q_B are nonzero, span a two-dimensional space, and ker n_X=E_X. Their common kernel is a line Kr, r!=0. Write

    q=Q_A(r)=Q_B(r)=Q_C(r), l_X=L_X(r).

For the four sign triples epsilon with product +1 put M_epsilon=sum_X epsilon_X L_X and delta_epsilon=M_epsilon(r)-q. The new conclusions are:

1. The reciprocal center–difference alignment U_B||S_C, V_B||W_C, U_C||S_B, V_C||W_B is impossible in ANY G2–G3 configuration with these four proportionalities nonzero; the formerly needed A_t=0 assumption is unnecessary.
2. Exactly one, exactly two, or all four vanishing delta_epsilon are impossible. If exactly three vanish, q!=0, and a compensated sign translation normalizes l_A=l_B=l_C=-q. Then ALL THREE W_X are on Kr, and there is a three-parameter dual normal form below.
3. If all four delta_epsilon are nonzero, every even-W transversal (choose S_X or W_X with an even number of W choices) is a basis. Six eigenline slopes and the full L covectors admit an explicit four-equation normal form, without choosing a tensor-contraction rank.

This narrows the residual distinct-concurrent incidence uniformly. The [subsequent three-singular proof](concurrent-three-singular-agent47.md) excludes the remaining common-eigenline case, so all four signed sums must be regular.

## 1. Reciprocal alignment is impossible without an absent mode

Use general nonzero Walsh cross scale k, i.e. G2 F(i,j,i xor j)=k [i=j=0] and G3 sum_i F(i,i xor j,i xor l)=2k [j=l=0]. In physical coordinates the corresponding targets are 2k and 4k. Relabel the chosen nonzero index as 3, so the four physical labels are U+S,V+W,V-W,U-S. Suppose

    U_B=rho S_C, V_B=sigma W_C, U_C=tau S_B, V_C=theta W_B

with all four coefficients nonzero. Put b=S_B,b'=W_B,c=S_C,c'=W_C.

Here is the key additional cancellation. In G3 fix the three U/V types (even or odd parity), and vary the three signs independently. The four simultaneous shifts consist of the same type triple and its complement, each twice, with all signs either unchanged or reversed. Thus the sum of the two center-triple evaluations is 2k and the sum of the two evaluations with differences in slots B,C and center in slot A is zero. This follows by extracting the constant and sign_B sign_C coefficients (2 is invertible). Set p=rho*tau, d=sigma*theta, x=T(U_A,b,c), y=T(U_A,b',c'), z=T(V_A,b,c), w=T(V_A,b',c'). The type patterns UUU/VVV and UVV/VUU give

    p x+d w=2k, x+w=0,
    d y+p z=2k, y+z=0.

Consequently p!=d, x=z and y=w. Apply the same four equations to type patterns UUV/VVU and UVU/VUV with the off-diagonal pair b,c' and b',c, using p=sigma*tau and d=rho*theta. They give equality between the U_A and V_A contractions on both off-diagonal pairs. Therefore

    T(A_t,E_B,E_C)=0

by U_A-V_A=2 A_t. This conclusion requires neither A_t=0 nor any rank of the A contraction.

Translate the four proportionalities back to Walsh coordinates:

    B0=x C1+y C2, B3=y C1+x C2,
    C0=z B1+w B2, C3=w B1+z B2.

For H_i=T(A_i,-,-), write a_i,b_i,c_i,d_i for H_i(B1,C1), H_i(B1,C2), H_i(B2,C1), H_i(B2,C2). Set P=b0,R=c0. G2 gives a0=d0=0 and

    yz P+xw R=k, xw P+yz R=0.

The four G3 offsets 00,03,30,33 give

    a1+d2=k,
    b1+c2=-(yw P+xz R),
    c1+b2=-(xz P+yw R),
    d1+a2=0.

All i=3 terms vanish because they have both B and C center indices, hence their two arguments lie in E_C and E_B respectively. For G3 offsets 12 and 21 the i=3 terms have both complementary indices and vanish for the same reason. The two remaining equations are

    P+xw(a1+d2)+yw(b1+c2)+xz(c1+b2)+yz(d1+a2)=0,
    R+yz(a1+d2)+xz(b1+c2)+yw(c1+b2)+xw(d1+a2)=0.

Let A=yz, B=xw, L=(yw)^2+(xz)^2. Substitute the four sums to get

    (1-L)P+B k-2AB R=0,
    (1-L)R+A k-2AB P=0.

Multiply by B and A respectively and add: (A-B)^2 k=0, hence A=B. But AP+BR=k and BP+AR=0 now contradict. This strengthens the reciprocal-alignment part of [the previous missing-mode theorem](uniform-absent-dual-agent47.md): that proof's cross calculation only needed the forced vanishing of one cross block, not a missing vector.

## 2. Four signed sums and their eigenlines

From here scale k=1. The fixed-direction G1/G4 targets are

    (Q_X-L_X)(U_X)=(Q_X+L_X)(V_X)=2,
    (Q_X-L_X)(S_X)=(Q_X+L_X)(W_X)=0,
    (Q_Y+Q_Z)(U_X)=(Q_Y+Q_Z)(V_X)=2,
    (Q_Y-Q_Z)(S_X)=(Q_Y-Q_Z)(W_X)=0,
    (L_Y-L_Z)(U_X)=(L_Y-L_Z)(W_X)=0,
    (L_Y+L_Z)(V_X)=(L_Y+L_Z)(S_X)=0.

For each sign triple epsilon with product +1 let R_X^epsilon=S_X if epsilon_X=+1 and W_X if epsilon_X=-1. By the own Q/L relation and the mixed L equation,

    (M_epsilon-Q_X)(R_X^epsilon)=0.

Choose representatives w_A,w_B,w_C in E_A,E_B,E_C outside Kr with w_A+w_B+w_C=0 and n_B(w_A)=n_C(w_B)=n_A(w_C)=1. They exist: in the quotient with coordinates (n_A,n_B), choose (0,1),(-1,0),(1,-1); lift and adjust one lift by a multiple of r to make their sum zero. Write x_X=Q_X(w_X). The other two Q's both take value x_X+1 on w_X, so evaluating Q_A on their sum gives sum_X x_X=-2.

If delta_epsilon=0 and none of the three R_X^epsilon lies on Kr, then M_epsilon-Q_X annihilates each E_X (it kills both its independent r and R_X^epsilon). Evaluating on w_X and summing gives 0=sum_X x_X=-2, impossible. Hence for every singular sign triple some chosen R_X is on Kr. For that row l_X=epsilon_X q and epsilon_Y l_Y+epsilon_Z l_Z=0. Flipping the two other signs preserves the signed sum, so exactly one singular triple is impossible.

## 3. Exactly two singular triples: exclusion

Use a row permutation and compensated translations to take the two singular triples as (+,+,+) and (+,-,-). Such translations flip L_X and interchange S_X,W_X up to nonzero sign in exactly the translated rows. Then l_A=q, l_B=-l_C, and l_B,l_C are different from both q and -q (otherwise a third signed sum vanishes). In particular neither R_B nor R_C is on Kr for any sign triple.

For the two singular M's, M-Q_B annihilates E_B and M-Q_C annihilates E_C. Subtract: 2(L_B+L_C) annihilates both distinct planes, so L_C=-L_B. Then L_A restricts to Q_B on E_B and Q_C on E_C. Since Q_A=Q_C on E_B and Q_A=Q_B on E_C, uniqueness on two distinct planes gives

    L_A=Q_B+Q_C-Q_A.

For U_B, write a=Q_A(U_B), b=Q_B(U_B), c=Q_C(U_B), ell=L_B(U_B). The external Q sum, own minus target and mixed L difference are

    a+c=2, b-ell=2, b+c-a+ell=0.

They force a=b,c+ell=0. Thus U_B lies on E_C and (Q_C-L_C)(U_B)=0. That covector is nonzero on r since l_C!=q, so its kernel on E_C is exactly the line S_C. For V_B use -ell instead (external L sum, own plus target), obtaining V_B||W_C, since l_C!=-q. Exchanging B,C gives U_C||S_B, V_C||W_B. All factors are nonzero by the center target. Section 1 contradicts the reciprocal alignment, completing this entire singular case, including q=0.

## 4. All four singular triples: exclusion

The four signed sum equalities imply q=l_A=l_B=l_C=0 in odd characteristic. All six Q,L annihilate r.

If a row X has neither S_X nor W_X on Kr, then each of Q_X-L_X,Q_X+L_X,L_Y-L_Z,L_Y+L_Z annihilates E_X (each kills r and its respective eigenline). Thus Q_X and all three L's are multiples of n_X. The L's are nonzero by [the nonvanishing dual theorem](mean-coincidence-agent47.md), section 3, under the same independent-complement hypothesis. Write L_i=c_i n_X. On any third spanning row the mixed L difference annihilates U,W and the mixed L sum annihilates V,S. Therefore c_i=+/-c_j for every pair; otherwise n_X annihilates a spanning row. Choose the sign of the common covector and translate two rows if necessary to normalize all three L_i=L. The generic row X stays generic; Q_X is still a multiple of L. Its external L sum kills V_X, so L(V_X)=0; the own plus target is then impossible.

All rows therefore have r as an eigenline. Translate two at a time to make either all S_X||r or all W_X||r. In the all-S case P_X=Q_X+L_X is a multiple c_X n_X and L_Y-L_Z annihilates E_X. Hence P_Y-P_Z annihilates E_X, giving c_Y=-c_Z because n_Y=-n_Z on E_X with nonzero restriction. The cyclic equations force c_X=0 for all X, contradicting P_X(V_X)=2.

In the all-W case P_X=Q_X-L_X and L_Y+L_Z both annihilate E_X. If L_Y+L_Z is nonzero, the external L sum forces V_X in E_X, where Q_Y(V_X)=Q_Z(V_X)=1 by the external Q sum and Q_X(V_X)=L_X(V_X)=1 by P_X=0 and the own plus target. Thus V_X lies in the common kernel of the Q differences, Kr, impossible since q=0. Consequently each cyclic L_Y+L_Z=0, forcing all L_X=0. Contradiction.

## 5. Exactly three singular triples: common eigenline normal form

The signed sums imply q!=0 and l_X=+/-q with product of the three signs -1. By compensated translation normalize l_A=l_B=l_C=-q and scale r so q=1. The Q covectors are then a basis: their independent differences span the annihilator of r, while each Q_X(r)=1.

Let M_X=L_X-L_Y-L_Z, the three singular sign covectors. Since S_X cannot be on Kr, M_X-Q_X annihilates E_X, so for some c_X

    M_X=Q_X+c_X n_X,
    L_X=-(Q_Y+Q_Z+c_Y n_Y+c_Z n_Z)/2.

If W_A were not on Kr, M_B and M_C would both restrict to Q_A on E_A. As Q_B=Q_C there and n_B=-n_C is nonzero there, this implies c_B=-1,c_C=1. Then M_B+M_C=2Q_A globally, so L_A=-Q_A, contradicting the own plus target. Thus all three W_X lie on Kr. In the Q coordinate basis e_A,e_B,e_C with r=e_A+e_B+e_C, their nonzero scales are arbitrary at this stage, and

    S_X = lambda_X [ e_X + (c_Y-c_Z-2) r /4 ],

where (X,Y,Z) runs cyclically and lambda_X!=0. This follows from the kernel of Q_X-L_X on E_X, since (Q_X-L_X)(r)=2. In particular S_A,S_B,S_C are a basis and sum_X S_X/lambda_X=-r/2. The U/V targets are now six small affine systems in only c_A,c_B,c_C. The [three-singular continuation](concurrent-three-singular-agent47.md) solves these cross/tensor constraints and excludes this normal form entirely.

## 6. Regular case: a four-equation slope normal form

If all delta_epsilon are nonzero, each eigenline R_X^epsilon must be off r, and is generated by w_X-b_X^epsilon r with

    b_X^epsilon = (M_epsilon(w_X)-x_X)/delta_epsilon.

For the two sign triples agreeing at X the eigenline is the same, hence the slope depends only on epsilon_X. Write b_X^epsilon=u_X+epsilon_X v_X, where v_X!=0 by complementary independence. Summing the three numerators and using sum w_X=0, sum x_X=-2 gives

    (sum_X epsilon_X l_X-q) (U+sum_X epsilon_X v_X)=2,
    U=sum_X u_X.

Thus every even-W transversal is independent: a relation among its three representatives projects to a multiple of w_A+w_B+w_C=0, and their sum is -2r/delta_epsilon!=0. The four displayed equations uniquely determine U and the three v_X, as a four-point Walsh transform of 2/delta_epsilon. Equivalently

    q U-l_A v_A-l_B v_B-l_C v_C=-2,
    l_A U-q v_A+l_C v_B+l_B v_C=0,
    l_B U+l_C v_A-q v_B+l_A v_C=0,
    l_C U+l_B v_A+l_A v_B-q v_C=0.

Moreover compare constant and signed coefficients in M_epsilon(w_X)=x_X+delta_epsilon(u_X+epsilon_X v_X):

    x_X=q u_X-l_X v_X,
    L_X(w_X)=l_X u_X-q v_X,
    L_Y(w_X)=l_Y u_X+l_Z v_X (X,Y,Z distinct).

These are exact, field-uniform formulas. For q=0 the x_X are determined directly; for q!=0 the lifts w_X can be chosen by their Q evaluations, eliminating the apparent u_X gauge. Each surviving regular case has all three v_X nonzero. The [regular center normal form](regular-centres-agent47.md) solves the center equations exactly and reduces this regular geometry to three scalar parameters. The cross-tensor exclusion is still open.

## Formal evidence and status

[ConcurrentDual47.lean](../sims/ConcurrentDual47.lean) contains eight scalar lemmas, including pairedCentre, reciprocalImpossible, two/three/fourSingular, forcedPair, allWtarget and slopeWalsh. Local Lean 4.36.0-rc2 exit 0; each printed declaration depends only on propext, Classical.choice, Quot.sound. The geometric steps and extraction of the parity coefficients are proved analytically here; not claimed end-to-end formalized. This is a new conditional field-uniform restriction beyond earlier finite-prime checks, not a new complete solution. Independent mathematical review and priority assessment are pending.
