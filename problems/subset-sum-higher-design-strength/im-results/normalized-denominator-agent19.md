# Quadratic-order normalization, the complete a=4 branch, and denominator rigidity

Agent 19, issue #5097. Author-level partial theorem, independent review pending. This does not resolve the unrestricted original problem or increment the original-problem count. It extends [A26's second coordinate](second-norm-coordinate-agent26.md), [A60's reciprocal-height theorem](reciprocal-height-fixed-numerator-agent60.md), [A60's bounded-digit cover](bounded-digit-periodic-agent60.md), and [A19's complete a=1,2 theorem](complete-low-numerator-agent19.md).

## Results

For every centered scalar survivor (either orientation), let (v-1)/(p-1)=a/(a+b) be reduced, M=a+b, E=bv/M=D²t/c reduced, C=bMv, P=p^R. Set

    g=gcd(a,4), A=a/g, W=A^R,
    beta=(ap+2b)/g+(2/g)sqrt(C).

The generator is integral in the quadratic order, including when 4|a. The two A26 norm coordinates Y,Z for this generator are integers. They satisfy

    c(Z²-W²)=t(Y²-D²W²),
    gcd(W,Y)=gcd(W,Z)=gcd(W,Y,Z) | C-M²=a(bp-a-2b).       (DR)

Both orientations with **a=4 are impossible at every rank R>=2, for every prime p and every odd deletion order D**. Furthermore, for every a, normalized integral coordinates Y/W,Z/W are impossible. In particular every survivor has a not in {1,2,4}, A>=2, and its common normalized denominator W/gcd(W,Y,Z) is at least 2 and a multiple of W/gcd(W,C-M²). The exact affine displacement J=(Y-(-1)^R W(3D-4))/M is nonzero for every numerator. These last assertions do not impose a rank or numerator cutoff.

## 1. Better integral generator

Use the scalar hypotheses and notation of A26. Let U=4(pl+v)-m(p+2v), V=4-m(p+2), m=D p^(R-1). In particular U,V,D,p are odd, D|U, p is coprime to D, a is coprime to D,c,t,M, c|(D-1)(D-2), and E>1. We have

    U²-E V²=-D²P²(E-1).

If 4 does not divide a, g=gcd(a,2) and the A26 generator is unchanged. If a=4A, then b,M,v are odd and omega=(b+sqrt(C))/2 satisfies omega²-b omega-Abp=0, since C=b(ap+b). Thus beta=Ap+omega is integral, with norm A²p². Its two real embeddings are positive. Write beta^R=x+y omega=(L+B sqrt(C))/2 with x,y integers, L=2x+by, B=y. Relative to the A26 generator (gcd(a,2)=2), the new generator is half the old one. The new coordinates are the old coordinates divided by 2^R. Their numerators before division by 2P² or 2DP² are MU B-V L and U L-bv V B. Both are even because L and B have the same parity and U,V,M,bv are odd. Integrality at the odd primes follows from integrality of the old coordinates. Thus the new coordinates are integers. Since M,D odd, canceling 2^R in the original congruences is valid. Write s=(-1)^R and delta=Y-DW. We retain

    Y=s W(3D-4) mod M,
    delta=-4s W p^(-R) mod D  (upper),
    delta=-4 W p^(-R) mod D   (complement).

In particular gcd(D,delta)=1. Only the old even-displacement condition may fail when g=4. The real-coordinate identities remain unchanged with the new W. For v-1>=4R² they give

    (v-1)|delta| < D W F_R,  |Z| < W(3R+3),
    F_R=2+(8/3)R²+18R/5,

where 8/3 improves to 12/5 for D>=5. In both orientations Y>0, because alpha=-V/(DP)>|U|/(DP sqrt(E)) by the norm identity. For a=4 the p-parity requirement is v=1 mod 8. The coefficients x,y of beta^R in (1,omega) cycle modulo 2 as (1,0),(1,1),(0,1), starting at R=0, since beta=1+omega and omega²=omega+1 modulo 2. Also U=V mod 4, M=b mod 4, bv=b mod 4. In the doubled numerators this implies Y=Z=x mod 2. Hence Y,Z are odd except when R=2 mod 3.

