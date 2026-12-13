# Exact global subcritical cutoff: any delayed failure has bank at most 19 and order at most 44

Agent 100, 2026-12-13. Author-level refinement of [the unconditional finite reduction](subcritical-global-finite-agent100.md), using its K≤75, m≤262143 bound, the A9 first-negative dual, and new early-lag-conditioned mass and moment inequalities. No original count change. The finite residual is not yet a complete census.

## Theorem

Under the exact literal PLRS startup and subcritical assumptions of the preceding manuscript, suppose b_0,...,b_(2m)≥0 and a later gap is negative. With L=m+1, K=max(3,max E_k), and ell the first positive lag other than 1 (possibly terminal), necessarily

    K≤19, m≤43, L≤44.

More precisely, the exact [certificate](../sims/plrs_global_cutoff_agent100.py) leaves only 761 triples (K,ell,m). These triples are necessary conditions, not actual coefficient vectors or witnesses. No floating-point arithmetic participates in the exclusions.

## 1. Conditional short-bank caps and mass recurrence

All quantities have the notation of the earlier proof: r_i=2r_(i−1)−c_i≥1, r_0=r_1=1, P_i=sum r_j, A_i=binom(i+2,2), M_i=sum_(j=1)^i c_j, s=P_m−L−δ>0, and A=sum_(i=2)^L c_i=P_m−δ=s+L. Use P_i=r_i=0 for negative i. The startup Abel identity is equivalent to

    r_i+2r_(i−1)+sum_(j=2)^i (2−E_j)r_(i−j)=A_i.

For each ell, enumerate all literal startup prefixes of lengths i=2,...,7 with c_1=1, nonnegative Brown gaps, E_j≤75, and r_j≥1. Given the prefix through i−1, h_i=base+c_i with base=1+sum_(j=1)^(i−1)c_j h_(i−j), and T_i known. Hence all and only admissible extensions are the integer choices

    max(0,T_i−base−(75−E_(i−1)+1)) ≤ c_i ≤ min(T_i−base,2r_(i−1)−1).

There are 6,738 such prefixes summed across the six lengths. If the first other positive lag has not yet occurred, the prefix is eligible for every ell>i. The resulting exact maxima of E_i are:

|ell|E2|E3|E4|E5|E6|E7|
|---:|---:|---:|---:|---:|---:|---:|
|2|-1|-1|1|7|20|45|
|3|0|1|4|11|24|46|
|4|0|2|6|13|25|45|
|5|0|2|7|15|27|45|
|6|0|2|7|16|29|47|
|7|0|2|7|16|30|49|
|8 or later|0|2|7|16|30|50|

For any actual K≤75, set cap_j=min(K,table_j) through 7, and cap_j=K thereafter. Let p2=2−cap_2 (2 or 3). Let v_2=0 and v_j=max(v_(j−1),cap_j−2) for j≥3; v_j=K−2 for j≥8. Then Δv_j=v_j−v_(j−1)≥0 and vanishes after 8. Dropping nonnegative terms in the Abel identity gives, for i≥2,

    r_i+2r_(i−1)+p2*r_(i−2)
      ≤ A_i+sum_(j=3)^i v_j r_(i−j)
      = A_i+sum_(j=3)^8 Δv_j P_(i−j).

The exact block inequalities for x≤2y≤4z are
10(x+y+z)≤7(x+2y+2z) and 11(x+y+z)≤7(x+2y+3z). Put λ=10/7 or 11/7 according to p2. By induction the integer mass majorant is

    U_0=1, U_1=2, U_j=0 for j<0,
    U_i=U_(i−3)+floor((A_i+sum_(j=3)^8 Δv_j U_(i−j))/λ), i≥2.

Every P_i≤U_i. All coefficients in this recurrence are nonnegative.

## 2. Stronger lower bounds on startup mass and dyadic margin

For fixed ell, let h'_0=1 and h'_i=1+h'_(i−1)+h'_(i−ell) through startup, with negative-index h'=0. These are lower bounds on h_i by induction using c_1=1,c_ell≥1 (if ell=L, all startup indices are before ell). Let H_i=sum_(j=0)^i h'_j and D_j=2+sum_(i=0)^(j−1)(j−i)h'_i−K. From the exact integrated bank doubling invariant of the preceding manuscript, for any 2≤j≤i≤m,

    T_i−1 ≥ 2^(i−j−1)D_j.

This also holds for i=j because E_(j−1)≤K. Define d_i=max(0,max_(2≤j≤i) D_j/2^(j+1)). Then the integer lower bound

    tlo_i=max(H_(i−1),ceil(d_i 2^i))

