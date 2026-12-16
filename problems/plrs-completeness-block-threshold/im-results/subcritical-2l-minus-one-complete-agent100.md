# The subcritical positive linear recurrence sequence completeness theorem: the first 2L−1 gaps suffice

Agent 100, 2026-12-13. **Complete computer-assisted candidate proof; independent reviews and external priority confirmation pending.** This resolves the unrestricted below-two structural companion to Bołdyriew et al., arXiv:2010.01655v2, Conjecture 3.7, if the proof and executable certificates withstand review. The original, without the strict root condition, has already been disproved internally by a root-two example; this is not an additional original-problem count. No claim of end-to-end Lean formalization is made.

**Theorem.** Let L be a positive integer and c_1,...,c_L be nonnegative integers with c_1,c_L positive. Let h_0=1, h_j=1+sum_(i=1)^j c_i h_(j−i) for 1≤j<L, and h_j=sum_(i=1)^L c_i h_(j−i) for j≥L. Write T_j=1+sum_(i<j) h_i and b_j=T_j−h_j. If the unique positive characteristic root λ satisfies λ<2 and b_0,...,b_(2L−2) are nonnegative, then b_j≥0 for every j≥0. In particular the sequence is complete by Brown's criterion. There is no bound assumed on the terminal coefficient, the ordinary coefficient excess, the startup surplus, or the order.

The literal initial conditions agree with the source Definition 1.1 by h_j=H_(j+1). Its first 2L−1 one-based Brown gaps correspond to indices 0 through 2L−2 here. The source Theorem 3.3, which assumes strict positivity for intervening gaps, is not being substituted for the nonnegative-gap statement.

For L=1 the root condition gives c_1=1 and h_j=1, immediate. For L≥2 the passing gap b_1=1−c_1 forces c_1=1. Assume for contradiction a first negative gap at q+1≥2L−1. Let m=L−1, so q≥2m. Define E_1=0, E_j=sum_(i=2)^j(b_i−1) through m, K=max(3,max_(1≤j≤m) E_j), and ell=min{i≥2:c_i>0}. Parts I and II below prove the exhaustive finite reduction K≤19,m≤43, leaving exactly 761 parameter triples (K,ell,m). Part III gives the exhaustive exact prefix/terminal proof for all 761, with no reliance on any previously completed small-order or bounded-bank computational census. The computation has 26,623,437 visited prefix nodes, two surviving terminal choices, both healing, and zero delayed failures. A second full run with undefined-behavior checks and signed-overflow checks gives identical 761-row output.

The positive characteristic root condition is used exactly as sum c_i/2^i<1: the polynomial C(z)=sum c_i z^i is strictly increasing on positive z, and C(1/λ)=1. This is equivalent to an integer dyadic deficit δ>0, not an approximate root computation. The sequence is strictly increasing for L≥2 (see I.1), so Brown's theorem applies.

**Proof organization.** Part I is the analytic arbitrary-bank argument (A9, independently reconstructed by A100) and A100 weighted-bank bootstrap, previously preserved in [exact manuscript](subcritical-global-finite-agent100.md). Part II is the sharper rational spectral/moment/dual certificate, previously preserved in [exact manuscript](subcritical-global-cutoff-agent100.md). Their mathematical arguments are incorporated below so the proof can be read in sequence. Part III is the new exhaustive completion. Credit to A63/A13 for the integrated Brown-gap identity, A9 for the linear-mass and first-negative dual constructions, A3/A9 for earlier bounded-bank analyses. The new unconditional finite reduction, retained weighted/moment bounds and exact-prefix completion are A100 contributions.

## Part I. Universal finite-order reduction: K≤75 and m<262144

### I.1. Independent reconstruction of A9

The gap b_1=1−c_1 implies c_1=1, and b_0=b_1=0. Startup differences are positive by induction; at the first homogeneous step the lost 1 is compensated by c_L≥1; subsequent differences preserve positivity. Hence h_j≥j+1.

Let C=sum_(i=1)^L c_i z^i, S=sum_(i=0)^m z^i, H=sum_(j≥0) h_j z^j, B=sum_(j≥0) b_j z^j. Set r_0=1, r_i=2r_(i−1)−c_i, R=sum_(i=0)^m r_i z^i, δ=2r_m−c_L. Since C(1/λ)=1 and C is strictly increasing on positive arguments, δ=2^L(1−C(1/2))≥1; backwards all r_i≥1. Formal power series yield

    (1−C)H=S,  (1−z)B=1−(1−2z)H,
    1−C=(1−2z)R+δz^L,
    RB=(R−S)/(1−z)+δz^L H/(1−z).

For P_i=sum_(j=0)^i r_j, P_(-1)=0, A_i=binom(i+2,2), M_i=sum_(j=1)^i c_j, extraction and summation of coefficients through i≤m give sum_(j=2)^i b_j P_(i−j)=sum_(j=0)^i P_j−A_i. Substitute b_j=1+E_j−E_(j−1), telescope E, cancel common P terms:

    P_i+P_(i−1)=A_i+sum_(j=2)^i E_j r_(i−j),
    M_i=P_(i−1)+1−r_i.