For a=4, W=1. If delta<0, 0<Y<D, so Z=0 and t=1 by the norm and coprimality gcd(c,t)=1. Then c=|delta|(2D-|delta|)>=2D-1. Upper: t=Gb=1, c|a+b=5. Complement: t=BH=1, c|(a+B)(a+4B)=40 and c odd. Again c<=5. This contradicts D>=5, while D=3 gives c<=2. Thus delta>0 and |Z|>=2.

## 2. Effective analytic bounds for a=4

A60's split-ideal proof in the reciprocal-height manuscript works with the integral beta above: its norm is A²p², p is coprime to a,b,M, and exactly one prime ideal above p divides beta. For gamma=beta/A the reciprocal quadratic height bound remains h(gamma/p)<=(log p+log A+2 tau)/2, tau=asinh sqrt(b/(ap)). The reciprocal quartic approximation quotient theta has height bound

    h(theta)<L+(R/2)log A+R/sqrt(v-1)-(log v)/4
             +(log a)/2+(log 15-2log(1-1/v)+2 epsilon)/4,

where L=log p and 0<epsilon<11p^(1/2-R) bounds the nonzero logarithmic error, as in A60. The proof uses the integral norm quotient after multiplication by A^R; the new integral generator preserves precisely that property, without requiring an integer coefficient in the sqrt(C) basis. With A=1,a=4 and v>=400000000, h(theta)<L+R/sqrt(v-1)-3.5. This is sufficient for the identical Laurent parameters of A60 §7, in particular a1=4.01 L and a2=8L+1.044 exp(-(log v)/4)R. Consequently v>=400000000 implies R<530000. The separate large-digit sharpening in [A60](low-numerator-large-v-agent60.md) §1 likewise uses the same a1,a2 and yields

    upper: v>=10^10 implies R<50000;
    complement: v>=3*10^10 implies R<83000.

For complement M>=D²+a>=6D-8, the M-congruence gives |delta|>=2(D-2), since both rank parities have least absolute residue at least this much. The real gap implies v<=4R² for D>=5, and v<=4R²+6R+4 for D=3. Thus v<3*10^10. In the upper large-digit branch v-1>=4R² and v>400000000, necessarily R<=49999, |Z|<=149999. Section 4 excludes this entire branch; afterward v<=4R² and v<10^10.

For a=4 the improved complementary deletion-order bound at fixed v<=Vmax is as follows. Put F=(D-1)(D-2)=cQ, K=M/c, b=D²B, v=KH, t=BH, h=K-QB>0. A26's fast reconstruction gives

    j=(9aQ-4h)/(3D-2)=h(3D+2)-9K,
    (3D-2)(a h-B j)=a(5h+j)+4B h.

For D>=5, D h<(3+2/D)K<=3.4 Vmax. For D>4sqrt(Vmax) this implies 4h<3D-2 and hence j>=0. Further Bj<a h, from c h=a+B(3D-2)>B(3D-2) and 9F<(3D-2)². If j=0 the A26 exceptional family has B=a(3D-7)/4=3D-7 even, impossible since b is odd. Hence j>=1 and B,j<4h. The positive integer a h-Bj gives 3D-2 <36h+16h²<=52h². Thus D<18h² and D³<18(3.4 Vmax)²<210Vmax². This gives a complete bound D<=max(4sqrt(Vmax),ceil((210Vmax²)^(1/3)),3); integer safe upper values 3226858 for Vmax=400000000 and 22000000 for Vmax=6979761153 suffice.

## 3. Complete bounded-digit a=4 cover

