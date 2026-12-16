# Two linearly moving common lengths: complete dyadic-shadow exclusion

Agent 71, 2026-12-07. Companion to [single-moving shadow](single-moving-shadow-agent71.md) (blob `41d2994e42162eca2c064cb73527b32b95948e06`), [fixed-support coefficient bounds](fixed-support-exponential-agent71.md) (blob `104742159976662267f011aff7d6aa0093b2287c`) and [raw-beta lattice](raw-beta-lattice-agent71.md) (blob `879b78bd9c1caab0dd38ba063f35009a025ebfc7`). Author-level, independent review and external priority pending; no new original-problem count.

**Theorem.** Fix a finite set S of permitted common nontrivial cycle lengths and a constant eta>0. In the necessary A26 odd residual-triple collision family

    (L,L+1,L+e+3) versus (L+2,L+2,L+e),
    e>=2 even, L>e+4,

let the common multiset be rho0 union {l1}^m1 union {l2}^m2, where rho0 is supported in S, the distinct lengths l1,l2 are outside S and satisfy li>=eta e, and the positive multiplicities mi and all base multiplicities may vary. There exist epsilon>0 and e0 (depending on S,eta) such that every collision at even e>=e0 requires **C>(1+epsilon)e**, where C is total common mass. In particular C<=e is impossible for all sufficiently large e. This handles every dyadic resonance, including equal resonance orders, mixed resonances, and the borderline cubic case with order 3. It improves the earlier unrestricted C>=e/2-2log2(e)-O(1) bound in this two-linear-length class. It does not cover sublinear exceptional lengths or three or more moving lengths.

## 1. Exact two-variable shadow and integer-grid reduction

Suppose otherwise. There is an infinite sequence e->infinity with C/e<=1+o(1) (equivalently, no positive uniform gap above 1). All subsequent subsequences are taken from this sequence. The lengths are between eta e and (1-eta+o(1))e, and the multiplicities and all relevant resonance orders are bounded. Pass to subsequences to make bounded integer parameters constant whenever required. Write E=e+1, y0=1/3, u=(1+y)/2, v=(1-y)/2, W0=y product_{s in rho0} F_s, where F_s=u^s+(-1)^(s+1)v^s. With sigma_i=(-1)^(li+1), zi=sigma_i 2^(-li), si=zi/(1+zi), the physical weight is

    W=W0 product_i [u^li+zi 2^li v^li]^mi.

For theta=y d/dy, the first three theta-log derivatives of W0 at y0 are mu0,V0,kappa0. Their denominator grids depend only on S and their sizes are O_S(e). The exact center and uniform root bounds from the single-moving and fixed-support proofs are

    Z=L0+c, L0=2^E H/3, H=e+1+4 theta log W(y0),
    |L-Z|=O(e^3 2^(-e)),
    L-Z=D2/L+O(poly(e)/L^2),
    D2=-q^2/2+O(e^3), q=e(e-7-4K)/4, K=(H-E)/2.

The latter refinement follows by expanding L=L0 F(1/L) through order 2, using L=Theta(e 2^e) and the uniform fixed-order coefficient bounds. The stated errors are uniform for C=O(e).

The shadow replaces both moving factors by u^(mi li). Put H0=E+4mu0+sum mi li, J0=(4/3)(9mu0-14V0+4kappa0). Then H0=Theta(e), J0=O_S(e). The first center correction, using the exact cumulant expression in the preceding proof, is

    c=Q0+sum_i(q1_i si+q2_i si^2)
          +(J0+sum_i(j1_i si+j2_i si^2+j3_i si^3))/(H0-sum_i b_i si),
    L0=2^E H0/3-sum_i mi li 2^E si,
    b_i=3 mi li,
    q1_i=(mi li/2)(3li-3e+1), q2_i=-3mi li^2/2,
    j1_i=-3mi li^2(3li-1)/4,
    j2_i=3mi li^2(9li-1)/4, j3_i=-9mi li^3/2.