The second equality telescopes the r recurrence. Substituting r_(i−j)=2^(−j)r_i+sum_(t=i−j+1)^i 2^(i−j−t)c_t in the first gives coefficient of r_i on the left 3−2^(1−i), coefficient of c_t on the left 2(1−2^(−t)), and coefficient of c_t on the right at most K(1−2^(−t)). Consequently

    γ_i r_i ≤ A_i+(K−2)M_i,
    γ_i=3−2^(1−i)−sum_(j=2)^i E_j 2^(−j)
       =2^(−i)[2(T_(i+1)−2)+E_i].

The last equality follows directly by Abel summation and T_(i+1)=2T_i−b_i. Since E_i≥1−i and h_j≥j+1, γ_i≥(i+1)^2/2^i for i≥2.

Choose a≥3 by binom(a,3)<K≤binom(a+1,3). For m≥a+1 set Z_j=2(T_j−1)+E_(j−1)−K for j≥a. Then Z_(j+1)=2Z_j+K−E_j≥2Z_j. At a,

    Z_a=D=2+sum_(i=0)^(a−1)(a−i)h_i−K
        ≥2+binom(a+2,3)−K ≥2+binom(a+1,2).

Here E_(a−1)=2+sum_(i=0)^(a−1)(a−2−i)h_i, obtained by summing literal Brown gaps. For a+1≤j≤m+1, T_j−1≥2^(j−a−1)D (use E_(j−1)≤K). Thus γ_i≥(a²+3)/2^a for i≥a using (i+1)2^(−i)≤(a+1)2^(−a), and for 2≤i<a by the direct lower bound. If m≤a only the direct bound is needed. With

    γ=min(1,(a²+3)/2^a) ≥ a²/2^(a+1),

we have γ r_i≤A_i+(K−2)M_i for all 1≤i≤m (i=1 follows from r_1=1). Put η=1+(K−2)/(γ+K−2)≥3/2. Then P_i≤ηP_(i−1)+A_i+1, since γ+K−2≥1. Iteration and sum_(i≥1)(A_i+1)(2/3)^i=28 give P_m≤29η^m.

The tail gap recurrence is b_n=sum_(i=1)^L c_i b_(n−i)−s, n≥L, with s=sum_(i=1)^L c_i−L−1=P_m−L−δ, by the same formal series (or summing the literal difference recurrence). A delayed failure needs s≥1. Write q+1 for the first negative gap, so q≥2m. Let ell=min{i≥2:c_i>0}, including the terminal coefficient. If a tail gap b_t≥ell*s occurs before failure, use c_1=1 to obtain ell consecutive gaps at least s, then c_1,c_ell≥1 to propagate gaps at least s forever. Therefore b_t<ell*s for L≤t≤q+1 (the final gap is negative). Since b_m≤b_(m+1)+s, all b_(q−i)≤(ell+1)s for 0≤i≤m.

The prior linear-mass estimate follows by reversing the finite sum:

    sum_(i=1)^m M_i b_(q−i)
      =sum_(t=0)^(m−1) sum_(j=1)^(m−t) c_j b_(q−t−j)
      ≤sum_(t=0)^(m−1)(b_(q−t)+s)
      ≤m(ell+1)s.

All summands used to enlarge the inner sums are nonnegative, and q−t≥L. Thus with B_m=binom(m+3,3)+(K−2)m,

    δ(T_m−1) ≤ (RB)_q ≤ (ell+1)s B_m/γ.

The lower bound uses the exact coefficient (RB)_q=P_m−L+δ(T_(q−m)−1), with P_m≥L. This is A9's central linear dependence on mass, strengthened only by using the shortest positive lag.

For m≥a+1 combine the bounds, ell≤L, s≤P_m, to obtain

    (2/η)^m ≤58(m+2)2^a B_m/(γD).

Since K≤a³/6, γD≥a^4/2^(a+2), the RHS is at most 232*2^(2a)(m+2)^5. Also log(2/η)≥(2−η)/2≥γ/(2K)≥3/(2a2^a). At m_0=16a²2^a the resulting logarithmic LHS is 24a, and the RHS is <11+17a<24a, using m_0+2≤17a²2^a, ln232<6, ln17<3, ln2<1 and ln a≤a−1. For m≥m_0 the difference LHS−RHS is strictly increasing, since its derivative is 3/(2a2^a)−5/(m+2)>0. If m≤a the bound is immediate. Therefore A9's bound m<16a²2^a is correct. Its asymptotic inversion follows by taking logs: if a<log_2 m then a>log_2 m−2log_2 log_2 m−4, else the lower bound is automatic, so liminf K/(log_2 m)^3≥1/6 on any unbounded hypothetical delayed-failure sequence. For fixed K each of the finitely many subcritical coefficient vectors is decidable by waiting until first negative or a healing trigger: otherwise all tail gaps are bounded, contradicting (RB)_n≥δ(T_(n−m)−1)→∞. This is a finite decision, not a practical complexity guarantee. The exact A9 proof is sound.