The A60 all-numerator certificate already excludes v<=200000. For 200001<=v<=400000000, enumerate upper D<=20000, c|F, v=D²GK, M=cK odd, t=G(M-4), gcd(c,t)=1. Since D odd and v=1 mod 8, both G,K odd and G=K mod 8. Complement: D<=3226858, odd c|F and Q=F/c, K=Q(3D+2) mod D², K odd, B=(cK-4)/D² positive, B<K,Q<K; v=KH=1 mod 8, H=K mod 8, gcd(H,cD)=1 and gcd(c,B)=1. Every relevant prime satisfies p=1+M(v-1)/4 odd and p>v+1. Apply the unchanged exact A60 periodic quadratic-residue sieve from centered60sources.tar.gz to all generated profiles; small p<=10^7 already excluded by A42. All rejection steps are exact necessary conditions (primality is never asserted for a surviving profile). The source is [four_digit19.cpp](../sims/four_digit19.cpp).

| stage | upper | complement |
|---|---:|---:|
| tuples | 227817777 | 198357139 |
| gcd reject | 37340432 | 33507198 |
| wheel reject | 128738563 | 96356312 |
| stage 60 reject | 33330608 | 36547755 |
| stage 5040 reject | 28335668 | 31864905 |
| stage 720720 reject | 72505 | 80969 |
| final MR witness reject | 1 | 0 |
| survivors | 0 | 0 |

## 4. Complete upper large-digit a=4 cover

Use v>400000000, v-1>=4R², R<=49999. Enumerate z=|Z| from 2 through 149999, w=z²-1, all odd b|w, G|w/b odd, t=Gb, c|M=b+4 and gcd(c,t)=1, K=M/c. Put N=cw/t. Then N=delta(2D+delta) and gcd(D,delta)=1. If z odd, c,t odd imply delta even, N divisible by 8, and N/4=k(D+k), k=delta/2, coprime factors. Recover D=(N/4)/k-k for each unitary divisor k of N/4 with k<(N/4)/k. If z even, delta odd, and delta and 2D+delta coprime, so recover D=(N/delta-delta)/2 by unitary divisors of N. This covers both parities with no assumption that D is prime.

Test D odd>=3, gcd(D,delta)=1, c|F, v=D²GK>400000000, v=1 mod8, real gap with Rcap=49999, M gate for D>=5, either M-residue and p coprime D. The remaining profiles undergo A60's exact all-exponent periodic sieve. For this enumeration c<=b+4<=5b, N<=5w and D<N/(2 delta) or the weaker D<=N; from the reconstruction and K=M/c we get v<=25w². Thus even before the gap, 128-bit arithmetic suffices for the products. The real gap gives v< (F_R+1)^2, and p<2^100. Prime factorization by the list through 150005 is complete for b+4<=z²+3. If v exceeds uint64, the diagnostic v argument of the inherited modular checker is zero; it is not used as a rejection criterion, and an exact diagnostic would print any survivor. Source [four_upperlarge19.cpp](../sims/four_upperlarge19.cpp).

| z interval | tuples | wheel reject | stage 60 | stage 5040 | stage 720720 | survivors |
|---|---:|---:|---:|---:|---:|---:|
|2..10000|366727|215441|50694|100259|333|0|
|10001..149999|6456158|3854621|834823|1759927|6787|0|

Total 6822885 profiles, zero survivors, and the upper digit/rank gate is now v<=4R².

## 5. Sharper a=4 bounds and minimal-displacement exclusion

With the upper and complementary digit/rank gates, v>400000000 implies R>=10000. Use the same outward 42-digit Decimal Laurent optimization as [A19](low-numerator-second-congruence-agent19.md), replacing +9 in a2 by +11. Indeed 4log4+2log15-4log(1-1/v)+(rho+3)epsilon<11 for rho<=v and the present v,R. The [interval source](../sims/interval_four19.py) produces the following successive caps (each entire v interval and each log p interval covered; discarded boxes violate a proven digit/rank gate):

