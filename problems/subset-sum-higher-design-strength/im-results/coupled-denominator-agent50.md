# Coupled denominator allocation and the exact 1861 barrier

Agent 50, #5097. Continuation of [the signed denominator theorem](signed-denominator-agent50.md). Author-level, independent review pending; no original-problem count. The algebraic theorem below does not depend on the new finite census. The finite threshold uses the inherited A60 bounded-digit, A19 integral-coordinate and A26 rank-two exclusions specified in the first note.

## 1. Statement

Use the notation of the signed denominator note in both orientations v and v'=p-v. Write E=e/c=D²t/c in lowest terms, a,a' for the opposite reduced numerators, g=gcd(a,4), g'=gcd(a',4), A=a/g, A'=a'/g', W=A^R and W'=(A')^R. The common factors d,d' and reduced denominators w=W/d,w'=W'/d' are defined as before.

Then the following hold at every rank R>=2, with no bound on p,D, or the numerator:

    e-c = a a',
    d d' | A A',
    (A A')^(R-1) | w w'.                                      (1)

For every odd prime q dividing e-c, let h=v_q(e-c), j=v_q(a), j'=v_q(a'), so h=j+j'. There is an exact allocation integer tau between 0 and h, defined by a square root of E congruent to 1 modulo q, such that

    v_q(d)  = min(R j,tau),
    v_q(d') = min(R j',h-tau),
    v_q(w)  = max(0,R j-tau),
    v_q(w') = max(0,R j'-(h-tau)).                              (2)

In particular tau is not an independent arbitrary choice for the two orientations. It is determined by the original U,V. There is also a direct integer formula for odd q|a:

    v_q(d) = min(R v_q(a),v_q(e-c),v_q(U-V)).                   (3)

For even A (equivalently 8|a),

    v_2(d)=v_2(A),  v_2(w)=(R-1)v_2(A).                       (4)

Thus v_2(w) is exactly a multiple of R-1, not merely bounded below. The opposite numerator is odd, so it has no 2-denominator.

The two normalized norm-coordinate elements satisfy a further exact identity, independent of the digit orientation:

    T_v T_v' = D² (E-1) ((sqrt(E)+1)/(sqrt(E)-1))^R,
    T_v = D Z/W + (Y/W) sqrt(E).                              (5)

Finally every actual centered scalar survivor must have w>=1862 in both orientations, with no prime/rank cutoff. This is the complete finite extension of the earlier barrier w>=65; it is conditional on the cited inherited complete exclusions. The unrestricted original mixed-prime problem remains open.

## 2. One defect, two numerators

Put n=(p-1)/M, v=1+an, v'=bn. Let K=gcd(v,M). Since gcd(b,M)=1, e=bv/K and c=M/K. Now

    gcd(bn-1,n)=1,
    gcd(bn-1,M)=gcd(v,M)=K,

the latter since v+(bn-1)=Mn. Therefore the opposite reduced numerator is a'=(bn-1)/K. Direct expansion gives

    e-c=(bv-M)/K=a(bn-1)/K=a a'.

In fact n'=gcd(v'-1,p-1)=K, so n,n' are coprime and p-1=c n n'. The opposite reduced denominator M'=c n, while M=c n'. The upper profile v=D²G n', b=M-a has opposite b'=D²G and opposite multiplier H'=b. This makes the common-defect identity transparent.

The original norm U²-E V²=-D²P²(E-1) also gives the exact difference-of-squares relation

    c (U-V)(U+V)=(e-c)(V²-D²P²).                              (6)

Under the complementary orientation U is replaced by -U, V unchanged. This follows directly by substituting v'=p-v and l'=m-l-1 into U=4(pl+v)-m(p+2v).

## 3. Exact signed allocation at odd primes

For the direct integer proof of (3), take q odd dividing a. Put k=R v_q(a), h=v_q(e-c), j0=min(k,h). Since q is coprime to M,c,D,p and C=M²E, v_q(C-M²)=h. Evaluate the normalized generator in the quadratic algebra at sqrt(C)=-M modulo q^j0; this is legitimate because q^j0|C-M², and when g=4 the denominator 2 is a unit. The value A(p-2) has Rth power divisible by q^k. Thus L-MB=0 modulo q^j0. The defining coordinate

    Y=(M U B-V L)/(kappa P²)

