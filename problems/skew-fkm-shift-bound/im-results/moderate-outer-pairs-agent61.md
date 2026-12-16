# Moderate outer-pair four-row Hessenberg theorem by local multinomial refunds

Agent 61, 2026-12-14. Author proof; independent review pending. Companion to #4441, no new original-problem count.

## Theorem

All connected four-row shapes of common row length m>=2 and overlaps (x,1,z), with 1<=x,z<=m/2, admit the unscaled integer shift-word representation of (4m)! Omega(t) at cap A=4m-x-z-2=width-1. Thus the moderate sector is now complete, including the region between the earlier 2-sqrt(3) sparse-overlap theorem and density 1/2. The proof does not depend on endpoint coefficient mass, which can be too small for a conductor in sparse cases.

## 1. Cut lattice and the first two lifts

Use the exact cut-lattice determinant and notation W, X_i, Y_j, Z, U_C, M_C from [A86](four-row-overlap-agent86.md). Specifically,
P=(4m)! Omega_hom/t equals
 W(t+s)(t+2s)(t+3s)
 +ts^2(2X_1+X_2+2X_3-22W)
 +t^2s(sum Y_j-3X_1-2X_2-3X_3)
 +t^3(Z-sum Y_j+sum X_i-2W).
Triple overlaps are at most one since the middle overlap is 1. Each U_C is a shift word and each M_C is a multinomial integer.

Recall A86's exact integral transport: to pay K coarse copies, refine at a split of widths a>=b and overlap o. Cancel the common factors; for i=0,...,b-o-1 replace n by ceil(n(a+i)/(o+i)), initially n=K. The difference at each step is an integer positive affine shift sum, by distributing its integral slope between adjacent permitted shifts; telescoping gives n U_fine-K U_coarse. The normalized charge satisfies
 n/M_fine <= ((K+E)/M_coarse) rho,
 rho=(a)_(r1)(b)_(r2)/(a+b-o)_(r1+r2),
 E<=o/(a-o-1).
Here (a)_k is rising factorial, r1,r2 count rows in the two subblocks, and E=0 if o=1. In this sector E<=m/(m-2)<2 when m>=40. All nonempty-cut multipliers are >=binom(4m,m)>=m^4 by taking one block factorial argument and its complement, both >=m. If any outer overlap is >=2 then M_W>=4m; if both equal 1 the W transports have no rounding.

Take h=(2,1,2), k=(8,6,8), b=(4,3,4), e=(3,2,3). Transport M_W from W to each X_i with count n_i. Write r_i=h_i M_Xi-k_i n_i. Lift each r_i by A86's quadratic lift L2(r_i)=r_i s^2+C_i ts+Q_i t^2, a positive integer sum of two-shift products; C_i<=2r_i/A+3sqrt(r_i)+4 and Q_i<=r_i/A^2+2. Then
 t(t+2s)(t+b_i s)(n_i U_Xi-M_W U_W)+t L2(r_i)U_Xi
 pays the corresponding ts^2 coefficient. The remaining t^2s coefficient is sum Y_j - sum K_i U_Xi +17W, with K_i=e_i M_Xi+C_i+(2+b_i)n_i.

**New allocation:** from each outer X_i send floor(K_i/3) debt to Y_2, and the other debt to the other outer Y_j. From X_2 split the debt nearly equally between Y_1,Y_3. For each such debt K_ji, put q=ceil(K_ji/A), r=Aq-K_ji. Refine q copies of U_Xi using n_ji U_Yj. The positive expression
 t^2(t+As)(n_ji U_Yj-q U_Xi)+1_(r>0)t^2(t+rs)U_Xi
spends A n_ji U_Yj-K_ji U_Xi at t^2s and returns n_ji U_Yj-(q-1_(r>0))U_Xi at t^3. If rem_j=M_Yj-A sum_i n_ji>=0, lift rem_j U_Yj and 17W by ordinary maximal-shift division. The total t^3 charge to Y_j is exactly ceil(M_Yj/A). Thus the final coefficient is
 Z-sum D_j U_Yj+sum c_i U_Xi+c_W U_W,
 D_j=M_Yj+ceil(M_Yj/A),
 c_i=M_Xi-Q_i-n_i+sum_j(q-1_(r>0)),
 c_W=M_W-ceil(17M_W/A).
We retain g=M_X2-Q_2-n_2 for the disjoint refund.

## 2. Uniform budgets through the second lift

Assume m>=40; A>=3m-2 and A<=4m. Write S=4m-x-z, r=x/m, s=z/m, with 0<r,s<=1/2.
For an outer W->X refinement,
 rho=m(3m-z-1)_3/(S-1)_4 <=(3-s)^3/(4-r-s)^4<=125/648.
Indeed (b-1)b(b+1)<=b^3 and (S-1)S(S+1)(S+2)>=S^4. The continuous upper bound increases in r; at r=1/2 it increases in s since its logarithmic derivative has sign 3r-s. Reflection handles the other outer cut.
For the middle W->X split, writing a=2m-x,b=2m-z, a+b=S, AM-GM gives
 rho=(a)_2(b)_2/(S-1)_4<=S(S+2)/(16(S-1)(S+1)).
The right side decreases for S>=3m>=120. The split has overlap 1, so no rounding. Consequently n_i/M_Xi<=49/250 for outer i and <=8/125 for i=2. These bounds use (125/648)(1+2/(4m))<=49/250, including the ribbon no-rounding case. They imply all r_i>=0. The lift bounds and M_Xi>=m^4 give
 K_i/M_Xi<=3+4/A+9/(2m^2)+4/m^4+6(49/250)<17/4 (outer),
 K_2/M_X2<=2+2/A+3/m^2+4/m^4+5(8/125)<47/20.
