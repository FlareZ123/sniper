# Dense outer-pair four-row Hessenberg theorem and a sharp eight-cell exception

Agent 61, 2026-12-14. Author proof, independent review pending. This is a separate companion lane of #4441; the original verified conjecture disproof/count is unchanged.

## Theorem

Let four rows have common length m and consecutive overlaps (x,1,z), with ceil(2m/3)<=x,z<=m. If m>=3, the unscaled integer shift cap A=width-1=4m-x-z-2 holds for (4m)! Omega(t). The only smaller parameter m=2, x=z=2, has **sharp cap 3**, even over the reals (width-1=2 fails). This fits the repaired bound max(width,height-1). The independent balanced (1,k,1) lane is proved in [A61 complete middle-overlap theorem](dense-four-complete-agent61.md).

The new ingredient is a quadratic endpoint reserve from the two disjoint dense pairs, with simultaneous linear and quadratic comparisons to the central-merge word. This handles arbitrarily dense outer pairs, including x=z=m.

## 1. Normalized determinant and the disjoint pair reserve

For m>=40 let u=m-x, v=m-z; 0<=u,v<=m/3 and A=2m+u+v-2>=78. Let n=m+u+v-1 and d=n+3. Use the cut-lattice determinant from [A61 strict-sector proof](dense-four-agent61.md), valid because all triple overlaps are at most one. Every cut word has the common positive word H_m H_x H_z, with H_b=product_{h=1}^{b-1}(t+hs). Cancel it from P=(4m)! Omega_hom/t; the integral quotient B has degree d. At t=A,s=w-1 define the monic endpoint interval

    L[a,b]=product_{h=a}^b (w+(A-h)/h),

and let empty intervals give 1. Write

    L=L[1,m-1], S_1=L[x,m-1], S_3=L[z,m-1],
    T_1=L[m,m+u-1], T_3=L[m,m+v-1],
    H=L[m,2m-2], V_j=L[2m-1,2m+j-2].

The normalized quotient words are

    F=L S_1 S_3, D=L T_1 T_3,
    Y_1=L T_1 S_3, Y_3=L S_1 T_3,
    G=H S_1 S_3, E_1=S_1 H V_v, E_3=S_3 H V_u, I=H V_(u+v).

These are obtained directly by cancelling the common factors from each cut word; F is the all-cut word, D the central-cut-only word, G the missing-central-cut word, E_1,E_3 the outer-cut-only words, and I the no-cut word. All have degree n and nonnegative coefficients. Put N0=(4m)!/(m!)^4, mu=(m-1)!^3/[(x-1)!(z-1)!], the product of F's raw shifts. The normalized ratios (as in the first A61 proof) are

    alpha_1=m^2/[(m+u)(m+u+1)], alpha_3=m^2/[(m+v)(m+v+1)],
    gamma=alpha_1 alpha_3, beta=m/(4m-2),
    delta_1=m^3/[(2m+v-1)(2m+v)(2m+v+1)],
    delta_3=m^3/[(2m+u-1)(2m+u)(2m+u+1)],
    epsilon=m^4/[(A+1)(A+2)(A+3)(A+4)].

Let a=A+1,b=A+2,c=A+3. The exact normalized quotient is

    B(A,w-1)/(N0 mu) =
        A L [A S_1+alpha_1(w-a)T_1][A S_3+alpha_3(w-a)T_3]
        + A^2 beta(w-a)G
        + A(w-a)(2w-b)(delta_1 E_1+delta_3 E_3)
        + epsilon(w-a)(2w-b)(3w-c)I.                        (1)

The first product groups all terms keeping the central cut. It is coefficientwise bounded below by the product using (A-a alpha_i)S_i+alpha_i w T_i for each bracket, since S_i>=T_i and A-a alpha_i>= (A-m)/(m+1)>0. Write a_i=A-a alpha_i. Its reserve is therefore at least

    A a_1 a_3 F + A(a_1 alpha_3+a_3 alpha_1)w D + A gamma w^2 D.     (2)

The middle inequality uses Y_1,Y_3>=D. Also F>=D by the same ordered root comparisons, and G>=E_1,E_3>=I (replace each appropriate low tail by a high interval). All comparisons in this manuscript are coefficientwise.

## 2. Simultaneous linear and quadratic large-root comparisons