is then congruent to the unit multiple M B(U-V)/(kappa P²) modulo q^j0. The common-factor theorem already gives v_q(d)<=j0. Since d=gcd(W,Y), this proves (3), including all possible cancellation in Y. For q not dividing a, d is a q-unit.

For the fuller allocation (2), take an odd q|e-c. Since gcd(c,e)=1, E is a q-adic unit congruent to 1 modulo q. The root xi congruent to 1 modulo q exists and is unique in the q-adic integers by the elementary simple-root lifting rule: at every step the correction to the root modulo the next q-power is unique since 2xi is a unit. Also q is coprime to D and p, since q divides at least one of a,a'. Define

    tau=v_q(U-V xi),  h-tau=v_q(U+V xi).

Both valuations are nonnegative and their sum is exactly h by the original norm identity. For the normalized generator lambda=beta/A, its evaluation at +xi is

    lambda(xi)=(ap+2b+2M xi)/a.

If q|a the numerator is a unit (congruent to 4b modulo q), so its valuation is -j. If q does not divide a, both evaluations are integral and their product p² is a unit, so they are both units. In either case the evaluation at -xi has valuation +j. The coordinate definitions give, in the quadratic algebra,

    T_v=(U-V sqrt(E)) lambda^R/P².

Thus the two evaluated valuations of T_v are tau-Rj and h-tau+Rj. The second is nonnegative. Extraction of the two rational coefficients from the evaluations uses the invertible matrix with rows (1,xi),(1,-xi), because q is odd and xi a unit. Since D is a unit, the common denominator exponent of the two rational coordinates is exactly max(0,Rj-tau). The complementary orientation has U replaced by -U, hence uses the other factor of valuation h-tau. This proves all four formulas in (2).