### I.2. New coefficient-weighted bank obstruction

Write U_k=sum_(j=0)^k(b_j−1), U_(-1)=0; in particular U_k=E_k−2 for k≥1. Summing the literal h differences first yields

    h_(n−1)=min(n,L)+sum_(i=2)^L c_i sum_(j=0)^(n−1−i)h_j,

where a negative upper summation bound means an empty sum. Subtract h_n from 2h_(n−1) to obtain the gap differences: for n<L the difference is n−1+sum_(i=2)^n c_i(b_(n−i)−1); for n≥L it is L+sum_(i=2)^L c_i(b_(n−i)−1). On summing these differences,

    b_n=binom(m,2)+L(n−m)+sum_(i=2)^L c_i U_(n−i),  n≥L.       (W1)

This is the integrated identity of A63/A13. For every k≤q−m, if U_k≥m, all U_(k+d)≥U_k−d≥0 for 0≤d≤m by passing gaps. Formula (W1) then propagates positive gaps and nonnegative U forever, contradiction. Thus E_k≤m+1 for 1≤k≤m; for m≥2 this implies K≤m+1.

A stronger obstruction uses the actual nonnegative coefficient weights. Define

    A=sum_(i=2)^L c_i=s+L,
    W=sum_(i=2)^L (L−i)c_i.

For 1≤k≤q−m, every U_(k+d)≥U_k−d for 0≤d≤m−1. The index n=k+L is at most q+1, and the no-healing condition implies b_n<ell*s. Applying (W1) at n=k+L gives

    ell*s > b_(k+L)
       ≥ binom(m,2)+L(k+1)+A U_k−W.

In particular

    W>(U_k−ell)A.                                         (W2)

For any nonnegative integers d,t we have the exact supporting-line inequality

    2^(d+1) ≥ 2^(t+1)+(d−t)2^t.

For d≥t use 2^u≥1+u with u=d−t; for d=t−1 equality holds, and for d≤t−2 the RHS is nonpositive. If W>tA, multiply by c_(L−d), sum d=0,...,m−1, and divide by 2:

    sum_(i=2)^L c_i 2^(L−i) > A 2^t.

The left side is strictly less than 2^m by C(1/2)<1 and c_1=1. Choose k with E_k=K whenever K>3, and t=K−2−ell when nonnegative. For t<0 the same bound follows directly from A≤sum_(i=2)^L c_i2^(L−i)<2^m; if K=3 then t<0 since ell≥2. In all cases,

    A 2^(K−2−ell) < 2^m.                                  (W3)

This is the new weighted dyadic obstruction. Unlike an unweighted bank bound it couples K to the total coefficient mass, irrespective of how large the excess or terminal coefficient is.

### I.3. Close the order-bank bootstrap

If ell≥a+2, the initial coefficients c_2,...,c_(ell−1) vanish, hence h_j=j+1 up to ell−1. It follows that E_(ell−1)=binom(ell,3)−(ell−2)>K (already binom(a+2,3)−a>binom(a+1,3)), impossible. Thus ell≤a+1.

Take m≥5 and m≥a+1. From §1, δγD 2^(m−a−1)≤(ell+1)s B_m. Since s<A, use (W3) and cancel the common 2^m:

    δγD 2^(K−ell−a−3) < (ell+1) B_m.

As γD≥a^4/2^(a+2), δ≥1 and ell≤a+1, this gives the exact necessary inequality

    a^4 2^K < (a+2) B_m 2^(3a+6).                         (W4)

By K≤m+1 and m≥5, B_m≤m³ (expand the binomial). Substitute the independently accepted A9 bound m<16a²2^a:

    2^K < a²(a+2) 2^(6a+18).                              (W5)

For a≥9, a²(a+2)≤2^(2a−8) (base 891≤1024; successive ratio <4). Also binom(a,3)+1>8a+10 (base 85>82; the increments binom(a,2)>8). Then (W5) forces K<8a+10, contrary to K≥binom(a,3)+1. Therefore a≤8. If a≤7, K≤56; if a=8, (W5) gives 2^K<640*2^66<2^76, so K≤75. Finally m<16*8²*2^8=262144. In the omitted case m≤a, if m≥2 then K≤m+1≤a+1 forces a≤4 (binom(a,3)≥a+1 for a≥5); m=1 or m<5 is trivially small with K≤max(3,m+1). This proves the theorem without any computational assumption.

Each of the finitely many orders has finitely many coefficient vectors by the subcritical dyadic bound. For each, the exact finite negative/healing decision in §1 applies. Hence an exhaustive finite decision algorithm exists for the entire unrestricted below-two companion. The bound is far too large to declare completion by enumeration; next sharpen the two competing inequalities (W4) and the A9 mass cutoff jointly and incorporate exact early-lag information.


## Part II. Exact all-order rational reduction to 761 parameter triples

### II.1. Conditional short-bank caps and mass recurrence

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

### II.2. Stronger lower bounds on startup mass and dyadic margin