The base Q0 has a fixed S-dependent rational denominator. These formulas follow by differentiating each independent factor as in the one-moving proof; logarithmic cumulants add exactly. In particular write c0=Q0+J0/H0 and let alpha_i,beta_i,gamma_i be the coefficients of si,si^2,si^3 in c with the other variable set to zero. Then

    alpha_i=q1_i+j1_i/H0+b_i J0/H0^2,
    beta_i=q2_i+j2_i/H0+b_i j1_i/H0^2+b_i^2 J0/H0^3,
    gamma_i=j3_i/H0+b_i j2_i/H0^2+b_i^2 j1_i/H0^3+b_i^3 J0/H0^4.

The mixed s1 s2 coefficient is chi=(b2 j1_1+b1 j1_2)/H0^2+2b1 b2 J0/H0^3. It is also the mixed z1 z2 coefficient. On a fixed small complex bidisk, the denominator H0-sum b_i si is bounded below by a fixed multiple of e because sum mi li<=e+o(e). The quotient and its fixed-order coefficients are O_S(e^2); the Cauchy bounds therefore justify every fixed-order expansion below with uniform remainder O_S(e^2 (|z1|+|z2|)^j) after total degree j-1. More specifically, terms involving both variables are O_S(e^2 |z1 z2|), with the corresponding higher-order bounds after mixed terms are extracted. All these coefficients have polynomially bounded rational denominator and size, since H0'=D_S H0 is an integer of order e for fixed D_S. An exponentially small rational with polynomial denominator must vanish exactly.

Choose h=ceil(10 log2 e). For a nonresonant length l use k=floor(E/l) and let r0=E-kl, h<=r0<=l-h. For a resonant length choose the unique k with delta=E-kl, |delta|<h (either convention at equality works). Resonant orders k>=2 since l<=(1-eta)e. Subtract the finite geometric terms

    S_i=sum_{j=1}^ki (-sigma_i)^j mi li 2^(E-j li),
    Z0=2^E H0/3+c0+S_1+S_2.

For a nonresonant length all S_i terms are integers and its remainder is

    G_i/(1+zi), G_i=(-1)^(E+Pi) mi li 2^(-Pi),
    Pi=(ki+1)li-E=li-r0 in [h,li-h].

Here the sign simplification uses -sigma_i=(-1)^li, so the sign is determined by the exponent parity, even for different lengths. For a resonant length its remainder is

    t_i si, t_i=(-1)^(ki+1) sigma_i^ki mi li 2^delta_i.

The exact center difference is c-c0 plus these remainders. If both lengths are nonresonant, Z0 has denominator O_S(e) and |Z-Z0|=O(e2^-h+e^2 2^-min(li))=o(1/e). If either is resonant, the only noninteger S_i terms are their last terms, with dyadic denominators at most 2^h. Thus Z0 has denominator dividing fixed D times H0' times 2^h. Any nonresonant contribution is O(e2^-h), which by itself is not necessarily o(1/(e2^h)); this requires care. In a mixed case, pass to a subsequence on which P_non/log2(e) is bounded or tends to infinity. In the first situation absorb its leading dyadic remainder into the truncated shadow by moving to its next resonance order, as follows.

In the mixed small-P case (P_non=O(log e)), the two lengths are linear and P_non=(k_non+1)l_non-E=O(log e), so the nonresonant length is in fact within O(log e) of the *next* resonance. Treat it as resonant with k'=k_non+1, delta'=-P_non; its enlarged last term is exactly G_non. The order k'>=2, |delta'|=O(log e). Its enlarged grid has denominator dividing D H0' times 2^max(h,P_non), and the remaining difference from Z is exponentially small. We may therefore apply the both-resonant proof below, which holds for any fixed O(log e) resonance window, not only h. For all other mixed subsequences take P_non/log e->infinity; then |Z-Z0| is superpolynomially small and L=Z0 exactly. Thus in every case below L equals the chosen rational truncated shadow, either at the original orders or after reclassification to both resonant. This also covers a mixed case where P_non/log e is bounded but not within the original threshold. The integer-grid justification does not assume that two small dyadic denominators multiply; their lcm is their maximum.

## 2. Two nonresonant lengths

