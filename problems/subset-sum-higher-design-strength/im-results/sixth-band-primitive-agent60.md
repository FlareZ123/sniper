# Sixth-band primitive active singleton exclusion

Agent 60, issue #4276. Author-level companion theorem. No original-solution count changes.

**Theorem.** Let G=A×H be odd mixed-prime finite abelian, A its largest-prime p-primary component, p≥7. Delete 0,b, prescribe t, and suppose 6p<k≤7p, 2k≤|G|−3. If b_A mod pA≠0 and b_H≠0, singleton incidence is nonconstant.

The [complete rank obstruction](sixth-band-rank-complete-agent60.md), blob b6ada67fbd8805b69ceb38bb019eb0911badad9c, reduces to A=C_p. Normalize b_A=1, t_A=T in [0,p−1]. Put h=|H|, B=<b_H>, D=ord b_H. If h is prime, reduced size forces h≥13, and the generating semiprime theorem A67 applies (semiprime-primitive-singleton-agent67.md). Otherwise h≥15. Use the signed character expansion from the rank proof. We also use A69's independently reviewed order-three obstruction (mixed-three-singletons-agent69.md, blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7), and A70's least-prime-five scalar exclusion (prime-scalar-exclusion-agent70.md, blob c935559f1bbb50422f8e0b073f5c6cc09dd69300). The incomplete-fiber mass method extends A131's fourth-band and A87's fifth-band primitive proofs.

## 1. Active corrections and centering

Write k=6p+r, 1≤r≤p. Define the unit raw triangle
    R_w(x)=#{i≥1,j≥0,i+j≤k,p∤i: ix+j=T mod p, iw+jb_H=t_H}.
Let L'_z(U;x) denote the analogous active unit triangle with target U and no complementary condition; negative size is empty. The exact periodization (A87; fixed i,j residues, count two nonnegative lifts, reflect excess triangle) is
    L'_(Lp+u)(U;x)=(p−1)L(L+1)/2+(L+1)L'_u(U;x)−L L'_(p−2−u)(p−1−U;x)
for 0≤u<p.

For r<p put P=L'_r(T), V=L'_(p−2−r)(p−1−T). Define
    c=(h−9)(h^4−18h^3+133h²−468h+892)/720,
    d=(h^4−20h³+155h²−580h+1044)/120.