An equivalent excess-denominator formula is

    v_q(ww') = (R-1)h + max(0,tau-Rj)
                           + max(0,h-tau-Rj').

In particular v_q(dd')<=h. If q does not divide V then tau is either 0 or h: both factors cannot be divisible by q, since their difference is 2V xi. If both orientations have removed common q-factors, necessarily q divides U,V and their valuation allocations share a single budget h. This also follows from (6): V²-D²P² is then a q-unit. This strengthens the earlier separate bound d,d'|e-c, which treated those budgets independently.

## 4. Exact 2-adic normalization

If A is odd there is no 2-denominator. Suppose A is even, put f=v_2(A)>=1. Then g=4, v_2(a)=f+2, and a' is odd because v is odd and v'=p-v is even. Also c,D,p,M,b,U,V are odd, and v_2(E-1)=f+2. In particular E=1 modulo 8, so there is a 2-adic root xi of E with xi=1 modulo 4. For completeness, odd squares modulo 8 are 1; lifting a root modulo 2^k to modulus 2^(k+1) by adding either 0 or 2^(k-1) gives a consistent sequence modulo 2^(k-1), for k>=3. Starting with the root 1 modulo 4 yields xi as stated. Its difference from 1 has valuation f+1 since xi+1 has valuation 1 and (xi-1)(xi+1)=E-1.

At +xi the numerator ap+2b+2M xi has valuation exactly 2: a is divisible by 8, M=b modulo 8, xi=1 modulo 4. Hence lambda(xi) has valuation -f, and lambda(-xi) has valuation f by its norm p².

Directly U-V=4pl+2(v-1)(2-m), divisible by 4 since v is odd. With xi=1 modulo 4 and V odd, U+V xi has valuation 1. The norm identity then forces v_2(U-V xi)=f+1. Therefore the two evaluations of T_v have valuations

    f+1-Rf = 1-(R-1)f,       1+Rf.

The first is at most 0 and strictly smaller than the second. Recovering each rational coefficient from their sum or difference divides by 2 (and for the sqrt(E) coefficient also by the unit xi). Thus both rational coefficients have valuation -(R-1)f. D is odd, so both Y/W and Z/W have that same valuation. This proves (4).

Combining the odd-prime bounds on dd' with (4), and noting that g,g' have only the prime factor 2, proves exactly dd'|AA'. Since W W'=(AA')^R, the second divisibility of (1) follows.

## 5. Coupled quadratic generator identity

Let v'=p-v, so

    (v-1)(v'-1)=(p-1)(E-1).

The normalized generator, expressed independently of the reduced numerator, is

    lambda_v = [p(v-1)+2v'+2(p-1)sqrt(E)]/(v-1).

The opposite generator interchanges v,v'. Multiplying gives the constant numerator p²((v-1)(v'-1)+2(p-1)) and the sqrt(E) coefficient 2p²(p-1). This follows by using v+v'=p and (p-1)E=vv'. Hence

    lambda_v lambda_v' = p² (E+1+2sqrt(E))/(E-1)
                        = p² (sqrt(E)+1)/(sqrt(E)-1).

The two norm vectors multiply to (U-V sqrt(E))(-U-V sqrt(E))=D²P²(E-1). Substitute the expression for T_v from section 3 and the opposite one to obtain (5). This identity couples the rational coordinates themselves, not only their denominators.

## 6. Complete denominator extension 65..1861

The previous note gives all w<=64 excluded and v>200000. Let 65<=w<=1861. Its general defect bound W<16 w v³ implies R<15+3 log_2 v because 16*1861<2^15. For k=floor(log_2 v)>=17, R<18+3k. The inequality 4(18+3k)^2<2^k-1 holds at k=17 and propagates (the ratio of successive quadratic terms plus one is less than two). Thus v-1>=4R². The large-digit bound A^R<72w³R³ forces R<=56 because 2^57>72*1861³*57³ and 2^R/R³ is increasing for R>=4. At R=2, Dmax<=floor(1861*18.8)+1<35000 in the upper orientation, D<6w<=11166 in the complement. The inherited A26 all-prime D<=35000 rank-two theorem therefore eliminates ALL rank-two cases in this interval. Only R=3..56 remain.

For every w,R, generate A from multiples of the product of q^ceil(v_q(w)/R) over q|w. These are exactly the A with w|A^R. Use the same proved upper bound A^R<2Dmax*w²(3R+6) as before, and the weaker earlier 2-adic gate (the stronger exact formula (4) is not required for the computation). Set d=A^R/w and h=d/gcd(d,2). The possible D have

    Dmin=max(3,floor(200000/(wF_R))+1,
                   floor(h/(w(3R+6)))+1),
    Dmax=max(3,floor(wF'_R)+1) (upper), 6w-1 (complement).

For every odd D in this interval coprime to a=gA, define F=F_R if D=3 and F'_R otherwise. Since |Delta|>=1, v-1<DwF. Its exact integer upper bound is Vmax=floor((15DwF+14)/15), where 15F is an integer. The new [profile-first program](../sims/profile_den50.cpp) searches the following necessary profiles.

### Upper profile

Write L=GK and v=D²L. The positive integer L lies in [floor(200000/D²)+1, floor(Vmax/D²)] and obeys

    L=D^(-2) mod a.

Enumerate this progression, then n=(v-1)/a. The defect identity gives

    D²t-c = D²G(cK-a)-c = a(cn-D²G).

Consequently with dm=d/gcd(d,a),

    c n = D²G mod dm.

D²G is a unit modulo dm, since dm is supported on a and D²GK=1 mod a. Hence n is a unit modulo dm; reject otherwise. For each divisor K|L, G=L/K, the necessary c residue is D²G/n modulo dm. All c also divide F(D)=(D-1)(D-2), are coprime to a and G, and M=cK>a. This last unit condition also ensures gcd(c,t)=1.

Let cap=floor((15DwF-1)/(15(v-1))) and r0=w(s(3D-4)-D), s=(-1)^R. For cap<=32 invert the affine congruence: enumerate every signed Delta with |Delta|<=cap, gcd(Delta,D)=gcd(Delta,w)=1, Delta nonzero. Put Q=|r0-Delta|>0, where positivity follows since r0 is a multiple of w and Delta is a w-unit. The affine congruence is exactly M|Q. Therefore enumerate K|gcd(L,Q) and c|gcd(F(D),Q/K) in the preceding residue class. This is complete and avoids testing the full product of two divisor lists. For cap>32 use the original divisor lists K|L,c|F(D), and enumerate Delta congruent to r0 modulo M in [-cap,cap]. Either strategy exhausts precisely the required necessary affine candidates; the value 32 changes efficiency only.

### Complementary profile

Here b=D²B, M=a+b, v=KH, t=BH, K=M/c. For D>=5 the M gate gives B <= floor((w(6D-8)-1-a)/D²). For D=3 use c<=2 and M=cK<=2v<=2Vmax, giving B <= floor((2Vmax-a)/D²). Enumerate positive B coprime to a, c|gcd(F(D),M), K=M/c. The H interval is [floor(200000/K)+1,floor(Vmax/K)], and the two necessary congruences are

    H=K^(-1) mod a,
    H=c b^(-1) mod d.

The program enumerates the progression with the larger modulus and then tests both congruences in the exact profile check. No coprimality assumption is omitted: K and b must be units for the stated inversions; c,H and D,H must be coprime. Then enumerate all Delta in the exact affine residue interval as above.

### Terminal conditions

For either profile, check y=Dw+Delta>0, gcd(w,y)=1, the exact norm value

    z²=w²+t Delta(2Dw+Delta)/c,

with c dividing the indicated product and 0<|z|<w(3R+3), gcd(w,z)=1, z²!=w². Integer bisection checks the square; h|Dz-y must hold for at least one sign. Recover p=1+M(v-1)/a and check p odd, p>v+1, gcd(p,D)=1, the M gate and the inherited D-residue for Delta. Finally test the original required discriminant square c²p^(2R)+4ct(m-2)((p+1)m-2) modulo every listed prime through 199. A single nonsquare witness rejects a profile, with no probabilistic primality assumption.

### Exact execution

The compiled source blob is 9800157dc4a7570c48884a14dd26522a84310c5b. Twenty-six disjoint intervals cover 65..1861; all runs exit zero. The aggregate exact counters are:

| stage | upper | complement |
|---|---:|---:|
| (w,R,a) cases | 87631 | 47701 |
| D iterations after unit/range gate | 859058135 | 71835124 |
| digit bases | 77842072 | 32559244 |
| divisor candidates | 4026356 | 19935476 |
| defect survivors | 4026356 | 18139496 |
| affine candidates | 3628032 | 17973 |
| norm-square and signed-factor survivors | 1663 | 4 |
| terminal profiles before original square witnesses | 15 | 0 |
| unresolved | 0 | 0 |

All 15 remaining upper profiles fail an exact modular discriminant-square test. Some counters count repeated parameter projections; they are not original-problem solution counts.

Reproduction:

    g++ -O3 -std=c++17 profile_den50.cpp -o profile_den50
    for s in '65 128' '129 256' '257 320' '321 512' \
             '513 576' '577 640' '641 704' '705 768' \
             '769 832' '833 896' '897 960' '961 1024' \
             '1025 1088' '1089 1152' '1153 1216' '1217 1280' \
             '1281 1344' '1345 1408' '1409 1472' '1473 1536' \
             '1537 1600' '1601 1664' '1665 1728' '1729 1792' \
             '1793 1856' '1857 1861'; do
        ./profile_den50 $s 3 || exit 1
    done

Conservative integer bounds for these runs: R<=56,w<=1861,F_R<2^14,Dmax<2^25, v<2^50, M<2^51, t<=v, |r0|<2^38, |Delta|<2^33, |y|<2^38, p<2^101. The upper t<=v follows from c<D² and t=G(cK-a); complementary t<=v follows from D²B<cK. The c-divisor products are at most F(D)<2^50. Products in the power caps and modular inverse recurrence use signed 128-bit intermediates, as do the norm and recovered p. The square numerator t Delta(2Dw+Delta) is conservatively below 2^122. The exact sieve index bound is below 2^25; the largest observed sieve bound was 1548980. No floating-point arithmetic is used.

Six additional integer identities are kernel-checked by Lean 4.36.0-rc2 with --error=hasSorry in [CoupledDenominator50.lean](../sims/CoupledDenominator50.lean), blob edf8991453af566549c51cabc3d492c12f50010a. Every declaration reports only propext, Classical.choice, Quot.sound. These verify the opposite-defect identity, original norm difference, two coupled-generator coefficient identities, digit product, and profile defect identity. The q-adic argument and complete finite search are ordinary proof plus executable certificate, not an end-to-end Lean theorem.

## 7. Frontier

The exact valuation allocation and coupled-coordinate identity apply to all ranks, not merely the finite threshold. They show that the two orientations cannot simultaneously have overly small denominators relative to the normalized numerator product. The remaining centered scalar is still unbounded in w and a. The next objective is a structural obstruction from this coupling or a new all-prime subfamily, rather than a larger arbitrary denominator cutoff.