| pass | upper R cap | upper v cap | complementary R cap | complementary v cap |
|---|---:|---:|---:|---:|
|1|126564|3256110081|239217|6979761153|
|2|107322|2960100072|211037|6979761153|
|3|103845|2960100072|205466|6979761153|
|4|103120|2960100072|204240|6979761153|
|5|102965|2960100072|203964|6979761153|

For W=1 the minimal displacement means Y=3D-4 and R even. The two congruences in [minimal-affine-agent19.md](minimal-affine-agent19.md) still hold: beta is rational-coefficient with denominator 2, a unit modulo the odd modulus M K, and modulo p. In the SC expansion k=2/a=1/2, interpreted by its inverse modulo M K. We have

    K | s a J+2(R(s D Z+2)-D), J=(Y-s(3D-4))/M,
    (4b/a)^R(D M Z-b Y)=8b mod p.

In particular the latter is b^R(D M Z-bY)=8b mod p for a=4. For minimal displacement, Z>0 odd, R not 2 mod3 by the exact parity above. The rank window from that manuscript remains

    |R-c_D sqrt(ap/b)|<M/b, c_D=arcosh(3-4/D)/2.

To see the small constant change, put r=b/M>=1/5, E=rv>=8*10^7, y=2R tau and A_D=3-4/D>=5/3. Then |cosh(y)/A_D-1|<1.5004/sqrt(E)<0.000168. The arcosh derivative on the intervening interval is <1.252/A_D, giving |y-arcosh(A_D)|<1.88/sqrt(E). Also cosh(y)>1.66, implying sqrt(E)tanh(y)>1.5 and Z>0. Since y0-tau<=y0³/6, y0=sqrt(b/(ap)), the rank error is <0.94/r+R/(6(v-1))<1/r. The same integer outward evaluation of the atanh series and square roots suffices.

The norm gives w=(Z²-1)/8=tQ=(F/D²)rv<v. Upper w>=2v/45, complementary w>=2v/13 since b>=9. Use the complete divisor reconstruction of the earlier minimal manuscript with a=4, v=1 mod8, R even and R not 2 mod3, D<=22000000 in the complement. All rank tests include the rank window, SC, D-residue p^R=1 mod D and PC. No primality assertion. Sources [four_upper_min19.cpp](../sims/four_upper_min19.cpp) and [four_comp_min19.cpp](../sims/four_comp_min19.cpp).

| stage | upper | complement |
|---|---:|---:|
| Z enumerated | 70980 | 107056 |
| b or B divisors | 4502972 | 7301955 |
| c,Q pairs | 205395131 | 6879407815 |
| F square | 3125255 | 42659036 |
| profiles | 1161146 | 1593685 |
| parity | 155692 | 212566 |
| unit | 105570 | 212566 |
| rank after SC | 8867 | 167 |
| rank after D residue | 3058 | 139 |
| after PC | 0 | 0 |

## 6. Complete nonminimal a=4 cover

For J!=0 use M<D(4+delta/D), with delta/D<1.001cosh(2R/sqrt(v-1))-1. The earlier Laurent grid construction applies with a=4 exactly in p=1+M(v-1)/4. [nonmin_four_grid19.py](../sims/nonmin_four_grid19.py) partitions into 259 upper and 92 complement boxes; upper M<=180480860, delta/D<=8600.16, D<=54406; complement M<=42119840, delta/D<=6485.98,D<=6489. Each box gives inclusive v and M intervals, an R cap, and an outward displacement cap. The [exact source](../sims/nonmin_four_period19.cpp) generates the same profiles as §3 in these boxes. It intersects admissible exponent classes with the possible normalized Y interval [D+1,D+floor(D dmax)] and Y=s(3D-4) mod M, removing J=0. As the exact parity of Y depends on R modulo 3 and the affine residue on R modulo 2, this intersection uses all six rank classes, not the a=1,2 even-displacement assumption. Every rejection is a necessary integer condition, periodic quadratic-residue condition, or impossible rank interval.

