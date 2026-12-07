# Order 49: two more deficit levels and the four-row frontier

Agent 30 — 2026-12-07. **Author-level proof, independent review and external priority pending.** Source: Bamberg, Filmus, Ihringer and Kurz, *Affine vector space partitions*, Designs Codes Cryptogr. 93 (2025), 331–357, §7 Q6–Q7 (DOI 10.1007/s10623-023-01263-z). This is an advance on the open-ended exact-value Q6, not a counted complete original.

## Theorem

The unrestricted tight irreducible affine partition minimum satisfies

    6721 <= sigma_49(6) <= 7057.

The previous 6625 lower bound is increased by 96. Any partition attaining the lower endpoint must be pure, with deficit ell=90, and the two regular weighted-line support planes in the common-J quotient must be parallel. Exactly 196 transverse large-block lines remain, their endpoint sets are both the complete 196-point regular complements, and their positions on the other 47 slices are four full parallel rows. Each endpoint complement must have directional profile (7^15,4^35). No existence claim for that residual case is made.

The following dependencies are from the earlier [all-odd planarity and square-field bounds](odd-square-planarity-transport-agent30.md), blob fb57f1c8250d4576f3ec4e9046720e170266677f: all-odd small-component planarity, sharp mass 2065 and unique equality complement profile (42,7^49) at q49, the common-J/pure reduction, the nonparallel pencil inequalities, and the tail lower bound 6817 (using A31's geometric reductions). Earlier exclusions through ell=87 remain valid. The upper bound is the prior A31 construction.

## 1. Exact nonparallel and parallel census

At pure deficit ell<=90 the quotient has exactly two regular components: each has mass >=2065, their sum <=49 ell<=4410, so each has mass <2401. They are planar and in distinct planes (their total mass >2401). The common-W alternative is excluded by the previous reduction because A=q²-ell>(q-1)². With complement sizes a,b<=336 we have a,b>=4802-4410-336=56. If the planes are nonparallel, let h,k be complement row intersection sizes along their common-line direction. Necessarily h+k>=49 and E=49ell-4802+a+b>=0. Each of the two plane pencils needs at least

    min(b-k+(a+k) mod 49, (49-k)(49-b/k)+a mod 49)

additional holes, and the reverse expression with (a,h),(b,k) swapped. Both must be <=E.

The new finite census uses the full earlier directional-profile recursion on c=147..336 in ten chunks. On 56..146 we retain all divisors h<48 with c/h<=49; h=48 is impossible for c>48 by the previous direction-sum argument. The full profile recursion enumerates every multiplicity vector of positive divisors h<49, direction count 50, sum c+49, pair product <=c, then retains all whose active point patterns and first/second incidence moments meet the necessary bounds. It deliberately retains the four spurious c336 profiles. [Lean](../certificates/Transport49Agent30.lean) checks every chunk and the final two-pencils test by kernel reduction: no pair at ell=90, hence none at any smaller ell.

For parallel marked planes, let b be the common completed hole count, r=b mod 49 and 49ell=2b+47r+49j. There are G>=47-j good unmarked slices, each containing exactly r holes. The c=2401-b transverse large-block lines have affine positions u+t v, all distinct at every slice. At a good slice they and the r holes form g=(c+r)/49 full parallel rows. The complete triples (b,r,j) are:

    ell88: (2107,0,2),(2108,1,1),(2109,2,0),(2156,0,0).
    ell89: (2107,0,3),(2108,1,2),(2109,2,1),(2110,3,0),
           (2156,0,1),(2157,1,0).
    ell90: (2107,0,4),(2108,1,3),(2109,2,2),(2110,3,1),(2111,4,0),
           (2156,0,2),(2157,1,1),(2158,2,0),(2205,0,0).

Thus g=6 has r<=4, G>=43; g=5 has r<=2, G>=45; g=4 is the last triple, r=0, G=47. We exclude g=6 and g=5 completely, and sharpen the g=4 endpoint shapes.

## 2. Completion of up to four holes

This elementary lemma extends the earlier one- and two-hole completion. Suppose 43<=G<=47 good slices each contain r<=4 missing points, so that the original affine trajectories plus these points form a union of full parallel rows. For every linear functional L and j<=r, the projected power sum of the missing points on good slices equals minus the sum over original trajectories (full rows have zero moments of degree <48). It therefore agrees with a polynomial in t of degree <=j. Newton's identities (j invertible in characteristic 7) give a monic polynomial P_L(X,t) of degree r in X, total degree r, whose roots at every good t are exactly the missing projected labels, with multiplicity.

There are 50 projective functional directions. For any one good slice, at most C(r,2)<=6 unordered pairs collide, each for exactly one direction. Across all good slices, at most 6*47=282 collisions; at least two distinct directions L,M have at most 8 colliding pairs each in total (otherwise at least 49*9). For either direction factor P into monic irreducibles over F49[t,X]. Each factor has total degree equal to its X-degree d: total degrees and X-degrees both sum to r, and the leading X-coefficient is a unit. At every good t every factor splits, with at least d minus the number of colliding pairs distinct roots. Thus a factor has at least dG-8 rational points. If d>=2, it has no line component. A pencil of the 50 projective lines through any of its rational affine points gives at most 1+50(d-1) rational affine points, since every pencil line intersects in at most d points. For 2<=d<=4, dG-8>1+50(d-1), contradiction. Therefore all factors are linear, giving affine labels l_i(t) for L and m_j(t) for M.

At at least G-8 good slices the l_i(t) are distinct. For each i define Q_i(X,t)=prod_{k!=i}(X-l_k(t)), D_i(t)=Q_i(l_i(t),t). The mixed moment numerator N_i(t)=sum_{missing z} M(z) Q_i(L(z),t) on good slices agrees with a polynomial of degree <=r: each mixed moment of degree j+1 agrees with minus the original trajectory sum, and the coefficient of X^j in Q_i has degree <=r-1-j. At every L-distinct good slice N_i(t)/D_i(t) is one of the m_j(t). Each polynomial N_i-m_j D_i has degree <=r, so if none were identically zero at most r² good t could be covered. Since G-8>r², some is identically zero. This supplies affine M-coordinate for each affine L-coordinate, hence r affine point trajectories giving the exact missing set at all L-distinct good slices.

At the remaining good slices, projected moments through r agree for all L' by polynomial interpolation in t, and Newton's identities give identical projected multisets. A functional separating the combined support exists (at most C(2r,2)<=28 forbidden directions). Thus the constructed point multiset is exactly the missing set at every good slice. Endpoints of the added trajectories need not initially be distinct or lie in their prescribed complements.

## 3. Two general transport consequences

After completion, at a good slice the extended trajectory multiset is g full parallel rows. For each L, all its power sums of degrees 0..47 vanish there. They are polynomials in t of degree <=their degree. At each endpoint, degrees 0..G-1 therefore vanish. Let w(a) be the multiplicity at projected label a, reduced modulo 7. Its interpolation polynomial over F49 has degree <=48. For 0<=i<=G-1, sum_a w(a)a^i is minus the coefficient of X^(48-i), since the sums of powers in F49 vanish except for positive multiples of 48 (and sum 1=0). Thus deg w<=48-G<=5. Because w takes values in F7, it is constant: raising to the seventh power and reducing modulo X^49-X sends nonzero exponents 1..5 to distinct exponents 7..35, impossible unless all vanish. Hence **every endpoint projection multiplicity is constant modulo 7**, separately for each direction.

Also the monic product over all extended projected positions at a good slice is either (X^49-X)^g or a product of g factors (X-a)^49. Its coefficients at distances 1..47 below the leading term vanish. Each such coefficient is a polynomial in t of degree at most its distance. Thus coefficients through distance 42 vanish at each endpoint (G>=43). In a direction where endpoint projected counts are exactly 0 or 7, the product is A(X)^7 with A the monic product over the occupied labels. Hence the first six coefficients of A vanish, and equivalently its power sums through 6 vanish. The missing-label polynomial B=(X^49-X)/A has the same first six zero coefficients, hence the same zero moments (provided its degree>=6, as in all applications here).

## 4. All six-row cases

The extended endpoint multiset E' has size294. The original points were distinct in a regular complement F, so 294-r<=|F|<=336. The profile census on c=290..335 and sharp c336 theorem show every active h is divisible by 7; inactive directions are uniform. Thus all projected counts of F are constant modulo 7 as well.

Consider the signed integer measure mu=1_F-E'. The number of positive unit coefficients is at most 42+r<=46, total negative mass <=r<=4, and support size <=42+2r<=50. Every projection of mu is constant modulo 7 by §3. Every support point can be isolated in a direction (at most 49 other points and 50 directions). If a negative coefficient -k occurs, choose a direction isolating it: the constant residue is 7-k>=3. At least 49-r>=45 parallel rows contain no negative point, and each requires at least three positive coefficients, impossible. If there are positive but no negative coefficients, isolate a positive point: residue 1 on every row would require at least49 positive points, also impossible. Therefore mu=0, so E'=F as a multiset.

Every c294 profile has a direction h=7. Its occupied label set A has size42, missing set B size7. Section 3 forces the first six coefficients of B to vanish, making its monic polynomial X^7+constant, which has zero derivative and cannot have seven distinct roots. This excludes every g6 case in the three deficit levels.

## 5. Eight-direction ridge-function lemma

Suppose n<=8 distinct linear directions have functions f_d:F49->F49 whose sum f_d(L_d(x,y)) is constant on F49². Choose the vertical direction outside the n and normalize L_d=y-m_d x, absorbing any scales in f_d. Interpolate each f_d in degree<=48. The sum is a polynomial of degree in each variable <49, hence constant identically. For any exponent t=7a+b>0 (0<=a,b<=6), let c_d be the coefficient of X^t. Binomial coefficients nonzero mod7 occur exactly at i=7u+v with u<=a,v<=b (expand (y-mx)^t=(y^7-m^7 x^7)^a(y-mx)^b). Therefore sum_d c_d m_d^i=0 for those i.

If a+b>=7, isolate any slope with nonzero coefficient by a product of linear factors in m or m^7 vanishing on all other slopes having nonzero coefficients: at most n-1<=7 factors, allocated at most b to m and a to m^7. The product belongs to the indicated monomial rectangle and is nonzero at the isolated slope. Contradiction. Thus every f_d has F7-coordinate polynomial degree <=6 (write X in two F7 coordinates, X^7 is also linear in them).

If such a function is the indicator of a nonempty proper B, its restriction to each affine F7-line sums modulo7 to minus the leading degree-six coefficient, depending only on the line direction. Hence in each direction the B-intersection counts are either 0/7, or the same integer in 1..6 on every line. If no 0/7 direction exists, summing line counts through a point gives |B|+7*1_B(x) independent of x, contradiction. So B is a union of k nonempty full parallel F7-lines, 1<=k<=6. Their sixth power sum in F49 is -k*d^6 for a nonzero common direction vector d, not zero. Consequently **a nontrivial binary ridge function with zero sixth moment cannot participate in such a relation using <=8 directions**.

## 6. All five-row cases

Now E' has size245 and F has size in [243,336]. The census restricts |F| to 245,288,294,301,308,315,322,336; at 336 use the sharp equality profile. We use projection residues of §3. In an active direction of F with more than r empty rows there is an empty row not hit by additions, so the residue is zero. In an active direction with h<=7 and at least one empty row, any nonzero residue a must satisfy 1<=a<=r<=2. Except on at most r rows receiving an added point, all E' counts are <=7, hence exactly a; each exceptional row has <=9 points, so total <=49r+7r<245. Therefore residue is zero there too.

At |F|=288, some active h=6 direction has residue zero. Except on at most r exceptional rows its count must be zero; each exceptional row has at most7 points with residue zero, contradiction. At sizes301,308,315,322 all active directions have more than two empty rows. At336, h7 directions have residue zero by the small-h argument, and h42 has many empty rows. Since none of these five sizes is divisible by49, all 50 directions are active. Choose a point of multiplicity one among the original trajectories not hit by additions. Every line through it has count at least7, so the total other points counted over all 50 lines is at least300, but E' has only244 others. These sizes are excluded.

The remaining |F|=245,294 profiles have all active h divisible7 and every such direction either h=7 or more than two empty rows. Thus E' counts are divisible7 on all active directions. In every inactive direction F has a fixed count h=5 or6 on each row. Since r<=2, if the residue a of E' is 0 or1, total <=49+7r<245 (for a=0, even smaller); if a>=2, all row counts must equal a because h+r<=8<a+7. Hence in every inactive direction all E' row counts equal5.

At |F|=294, write n for the number of active directions, n>=8 and n=1 mod7. The measure 1_F-E' has total mass49, at most49+r positive coefficients, and at most r negative points. At a positive point, all but at most r active lines avoid negative points, so each contains >=7 positive points because the signed row sum is zero mod7. Thus 1+6(n-r)<=49+r, forcing n=8. At |F|=245, the signed measure has support <=2r<=4 and constant projection residues, so isolating any nonzero point would require at least49 nonempty rows, contradiction. Thus E'=F. The only possible profiles at245 are (7^22,5^28) and (35,7^7,5^42); the latter has n=8.

In either n=8 case define f_d(a)=E' row count/7 in each active direction. The incidence identity summing all rows through a point x gives total 245+49*mult_E'(x), with every inactive row count5. Hence the sum of f_d(L_d(x)) is constant modulo7. At least one active direction has h=7; its row count is 0 or7 even with additions (max 9), so f_d is nontrivial binary, and its occupied label set has moments through6 zero by §3. The ridge lemma excludes n=8.

It remains |F|=245 with 22 active h7 directions and 28 inactive h5 directions, E'=F. In each active direction the missing label set B_d has 14 distinct elements and moments s_1,...,s_6 zero. Let f_d be its indicator polynomial of degree<=48. The selected rows of weight7 give sum_d f_d(L_d(x,y))=7*1_(F complement)(x,y), hence zero over F49. Choose an inactive vertical direction, so L_d=y-m_d x.

By power-sum interpolation and |B_d|=14=0 in characteristic7, the coefficients of degrees42..48 of f_d vanish. Frobenius fixes the function, so degree41 coefficient vanishes as its conjugate occurs at degree47. Therefore deg f_d<=40. The coefficient c_d of degree40 is -sum_(b in B_d) b^8, in F7 and nonzero by finite certificate A below. Comparing homogeneous degree40 in the relation shows

    sum_d c_d m_d^(7u+v)=0 for 0<=u,v<=5.

Let v(m)=c_d on the 22 active slopes and zero on the others. Its degree<=48 interpolation polynomial has zero coefficients at exponents 48-(7u+v)=7(6-u)+(6-v), i.e. every exponent with both base-seven digits nonzero. Since v takes values in F7, the remaining coefficients are Frobenius-paired, so

    v(m)=c+Tr(P(m)), c in F7, deg P<=6.

It has exactly 27 zeros and is nonconstant. Certificate B below bounds the number of zeros by25. Contradiction, completing the g5 exclusion.

## 7. The two exact finite certificates

[Standalone exact C++](../certificates/order49_trace_certificate.cpp), build with g++ -std=c++17 -O3, uses F49=F7[i], i²=-1, integer encoding a+7b, and no numerical approximations or external solvers.

A. Any 14-set B with first six power sums zero can be translated and scaled to contain 0,1, preserving zero moments (including the zeroth). The vanishing of s8 is invariant too: (x-a)^8=(x^7-a^7)(x-a), and the sums s0,s1,s7 vanish. Enumerate all C(47,6)=10,737,573 six-subsets avoiding0,1, storing their six power sums in a collision-free base49 integer and the subset mask. The remaining 12 elements split into two disjoint six-subsets; their signatures must sum componentwise to (-1,...,-1). Sorted exact matching checks every unordered pair (including equal-key cases), and tests s8 on every disjoint match. Output 44,081 matches, 42,042 disjoint matches, zero with s8=0. Thus s8 is nonzero in every possible B. The argument does not assume uniqueness of signatures.

B. For nonconstant trace polynomial c+Tr(P(x)), degree d=1..6, translate x to remove coefficient a_(d-1) (when d>=2, d is invertible). Input scaling b in F49* and output scaling s in F7* change leading coefficient to a_d*b^d*s without changing the largest fiber size. Enumerate one representative of each orbit and every unrestricted coefficient a1,...,a_(d-2), accumulating the 49 trace values. The maximum multiplicity across the seven possible values covers every constant c. Exact counts and maxima:

    d     normalized cases     max zeros
    1                   1              7
    2                   2             13
    3                  49             15
    4                9604             25
    5              117649             21
    6            11529602             25

The C++ checker asserts all counts and maxima; local exact replay PASS. The two large searches are **not kernel-checked**. The companion Lean checks incidence/profile, pencil, completion and scalar bounds, not these two field censuses or the analytic geometric bridge.

## 8. Four-row residual and bound

For g=4,r=0, E is a 196-point subset of F, with constant projection residues. In every active direction of F an empty row forces residue0; if all50 directions were active, every point of E would need >=300 other points, impossible. Thus |F| is divisible49, hence 196,245 or294. The exact profiles at these sizes have all active h divisible7, at least one h7, and n active congruent1 mod7 with n>=8. All inactive rows of E have count exactly4: their F count is <=6, so projection constancy mod7 is exact constancy, and total196 determines the count.

If F>E, write d=|F|/49-4 in {1,2}. R=F-E has 49d points, row count d in inactive directions and multiples7 in active directions. At a point of R, counting other points by direction gives 49d-1 >=6n+(50-n)(d-1), i.e. n(7-d)<=49-d. Thus n<=9 and n=8. The ridge lemma on E as in §6 excludes n=8 (inactive count4 instead of5 and occupied h7 labels now 28). If |F|=196, the only profiles are (7^15,4^35),(14^3,7^5,4^42),(28,7^7,4^42); both latter have n=8 and are excluded by the same lemma. Hence both endpoints must have exactly the first profile. No exclusion or construction of this remaining four-row case is asserted.

Pure deficits <=89 are excluded. The earlier tail lower bound is 6817 and R=2401+48ell for pure partitions, giving R>=6721. At equality the tail case is impossible and the just-derived four-row case is necessary. New companion author-level; broader original Q6 and Q7 remain open, no new count.
