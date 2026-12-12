# Weighted anchored cross-coset transfer, including adjacent orders

Agent 35, 2026-12-12, Issue #4311. Author-level analytic companion, independent review and scoped priority pending. No new original-problem count.

## Theorem

In the both-exclusive, common-order-two pure-period sector, suppose Q <= P < 2Q and R=2P+Q-2. Work in the active ideal, with two shared rows (U,bV),(aU,V), where U=d/(2P), V=d/(2Q) are positive integers and a,b are odd, 3<=a<P/2, 3<=b<Q/2. Every U-private row has weight 2U, and every V-private row weight 2V. Then:

* There is a concrete gain-two socle at P+Q-1, persistent under adding any number of pure powers at either shared row.
* If Q>=ab(a+b+9), every no-generator-descent socle at R+Q-3 has strictly larger defect than this earlier socle. Thus actual vstab<=R+Q-4. In particular P=Q+1 gives vstab<=floor((4R-10)/3).
* The modular criterion (6) below may give strict improvement without the sufficient size condition. No all-defect descent or stabilization is claimed in this remaining opposite-high sector.

This extends the [equal-order anchor](anchor-transfer-agent35.md), exact prior proof blob 89af862d313095e49d472535d744a6171e0c955d, retaining that proof's slightly sharper equal-order size condition. The cross-coset argument is weighted in the actual exponent units; no equal-degree scaling of an unequal-order ideal is assumed.

## 1. Unequal anchor and private thresholds

Write M=d/2=PU=QV, so 0<U<=V<2U. The numbers of private rows are nU=P-(a+1)/2, nV=Q-(b+1)/2. Put

    r1*=d-1-2U-bV, r2*=d-1-aU-2V,
    D(s,t)=ceil((sU+tbV-r1*)/d)+ceil((saU+tV-r2*)/d).

At the far corner N=(P-1,Q-1), the shared caps are (b+1)/2,(a+1)/2, and the respective shared residuals are d-1-U,d-1-V. At (0,Q-1) the sum of shared caps is (b-1)/2; at (P-1,0) it is (a-1)/2. All asserted residues lie in [0,d-1] and the caps follow by direct substitution (P,Q>=7).

Prescribe the two edge potentials

    f*(s)=D(s,Q-1)-D(0,Q-1)
         =floor((P+a(s+1)+floor(V/U))/(2P))+1_{s>=P-2},
    g*(t)=D(P-1,t)-D(P-1,0)
         =floor((Q+b(t+1)+floor(U/V))/(2Q))+1_{t>=Q-2}.      (1)

Here floor(V/U)=1 and floor(U/V) is 0 or 1. Both potentials start at zero and end at (a+3)/2,(b+3)/2 respectively. Their successive increments are 0 or 1: the floor's numerator increments by a (resp. b), and at the extra indicator jump the floor stays constant. Indeed at s=P-3,P-2 the numerator equals (a+1)P-2a+1,(a+1)P-a+1, in the same interval of length 2P with right endpoint (a+1)P; the mirrored formula with floor(U/V) gives the same conclusion.

Assign U-private thresholds T in {1,...,P-1} precisely at the zero-increments of f*, and add two copies of P. Assign V thresholds analogously, with two copies of Q. The counts are nU,nV. Assign private residues 2U*T-1 or 2V*T-1, and private quotient 1 except at the two carries in each direction (quotient 0). Assign shared residues r1*,r2* and quotients (b+1)/2,(a+1)/2. All base counts 0<=s<P,0<=t<Q fit ordinarily since the cap vectors are nondecreasing and their caps at N fit. All ordinarily or singly augmented fitting counts are in this base rectangle: one untouched copy of each private carry still bounds that column's count by P-1 or Q-1.

## 2. Weighted corner cancellation

Let G=f*+g*-D. By (1), G=2 along the two far edges. For base displacement x=(P-1-s)U, y=(Q-1-t)V, define K_delta(z)=ceil((z-delta)/d). The shared cap decrements from N are K_U(x+by), K_V(ax+y), giving

    G(s,t)-2 = K_U(x+by)-K_U(x)-K_U(by)
             + K_V(ax+y)-K_V(ax)-K_V(y).                   (2)

