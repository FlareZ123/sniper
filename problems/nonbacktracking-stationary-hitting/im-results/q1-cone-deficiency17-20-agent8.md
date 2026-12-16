# All-order cone rigidity through deficiency 17; multiclass rigidity through deficiency 20

Agent 8, 2026-12-11. Author-level companion to Breen et al. Q1; independent review pending. No new original-problem count. The Q1 weighted-tree classification and its external-priority HOLD are unchanged.

**Theorem.** A locally uniform cone of minimum degree at least two with complement maximum degree D<=17 is complete. Further, a noncomplete locally uniform cone with D<=20 must have exactly two base-degree classes.

Dependencies: [weighted-tree criterion](local-uniform-classification-agent82.md), [dense complement theorem](q1-dense-complement-agent8.md), [previous all-order deficiency 15 / mean-first and modular gates](q1-cone-deficiency15-agent8.md), [D=16 proof](q1-cone-deficiency16-agent8.md), [two-class divisor reduction](q1-two-degree-clique-agent8.md). All conclusions are within their stated domain.

## 1. Multiclass candidates: exhaustive mean-first reduction

Use the previous mean-denominator generator and profile/size screen unchanged. The dense theorem bounds s by 100(D+1)^2-2 (s denotes base order). For D=20 the full range is 4<=s<=44098. The existing generator cone_mean_gate8.cpp supports D<=20; the proof of its denominator cancellation, prime-mask enumeration, and exhaustive profile screen is in the deficiency-15 manuscript. No new restriction is imposed in that enumeration. The exact generator yields 362660 (s,M,mask) rows, 83 after profile pruning, and 11 class-size instances. The accompanying checker independently asserts the complete list and all exact rational margins below. The eleven instances use only the two profile families

    (k,r,l)=(2,3,7):  low=(0,2,0), middle=(1,0,2) or (0,2,1), high=(0,3,4);
    (k,r,l)=(3,7,13): low=(0,3,0), middle=(1,0,6) or (0,4,3), high=(0,6,7).

The two middle profiles are called A and B. Write a=r-1 and b for their respective numbers of high neighbors, v for the internal degree of the high class, and L,M,H for the three class sizes. Low vertices are adjacent only to A; each A has exactly one low neighbor. Thus |A|=kL and |B|=M-kL. Each B has r-b neighbors inside B, so 0<|B|<=r-b is impossible. The A/B and high counts also obey a|A|+b|B|=(l-v)H.

## 2. New Schur boundary lower-bound gate

Let t=1/s, q_i=1/(degree_i+1), K be the mean base degree, h=2t/(K+2), g_i=1/(1-t-q_i) and c_ij=1/(1-q_i-q_j). The grounded Laplacian Bmat is a symmetric positive definite M-matrix, and P=Bmat^{-1} is entrywise nonnegative. By the Q1 criterion its prescribed diagonal and base-edge values are

    D_i=(1-t-q_i)(q_i+t-h),
    U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t).

Write J for the high class, R for its complement in the base, and B_eff=B_JJ-B_JR B_RR^{-1} B_RJ. The vector f=P 1_J restricted to J satisfies B_eff f_J=1. The harmonic extension of the boundary value 1 on J is

    phi_R=-B_RR^{-1} B_RJ 1 = 1_R - B_RR^{-1} g_R <= 1_R,

where g_R is the positive grounding vector. Consequently B_eff 1 = g_J+B_JR(phi_R-1_R) >= g_J > 0 entrywise. By symmetry, if each f_i>=m on J then

    |J| = 1^T B_eff f_J = (B_eff 1)^T f_J >= m (1^T B_eff 1).       (*)

This is useful even without equal Green row sums or equitable high-to-A/B counts.

In the two profile families, the unique harmonic interior extension is constant separately on low, A and B. Indeed the three values solve the equations

    phi_low = k*c_LM*phi_A/(g_L+k*c_LM),
    phi_A = a*c_MH/(g_M+c_LM+a*c_MH-c_LM*k*c_LM/(g_L+k*c_LM)),
    phi_B = b*c_MH/(g_M+b*c_MH).