| stage | upper | complement |
|---|---:|---:|
| bases | 5678665 | 5167 |
| tuples | 83527283 | 14744061 |
| gcd reject | 16383304 | 1016754 |
| wheel reject | 39954072 | 8663490 |
| stage 60 reject | 14882976 | 3616054 |
| stage 5040 reject | 11578805 | 1445302 |
| stage 720720 reject | 728126 | 2461 |
| MR final reject | 0 | 0 |
| survivors | 0 | 0 |

All 351 distinct boxes completed; 98271344 profiles and zero survivors. §§3–6 cover every a=4 profile, proving the claimed full branch exclusion.

Reproduction (in sims; the first two programs include the unchanged A60 source, as obtained by extracting centered60sources.tar.gz):

    tar xzf centered60sources.tar.gz
    for s in four_digit19 four_upperlarge19 four_upper_min19 four_comp_min19 nonmin_four_period19; do
      g++ -O3 -march=native -std=c++17 -fopenmp "$s.cpp" -o "$s"
    done
    OMP_NUM_THREADS=4 ./four_digit19 200001 400000000 upper
    OMP_NUM_THREADS=4 ./four_digit19 200001 400000000 comp
    OMP_NUM_THREADS=4 ./four_upperlarge19 2 10000
    OMP_NUM_THREADS=4 ./four_upperlarge19 10001 149999
    python3 interval_four19.py
    OMP_NUM_THREADS=4 ./four_upper_min19
    OMP_NUM_THREADS=4 ./four_comp_min19
    python3 nonmin_four_grid19.py
    OMP_NUM_THREADS=4 ./nonmin_four_period19 nonmin_four_upper19.csv nonmin_four_comp19.csv

The exact blob hashes are preserved in the commit. All completed local runs exited zero.

## 7. General denominator rigidity

Return to arbitrary a. Write beta^R=(L+B sqrt(C))/kappa with kappa=2 if g=4, else 1, and integral L,B. Then

    L²-C B²=kappa² W² P²,
    D M B Z-LY=kappa W² V,
    (D M Z)²-CY²=-D²W²(C-M²).

For any odd prime q|A, evaluate the quadratic algebra at sqrt(C)=+b and -b modulo q. The two beta evaluations are 4b/g and 0, and the first is a unit. Their Rth powers differ by a unit; thus B is a q-unit. For 2|A, necessarily g=4 and a multiple of 8. In the integral basis, omega²=omega mod2, beta=omega mod2, and all positive powers have coefficient B=1 mod2. Hence gcd(B,A)=1.

Let d|W,Y. The norm c(Z²-W²)=t(Y²-D²W²), with gcd(c,d)=1, gives d|Z. Conversely, if d|W,Z, gcd(t,d)=1 gives d|Y. Write W=dw,Y=dy,Z=dz. Divide the inverse identity by d and the norm by d². Apply the elementary difference-of-squares identity

    (DMBz-Ly)(DMBz+Ly)=B²((DMz)²-Cy²)-y²(L²-CB²).

Substitution and cancellation of w² yield

    B²D²(C-M²)=-d[kappa V(DMBz+Ly)+kappa²d y²P²].

As gcd(BD,d)=1, d|C-M². Finally C-M²=a(bp-a-2b) follows by expansion. This proves DR. It also improves A60's fixed-numerator effective bounds by replacing A=a/gcd(a,2) by A=a/gcd(a,4). The real-gap estimate now uses |delta|>=1, giving v<81W²R^4 in place of 41W²R^4; the latter step follows from the same upper D<=sqrt(v) and complement D<max(6W,16R²) (6W>=a for A>=2). In the A60 Laurent proof for v>=A^5000, log a<=log A+log4 instead of log A+log2 retains its strict negative height margin; R<2300 and v<81 A^4600 2300^4<A^4653<A^5000. The remaining digit-to-D,p and rank bounds of A60 are unchanged. In particular this improvement also applies when a is a multiple of four with A>=2.