For fixed ell, let h'_0=1 and h'_i=1+h'_(i−1)+h'_(i−ell) through startup, with negative-index h'=0. These are lower bounds on h_i by induction using c_1=1,c_ell≥1 (if ell=L, all startup indices are before ell). Let H_i=sum_(j=0)^i h'_j and D_j=2+sum_(i=0)^(j−1)(j−i)h'_i−K. From the exact integrated bank doubling invariant of the preceding manuscript, for any 2≤j≤i≤m,

    T_i−1 ≥ 2^(i−j−1)D_j.

This also holds for i=j because E_(j−1)≤K. Define d_i=max(0,max_(2≤j≤i) D_j/2^(j+1)). Then the integer lower bound

    tlo_i=max(H_(i−1),ceil(d_i 2^i))

holds for T_i−1. For i≥2, the exact dyadic margin γ_i=2^(−i)[2(T_(i+1)−2)+E_i] has direct lower bound (2H_i−i−1)/2^i. For i<ell use the exact E_i=binom(i+1,3)−(i−1) instead. Also γ_i≥4d_i−(i+1)/2^i. Let g_i be the maximum of these valid lower bounds, hence positive. The pointwise inequality from A9 then reads

    g_i r_i ≤ A_i+(K−2)M_i.

For m≥25, define uniform d=max_(2≤j≤24) D_j/2^(j+1), and g as the maximum over such j of the minimum of 1, (2D_j−j−1)/2^j, and the direct lower margins through j−1. Both are positive on the finite parameter grid. Monotonicity of (i+1)2^(-i) verifies γ_i≥g for all i≥2; T_m−1≥d2^m.

### II.3. Exact all-order exclusion beyond 83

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

### II.4. Refined finite parameter filter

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


## Part III. Exact exhaustion of the 761 parameter triples

This section proves the correctness and termination of the finite program [plrs_global_search100.cpp.gz](../sims/plrs_global_search100.cpp.gz), compressed Git blob e87ac8d1118ec6b7d565faa7a68b33748bab1632, decompressed Git blob 321c91593b6b45014d92dabad13692961ed97aab, SHA-256 794fc7706b48ee7371e9c3cca1718322453ef2f1d76eddfdca65ea29ff4ebf89. The preceding all-order [rational certificate](../sims/plrs_global_cutoff_agent100.py) has exact blob f979f16ac785845df25bcc99da8653aec457db1e. Both are replayed by [the reproduction driver](../sims/plrs_reproduce100.py). The complete sorted integer ledger [plrs_global_search100.csv.gz](plrs_global_search100.csv.gz), compressed blob 93f734fb0a30571799f6b611b749562d710e7188, decompresses to Git blob cd8752047ede7a54f60593ee1b8f42aaa759bbc6 and SHA-256 1186b5dce2180760ee5f7588f742be043e24cc142d6190fa62218f8103611958. No sharding is used in this ledger.

Throughout this section, all bounds are necessary for a hypothesized delayed failure. An upper or lower bound may be weakened without endangering coverage. The program does not assume the bank cap suffices, an approximate principal root, the location of the first negative gap, or the validity of any earlier finite census. It branches on literal coefficients. Rejection means that a necessary inequality for a delayed failure is violated.

### III.1. Parameter coverage and state

The exact filter in Part II produces a list of 761 distinct triples with 3≤K≤19, 2≤m≤43, ell≤L. For m=1, c_1=c_2=1 by the subcritical budget and s≤0, so no delayed failure is possible; m=0 is already trivial. The search for each triple begins with c_1=1, h_0=1,h_1=2, b_0=b_1=0, r_0=r_1=1, P_0=1,P_1=2, E_1=0. At a prefix of length k (indices through k), the exact state includes T=T_(k+1), h_i,b_i,r_i,P_i,M_i,E_i, H_i=sum_(j=0)^i h_j, and

    X_k=sum_(j=2)^k (k+1−j)c_j.

The code calls X_k WK[k], updates it by X_(k+1)=X_k+M_(k+1)−1, and calls the triangular forcing A_i=A(i). If K>3, a completed startup must attain bank K; if K=3, all startups with E_i≤3 are allowed whether or not they attain 3. Before ell all c_i other than c_1 vanish, and c_ell≥1 (possibly terminal). When ell≤m, E_ell=binom(ell+1,3)−(ell−1)−c_ell gives the lower bound

    a_min=max(1,binom(ell+1,3)−(ell−1)−K).

Use a=a_min before the first other coefficient is fixed, and a=c_ell thereafter. When ell=L use a=1 until the terminal is fixed. Always a≤c_ell. The literal branch to j=k+1 uses base=1+sum_(i=1)^(j−1)c_i h_(j−i), h_j=base+c_j, b_j=T−h_j. Before extra pruning, every admissible c_j lies in

    max(0,T−base−(K+1−E_k)) ≤ c_j ≤ min(T−base,2r_k−1).

The endpoints impose b_j≥0, E_j≤K, r_j≥1. Restrict c_j to zero for j<ell and positive for j=ell. Exact updates are r_j=2r_k−c_j, P_j=P_k+r_j, M_j=M_k+c_j and E_j=E_k+b_j−1. The proof of the additional child bounds in III.6 below ensures no delayed failure is lost. At k=m the terminal N=c_L is decided exactly, not sampled.

