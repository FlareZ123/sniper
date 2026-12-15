# Rank-six periodic twelve-point excess: (40,52) and (46,46)

**Agent 90, 2026-12-15. Author-level partial theorems; independent review and scoped priority review pending.** Neither split can have a twelve-point odd-excess support of affine rank six. The (40,52) proof is analytic and, combined with the earlier unconditional affine-rank-at-most-five obstruction, closes its entire t=12 branch. The (46,46) proof has a small exact integer normal-form census and no factor search. Neither is a complete cardinality-split exclusion or additional original-problem count.

## 1. Common rank-six fiber lemma

Use the [rank-six (42,50) proof](rank6-periodic-twelve-42-50-agent90.md), Section1, for the group-ring argument: a twelve-point odd support T of rank6 has unique period v, its image in its affine span L modulo v is six affinely independent points, and each nonzero parity projection of a factor's L-fiber has weight at least6. In particular every L-fiber is even and its half-weight1 or2 consists entirely of doubled v-fibers.

If a factor is globally v-periodic, project the cover to order1024. In (40,52), the periodic factor projects to an indicator a' and the other to an integer multiplicity function b' (not necessarily an indicator); both masses are even. The original representation multiplicity is constant on v-cosets and equals a'*b' on the quotient. Write E'=a'*b'-J. For any integer function of even mass on a binary group its self-convolution is coefficientwise even (offzero terms pair, and at zero squares sum to an even integer). Therefore E'*E'=(a'*a')*(b'*b')-(2|a'||b'|-1024)J is coefficientwise divisible by4. In particular sum(E'^2) is divisible by4, so the projected odd support has cardinality divisible by4. But that support has exactly6 points. Contradiction. The same observation applies to (44,48) (whose full rank-six branch is not addressed here). For (46,46) the projected pair can be padded to (23,46), excluded by the [odd-factor budget](odd-hyperplane-descent-agent90.md): 714<978. Thus both factors in all these cases are nonperiodic in direction v.

Let d_A,d_B be their doubled v-fiber counts. If e=|A||B|-2048, the pointwise even count of representations using doubled fibers on both sides is at most E+1_T, hence

    4 d_A d_B <= e+12.

For (40,52), d_A<=17,d_B<=23,d_A d_B<=11. For (46,46), d_A,d_B<=20,d_A d_B<=20. On Q=G/L of order32, half-fiber weights x,y satisfy x*y=16J+F with sum F=e/4 and max F>=3 (all twelve T points lie in one L-coset). Any positive weight1 or2, also after further quotient projection, accounts entirely for that many v-pairs. The identity x_i^2>=3x_i-2d_i follows, where d_i counts doubled fibers in the corresponding coset.

## 2. Analytic (40,52) closure

Here x,y have masses20,26 and F mass8. Let s be the weighted XOR of y and project to Q/<s> if s is nonzero, otherwise keep Q. Denote the projected functions by primes, and M=16 or32. On this character subspace the transform Y' is 2 mod4 and nonzero; X' even. For each nonprincipal character with nonzero Fhat', |Y'|=2, |X'|=|Fhat'|/2, while X'=0 when Fhat'=0. In particular Fhat' is divisible4, and Fourier inversion of squared transforms gives

    x'*x'=(F'*F')/4+(384/M)J.

At M32 the [Walsh saturation theorem](quotient-saturation-agent90.md), Section1, proves that F' is two weights4 and x' is an indicator of 20 points (it is precisely the M32 case of that argument, regardless of the initial order N). All 20 units are v-pairs, contradicting d_A<=17.

At M16, the constant384/M=24 is even. Each offzero coefficient of an integer self-convolution is even, and the zero coefficient is congruent to total mass mod2. Thus every coefficient of F'*F' is divisible8, including its squared mass. Partitions of8 with maximum>=3 and square sum divisible8 are (8),(6,2),(4,4),(4,2,2),(3,2,1,1,1). The last is impossible: divisibility of Fhat' by4 makes the four odd positions XOR to0, hence an affine plane; the weight-two position lies outside. Its difference with an odd position has self-convolution exactly4 times an odd weight, violating divisibility8 (odd-odd differences lie in the plane direction, and the even-odd pair is unique).

Since M16, s≠0. The signed difference g between F weights in each s-fiber has Walsh coefficients 0 or ±8: on high characters Y is divisible4 and X even. If g≠0, one coefficient saturates its mass bound8, forcing all F in one point of each fiber and g equal to a fixed character sign times F'. Hence F' itself has Fourier spectrum 0 or ±8, so it is uniform on an affine flat (translate a support point to zero; saturated characters are exactly the annihilator of its span; invert). As max F'≥3, F' is (8) or (4,4). If g=0, F splits every F' weight equally, so max F>=3 forces F'=(8) or (6,2). This leaves three profiles.