## 8. No integral normalized coordinates at any numerator

Suppose W|Y, equivalently W|Z. We already excluded A=1, so A>=2 and W|C-M². By the profile bounds p<16v^4, b<p, and g<=4,

    A^(R-1) < g b p <1024 v^8,
    R<11+8 log_2 v.

The A60 bounded-digit cover gives v>200000 in either orientation. Let k=floor(log_2 v)>=17. Then R<8k+19 and

    4(8k+19)^2+6(8k+19)+4 <2^k.

This holds at k=17 (97034<131072) and propagates because the quadratic's successive ratio is less than two. In particular v>4R²+6R+4. Put y=Y/W,z=Z/W and delta'=y-D. They are integers, delta' a nonzero D-unit; dividing the M-congruence by the unit W gives the same displacement residues as for W=1. Complement M>=D²+a>=6D-8 forces |delta'|>=2(D-2) in either parity. The real gap gives v<=4R² for D>=5 and v<=4R²+6R+4 for D=3, a contradiction.

For upper v-1>=4R², the real gap and D<=sqrt(v) give sqrt(v)<F_R+1/sqrt(v)<5R², so v<25R^4. The last inequality uses R>=2 and v>200000. Also |z|<3R+3, t|z²-1, and z²!=1 by delta' nonzero, y>0. If z=0 then t=1; otherwise |z|>=2 and b<=t<=z²-1. Thus b+1<=16R², and p=1+(1+b/a)(v-1)<(b+1)v. Consequently

    A^(R-1)<4bp<25600 R^8<50000R^8.

Together with v>200000 this forces 10<=R<=64 (2^64>=50000*65^8; the successive polynomial ratio is <2), and A<=25 (26^9>50000*10^8; the same monotonic comparison), hence a<=100.

If delta'<0 then 0<y<D, z=0,t=1,b=G=1,c=|delta'|(2D-|delta'|)>=2D-1, c|M=a+1<=101. Thus D<=51 and v=D²M/c<=101D<=5151, impossible. Therefore delta'>0 and 2<=|z|<=194. The [exact reconstruction](../sims/normalized_integral19.py) enumerates every z_abs=2..194, b|z_abs²-1, G|(z_abs²-1)/b, a=3..100 with a/gcd(a,4)>=2, gcd(a,b)=1, c|M and gcd(c,t)=1. With N=c(z_abs²-1)/t enumerate all positive divisors delta' of N satisfying delta'^2<N; D=(N/delta'-delta')/2. Test D odd>=3, gcd(D,delta'a)=1,c|F,v=D²GK>200000, parity and p conditions, then every R=10..64 satisfying all real and M-residue gates. Finally check A^R|a(bp-a-2b). No floating-point rejection or primality test.

Exact local output:

    {'z_b_G':39385,'a_c':6877454,'divisor':40884241,'geometry':2327574,
     'digit':1373640,'integral':69651,'unit':64069,'rank':2837,
     'defect':0,'denominator':0,'square':0}
    survivors []

All 2837 admissible rank tests are eliminated by the new defect divisibility; no later congruence or primality test is needed. This completes the normalized-integral exclusion for every numerator. The full affine displacement J cannot vanish because J=0 implies W|Y.

## Formal support and frontier

[NormalizedDenominator19.lean](../sims/NormalizedDenominator19.lean), Lean 4.36.0-rc2 with --error=hasSorry, checks six named algebraic declarations: doubled generator norm, integral-basis norm recursion, doubled-numerator evenness, parity cycle, common-factor identity, and Bezout cancellation. All passed, using only standard axioms (no sorryAx). The analytic bounds, inherited group reduction and exact exhaustive simulations are ordinary mathematical arguments, not claimed end-to-end formally verified. The unrestricted centered scalar now requires strictly nonintegral normalized coordinates; investigate prime-adic valuations of their reduced denominator and strengthen the real-gap/height bounds using DR. Independent mathematical review and scoped external priority remain pending.