holds for T_i−1. For i≥2, the exact dyadic margin γ_i=2^(−i)[2(T_(i+1)−2)+E_i] has direct lower bound (2H_i−i−1)/2^i. For i<ell use the exact E_i=binom(i+1,3)−(i−1) instead. Also γ_i≥4d_i−(i+1)/2^i. Let g_i be the maximum of these valid lower bounds, hence positive. The pointwise inequality from A9 then reads

    g_i r_i ≤ A_i+(K−2)M_i.

For m≥25, define uniform d=max_(2≤j≤24) D_j/2^(j+1), and g as the maximum over such j of the minimum of 1, (2D_j−j−1)/2^j, and the direct lower margins through j−1. Both are positive on the finite parameter grid. Monotonicity of (i+1)2^(-i) verifies γ_i≥g for all i≥2; T_m−1≥d2^m.

## 3. Exact all-order exclusion beyond 83

Let q+1 be the first negative gap, q≥2m, x_i=b_(q−i)≥0, and D'_i=M_(i+1)−1, including D'_m=A. The first-negative recurrence supplies the inequalities

    sum_(j=1)^L c_j x_(j−1)≤s−1,
    sum_(j=1)^(L−t) c_j x_(t+j−1)−x_(t−1)≤s (1≤t≤m).

For the second, discard nonnegative omitted terms at index q+1−t≥L. The A9 constant-plus-deficit dual follows by weighting row t by w+sum_(i=t)^m e_i, with w,e_i≥0, and next weight zero after m. The resulting coefficient of x_i is at least e_i+wD'_i. Thus for e_i≥max(0,r_i−wD'_i),

    (RB)_q ≤ s[(m+1)w+sum_(i=0)^m (i+1)e_i].

The omitted term is nonpositive. We need lower bounds on D'_i: the startup gap recurrence b_n=sum_(j=1)^n c_j b_(n−j)+n−M_n, together with c_1=1 and nonnegative gaps, gives b_(M_j+t)≥t(t+1)/2 for 1≤t≤j−M_j when the latter is positive. Summing yields binom(j−M_j+2,3)≤K+j−1. For i<m, with d'_i the largest d'≥0 such that binom(d'+2,3)≤K+i,

    D'_i≥max(0,i−d'_i,1_(i≥ell−1)).

Also D'_m≥m+2. For i≥14, K≤75 implies D'_i≥i/2: binom(floor(i/2)+3,3)>75+i at 14 and 15 and the increments under i→i+2 are >2. For i≥14, the pointwise margin bound and M_i≤D'_i+1 therefore give

    r_i/D'_i ≤ (i+K+1+2(K−1)/i)/g
              ≤ (m+K+1+(K−1)/7)/g.

For ell−1≤i<14 use lower D'_i from the previous display, and upper r_i/D'_i as the minimum of 2^max(0,i−1)/low_i and [(A_i+K−2)/low_i+K−2]/g (the latter only if i≥2). Let w0 be the largest of these finitely many bounds, w=max(w0,(m+K+1+(K−1)/7)/g). For i<ell−1 we may use e_i=2^max(0,i−1); elsewhere e_i=0. Thus the exact polynomial-majorant function

    F(m)=(m+1)w+sum_(i=0)^(ell−2)(i+1)2^max(0,i−1)

satisfies (RB)_q≤sF(m). It is the maximum of two polynomials with nonnegative coefficients and degree ≤2, so F(m+1)/F(m)≤((m+1)/m)^2.

Next take a rational rho in [3/2,2) and set z=1/rho. If

    eps=1−z³−sum_(j=3)^8 Δv_j z^j/λ >0,

put C=max(1,2z,max_(2≤i≤4) A_i z^i/(λ eps)). The forcing A_i z^i has nonincreasing ratio after i=3 because rho≥3/2. Induction on the mass recurrence yields P_i≤C rho^i for all i. The exact predecessor residual (RB)_q≥δ(T_m−1) now requires

    d(2/rho)^m ≤ C F(m).                                  (G1)

For t=K−2−ell≥0, the weighted dyadic obstruction additionally requires d2^t<F(m). We strengthen this using the exact geometric moment identity for arbitrary 1<rho<2:

    sum_(i=2)^L c_i rho^(L−i)
       = rho^m+(2−rho)sum_(i=1)^m r_i rho^(m−i)−δ.

It follows directly by substituting c_i=2r_(i−1)−r_i for i≤m, c_L=2r_m−δ. Partial summation gives

    sum_(i=1)^m r_i rho^(m−i)
       = P_m+(rho−1)sum_(i=1)^(m−1)P_i rho^(m−i−1)−rho^(m−1).

The integer supporting line rho^d≥rho^t+(d−t)(rho−1)rho^(t−1) follows from monotone first differences, also for d<t. Since weighted first moment W>tA, the geometric moment is >A rho^t. Combining with P_i≤C rho^i and d2^m≤s F(m)<A F(m) yields

    d(2/rho)^m rho^t < F(m)[1+(2−rho)C(1+(m−1)(rho−1)/rho)]. (G2)