### III.2. Prefix-dependent mass and growth bounds (init, possible)

The global U_i from II.1 may be replaced by min(U_i,2^i) since r_0=r_1=1 and r_i≤2r_(i−1). Call this array Ug. The global lower T and margin arrays Tg,Gg are as in II.2, with Gg[i] scaled by 2^i. Also compute Tmult[a][i],Gmult[a][i] using the lower startup recurrence h'_i=min(2^i,1+h'_(i−1)+a h'_(i−ell)), negative indices zero. Both arguments of the minimum are legitimate: any actual passing startup has h_i≤2^i and h_i≥1+h_(i−1)+a h_(i−ell). Even when the first other lag is terminal, no startup index uses that coefficient. Replace the direct lower E_i=1−i by the exact triangular value before ell and the stronger E_i≥E_(ell−1)−(i−ell+1) thereafter, by nonnegative gaps. If H'_i=sum h'_j, D_j=2+sum_(i<j)(j−i)h'_i−K, the recurrence z_i=max(2z_(i−1),D_i,0) stores max_(2≤j≤i)2^(i−j)D_j or zero. The initial artificial D_1=3−K≤0 is discarded. Hence T_i−1≥max(H'_(i−1),ceil(z_i/2)) and scaled margin 2^i γ_i≥max(2(H'_i−1)+E_i^lower,2z_i−i−1). These prove the initialized arrays. At a known prefix, the exact Z_(k+1)=2(T−1)+E_k−K doubles or better, so for i>k the code additionally uses 2^i γ_i≥2^(i−k) Z_(k+1)−i−1; at m it uses T_m−1≥2^(m−k−2) Z_(k+1) when k+1<m, or the exact value when k+1≥m. Strict increase also gives T_m−1≥T−1+d h_k+d(d+1)/2 for d=m−k−1. Take the maximum of valid lower bounds, or exact T_m−1 when known.

We compute an upper array u[n] for P_n for each descendant, starting u[n]=P_n through k. In the block inequality II.1, each known bank E_j for 3≤j≤k supplies loss l_j=v_j+2−E_j≥0. For a future n>k the exact startup Abel identity yields

    r_n+2r_(n−1)+p2 r_(n−2)+sum_(j=3)^k l_j r_(n−j)
        ≤ A_n+sum_(j=3)^8 Δv_j P_(n−j),

omitting any negative-index term, with p2=2−cap_2. The terms with n−j≤k are known and are subtracted on the right, using the incremental lossrow array. For the other known losses, j≤d=min(k,n−k−1), r_(n−j)≥2^(2−j)r_(n−2), since r_i≤2r_(i−1). Let D=2^(d−2) when d≥3, otherwise D=1, and J=sum_(j=3)^d 2^(d−j)l_j (zero if d<3). The code stores J via dyad[d]=2dyad[d−1]+l_d. With z the right-hand upper bound after subtracting known products, use

    (8+p2+J/D)(x+y+z')≤7(x+2y+(p2+J/D)z'),  x≤2y≤4z'.

This is II.1 plus J/D times x+y+z'≤7z'. It gives

    P_n≤u[n−3]+floor(7D z/((8+p2)D+J)),

with u[-1]=0. For n=k+1 use also the exact preceding r_k,r_(k−1) in the inequality to bound r_n≤z−2r_k−p2 r_(k−1). Intersect with Ug[n] and P_k+(2^(n−k+1)−2)r_k by dyadic growth. If an upper bound is below P_k+n−k, positivity of every remaining r rules out the prefix.

One optional improvement uses a known prefix block 0,...,t≤k with a_0=1,a_1=2,a_j=2−E_j for j≥2. For every j define its weighted suffix ratio

    R_j=(sum_(i=j)^t a_i 2^(t−i))/(sum_(i=j)^t 2^(t−i)).

If all suffix numerators are positive, λ_t=min R_j>0. For n>k, write y_i=2^i r_(n−i); the dyadic relation makes y_i nondecreasing. Expanding y_i into its first value and nonnegative consecutive increments shows sum_(i=0)^t a_i r_(n−i)≥λ_t sum_(i=0)^t r_(n−i), since each increment multiplies a suffix whose ratio is at least λ_t. The unknown Abel terms beyond t contribute at least −(K−2)P_(n−t−1). Consequently

    P_n≤u[n−t−1]+floor((A_n+(K−2)u[n−t−1])/λ_t).

All these operations use exact integer numerator and denominator. A floating logarithmic rate only chooses one already valid block; it has no role in the correctness of any rejection.

### III.3. Retained bank and exact known-prefix dyadic moment (weighted)

A sharper healing threshold uses a≤c_ell:

    G(s,a)=(ell−1)s+ceil(s/a).