We have D>=G, with a much stronger degree-sensitive estimate. Indeed D has the shift 1..m-1 interval and the two tails m..m+u-1,m..m+v-1; G has shifts x..m-1,z..m-1,m..2m-2. The sorted shifts of D are no larger than the corresponding shifts of G. To prove this, count shifts <=h. For h<=m-1 the D count is h, and G count is (h-x+1)_+ +(h-z+1)_+ <=h because if both terms are positive their sum is 2h-x-z+2<=h (x+z>=4m/3>=m+1 for m>=40). At h>=m the D count increases by at least the G count until D saturates, after which G never exceeds its total n. This proves ordered pairing and in particular D>=G. For the first p=24 positions, D's shifts are 1,...,24, while G's shifts are >=2m/3, so D's roots r_i=A/i-1 and G's roots s_i satisfy 0<=s_i<=3 (A<=8m/3). All remaining roots of D dominate their partners.

Set h(A)=3^24/product_{i=1}^{24}r_i. Then

    G <= (h(A)+29w/(100A)) D,                             (3)
    G <= (h(A)+8h(A)w+w^2/(5A^2)) D,                      (4)
    A^2 h(A)<1/1000.

These follow from 48 exact small-degree comparisons. Let R_j be the coefficient of w^j in product_i(w+r_i). For the constant coefficient in either comparison, h(A)R_0=3^24 bounds the coarse constant. For (3), it suffices that (29/(100A))R_(j-1)>=binom(24,j)3^(24-j) for 1<=j<=24. For (4), the linear term is paid by 8h(A)R_0=24*3^23, and it suffices that R_(j-2)/(5A^2)>=binom(24,j)3^(24-j) for 2<=j<=24. All these inequalities hold at A=78 by exact integer coefficient comparison: multiply the fine polynomial by 24! to get product_{i=1}^{24}((78-i)+i w). After dividing by the indicated A powers the fine coefficient expressions increase for A>=78, since each normalized root 1/i-1/A increases and the remaining A power is A^(24-j)>=1. Also A^2 h(A) decreases (use product_i(A/i-1)=A^24 product_i(1/i-1/A)), and the base comparison is <1/1000. Thus the finite integer comparisons prove the whole parameter tail. Multiplying by the remaining paired factors proves (3),(4) for the full words.

## 3. Absorbing the central-merge kernels

Expand the last three terms of (1). The constant contribution is at least -K_0 G, where K_0=A^2 a beta+abc epsilon. The positive triple constants are dropped, I<=G. At m>=40, A>=78,

    beta<=40/158<127/500, epsilon<=(40/79)^4<33/500,
    K_0/A^3 <= (79/78)(127/500)+(81/78)^3(33/500)<17/50.

The linear contribution (after multiplying by w) is at least -K_1 w G with K_1=max(0,A(2a+b)(delta_1+delta_3)-A^2 beta), by E_1,E_3<=G and dropping the positive uncut linear term. We have delta_i<=40^3/(79*80*81)<63/500 and beta>=1/4, so

    K_1/A^2 <= max(0,(3+4/78)(126/500)-1/4)<13/25.

The quadratic contribution is bounded below by - (21/100) A gamma w^2 D. Indeed the exact kernel is w^2[2A(delta_1 E_1+delta_3 E_3)-(6a+3b+2c)epsilon I]. Since E_1,E_3>=I and delta_i>=2 epsilon (the ratio is at least (A+4)/m>=2 by comparing the first three denominator factors), its negative part is at most w^2 (3A+18) epsilon I. As I<=G<=D, it suffices to bound epsilon/gamma. Put S=2m+u+v>=80. By AM-GM,

    epsilon/gamma = (m+u)_2 (m+v)_2 / [(S-1) S (S+1) (S+2)]
      <= S(S+2)/[16(S-1)(S+1)] <=80*82/(16*79*81)<129/2000.

The last rational function decreases for S>=80 (cross-multiply or differentiate). Hence (3+18/78)(129/2000)<21/100 as required. The cubic contribution is 6epsilon w^3 I, positive.

Use (4) to absorb -K_0 G, and (3) to absorb -K_1 w G. This spends at most K_0 h(A) of the constant reserve, 8K_0 h(A)+K_1 h(A) of the linear reserve, and K_0/(5A^2)+29K_1/(100A) of the quadratic reserve. By a_i>9/10, alpha_i>= (9/16)/(1+3/160)>27/50, h(A)<1/(1000A^2), and the previous exact bounds, all margins are positive:

    (9/10)^2-(17/50)/1000 >4/5,
    2(9/10)(27/50)-8(17/50)/1000-(13/25)/(1000*78)>9/10,
    (79/100)(27/50)^2-(17/50)/5-(13/25)(29/100)>1/100.