Order the two leading remainders by P1<=P2, put d=P2-P1, ai=mi li. Their sum is

    G1+G2=(-1)^(E+P1) 2^-P1 (a1+(-1)^d a2 2^-d).

If d exceeds a fixed constant depending on eta, the bracket has magnitude at least a1/2. If d is bounded and even, it is positive. If d is bounded and odd, exact zero would imply a2=2^d a1 and

    [(k2+1)2^d m1-(k1+1)m2] l1=m2 d.

The left side is an integer multiple of l1, while 0<m2 d<l1 for large e. This is impossible. The nonzero bracket is on a dyadic grid of bounded denominator, so its absolute value is bounded below by a positive constant. Thus |G1+G2|>=c_eta 2^-P1. Since P1<=min(li)-h (use the shortest length's remainder), both c-c0 and the corrections G_i[(1+zi)^-1-1] are o(2^-P1), by h>=10log2 e. The root error is also o(2^-P1), because min(li)<=e/2. This contradicts L=Z0. The parity of the remainder at equal exponents is essential; treating their signs as independent would not prove the claim.

## 3. Resonant lengths of distinct orders

Order l1<l2, so if k1!=k2 then k1>k2 and their gap is linear in e, because E=ki li+O(log e). Let Di=alpha_i+t_i. First alpha_i<=-c_eta e^2: q1_i has that bound, j1_i/H0 is negative and b_i J0/H0^2=O_S(1). Since the shorter first-order term dominates, its polynomial rational grid forces D1=0 exactly. Therefore t1>0, which implies k1 odd and sigma1=+1 (l1 odd), k1>=3.

For a length l with multiplicity m and R=l/H0, the scaled coefficients satisfy, uniformly in this proof,

    alpha/(3m l^2/4) = -2(e/l-1)-3R+o(1),
    beta/(3m l^2/4) = -2+9R-9m R^2+o(1),
    gamma/(3m l^2/4) = -6R+27m R^2-27m^2 R^3+o(1).

For l1, R<=1/(k1+m1)+o(1)<=1/4+o(1); hence beta1 is strictly negative of order e^2 (use -2+9R-9R^2<=-5/16 at R<=1/4). After D1=0 the pure second-order coefficient in z1 is beta1. The equality k1=2k2 is impossible since k1 is odd. If l2>2l1 by a linear gap, beta1 z1^2 dominates and contradicts the root error. If l2<2l1 by a linear gap, the term D2 z2 comes first; its grid forces D2=0, after which beta1 z1^2 dominates again. Cross and higher terms have strictly later exponents. Since 2l1<e by a linear gap, the root error is smaller in both cases. This excludes every distinct-order double resonance.

## 4. Equal resonance orders: first and second coefficients

Now k1=k2=k, l1=l, l2=l+Delta, Delta>0, Delta=O(log e). The constant multiplicities x=m1,y=m2 satisfy x+y<=k by taking the limit C/e<=1+o(1). Write v=2^-Delta and u2=(-1)^Delta v, u1=1, so z2=u2 z1. In this section scale center coefficients by 3l^2/4 and pass to subsequences so R=l/H0 converges to r>0, r<=1/(k+x+y), and bounded integer parameters are fixed. Use symbols A=2(k-1)+3r, B=-2+9r and S_j=x+y u2^j.

The first coefficient in z1 must vanish exactly (polynomial rational grid, error exponentially smaller). For k>=3 the same holds for the second coefficient. The following limiting calculation is valid also when Delta grows: first exact cancellation bounds the normalized geometric coefficient p=(4/3)sign(t1)2^delta1/l, because its coefficient in the first equation is x+(-1)^(Delta(k+1)) y v^(k+1)+o(1), bounded away from zero (y<=k-1, 2^(k+1)>k). The first coefficient in the scaled limit is

    d1+u2 d2=0,
    d1=x(-A+p), d2=y(-A+p (-1)^(k Delta) v^k).

If Delta->infinity, v->0, forcing p=A>0, impossible for even k (t1<0). For odd k the second coefficient then tends to x(B-9r^2 x)<0, since r<=1/(k+2)<=1/5. Thus Delta is bounded in any putative collision sequence and can be taken constant. The same formulas hold with finite fixed Delta. The second scaled coefficient is

    Z2=-(d1+u2^2 d2)+B S2-9r^2 S1^2.

This follows from the quadratic s-coefficient B sum m_i si^2-9r^2(sum m_i si)^2 and si=zi-zi^2+... . The cubic formula used below follows from the corresponding cubic s-coefficient -6r sum m_i si^3+27r^2(sum m_i si)(sum m_i si^2)-27r^3(sum m_i si)^3. These limits can also be obtained directly from the exact formulas in Section 1.

**Even k.** p<=0. If Delta even, both first terms are negative. If Delta odd, put u2=-v. First cancellation is

    -A(x-yv)+p(x-y v^(k+1))=0,

whose second bracket is positive. Thus yv>=x, impossible for k=2, x=y=1. For even k>=4, d2<=-Ay and the correction -(d1+u2^2 d2)=|d2|v(1+v)>=A S2. By Cauchy S1^2<=(x+y)S2 and 9r^2(x+y)<=9/(4k), so Z2>=(A-2-9/(4k)) S2>0. Contradiction.

**Odd k, Delta even.** First cancellation gives p=A(x+yv)/(x+y v^(k+1)), so d2=-Ay x(1-v^k)/(x+y v^(k+1))<0. The second correction d2 u2(1-u2) is negative, and B<=-1/5, so Z2<0. Contradiction.

**Odd k, Delta odd.** Here u2=-v. First cancellation gives

    p=A(x-yv)/(x+y v^(k+1)),
    d2=-Axy(1+v^k)/(x+y v^(k+1)).

If S1=x-yv<=0, then -(d1+u2^2 d2)>= (A/(1+(k-1)/2^(k+1))) yv(1+v) >= (A/(1+(k-1)/2^(k+1))) S2. For k>=3 this exceeds (2+9/(4k)) S2 (A>=4), contradicting Z2=0. Thus S1>0, p>0, l odd. At Z2=0 the cubic coefficient simplifies using d1+u2 d2=0 and S3=(1-v)S2+vS1:

    Z3=(1-v)(2-15r)S2+(4-24r)v S1
                +r^2 S1[-9(1-v)S1+45 S2-27r S1^2].          (A)

For k>=5 it must vanish exactly because 3l<e by a linear gap. But S2>=S1>0, r S1<=r(x+y)<=1/2, so the bracket is >=(45-9-27/2)S1=(45/2)S1. For k>=7 all terms in (A) are nonnegative and at least one strictly positive. For k=5, r<=1/7. If r<=2/15 the same holds. Otherwise x+y=2, x=y=1, and after dividing by 1-v the lower bound is

    -(1+v^2)/7+(4/7)v+(2/5)(1-v)>0

for 0<v<=1/2. Thus k>=5 is excluded.

## 5. The cubic boundary k=3

At k=3 with Delta odd, x+y is 2 or 3. If x+y=3, then the base common mass is o(e) and r=1/6. If x=y=1, r lies in [1/9,1/5] (the crude bound mu0<=C0+1 suffices). The exact formula

    Z2=Axy v(1+v)(1+v^3)/(x+y v^4)+(-2+9r)(x+y v^2)-9r^2(x-yv)^2

has the following consequences. For v<=1/32, the first term is at most 4.6*2*v(1+v)(1+v^3), and for x=y=1 at most 4.6*v(1+v)(1+v^3)<1/5; these are strictly below respectively 1/2 and 1/5, the absolute contribution of the negative B S2 term. For v=1/2, x=y=1 has Z2>0 (first term >=4*27/34, negative term magnitude <=2*5/4+9/100), x=1,y=2 is covered by S1<=0, and x=2,y=1 at r=1/6 has Z2>0 by direct rational substitution. For v=1/8, x+y=3 has nonzero Z2 by direct rational substitution (opposite signs for the two multiplicity orders). The accompanying checker records these values exactly. Only x=y=1,v=1/8 remains.

In this last case p=(4+3r)(1-v)/(1+v^4)>0, and first cancellation gives (4/3)2^delta1/l -> p; l is odd. We cannot discard the root error at third order: e=3l+delta1-1 with delta1~log2 e. Use the refined beta root expansion in Section 1. It gives

    q/l^2 -> (3/4)(9-2/r),
    (Z-Z0)/((3l^2/4)2^(-3l)) -> (3/2)r(9-2/r)^2/p,

because L=Z0, L~2^(3l+delta1)l/(3r), and L-Z=D2/L+O(poly(e)/L^2). On the other hand the exact two-variable shadow expansion, with its first two coefficients zero, gives the same limit as the cubic coefficient Z3. (Here z1^3=2^(-3l) because l odd.) Substitution yields two simultaneous polynomial equations:

    P(r)=1806777 r^2-2507553 r+384866=0,
    Q(r)=1593577314 r^5-1398445398 r^4-2554727112 r^3
             +6627762651 r^2-2223867532 r+201424908=0.

Indeed Z2=-P/262208 and the *unsimplified* cubic coefficient (equal to (A) when Z2=0) minus (3/2)r(9-2/r)^2/p equals -Q/[29367296 r(3r+4)]. The denominator is positive. Modulo 5, P=2r^2+2r+1 and Q=-r^5+2r^4-2r^3+r^2-2r-2, with (-2r^3+r^2+r-2)P+Q=1. Both leading coefficients survive modulo 5, so Gauss's lemma gives gcd(P,Q)=1 over Q. The accompanying exact script and rational Bezout identity in Lean also verify this conclusion. No real r can satisfy both. This excludes the cubic boundary without mistaking the root error for a negligible term.

## 6. Mixed resonant and nonresonant lengths: reduction to two interactions

Write l,m,k,delta,z for the resonant length and its data, j,n,b for the other length, its multiplicity and nonresonant order. Put P=(b+1)j-E, G=(-1)^(E+P) n j 2^-P. Let alpha,beta,gamma be the first three pure s-coefficients for l, and alpha_N the first for j. Put D=alpha+t, where t=(-1)^(k+1)sigma^k m l 2^delta. The center difference is

    D z+(beta-D)z^2+(gamma-2beta+D)z^3+... +G/(1+z_N)
                +alpha_N z_N+O(e^2 |z z_N|+e^2 |z_N|^2),

with the mixed coefficient chi from Section 1 available when needed. The coefficients of the resonant series have polynomial rational denominators; G is exponentially small except in the small-P case already reclassified in Section 1. The correction to G is exponentially small relative to G. In addition alpha_N z_N is o(G) because j-P>=h.

If (P-l)/log e tends to -infinity, G dominates; if it tends to +infinity, the polynomial rational grid forces D=0 exactly, hence k odd>=3 and l odd. Then if (P-2l)/log e tends to either infinity, the earlier of G and beta z^2 dominates; beta is negative of order e^2 since l/H0<=1/(k+m)<=1/4+o(1). This leaves only, after passing to subsequences, P=l+d or P=2l+d with d=O(log e). These comparisons use |L-Z0|=0, |L-Z|=O(e^3 2^-e), all leading exponents below e by a linear gap, and j-P>=h. For example when P<2l but 2l may exceed e, P<=j-h<=(1-eta)e suffices for the dominance of G. In the second interaction D=0 has already been forced.

In the first interaction j/l -> (k+1)/(b+1)>=1 since P<j. Equality of this ratio means b=k. In that case j<l because E-kj>=h whereas delta=E-kl<h. Their gap Delta=l-j>=1 satisfies P=l-delta-(k+1)Delta. The nonresonant G then has magnitude at least (n j/(m l))2^((k+1)Delta) times the leading resonant geometric remainder, a factor >2 for large e since m+n<=k and 2^(k+1)>2(k-1). It also dominates both c perturbations by j-P>=h. No cancellation is possible. Thus in the first interaction j>l by a linear gap, and k>b. In the second interaction, j/l -> (k+2)/(b+1)>=2. Equality would give even k, contradicting D=0. Thus j>2l by a linear gap.

## 7. Mixed second interaction P=2l+O(log e)

Here k odd>=3,l odd and D=0. Since G/2^(-2l)=(-1)^(E+P) n j 2^-d has polynomial rational height, the second coefficient is forced to vanish exactly:

    beta+(-1)^(E+P)n j 2^-d=0.

Hence P odd, d odd and beta=-n j 2^-d; also alpha=-m l 2^delta. The negativity and order e^2 of alpha,beta give delta=log2 e+O(1), d=-log2 e+O(1). At this point the next terms are (gamma-2beta)z^3 and alpha_N z_N, with all others negligible relative to the earlier exponent (G's correction is at 2l+j, cross at l+j). The scaled limits at r=l/H0 are

    A=2(k-1)+3r, B=2-9r+9m r^2,
    U=4-24r+45m r^2-27m^2 r^3,

where alpha/(3m l^2/4)->-A, beta/(3m l^2/4)->-B, (gamma-2beta)/(3m l^2/4)->U. Since j>2l by a linear gap, r<=1/6+o(1), mr<=1/2, and U>=4-24r+(63/2)r^2>0 in the limit. If j/l does not tend to 3, whichever of the two terms comes first dominates (its exponent is below e by a linear gap: if j/l>3 then k>=5; if j/l<3 use j<= (1-eta+o(1))e). If j/l->3, then k+2=3(b+1), k>=7 odd, b even. Write Delta=j-3l=(delta+d)/(b+1)=O(1). Both terms must cancel exactly at third order; their signs force j odd, so Delta is even. But delta=E-kl is even because E,k,l are odd, and d is odd. Hence (b+1)Delta=delta+d is odd, impossible. This parity obstruction eliminates the only remaining mixed second interaction.

## 8. Mixed first interaction P=l+O(log e), away from ratio 2

Now G/z=(-1)^d n j 2^-d=:V, a polynomial rational. The first coefficient forces D+V=0 exactly. Since j>l by a linear gap, subsequent terms are (beta-D)z^2 and alpha_N z_N. If j/l<2, the latter dominates, contradiction. If j/l>2, the second coefficient forces D=beta; then beta=-V<0, so d even and d=-log2 e+O(1). Since j/l tends to a number greater than 2, k+1>2(b+1)>=4, so k>=4. In particular r<=1/6+o(1). The difference beta-alpha is positive of order e^2 (A-B>0), so t=beta-alpha>0, k odd>=5,l odd, and delta=log2 e+O(1).

The next pure resonant coefficient is gamma-beta, with scaled limit

    U'=2-15r+36m r^2-27m^2 r^3.

It is positive: mr<=1/2 implies U'>=2-15r+(45/2)r^2>=1/8 for r<=1/6. The next nonresonant term alpha_N z_N competes only if j/l->3; otherwise the earlier term dominates. If j/l->3, k+1=3(b+1), k>=5 odd, b>=1. Again Delta=j-3l=(delta+d)/(b+1)=O(1) and must be even by signs at third cancellation. The first/second exact identities and the third one yield

    (A-B)/B=(m/(3n))2^((b+1)Delta),
    U'=(n/m)(6k-18+81r)2^-Delta,
    2^(b Delta)=3 U'(A-B)/[B(6k-18+81r)].                     (C)

Here r<=1/9, mr<=1/2 and m+3n<=k. The right side in (C) is strictly between 1/4 and 4: B in [1,2], U'>=11/18, U'-B=3r(-2+9mr-9m^2r^2)<=3r/4, and

    6/7 <= 3(A-B)/(6k-18+81r) <= 11/6.

The lower product bound is (11/36)*(6/7)=11/42>1/4; upper bound is (13/12)*(11/6)<4. Therefore even Delta and b>=1 force Delta=0. But then (A-B)/B>=k-2 while m/(3n)<k-2. Contradiction. This disposes of j/l>2.

## 9. Mixed first interaction at ratio 2

Finally j/l->2, so k+1=2(b+1), k odd>=3, b=(k-1)/2. Write Delta=j-2l=(delta+d)/(b+1)=O(log e), v=2^-Delta and p=-(-1)^Delta v, so z_N=p z^2 exactly (irrespective of sigma). The first coefficient D+V=0 has already been forced. The second coefficient forces beta+V+p alpha_N=0 exactly, since Delta=O(log e), j>l by a linear gap, and 2l<e by a linear gap. Let tau=(-1)^((b+1)Delta). Since k odd and E odd, sigma=(-1)^delta, and (-1)^d=tau sigma. Put R0=(m l/(n j)) 2^((b+1)Delta)>0. Then t=sigma m l 2^delta, V=(-1)^d n j 2^-d, so t/V=tau R0. First cancellation is equivalent to

    V=-alpha/(1+tau R0).

The denominator cannot be zero since alpha<0. If Delta->+infinity then V/e^2->0 and p->0, contradicting beta/e^2 bounded away from zero (r<=1/(k+m+2n)<=1/6+o(1)). If Delta->-infinity, V/e^2 stays bounded while |p alpha_N|/e^2->infinity. Thus Delta is bounded and can be held constant. In the scaled limit (using 3m l^2/4), set

    A=2(k-1)+3r, B=2-9r+9m r^2,
    D_N=(n/m)(4k-8+24r), R0=(m/(2n)) v^(-(b+1)).

The first/second equations are V_scaled=A/(1+tau R0)=B+p D_N. The cross coefficient chi scaled tends to -90 n r^2 by the exact formula in Section 1. At third order the pure resonant term is gamma-2beta+D, the cross term is p chi, and the geometric N remainder contributes -p V (since G=V z and (1+z_N)^-1=1-p z^2+...). Using D=-V and the second equation, the scaled cubic is

    Z3=U'-p(B+D_N+90n r^2)-p^2 D_N.                          (D)

For k>=5, third cancellation requires (D) to vanish. We first use the second equation:

* Delta even, Delta<=0: tau=1,p=-v,v>=1. Then B=A/(1+R0)+v D_N, so B>=v D_N. Since m+2n<=k, D_N>=(4k-8)/(k-2)=4 while B<=2. Impossible.
* Delta even, Delta>0: v<=1/4, p=-v. Equation (D) is U'+v(B+90n r^2)+v(1-v)D_N>0, since U'>=1/8. Impossible for k>=5.
* Delta odd, Delta>0: v<=1/2, p=v. R0>1 because 2^(b+1)>k-1>=2n/m. If tau=-1, V_scaled<0 whereas B+vD_N>0. If tau=1, V_scaled<A/R0<= (2n/m) A v^(b+1)<v D_N, since 2A v^b<=A<4k-8+24r. Both contradict the second equation.
* Delta odd, Delta<0: v>=2, p=v. Equation (D) is negative, since U'-B<=3r/4 and B>=1/2, giving U'<2B. Impossible for k>=5.

At k=3, the mass condition forces m=n=1 and r=1/6, A=9/2,B=3/4,D_N=8,R0=1/(2v^2),tau=1. The odd negative case has B+vD_N>A, impossible. The even positive case requires B=A/(1+R0)+8v. At v=1/4 the right side is 5/2>B, and for all v<=1/16 it is <=(9/2)/129+1/2<B; there is no intervening positive even Delta. Thus the second equation alone excludes k=3. This closes the ratio-2 interaction, and with Sections 2-8 proves the theorem.

## 10. Scope and reproducibility

This argument covers **every** pair of linearly growing exceptional lengths and arbitrary fixed-support base, without a lower bound on their separation and without assuming a nonresonant offset. In particular equal-length *scales* and unequal multiplicities are included (the actual exceptional lengths must be distinct; repeated copies are represented by multiplicities). All case reductions are asymptotic along a purported infinite collision sequence and yield an existence threshold, not a numerically explicit cutoff. The analytic proof depends on the earlier beta root estimates and cumulant formula; the accompanying [scalar exact checker](../sims/check_two_moving_shadow_agent71.py) and [Lean core](../sims/DesaiTwoMovingAgent71.lean) verify the finite identities/inequalities, not the entire asymptotic analysis. The global odd K=3 question and sublinear or more numerous moving-length tails remain open. No original count increment.