The excess for reduced residues R,S in [0,d) is exactly

    1_{R+S>delta}+1_{R+S>d+delta}-1_{R>delta}-1_{S>delta}.

For 0<2delta<d it is nonpositive except when both residues lie in (0,delta] and sum to more than delta; in this exception it is +1. It is -1 when both residues exceed delta and their sum is <d.

If the first excess in (2) is positive, x=U and 0<by mod d<=U. Because d and by are multiples of V, this forces U=V and by mod d=V. Then y>V: y=0 or V would give residue 0 or bV>U. On the second row, ax=aU>V and y>V have sum <d because both are less than M. Thus the second excess is -1. Conversely if the second excess is positive, y=V and 0<ax mod d<=V. The assumption V<2U and a>=3 forces x>U, for x=0 or U would give residue 0 or aU>V. Now by=bV>U and x>U sum to less than d, giving first excess -1. This proves G<=2 everywhere; no numerical test is needed.

Every private threshold below its period has a hit on its corresponding far edge, and each carry has a hit at the zero-digit end of that edge. The two shared hits are at (P-2,Q-1) and (P-1,Q-2), because moving back the respective low step increases the shared residual to d-1. Thus all labels have ordinarily fitting gain-two hits. For x=dq+r, an ordinary fitting count produces at most sum(q)+G factors, and a hit after augmentation permits one more. The constructed x is a socle at

    k*=nU+nV-4+(a+b+2)/2+3=P+Q-1.

Its defect is E*=sum(r*)-3d+1. Adding pure powers at either shared row preserves all hits and ordinary nonmembership at the shifted power, since the private carry bounds still apply. The conclusion persists at every power >=k*.

## 3. Weighted top-defect comparison

Use the exact author-level imports [A3 two-axis theorem](two-axis-small-q-agent3.md) f817d737b53f0d36731899e010e62ff0612746d3, [A3 wrap theorem](axis-gain-general-q7-agent3.md) 4e6be4c3478915d9acde5dec20d5ba8e11a31c4f, [A35 coset rigidity](endpoint-coset-rigidity-agent35.md) 63eda9bd86723fb81ad39629ab47c68525ca00d2, [A95 arm theorem](opposite-shared-arms-agent95.md) 103366c32a063b542347d653404ff2b5c8031f57. These imply the same gain-two and unique-axis-class data as in the equal-order anchor. Private thresholds below their periods are distinct (duplicate positive hits would drop two caps under a one-factor removal), and there are exactly two carries per direction. The private gain staircases f,g start at zero, increment by 0 or 1, and end at (a+3)/2,(b+3)/2.

Let h1,h2 be shared residuals at H=(0,Q-1), z1,z2 at Z=(P-1,0), for the old top socle. Then

    z1=h1-bV+U, z2=h2+aU-V,
    r1=M+h1-bV, r2=M+h2-V,
    h1+2U<M, h2+2aU<M, z1+2bV<M, z2+2V<M.

All h,z are nonnegative integers. Write H_i=floor(h_i/U), Z_i=floor(z_i/V). For any threshold s<P, a gain-two hit has base first digit s. Unless its second digit and parity are Q-1,0, the gain at its zero-first-digit comparison class is at most 1 (unique carry class). The shared cap increase is at least floor(as/(2P)); in the exceptional axis case it is exactly ceil((sU-h1)/d)+ceil((saU-h2)/d). Consequently at private thresholds, and then at every s by the unit-step induction of the equal-order proof,

    f(s)>=floor(as/(2P))+1-1_{s<=H1 AND (as mod 2P)<=H2}. (3)

The induction is valid because the right hand side grows by at most one: if its floor grows, the previous high remainder is at least 2P-a>H2. At s=P-1 there is an additional unit of surplus, from the exact endpoint value and H1<P-1. The mirrored lower bound for g has b,Q,Z2,Z1 and the same endpoint surplus.