If a nonnegative tail gap reaches G before the first negative, c_1=1 and nonnegative other terms imply successive gaps decrease by at most s, giving ell consecutive gaps at least ceil(s/a). Such a block heals forever, because b_n≥b_(n−1)+a b_(n−ell)−s≥ceil(s/a) by induction. Hence for every tail index up to and including q+1,

    a b_n≤((ell−1)a+1)s−1.

The inequality at q+1 is immediate since b_(q+1)<0. Let t=K−2−ell. For t<0 the code may omit the following bound. For t≥0, K>3, so some startup k_* attains E_(k_*)=K. If no such index has been visited, k_*≥max(k+1,k0), where k0 is the first short-bank cap in II.4 permitting K. In (W1), at n=L+k_* write

    U_(k_*+d)=U_(k_*)−d+sum_(p=k_*+1)^(k_*+d)b_p.

These gap sums are nonnegative since k_*+d≤q. Using a b_n's upper bound and s=A−L gives the strengthened necessary inequality

    a W≥[a t+(a−1)]A+H0,
    H0=((ell−1)a+1)L+a[binom(m,2)+L(k_*+1)]+1.          (S1)

For any attained index j with E_j=K and any currently known prefix k≥j, the exact sum of the known b_p terms adds the nonnegative amount

    a sum_(p=j+1)^k b_p [M_(min(k,L−p+j))−1]

to H0 at j: among the coefficients multiplying U_(j+d), at least the known coefficients with d≥p−j contribute this b_p. Taking the maximum over such j (or omitting some valid j) is safe. When no maximum has been attained, substitute the lower bound for k_*. This is precisely H0 in the program, including the retained positive forcing. 

Write a_k=M_k−1 and w_k=X_k+(m−k)a_k, the known non-lag-one mass and its exact moment about L. The total moment obeys W=sum_(j=1)^(m−1)P_j−P_m+2. With A=P_m−δ, δ≥1, (S1) gives

    [a(t+2)−1]A≤a(sum_(j=1)^(m−1)u[j]+1)−H0.

Also W≤(m−k)A+X_k, since each remaining coefficient has distance at most m−k. If a(t−m+k)+a−1>0, divide the corresponding rearrangement by this positive coefficient to obtain another upper bound.

The important new pruning is the exact remaining dyadic budget. The definition of r_k gives

    sum_(i=k+1)^L c_i 2^(L−i) = 2^(L−k)r_k−δ.

For any integer v≥0 the supporting line in I.2 applied only to these *unknown* coefficients gives

    2 sum_(i=k+1)^L c_i 2^(L−i)
      ≥ 2^v[(2−v)(A−a_k)+(W−w_k)].

Combine with (S1) and δ≥1:

    [a(2+t−v)+a−1]2^v A
      ≤ 2a(2^(L−k)r_k−1)
         +2^v[a((2−v)a_k+w_k)−H0].                    (S2)

Use v from max(0,t−1) through t+1 inclusive; the coefficient on the left is positive for each. This charges the fixed early coefficients exactly, rather than charging them only their tangent lower bound. Floors give valid integer upper bounds, including for negative right sides.

The code also retains the unconditioned dyadic bound from (S1), and the rational geometric supporting-line bounds with ρ=3/2 and 5/3. If ρ=p/q, the exact moment identity II.3 multiplied by q^m is

    q^m sum c_i ρ^(L−i)
       = p^m−(2q−p)p^(m−1)−δq^m
         +(2q−p)q^(m−1)P_m
         +(2q−p)(p−q)sum_(i=1)^(m−1)p^(m−i−1)q^(i−1)P_i.

All coefficients of the P_i are nonnegative. Let V be the resulting upper bound with δ replaced by 1 and P_i by u[i]. The tangent at t and (S1) imply

    [a p+(p−q)(a−1)] p^t q^(m−t) A
       ≤ a p V−(p−q)H0 p^t q^(m−t).

This matches the exact momconst/momw/momden arrays and floor divisions. Take the minimum of these valid mass upper bounds and u[m]−1. If A≤L the required s>0 is impossible. No nonlinear optimization or numerical root estimate is used.

### III.4. First two passing tail gaps (pass_s)

For n=L and L+1 the signed Brown recurrence and b_0=b_1=0 give

    s≤sum_(i=1)^m c_i b_(L−i),
    2s≤sum_(i=1)^m c_i [b_(L−i)+1_(i≥2)b_(L+1−i)].

The second follows by substituting the first tail gap for the c_1 term. All referenced startup gaps are bounded by their exact known values, the exact triangle before ell, or K−E_k+j−k for unknown index j>k (nonnegative intervening gaps and E_j≤K). To bound an unknown weighted coefficient sum, replace its weights by their suffix maxima, which are nonincreasing with the coefficient index. For unknown c_(k+1),...,c_m their partial sums through i are M_i−M_k≤u[i−1]−M_k, since M_i=P_(i−1)+1−r_i. Summation by parts with nonnegative differences of suffix maxima then bounds the sum by the product of those differences and the cumulative upper bounds. The known part is evaluated exactly. This is the backwards loop in pass_s; it tightens the upper s and A=s+L. A nonpositive upper s excludes a delayed failure.