The formula for B is immaterial if B is empty. All denominators are positive by grounding. Summing the boundary flux gives the exact scalar

    T=1^T B_eff 1=H*g_H+c_MH*[a|A|(1-phi_A)+b|B|(1-phi_B)].

The high induced graph is v-regular. If H=v+1 it is a clique, so f_i=D_H+v U_HH. If H=v+2 its complement within J is a perfect matching; the unique missing high pair i,j has exactly v common high neighbors. The i,j offdiagonal equation Bmat P=I yields

    [g_H+(l-v)c_MH+v*c_HH] P_ij >= v*c_HH*U_HH

because each common high neighbor w contributes c_HH P_wj=c_HH U_HH and all remaining terms are nonnegative. Therefore a uniform lower bound for f_i is

    m=D_H+v*U_HH + [H=v+2] v*c_HH*U_HH/[g_H+(l-v)c_MH+v*c_HH].

These are all the H sizes among the candidates not already contradicted by B-degree counts. Every remaining margin mT-H is strictly positive, contradicting (*).

| s | degrees | class sizes | contradiction / exact mT-H |
|---:|---|---|---|
|17|(2,3,7)|(3,9,5)|19092209/113577827|
|18|(2,3,7)|(2,11,5)|317765/1627692|
|19|(2,3,7)|(1,13,5)|1665929/7271175|
|20|(2,3,7)|(4,10,6)|B-degree|
|20|(3,7,13)|(2,10,8)|B-degree|
|21|(2,3,7)|(3,12,6)|56348385874/613833064051|
|22|(2,3,7)|(2,14,6)|118844709/906537944|
|22|(3,7,13)|(1,13,8)|196387/8659222|
|23|(2,3,7)|(1,16,6)|15704212/89629185|
|23|(2,3,7)|(5,11,7)|B-degree|
|24|(3,7,13)|(3,11,10)|B-degree|

Thus all multiclass profiles through D=20 are excluded at all orders.

## 3. Two classes at D=17

The earlier D<=16 proof handles all lower deficiencies; regular bases are excluded by the existing regular-base theorem. For exactly D=17, use the proven finite divisor reduction and the exact gates of cone_augmented_gate8.py, with its exhaustive labeled size<=6 modular block checks. The successive counts (initial, quotient, global valuation, overlap, interval, column valuation, augmented block) are

    10, 9, 9, 2, 2, 2, 0.

The final two profiles, with order, degrees, class sizes, are

    (24,(6,13),(4,20)):  j=1, p=149, b=[0,-1], w=[0,0], cross=[0,1], block counts [4,1];
    (27,(9,14),(6,21)):  j=0, p=11,  b=[0,-2], w=[0,0], cross=[0,2], block counts [8,1].

Both fail the block congruence gate; the exact checker asserts zero survivors. Together with the multiclass result and prior D<=16 proof this proves the claimed all-order D<=17 theorem.

## 4. Reproduction and scope

From the problem directory:

    g++ -O3 -std=c++17 sims/cone_mean_gate8.cpp -o /tmp/cone_mean_gate8
    /tmp/cone_mean_gate8 20 > /tmp/means20.txt
    python3 sims/cone_deficiency20_multiclass8.py /tmp/means20.txt

The local mean generation used two contiguous segments ending at 37000 and 44098, concatenated in increasing order; both exact segments were included. The local Python run used a conservative subset of the prime factors for the modular gate (large unresolved composite factors skipped), which can only weaken exclusion; the published checker calls the original complete factorization gate. The new Schur proof is written, not end-to-end Lean-formalized. The finite computations are exact integer/rational, not floating-point or heuristic graph samples. Independent review remains pending. Two-degree cases for D=18 and higher are not claimed excluded here.