Combining these with (2) proves the uniform reserve

    B(A,w-1)/(N0 mu) >= (4/5) A F + (9/10) A w D
                        + (1/100) A w^2 D + 6epsilon w^3 I.        (5)

Thus even the maximally overlapping outer pairs have positive endpoint coefficients. No separate normalized donor budget is assumed.

## 4. Unscaled integer lift on the infinite tail

Use the elementary Euclidean carry conductor proved in [A61 complete middle-overlap theorem](dense-four-complete-agent61.md): for an integral homogeneous degree-d polynomial, non-top coefficients f_j>=d(A-1) and top f_d>=0 in the endpoint basis suffice for the integer monoid, with shifts {0,1,A}. The roots of F are >=1 because its shifts are <=m-1 and A>=2m-2. Thus (5), using monicity of D, gives f_j>=(N0 mu)/(100 A^(d-1)) for every j<d and f_d>=0.

The multinomial lower bound is N0>=256^m/(4m+1)^3. Also (m-1)!>=m^(m-1)/3^m, and the u+v remaining shifts in mu are >=2m/3. With A<=8m/3 and d-1=m+u+v+1,

    N0 mu/(100 A^(d-1))
      >= (3/800) * 32^m * 4^(-u-v)/(m^2(4m+1)^3)
      >= (3/800) * 10^m/(m^2(4m+1)^3),

since u+v<=2m/3 and 4^(2/3)<3, 32/3>10. We have d(A-1)<=12m^2, so the conductor follows from 10^m>=3200*m^4(4m+1)^3. This holds at m=40 and persists by the ratio bound ((m+1)/m)^7<= (41/40)^7<10. No intermediate mass search is needed. This proves the theorem for all m>=40.

## 5. Exact small cases and sharp cap exception

For 3<=m<40, ceil(2m/3)<=x<=z<=m, the [exact checker](../sims/DenseOuterPairs61.py) forms the integral quotient directly from all eight cut terms and applies signed Euclidean carry at A=4m-x-z-2. All 1467 cases pass, and reflection proves the reversed cases. Two independent literal determinant evaluations per case cross-check reconstruction. The checker also verifies the analytic reserve's weaker endpoint lower bounds on 12 parameter samples (996 endpoint coefficients).

The exceptional m=2,x=z=2 diagram has eight cells and cap A=2 fails: the quotient's endpoint polynomial at t=2,s=w-1 has coefficients [0,-672,1792,448,672]. The actual common word H_2^3, however, must be reattached to justify nonmembership of the *full* polynomial: at this substitution H_2=1+w has constant 1; since the quotient's constant is zero and its linear coefficient is -672, multiplying by (1+w)^3 and the factor t=2 retains a strictly negative linear endpoint coefficient -1344. Every permitted shift word at cap 2 has nonnegative endpoint coefficients, so even real nonmembership follows. At cap 3 the same exact quotient has a nonnegative integer carry; the checker also verifies two independent literal evaluations. Thus the sharp cap is 3, not 2. This is not a new original conjecture counterexample count.

[DenseOuterPairs61.lean](../sims/DenseOuterPairs61.lean) checks four declarations, including all 48 exact root comparisons using integer coefficient vectors (only propext), all rational kernel/reserve inequalities and the mass tail base/ratio (standard axioms only). Lean 4.36.0-rc2 accepted them. The full determinant and coefficientwise argument are analytic rather than fully formalized. Together with the finite certificates, this proves all stated cases. Reattach the common positive word and the initial t.

## Scope and next decision

This proves both outer overlaps at least 2m/3, including fully aligned outer pairs. The later [half-density theorem](transition-outer-pairs-agent61.md) extends the same central-cut method to both overlaps at least m/2, and the [mixed-sector closure](mixed-outer-pairs-agent61.md), together with the moderate theorem, completes every equal-four-row overlap pair (x,1,z) with the stated small exception. General central overlap greater than one, unequal rows, non-Hessenberg triples, and larger row counts remain open. The simultaneous degree-sensitive root comparison is reusable for other cut patterns.