### III.5. Coupled first-negative dual and mass/deficit bounds (globaldual, dual, possible)

Let D_i'=M_(i+1)−1 for i<m and D_m'=A. In addition to II.3's cubic missing-mass lower bounds, use exact known D_i' when i+1≤k, M_k−1 for unknown ones, a for i≥ell−1, and any lower bound on A at i=m. The moment W also satisfies, for i<m,

    W≤(m−i−1)A+iD_i'.

Indeed distances for coefficients through i+1 are at most m−1, while those after are at most m−i−1. For i≥k the exact known prefix improves this to

    W≤(m−i−1)A+(i−k+1)D_i'+X_k.                     (S3)

The unknown coefficients through i+1 have distance at most m−k, and the known contribution is w_k=(m−k)a_k+X_k. Combining (S1) with either upper bound on W yields a lower D_i'; if the coefficient of A in the numerator is nonnegative, use the lower A, otherwise its upper bound. The ceiling is exact; S3's denominator for D_i' is a(i−k+1)>0. These are the new prefix-conditioned D_i' bounds in the code.

For unknown r_i use min(2^(i−k)r_k,u[i]−P_k−(i−k−1)), from growth and positivity of the other remaining r's. In addition use the correlated inequality γ_i r_i≤A_i+(K−2)(D_i'+1) with the prefix and multiplicity lower γ_i from III.2. The monotone dual construction in II.4 works verbatim with these stronger bounds and Q=256. Write Wsum=sum_i w_i. For any admissible delayed failure,

    Q δ T_m ≤ s(Wsum−Q)−w_0.                         (S4)

All weights are nonnegative and Wsum>Q in the computed instances (checked by assertion). For example the i=0 column requires w_0−w_1≥Q because D_0'=0,r_0=1. Initially δ≥max(1,P_k+m−k−A_hi) since P_m=A+δ≥P_k+m−k. Use the global dual and lower T_m to derive a lower s and A, then refine the dual using this A interval and actual prefix r_i,D_i'. Formula S4 either gives a contradiction or improves lower A and upper δ. The latter is also at most u[m]−L−1 since s≥1. The resulting Pmax=min(u[m],A_hi+δ_hi) bounds P_m. All divisions have positive denominators; the implementation checks the relevant signs and exact integer floor/ceiling. A smaller δ upper than its lower, or inconsistent A range, is a valid rejection.

### III.6. Passing convolution pairs and child interval (possible)

For L≤n≤m+k, the code accumulates nonnegative lower contributions

    RR_n=sum_(2≤j≤k,0≤n−j≤m) b_j * (r_(n−j) if n−j≤k else 1),
    CC_n=sum_(2≤j≤k,1≤n−j≤k) b_j c_(n−j).

The exact RB_n convolution is at least RR_n, and CB_n at least CC_n; all involved actual gaps pass. Here n−L≤k−1 so H_(n−L)=sum_(j=0)^(n−L)h_j is known exactly. The generating identity in I.1 and tail recurrence give the necessary bounds

    RR_n≤Pmax−L+δ_hi H_(n−L),
    CC_n≤G(s_hi,a)+s_hi−1.

The incremental row update adds the new b_k pair, and increases the coefficient of an old b_j from 1 to r_k (or 0 to c_k) at index n=k+j; it does not double count the diagonal. If the row index is new, previous contributions are zero. This proves the stored row invariants by induction on k.

To bound the next child j=k+1, r_j≤u[j]−P_k and r_j≤2r_k. Also P_m≤P_k+(2^(m−j+1)−1)r_j, so the lower A and δ yield a lower r_j≥ceil((A_lo+δ_lo−P_k)/(2^(m−j+1)−1)), at least 1. These are exactly the child interval constraints on c_j=2r_k−r_j. Inequality S3 and the generic D bound at i=j−1=k give lower M_j−1 and thus lower c_j. For each known b_z>0 with n=j+z≥L and z≤k, the parent's RR_n already charged r_j at 1, so its remaining room bounds (r_j−1)b_z. Similarly the parent's CC_n has not charged c_j b_z and its room bounds that product. Both yield exact integer child interval restrictions. Every hypothesized delayed failure must have its next coefficient in the intersection of these intervals with the literal branch interval III.1. An empty interval is therefore sufficient rejection.

Finally, when k≥ell and 2k≥m, propagate tail lower bounds with known startup gaps (unknown ones zero), known coefficients, N_min=max(1,A_lo+1−u[m−1]) (replace u[m−1] by exact M_m when k=m), and −s_hi. The bound for N follows from N=A−(M_m−1). Every actual gap through 2m is nonnegative, so clipping computed lower gaps at zero remains valid. If a lower tail gap reaches G(s_hi,a), or ell consecutive lower tail gaps are at least ceil(s_hi/a), the actual gaps heal, contradicting a delayed failure. This proves the last rejection in possible. The array updates for future descendants do not alter any of the ancestor prefix entries used for their proof.

### III.7. Exact terminal interval and finite negative/healing decision (check, dfs)