The pure order-p signed binomial correction is cP+dV modulo constants (substitute periodization in Σ_{s=1..6}(-1)^s binom(h,s)L'_(k−sp)/h). Positive active layers other than order p have Q=3p, s=1,2, or Q=5p,s=1. They are nonempty only as allowed by k; p²≥7p. If 3|h, A69 makes H_3 cyclic with b_H primitive, k≡2 and t_H≡b_H modulo 3H. Orthogonality gives mixed correction
    L'_(3p+r)/3−M31 + (h−3)/6 M32−(h−3)L'_r/18,
where M31,M32 are the restricted unit triangles of sizes 3p+r,r with the complementary equation modulo 3H. For 5|h put f=|H[5]|. The mixed correction is L'_(p+r)/5−(f/5)M5 with size p+r and condition modulo 5H. Absent-prime terms are omitted.

Only use the three fibers w=0,b_H,b_H/2 in the nonresonant proof. If b_H=0 modulo 5H, M5 is L'_(p+r) on these fibers when t_H∈5H, and zero otherwise. If b_H is nonzero modulo 5H, M5 is zero on these fibers when t_H is outside its line; otherwise it is precisely the modulus-five triangle. Absorb the scalar case and omit zero terms. Consequently the nonconstant correction has form
    W_w=aP+bV−M31+gM32−(f/5)M5,  g=(h−3)/6,
with absent or absorbed terms omitted. Here b denotes a coefficient, not the deletion element. Directly from the scalar terms,
    a≥c−h, d−2≤b≤d+h/5.
Uniform incidence requires R_w+W_w constant over allowed active points of each of these fibers (the p-divisible raw rows and all remaining positive corrections are independent of x).

The following rational inequalities hold for h≥15 (expand at h=15; scaled integer forms checked in Lean):
    c−h,d−2 > 26+13h/6,
    (c−h)−(d+h/5) > 2(4/3+2h/25+(1+h/5)/7),
    3(d−2)/14 > 13+h/4.

For r<p let low mean T≤r, with δ=r−2T; high means T>r, δ=p+r−2T. Compare x=0,1 at the complete fiber w=b_H/2. For a restricted triangle of size Lp+r and modulus q, with t in the line of b_H, there are n=L+1 literal endpoint lifts (low) or n=L (high) of the target residue T. The i intervals have lengths z−u and u respectively, and their complementary slopes 1/2,−1/2 are units modulo odd q. Thus the endpoint contrast is nδ/q with an error of absolute value <2n; singular p-rows cancel identically. If the target is outside the line both counts vanish. This applies to R with q=D,n≤7; M31 with q=3,n≤4; M32 with q=3,n≤1; M5 with q=5,n≤2. The P contrast is δ (low) or zero (high), and V is zero (low) or −δ (high). The total non-scalar contrast has absolute value at most
    (4+h/6)|δ|+22+2h.
For nonzero integral δ this is ≤(26+13h/6)|δ|, strictly smaller than the scalar contrast by the coefficient bounds. Hence δ=0.

## 2. Interior and top size

For 1≤r≤p−2 put s0=p−2−r. Define the incomplete-fiber functional
    F(U)=(p−1)(U_0(1)+U_b(0))+U_0(0)+U_b(1)−Σ_x(U_0(x)+U_b(x)).
The subscript b denotes the fiber b_H. Constancy on the allowed points implies F(R+W)=0. For a triangle of size z=Lp+r with target J in the corresponding cyclic complementary line of modulus q (or zero counts for outside target), set S={0≤u≤z:u≡J mod q}, A_v=#{0≤u≤z:u≡v modp}, X=|{u∈S:u not≡T modp}|. The exact identity is
    −F(R_z)=Σ_(u∈S,u not≡T) [z+1−A_(u modp)−(p−1)A_T].
Indeed the allowed sum of the two fibers per such literal u is z−floor(u/p)−floor((z−u)/p)=z+1−A_(u modp). The two cross-counts sum to X A_T by the literals of residue T on either side of u. In the low case, divide this identity by s0+1 to obtain a value in [−X,0]; in the high case divide by r+1 to obtain a value in [0,X]. Also F(aP+bV)=(s0+1)(ar−bs0) or (r+1)(bs0−ar), respectively. Applying the same identity to each restricted triangle yields
    −X_raw−g X32 ≤ ar−bs0 ≤ X31+(f/5) X5.
Here X_raw≤k/D+1, X31≤(3p+r)/3+1, X32≤r/3+1, X5≤(p+r)/5+1, absent terms zero. The upper bound and the second rational coefficient inequality above force r<p/2: otherwise (a−b)p/2 exceeds the upper bound. In particular a>b.

At the active midpoint x=1/2, with centered T, P(mid) equals its endpoint mean r/2 in the low case; V has zero endpoints and V(mid)≥(s0+1)/2. In the high case V equals its endpoint mean s0/2 and P has zero endpoints, P(mid)≥(r+1)/2. This is the literal i+2j=r or s0 equation, with even/odd i. The raw endpoint mean at w=b_H/2 is <7k/(2D)+7<9p, since r<p/2 and p≥7.

For M31 at the joint midpoint, i+2j lies in one residue class modulo 3p, in [1,2z−1] with z=3p+r<3.5p. Each literal contributes ≤(min(u,2z−u)+1)/2. For three possible literals their outer distance ≥6p makes the sum of outer tents ≤z−3p+1; the middle is ≤z/2+1/2. For two literals the sum is ≤z−1.5p+1. A single literal is ≤z/2+1/2. Thus M31(mid)<(5/2)p. M5 has at most one literal (2z<5p) and M5(mid)≤p. In the low case M32 endpoint mean ≤r/6+1<p/4. In the high case it is zero.

In the low case W(mid)−mean(W endpoints) is therefore at least
    b(p−1)/4−(5/2)p−hp/5−hp/24 >9p,
by 3(d−2)/14>13+h/4 and p≥7. In the high case the lower mass bound gives
    a(r+1)≥b(s0+1)−X_raw−gX32,
since a>b. Here X_raw<12p/5 and X32<p/3. Consequently W's increase is at least
    b(p−1)/4−(6/5)p−hp/36−(5/2)p−hp/5 >9p
by the same inequality. Since raw midpoint is nonnegative, both contradict constancy.

At r=p (k=7p), periodize with remainder zero. The correction becomes −a V0−M31+gM32−(f/5)M5, with V0=L'_(p−2)(p−1−T), same lower bound a≥c−h, and the mixed sizes 4p,p,2p. In the incomplete-fiber identity at size Lp, the raw side −F(R_z) equals −(p−2)X when T=0, and lies in [0,X] when T>0. Meanwhile F(V0)=−(p−2)(p−1) or p−2 respectively. Thus for T=0 equality would require a(p−1)≤X31+(f/5)X5, and for T>0 it would require a(p−2)≤that same bound. Both fail, since X31≤4p/3+1, X5≤2p/5+1 and a>26+13h/6. This excludes the top size.

## 3. Centered resonance: all mixed active corrections vanish in variation

Only k=7p−1,T=(p−1)/2 remains. A69 excludes 3|h (k is p−1 mod3). If 5|h, the A70 least-prime-five theorem requires k≡−1 mod5, which is impossible since k+1=7p. Thus h is coprime to 30. In particular h≥49, p≥11. The P triangle is constant by the reflection (i,j)→(p−i,p−1−j) of the active residue rectangle; V empty. Every mixed active correction is absent. Hence R_w alone is constant in x on each complete fiber. Write u=7p and L=k/2=(7p−1)/2.

### Target inside B
Let t_H=J b_H. For D≤k,D≥23,p≥17, complete slopes l=2 and −1 each admit a positive witness i=1,j=(J−l modD). Thus diagonal x=l is positive on each. Their literals 2i+j and j−i lie in [2,2k] and [−k,k−2] in the same CRT residue class modulo pD. As pD>3k, the common literal lies in [2,k−2]. At least one diagonal has at least floor(k/4)−1 unit pairs. Each endpoint x=0 has at most 7k/(2D)+7 pairs (seven centered j lifts, unit slope, combined interval length 7k/2). The lower bound exceeds the upper for p≥17,D≥23.

For p=11,13, D≤k,D≠7, the exact checker below tests all 186 profiles with prime factors of D less than p and gcd(D,15)=1. For p≥17, D in {11,13,17,19}, use the exact affine progression certificate, 1760 progressions p=P+4D n, odd P coprime to D, restricted p≥17,p>D. For x=0 sum the seven intervals i∈[1,k−T−ap], a=0,...,6, with i≡(J−T−ap)/l modD. For the diagonal x=l let v=T+ap, a=0,...,13 if l=2 or a=−7,...,6 if l=−1, requiring v≡J modD. The intervals are [max(1,v−k),floor(v/2)] or [max(1,−v),floor((k−v)/2)] respectively. Remove p multiples. These formulas are affine on each progression: the endpoint lengths change by multiples of D, the diagonal floor bounds have denominators 2 or 4 and affine changes by integers, the max branches are fixed by a, and the excluded p-multiple indices are fixed because each endpoint divided by p has a fixed integer or half/quarter-integer part with error <1/p. Intervals are nonempty for the listed a when p≥17. Thus comparing both endpoint/diagonal contrasts solves two affine equalities on the whole progression, not just at sampled p. All are excluded.

For D>k, D≥k+3 by oddness and p-coprimality. Each x=0 endpoint on slopes 2,−1 has at most seven pairs. If 2≤J≤k−2, both diagonals are positive via i=1; their possible literals are J or J+D and J or J−D respectively. They must use the common J congruent to T modp, since otherwise both ±D lifts would need to be congruent modp. Then one diagonal has ≥floor(k/4)−1>7. For J=0,1 use slope −1, for J=k−1,k use slope 2: the sole possible literal J is not T modp. For J>k, use complete slopes l+=floor(J/L), l−=−ceil((D−J)/L). Each has a unit witness i=L,j∈[0,L−1]. On the positive diagonal all literals are positive and ≤2J<J+D, so only J is possible; the negative diagonal lies strictly between J−2D and J, so only J−D is possible. They cannot both equal T modulo p.

### The cyclic direction of order seven
D=7 is a real raw resonance on the B-fibers, so the preceding diagonal test deliberately does not exclude it. If H has a prime factor q≠7, choose w of order q. On its full coset w+B the eligible rows are i=qj, 1≤j≤M=floor(k/q)≤p−2, all p-units. Since R_w is constant in x, each fiber's total mass is divisible by p. Summing over the seven coset shifts each row contributes exactly its length u−i: when 7∤i the shift is invertible, when 7|i the length is a multiple of seven and the j residue class has exactly that length divided by seven. Hence p divides uM−qM(M+1)/2, impossible.

Otherwise H is a 7-group of size ≥49. Since b_H has order seven, a nontrivial order-seven character η annihilating b_H exists: in a cyclic H it kills 7H, and in higher rank take an annihilator on H/7H. It also annihilates t_H∈B. Use the extended Fourier moment and maximal-exponent comparator of A69/A70. Set M=n/7≥7p, s=p−1, A0=binom(M−3,s), B0=binom(M−3,s−1). The order-seven leading scalar moment at k=7s+6 is −21(A0−B0), up to a common sign: the polynomial (1−z+...+z^6)^2 has opposite signed contributions of sizes 7−i and i for i=1,...,6. Its magnitude exceeds B0 because (A0−B0)/B0=(M−2p)/(p−1)>5.

Every higher supporting order Q≥49, and exponent E≥7p≥77. The coefficient bound of A69/A70, C_Q(z)≤min(Q,z+1) binom(n/Q−2,floor(z/Q)) (quotient-one convention z+1), gives higher-plus-doubled-comparator bound < n² U, U=binom(floor(M/7),floor(s/7)), by increasing-half binomial monotonicity and reduced size. Vandermonde gives B0/U≥binom(R,S), R=M−3−floor(M/7), S=s−1−floor(s/7). Since p≥11,M≥7p, 8≤S≤R/2 and R−7≥M/2, so B0/U≥(M/2)^8/40320>49M²=n² for M≥77. Contradiction. This covers all 7-group ranks and exponents without a new order-seven classification.

## 4. Target outside B: primitive quotient cosets

Let e=ord(t_H+B)>1 in H/B, odd coprime to 30p. For every unit c modulo e consider the complete coset with quotient c^(-1)(t_H+B). Eligible rows i≡c mod e,p∤i number N<p: for e=7 there are p unrestricted rows and exactly one singular; for e≥11 use ceil(k/e)<p. As w varies within the coset each row contributes a residue interval of oscillation at most one, so S(w)=Σ_x R_w(x) has oscillation ≤N<p and is a multiple of p. Therefore R_w(x) is constant across both x and w in the coset. The c=1 coset is positive by w=t_H,i=1,j=0.

Decompose C=<b_H,t_H>=C1×C2 by primes dividing e or not. C2⊂B is cyclic generated by b2 of order m coprime to e; write b1,t1,t2 for projections and B1=<b1>. Each eligible i is a unit on C1. If m=1, summing over the coset counts each j in each eligible row exactly once, so pD divides
    M_c=Σ_(1≤i≤k,i≡c mod e,p∤i)(u−i).
Removing singular rows changes the mass by multiples of p. If e>7, comparing c=1,2 gives p dividing the unrestricted row count at c=1, strictly between zero and p.

For m=1,e=7, C is a 7-group and D divisible by seven. Write 7t_H=a b_H, and use the coset w=t_H+l b_H, i=1+7v, 0≤v≤p−1. Sum over l with a fixed residue mod7; since i is a unit on B this gives exactly the coarse triangle j+a v≡−l mod7, ix+j≡T modp (reduce a into [0,6]). Its counts must be constant over l,x, with common value M_1/(7p)=(p−1)/2+(d0−1)/7≥(p−1)/2, where d0∈[1,6], d0 p≡1 mod7. At x=a/7 modp the literal a v+j must be congruent to T−x modp and −l mod7 and belongs to [0,7p−2]. If a≥4 choose l giving the literal in [0,p−1]; then v≤(p−1)/4. If a≤3 choose l giving the literal in [6p,7p−1]; then (7−a)v≤p−2 (or no witness). Both counts are at most p/4+1<(p−1)/2. Contradiction.

Now m≥7. In the c=1 coset choose C2-coordinate of w zero. Positivity at x=0 forces one of the seven literals j0=T+ap,0≤a≤6, to satisfy j0 b2=t2. Their residues are distinct mod m. For any primitive quotient coset and w=(w1,0), R_w(0) counts unit i≤k−j0 with i w1=t1−j0 b1; R_(w+b_H)(1) counts the same equation with i≤j0. They agree by coset constancy. If a≠3 the larger interval length is >4/3 times the smaller, both at least T≥5. The increasing numbers 2^v,5·2^(v−2),3·2^(v−1),2^(v+1), v≥2, have successive ratios ≤4/3. Choose such an i in the difference of the nested intervals; its prime factors are 2,3,5, so it is a unit on C1 and modulo p. Take w1=(t1−j0 b1)/i. This is a primitive quotient coset and supplies one extra row in the larger count. Hence j0=L, t2=L b2.

For unit c mod e let N_c(x)=#{1≤i≤x:i≡c mod e,p∤i}. Sum over w1 in the corresponding C1-coset with C2-coordinate zero. Every eligible i is invertible on B1, so for each i,j with j≡L mod m exactly one w1 solves the equation. At active x=0 only j=L is possible. The total over active x equals p times its value at zero. Thus necessarily
    Σ_(z=−floor(L/m)..floor(L/m)) N_c(L−mz)=p N_c(L)             (*)
for every unit c.

If e>u choose c=4 for m=7 (one row i=4, with p−1 j values), or c=3 for m≥11 (one row with <u/m+1<p j values). Both contradict (*). e=u impossible. Otherwise write u=eA+s, 1≤s<e. The residue c=s is a unit, with eligible rows i=u−ej, j=1,...,A, none divisible by p since A<p. Exactly ceil(A/2) lie at most L. Therefore (*) at this residue says
    Σ_(j=1..A) #{0≤v≤ej−1:v≡L mod m}=p ceil(A/2).            (**)

For m≥11 the left side is < 7p(A+1)/(2m)+A. This is <p ceil(A/2) for odd A, or for even A≥4 with m=11,p≥13, or for even A≥2 with m≥13,p≥11 (divide by A; 21/13+4/11<2 covers the last worst case). For m=11,A=2, e>u/3≥91/3, e≤L. Among residues c with (L−c mod e)≤(e−1)/2 there are >φ(e)/2−(2^ω(e)−1)>6 units, by inclusion-exclusion on the consecutive half interval. For one prime factor φ(e)≥30 since e≥31 and primes≥7; for ≥2 factors φ(e)≥6^ω(e). Avoid the at most six residues of p,...,6p. For the resulting unit c, N_c(L)≥1 and N_c(x)=floor((x−c)/e)+1 on [0,k], without singular rows. The paired floor sum at L±y is ≤2N_c(L), since the fractional remainder at L is <e/2. Then the left of (*) is ≤(2 floor(L/m)+1)N_c(L)<p N_c(L), contradiction.

For m=7, L≡3 mod7. The summands of (**) equal floor((ej+3)/7). Let E=Σ_j(7 floor((ej+3)/7)−ej). Each complete seven-term block sums to zero and |E|≤6 (finite six residue cycles, Lean checked). Fourteen times the left minus right of (**) is A(e−s)+2E for even A, or −(A+1)s+2E for odd A. Here e−s is positive even in the even case and s positive even in the odd case. For A≥8 even or A≥7 odd the sign is strict. The finite smaller cases under 7|u leave exactly (A,e mod7,z)=(1,5,2),(2,3,2),(3,4,2), with z=s for odd A or e−s for even A; the finite remainder is Lean checked. In the first exception e=u−2; c=4 has only i=4, giving p−1 rather than p. In the other two, u=3e±2. Choose c=4, a unit since e's primes≥11. Eligible rows are 4,4+e,4+2e, none p-divisible (otherwise (3d−7j)p=12±2j for j=0,1,2, impossible p≥13). Exactly two lie at most L. Writing e=7q+3 if u=3e−2, or e=7q+4 if u=3e+2, the three j-residue counts in (*) sum in both cases to 2p−2, not 2p. This closes the final centered resonance.

## Evidence and scope

Run python3 sims/sixth_band_resonance60.py: 186 finite profiles (small primes) and 1,760 unbounded affine progressions, all excluded; the D=7 case is handled analytically, not omitted as a numerical anomaly. Run lean --error=hasSorry -DwarningAsError=true sims/SixthBandPrimitive60.lean: ten scalar and finite declarations pass, three axiom-free and seven with standard axioms only. This is not a full Lean formalization. The theorem covers all p≥7 with both primitive active and nonzero complementary deletion. Deep/zero active, zero complementary deletion and p=5 remain; independent review and scoped priority pending. No new counted original problem.