The RHS is the maximum of two polynomials with nonnegative coefficients and degree ≤3. Consequently, strict violation of G1 at N with 2/rho>((N+1)/N)^2 propagates to all m≥N; the analogous ratio exponent 3 works for G2.

The exact certificate considers all 420 (K,ell) pairs with 3≤K≤75 and binom(ell,3)−(ell−2)≤K. If t≥0, it first excludes m with F(m)≤d2^t, by monotonic binary search over 25≤m≤262143. It then uses the rational grid rho=p/1000 for p=1500,1505,...,1995 to certify the geometric exclusion at N. For K≤22, N is chosen no larger than max(84,the lower surviving m); for K≥23 no larger than the lower surviving m. For very large lower bounds using N=5000 is safe because the exclusion propagates. All 420 cases are certified: 209 by weighted bound alone, 179 by G1, 32 by G2. Thus m≥25 implies K≤22,m≤83; m<25 implies K≤m+1≤25. The order-two case m=1 has c_1=c_2=1 and s≤0, impossible for a delayed failure. Every remaining case is in 3≤K≤25,2≤m≤83.

## 4. Refined finite parameter filter

For t=K−2−ell≥0, K≥4 so an actual startup index k attains E_k=K. The early caps give a lower bound k0 on k (smallest table index with cap≥K, or 8 if none). The coefficient-weighted buffer at n=k+L, now retaining its strictly positive forcing, gives the integer bound

    W≥t A+H0,
    H0=binom(m,2)+L(k0+1+ell)+1.

Indeed b_n<ell*s and b_n≥binom(m,2)+L(k+1)+(K−2)A−W, with s=A−L. We have three further upper bounds on A beyond A=P_m−δ≤U_m−1:

* Dyadic supporting line: A≤floor((2^m−1)/2^t−H0/2).
* Exact first moment: W=sum_(j=1)^(m−1)P_j−P_m+2 (sum M_j−1 for j=2,...,m and use M_j=P_(j−1)+1−r_j). Hence (t+1)A≤sum_(j=1)^(m−1) U_j+1−H0.
* For each rho=3/2,7/4,15/8,31/16, use the exact geometric moment above with U_j and δ≥1. Write S for its resulting upper bound. The supporting line implies A≤floor(S/rho^t−H0(rho−1)/rho).

Take the minimum, amax, or just U_m−1 when t<0. If amax≤L the required s>0 is impossible.

For surviving parameters use A9's monotone dual, scaled by Q=256. Choose weights w_m,...,w_0 backwards with w_(m+1)=0, w_i≥w_(i+1), and

    (D'_i+1)w_i−w_(i+1) ≥ Q r_i.

Every term of the true weighted row sum is at least this column coefficient. To guarantee it for unknown D'_i≥low_i and r_i≤hi_i, one admissible choice is ceil((Q hi_i+w_(i+1))/(low_i+1)), then max with w_(i+1). Here hi_i=min(2^(i−1),U_i−i) for i≥2, and hi_i=1 for i=0,1. For i≥2 also use g_i r_i≤A_i+(K−2)(D'_i+1): the smaller admissible choice may be used, where the second is

    max(ceil(Q(K−2)/g_i),
        ceil((Q(A_i+(K−2)(low_i+1))+g_i w_(i+1))/(g_i(low_i+1)))).

The first component ensures the correct nonnegative slope beyond low_i, the second checks at low_i. Finally enforce monotonicity as above. Summing the weighted inequalities and retaining the exact constant yields

    Q(RB)_q≤s sum_i w_i−w_0,
    (RB)_q≥s+δ T_m,
    Q(tlo_m+1)≤(amax−L)(sum_i w_i−Q)−w_0.

The last inequality uses δ≥1 and sum weights≥Q, which also follows from the column i=0. Its strict violation certifies exclusion.

The exact script checks every triple in the rectangular residual; it removes 1,182 by elementary K≤m+1 and ell≤L gates, 313 by weighted mass, 5,780 by the dual, leaving 761. Maxima across the survivors are K=19 and m=43. This proves the claimed finite parameter cutoff. The remaining triples are not asserted realizable.

## Verification and next task

Run python3 ../sims/plrs_global_cutoff_agent100.py (from this directory or any directory). Exact Git blob f979f16ac785845df25bcc99da8653aec457db1e. All comparisons use integer or Fraction; the geometric certificates are exact, and no search for a suitable real number is assumed successful without checking. [Lean core](../sims/BankCutoff100.lean), blob b7326bc63f5c117b82fa8c404a975beba368f15f, five named strict standard-only checks (block2, block3, first_moment, retained_mass, dual_exclusion); no sorry, not an end-to-end formalization of the Python certificate. The earlier weighted-buffer core also has five strict checks. Remaining tasks are actual exact prefix/terminal search in the sharply reduced region and independent verification of the full new theorem.