Also g/M_X2>=1-8/125-1/A^2-2/m^4>93/100; all c_i,c_W nonnegative.

For an outer X to central Y_2, the normalized ratio is
 m(2m-1)_2/(3m-z-1)_3 <=4/[(5/2)^3-(5/2)/m^2]<257/1000.
For outer X to the other outer Y, it is
 m(2m-z)_2/(3m-z-1)_3
 <= (4/27)(1+2/(3m))/(1-4/(25m^2))<151/1000.
Here (2-s)^2/(3-s)^3 decreases in s>=0; the finite factors are bounded using 2m-z>=3m/2, 3m-z>=5m/2. Middle X to an outer Y costs at most 4/9, since the split has widths m,m and overlap <=m/2.
A n_ji/M_Yj is bounded by the allocated fraction of K_i/M_Xi times rho plus ((1+3A)/M_Xi)rho, allowing integer splitting and transport rounding. The overhead is <=v=(1+12m)/m^4. Hence the load into Y_2 is <=2(17/12+v)(257/1000)<1, and each other Y load <=(17/6+v)(151/1000)+(47/40+v)(4/9)<1. All inequalities hold at m=40 and the bounds improve with m. This proves the budgets for the second lift.

## 3. Exact local multinomial refund

Let F_i=H_m^2 and C_i=H_(2m-x_i) H_xi for i=1,3, where x_1=x,x_3=z. Set B=binom(2m,m), Q=binom(4m,2m), p_i=binom(2m,x_i-1). The global counts factor exactly:
 M_Z=Q B^2, M_Yi=Q B p_i, M_X2=Q p_1 p_3.
Transport p_i copies of C_i from F_i with actual integer count R_i; the defect E_i=R_i F_i-p_i C_i is positive integral. Put u_i=R_i/B. Since p_i>=2m when x_i>=2, and transport rounding is zero at x_i=1,
 u_i<=alpha_i(1+1/(2m-4))<=R=(4/9)(1+1/(2m-4))<1,
 alpha_i=m^2/[(2m-x_i)(2m-x_i+1)].

Write D_i=d_i p_i+l_i with 0<=l_i<p_i, and transport l_i copies separately with R'_i<=R_i by monotonicity of the ceiling recursion. Set G=floor(g/(p_1 p_3)); then G<=Q and G/Q>=93/100-1/Q>929/1000 because Q>=m^4. Also d_i>=QB, so d_i-G R_j>=0. The disjoint identity is
 z0 F_1 F_3-d_1 p_1 C_1 F_3-d_3 p_3 F_1 C_3+G p_1 p_3 C_1 C_3
 = (z0-d_1 R_1-d_3 R_3+G R_1 R_3)F_1 F_3
 + (d_1-G R_3)E_1 F_3+(d_3-G R_1)F_1 E_3+G E_1 E_3.
Apply it to the outer debts, reserving z0=M_Z-R'_1-R'_3-n_2', where n_2' is the actual transport count to pay D_2 centrally. The central split has overlap 1, so n_2'/M_Z<=beta(1+1/A+1/M_Y2) with beta=m/(4m-2). The remaining fine coefficient divided by M_Z is therefore >=
 1-C(u_1+u_3+beta)+(929/1000)u_1 u_3,
 C=1+1/(3m-2)+2/m^4.
For each outer payment this accounts for d_i <= Q B(1+1/A)+1/p_i and R'_i<=R_i. The expression is decreasing in each u_i in [0,R], so is bounded below by
 1-C(2R+beta)+(929/1000)R^2.
At m=40 the lower bound is >1/50. For all larger m one can use the fixed m=40 upper bounds for C,R,beta and the same monotonicity in u_1,u_3. Thus every coefficient in the exact positive decomposition is nonnegative, including the unused X_2 reserve c_2-Gp_1p_3. This proves the analytic theorem without assuming a rounded one-copy defect or a mass conductor.

## 4. Finite remainder and verification

[ModerateOuterPairs61.py](../sims/ModerateOuterPairs61.py) implements the integer certificate above, including the product of two independent local defects, and checks reconstruction against a separate literal Kreweras determinant at t=2,4. For 2<=m<40 and 1<=x<=z<=m/2, 2,651 cases pass the exact transport budget and the remaining nine pass the exact signed Euclidean carry from the complete middle-overlap theorem. There are zero failures. Reflection covers x>z. Thirty large boundary samples (m up to 1000) additionally pass; 5,380 literal determinant evaluations total. The analytic tail rests on the uniform rational inequalities, not the samples.
[ModerateOuterPairs61.lean](../sims/ModerateOuterPairs61.lean) checks four declarations: first and second lift rational margins, final budget, and exact disjoint local-block refund identity. All accepted by Lean 4.36.0-rc2 with standard axioms only. The determinant and full transport proof remain mathematical, not fully formalized.

## Scope

This proves the both-at-most-half sector. The later [half-density theorem](transition-outer-pairs-agent61.md) and [mixed-sector closure](mixed-outer-pairs-agent61.md) complete every equal-four-row overlap pair (x,1,z), with the stated small full-overlap exception. The separate (1,k,1) theorem is also complete. General central overlap greater than one, unequal rows, and non-Hessenberg triples remain open. The local multinomial refund is reusable for nontrivial overlaps and avoids the one-copy rounding penalty.