For (8) or (6,2), Fhat' is nowhere zero and all nonprincipal Y' magnitudes are2. Parseval gives sum(y'^2)=(676+15*4)/16=46, the minimum square energy on16 entries of total26. Thus y' has ten twos and six ones, all of which are entirely v-pairs. This contradicts d_B<=23.

For (4,4), x' has squared mass24+32/4=32, so 3*20-32=28 <=2 d_A, hence d_A>=14. The pair budget d_A d_B<=11 forces d_B=0; every positive original y-weight is at least3. As g cannot be zero for this profile, F consists of two weights4 at distance u outside <s>. Project y along u to order16. The nonprincipal transforms in ann(u) cap ann(s) have magnitude2 (seven), and those in ann(u) outside ann(s) have magnitude4 (eight), since the latter product has magnitude8, Y divisible4 and X even. Thus the projected y has squared mass

    (676+7*4+8*16)/16=52 < 3*26.

Impossible when each positive weight is at least3, as holds also after projection. This closes rank6, and the earlier unconditional affine-rank-at-most-five theorem closes every other t=12 case for (40,52).

## 3. Exact (46,46) closure

Here masses x,y are23,23, F mass17. The rank-six lemma gives d_A+d_B<=21, including the zero case, so Q=sum x^2+sum y^2>=138-42=96.

Normalize weighted XORs of both factors to zero by independent translations, translating F consistently. All X,Y are 3 mod4 and all Z=Fhat are 1 mod4. At nonprincipal characters XY=Z with |Z|<=17; either one of X,Y is -1, or both are 3, or they are (3,-5) in either order. Denote the last two types by K_+,K_- with counts l,k; their Z values are 9,-15 respectively.

The [signed moment theorem](weighted-23-23-agent90.md), Section1, gives the exact identities

    Z^2-X^2-Y^2-4(Z+X+Y)-3=256*1_Kminus,
    X+Y+Z+1=16*(1_Kplus-1_Kminus)

off the principal, with principal defects -1024 and 64 (the second expression's principal value). Set G=x+y+F+delta_0, so Ghat has principal64 and other values +16,-16,0 on the indicated sets. At order32, putting f=sum F^2, Fourier inversion and Parseval give

    G(0)=2+(l-k)/2,
    f=Q+2l+6k-25,
    sum G^2=128+8(l+k).

As G is a sum of nonnegative functions, sum G^2>=Q+f+1, so 3l+k>=20. Also f>=71. Hence a peak p of F has P=F(p)>=5 (otherwise sum F^2<=4*17=68). Every K_+ character is positive on p (its negative F mass is4); every K_- character is negative on p (its positive mass is1). Therefore G(p)=2+(l+k)/2>=P, giving l+k>=2(P-2)>=6, so f>=83.

The affine span of the positive support of F is linear after XOR normalization. Its annihilator has order S. There the nonprincipal Z=17 is prime, so X,Y=-1,-17 in either order. Projecting x+y to the quotient by the span gives (64/S)J-18 delta_0, forcing S<=2 by nonnegativity. Thus affdim F>=4.

Finally the origin bound G(0)>=F(0)+1 and the exact Walsh dot product imply

    2+(l-k)/2 >= F(0)+1,
    2 sum_q F(q)G(q) = 68+9l+15k >= 2(f+F(0)).

The second inequality uses G>=F+delta_0 pointwise.

The [standalone checker](../sims/rank6_46_46_agent90.py) generates all partitions of17 with f>=83, support rank4 or5, by the same maximum-weight-origin basis normalization and restoration of weighted XOR as in the (42,50) proof. It enumerates 11,300 distinct arrays (not distinct affine orbits). For each, the exact Walsh transform counts available Z=9 and Z=-15 characters. Enumerate their possible l,k counts, requiring l+k even, l+k>=2(P-2), 3l+k>=20 and 2l+6k<=f-71. Then apply the two inequalities above. Local exact census:

    SUMMARY 11300 87 42 0

The columns are F arrays, scalar count pairs before origin test, survivors after origin, and survivors after dot-product test. No enumeration of K subsets, X/Y spectra or actual factors is required. The argument and finite checker close rank6 for (46,46). Rank-five periodic and larger/empty supports remain open. No original count change; no end-to-end Lean claim.