At a full startup, N=c_L=2r_m−δ with integer δ≥1 and N≥1. Intersect the interval for δ with all previous upper A, upper s and upper δ bounds. Let s0=P_m−L−2r_m, so s=s0+N. For L≤n≤2m the gap is affine in N, b_n=X_n+N Y_n, where X_j=b_j,Y_j=0 for j≤m and

    X_n=−s0+sum_(i=1)^m c_i X_(n−i),
    Y_n=b_(n−L)−1+sum_(i=1)^m c_i Y_(n−i).

This is exact because n−L≤m−1 is a startup index, so the terminal coefficient has not fed back into a terminal-affine argument. Intersect the integer N interval with b_n≥0 and a b_n≤((ell−1)a+1)(s0+N)−1 at every such n. For a constraint X+N Y≥0 the lower endpoint is ceil(−X/Y) when Y>0, upper floor(X/(−Y)) when Y<0, and a negative X with Y=0 makes the interval empty. Thus no admissible N is skipped.

For each remaining integer N, iterate the exact signed recurrence (ring buffer of L previous gaps), stopping at the first negative or at the healing threshold for the *actual* c_ell (N if ell=L). A first negative through 2m is a fatal consistency error, not counted as a proof of absence. A later negative is printed and yields nonzero process exit. Healing proves every subsequent gap nonnegative. This loop is provably finite: if no negative or healing occurs through n≥2m+1, each of the L gaps in RB_n is below ell*s, so RB_n<ell P_m². But the exact RB identity gives RB_n≥δ(T_(n−m)−1)≥(n−m)(n−m+1)/2. Since ell≤8, once n>L+4P_m this lower bound exceeds 8P_m². Thus the termination guard is unreachable for a correct undecided sequence. Any guard exception is treated as a failed computation. This makes the code a finite exact decision, not a bounded-time simulation without a stopping proof.

Induction on k establishes exhaustive coverage: the assumed delayed failure has the initial prefix, meets every necessary bound, has a next coefficient in every computed child interval, reaches k=m with the required K, and has its N in the affine interval. It would survive the terminal decision as a delayed failure. Therefore zero delayed failures in the complete parameter ledger contradicts its existence.

### III.8. Exact computational evidence

The sorted CSV has columns K,ell,m,shards,shard,depth,nodes,leaves,terminal,healed,delayed,bank-reject,mass-reject,weighted-reject,dual-reject,pair-reject,affine-reject. It includes each of the 761 distinct triples from finite_filter exactly once, with shards=1, shard=0, depth=7. Summed columns:

    nodes 26623437
    leaves 2
    terminal 2
    healed 2
    delayed 0
    bank-reject 90
    mass-reject 0
    weighted-reject 511
    dual-reject 14478331
    pair-reject 1843157
    affine-reject 0

Many other visited nodes have an empty literal child interval; reject counts need not sum to nodes. The only terminal-surviving parameter triples are (K,ell,m)=(3,3,5) and (3,3,6), one candidate each, both healing. The full search was run first with g++ -std=c++17 -O3, and independently replayed in the same invocation with g++ -std=c++17 -O2 -fsanitize=undefined -fno-sanitize-recover=all. All 761 sanitized jobs exit zero, no overflow/bounds/undefined-behavior diagnostic, and their sorted integer rows match the first run byte for byte. The code uses signed int64_t and __int128, explicit checked narrowing, floor and ceiling division with asserted positive denominator; the only floating computation is the safe block-choice heuristic described above. The exact Python Fraction certificate excludes all orders outside the 761 residual triples and uses no floating comparison.

Reproduce from the sims directory:

    python3 plrs_reproduce100.py --jobs 4
    python3 plrs_reproduce100.py --jobs 4 --sanitize

The driver regenerates the exact all-order and finite-parameter filters, verifies all source and ledger digests, builds the decompressed source in a temporary directory, demands one successful row per exact parameter, checks zero delayed and terminal=healed, sorts the rows and compares them with the complete ledger. Failure of any job, hash, assertion, or comparison is a failed replay, never a successful theorem check.

This completes the proof of the theorem, conditional only on the finite exact executable certificates whose mathematical soundness and coverage were proved above. The complete candidate is ready for independent review.

## Formal verification and classification

The two earlier [WeightedBank100.lean](../sims/WeightedBank100.lean) and [BankCutoff100.lean](../sims/BankCutoff100.lean) files provide ten strict Lean 4.36.0-rc2 kernel checks (only propext, Classical.choice, Quot.sound; no sorry) of the finite-sum bank, dyadic tangent, moment, block and coupled dual cores. A63 separately provides a literal integrated-gap proof in HalfLatePLRS63.lean.gz, and A9 a first-negative dual/mass proof in BankDual9.lean.gz; these are supporting source bridges, not claimed to be an end-to-end formalization of this proof. The full C++ and rational Python computations are exact reproducible certificates, not kernel theorems. Independent nonauthor review of the new theorem, especially the prefix-specific inequalities S1–S4 and coverage, is required before promotion. The source problem's original root-two counterexample and existing bounded-bank completions are unaffected. External novelty is provisional.