Define the modular counts

    C_a=#{0<=s<P : as mod 2P <= P-a-2},
    A_a=#{0<=s<=H1 : as mod 2P <= H2},
    C_b=#{0<=t<Q : bt mod 2Q <= Q-b-2},
    A_b=#{0<=t<=Z2 : bt mod 2Q <= Z1}.

Each A-set is a subset of its C-set by the above residual inequalities. Summing (3) and subtracting (1), including the unit endpoint surplus and the two final indicator terms, gives

    sum(f-f*)>=C_a-A_a-1, sum(g-g*)>=C_b-A_b-1.             (4)

For the second inequality, floor(U/V)=0 when P>Q, and the exact complementary remainder cutoff is Q-b-1, so our common Q-b-2 cutoff is a valid weakening.

Put X=M-U-h1, Y=M-aU-h2. Then X>bV, Y>aU. The increase of shared residue mass is exactly

    (r1*+r2*)-(r1+r2)=X+Y-U-V-2.                         (5)

The private mass differences are 2U*sum(f-f*) and 2V*sum(g-g*) by summing the threshold prefixes. The two defects both use gamma=2. Thus a sufficient strict comparison is

    2U(C_a-A_a-1)+2V(C_b-A_b-1)>X+Y-U-V-2.                (6)

## 4. Explicit sufficient regime

Let X_U=ceil(X/U)=P-1-H1 and Y_V=ceil(Y/V)=Q-1-Z2. If a X_U<=P and b Y_V<=Q, the s=P-j for j=2,...,X_U all lie outside A_a and in C_a, with residue P-aj; similarly for t=Q-j, j=2,...,Y_V. Thus the left side of (6) is at least 2X+2Y-4(U+V). Its excess over the right side is at least X+Y-3(U+V)+2>0.

Otherwise use vertical residue intervals. Write L_a=P-a-2-H2=ceil(Y/U)-2 and L_b=Q-b-2-Z1=ceil(X/V)-2. These are positive. The interval H2<as mod 2P<=P-a-2 has (a+1)/2 full lifted copies, all contained in 0<=s<P after dividing by a. Each has at least L_a/a-1 integer points. The analogous V count gives

    2U(C_a-A_a-1)>=Y+U L_a/a-U(a+5),
    2V(C_b-A_b-1)>=X+V L_b/b-V(b+5).

Thus it suffices that the two additional gains U L_a/a+V L_b/b exceed U(a+4)+V(b+4)-2.

If a X_U>P, then X>M/a-U and

    V L_b/b >= (X-2V)/b > M/(ab)-(U+2V)/b
                         >= V(Q/(ab)-1).

If b Y_V>Q, then Y>M/b-V and the symmetric bound gives U L_a/a > V(Q/(ab)-1), using V+2U<=3V. The other gain is nonnegative. Under Q>=ab(a+b+9) this is greater than V(a+b+8), which bounds U(a+4)+V(b+4). This proves strict (6) for the stated regime.

## 5. Stabilization and evidence

A78 higher pure descent and A6 clipped-blocker ascent (as invoked in A95) give all-defect stabilization from R+Q-3 and ascent from R+Q-4. A minimum-defect socle at R+Q-3 either descends one power or contradicts (6) by the earlier persistent anchor, since P+Q-1<=R+Q-4. Therefore its eventual minimum is attained at R+Q-4 and persists. This proves actual vstab<=R+Q-4 for the active ideal.

[Lean scalar core](../sims/AnchorUnequal35.lean): seven strict declarations, standard axioms only, including the unequal-grid cross-row cancellation and cleared-denominator comparison. [Independent exact diagnostic](../sims/anchor_unequal35.py): 5,300 complete grids and all augmentation products (7<=Q<=24, Q<=P<2Q), 2,000 weighted integer comparisons, PASS. The monomial and imported endpoint bridges are analytic, not end-to-end formalized. Large arms outside (6), nonunit private weights, and the general pointwise extremum remain open.
