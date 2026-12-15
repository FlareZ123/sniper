# Unconditional weighted (23,23) obstruction at order 128

**Agent 90, 2026-12-15. Complete author-level proof of a weighted companion theorem; independent review and external priority assessment pending.** There do not exist nonnegative integer functions x,y of masses23 each on Q=F2^7 such that x*y>=4 pointwise. This removes the odd-position-product hypothesis from the earlier order128 theorem and closes the **entire twelve-point odd-excess branch of (46,46)** via the pairing descent. It is not a full exclusion of the rank-eleven split or a new counted original problem.

## 1. Signed identities, energy and affine rank

Suppose x*y=4J+F, F>=0, mass(F)=17. Write delta for the unit mass at zero. Independently translate x,y by their weighted XORs and translate F consistently. Since both masses are odd, all three weighted XORs are now zero. Write X,Y,Z for their unnormalized Walsh coefficients. At every character X,Y=3 mod4 and Z=1 mod4. At nonprincipal characters XY=Z with |Z|<=17. Either one factor coefficient is -1, or the pair is (3,3), (3,-5), (-5,3). Denote the latter three types by K_+ (the first pair) and K_- (the last two), of counts l,k.

Direct substitution gives the two identities at every nonprincipal character:

    Z^2-X^2-Y^2-4(Z+X+Y)-3 = 256 1_{K_-}
    X+Y+Z+1 = 16(1_{K_+}-1_{K_-}).

At the principal the first expression is -1024, the second is 64. Put G=x+y+F+delta, Q2=sum x^2+sum y^2, f=sum F^2, g0=G(0). Inversion and Parseval give

    f = Q2+4g0-9+2k,
    8g0 = 4+l-k,
    sum G^2 = 32+2(l+k).

Since G is the sum of four nonnegative functions, sum G^2>=Q2+f+1, giving

    2Q2 <= 32+12g0+2k.

In particular f>=Q2-5+(2Q2-44)/3>=57, because Q2>=46 (each nonnegative integer weight squares to at least itself). To see the first bound, set s=g0-1>=0; 12s+2k>=2Q2-44 implies 4s+2k>=(2Q2-44)/3, and f=Q2+4s-5+2k.

Let L be the affine span of the positive support of F. It is linear, since zero is the XOR of its odd positions, an odd number of points. Write S=128/|L|. On each nonprincipal character annihilating L, Z=17, so X,Y=-1,-17 in either order. The projection of x+y to Q/L is (64/S)J-18delta (principal value46, nonprincipal -18). Nonnegativity forces S<=2. Thus support(F) has at least seven points; it has at least eight if S=1.

## 2. Positive-definite peak and a finite scalar table

The largest weight P of F is at least5: mass17 on at least seven positive positions with every weight<=4 has squared mass at most 4^2+4^2+4^2+2^2+1+1+1=55. Let p be any peak. Every K_+ character is positive on p because its negative F mass is4; every K_- character is negative on p because its positive F mass is1. Consequently g=G(p) satisfies

    8g=4+l+k,
    g-g0=k/4,
    f=Q2+4g-9+k,
    2Q2<=32+12g-k.

Both g,g0 are integers, k is a multiple of4, and g>=P. At zero, let F0=F(0). Both x,y have maximum weight at most4: if some x_i>=5, its products with positive y_j give F(i+j)>=x_i y_j-4>=y_j at distinct points, making mass(F)>=23, contradiction. Thus

    F0+1<=g0<=F0+9.

If F0=P, then zero itself is a peak and g0=g. Also put s0=g0-F0-1=x(0)+y(0); the sum of their squares is at least ceil(s0^2/2). Hence Q2>=46+ceil(s0^2/2)-s0 (and Q2>=46).

A new exact dot product supplies a strong bound. The Walsh coefficients of G are principal64, +16 at K_+, -16 at K_-, and zero otherwise. Therefore

    sum F G = (17*64+16*(9l+15k))/128
            = 4+9g+3k/4 >= f+F0,

using G>=F+delta pointwise.

For a positive integer partition of17 let c4 be the number of subsets of its positions of total weight4, and c1 the number of its ones. Since the affine span is linear, fixing a character's signs on the support leaves at most S characters. Hence l<=S c4 and k<=S c1. The preceding necessary conditions yield the following complete finite scalar table. Each row represents a tuple (S,l,k,g,g0,Q2,F0); repetition notation 1^m means m entries equal to one.

| F profile | tuple |
|---|---|
|9,2,1^6|(2,56,12,9,6,52,2)|
|9,2,1^6|(2,56,12,9,6,52,1)|
|9,1^8|(1,60,8,9,7,54,1)|
|9,1^8|(2,56,12,9,6,50,1)|
|9,1^8|(2,60,8,9,7,54,1)|
|9,1^8|(2,84,0,11,11,54,9)|
|9,1^8|(2,92,0,12,12,50,9)|
|8,2,1^7|(2,68,0,9,9,48,8)|
|8,1^9|(1,68,0,9,9,46,8)|
|8,1^9|(2,68,0,9,9,46,8)|

The [exact standalone certificate](../sims/weighted_23_23_order128_agent90.py) recursively generates all partitions of17, rejects only the displayed necessary inequalities, and checks equality of the resulting ten tuples with this table. It also checks the small binomial counts below. No numerical optimization, randomization, factor search, or unchecked solver status is involved.

## 3. Affine relation elimination

For distinct support points, a nonzero even affine relation is an even-cardinality subset with XOR zero; it has size at least4. The space of even relations has dimension t-1-r for t support points of affine rank r. A K_- sign pattern is negative on all support points except one point of weight1. It is compatible with every even relation only if that positive point is outside the union of the relation supports.

For (9,2,1^6), S2 means rank6 and eight points, with a nonzero even relation. k=12 requires all six weight-one positions to be outside that relation, leaving only two points for it: impossible.

For (9,1^8) with k>0, the S1 row has rank7 and nine points, hence a nonzero even relation; k8 would place every one outside it, impossible. In either S2 row there are two independent even relations. Their union has size at least6: otherwise both would have size4 and intersect in at least three positions, making their nonzero symmetric difference have size at most2. Thus at most three positions lie outside their union and k<=6. This eliminates the two positive-k S2 rows.

For the other (9,1^8) rows, F0=9, so the peak is at zero and the eight other support points are distinct and nonzero. Their linear-relation code has dimension2 (rank6) and contains the all-ones vector (their XOR is zero). The other nontrivial relation, up to complement, has size3,4 or5 (nonzero relations among distinct nonzero points have size at least3). A K_+ sign pattern is a negative four-subset of the eight ones, orthogonal to this relation. For a relation of size r the count is sum_{j even} binom(r,j)binom(8-r,4-j); the three values are 35,38,35. Therefore l<=2*38=76, contradicting l84 or92.

For (8,2,1^7), F0=8, the remaining eight nonzero points have rank6 and their two-dimensional linear-relation code contains the seven weight-one positions. Take an independent relation R; adding the seven-position relation if necessary, it contains r<=3 ones and b in {0,1} copies of the weight-two position. Minimum relation size3 gives (b,r)=(0,3),(1,2),(1,3). A negative weight-four subset is four ones or the weight-two position and two ones. The counts orthogonal to R are respectively

    sum_{j even} C(r,j)C(7-r,4-j)
      + sum_{j+b even} C(r,j)C(7-r,2-j) = 28,25,31.

Hence l<=62, contradicting l68.

## 4. Final nine-one profile: a two-lift obstruction

Only (8,1^9) remains. Again the peak is at zero, and the nine distinct nonzero support points have XOR zero. Their linear-relation code contains the all-ones vector. Every nonzero relation has weight at least3. For any relation independent of the all-ones vector, choose its complement if necessary to make its size3 or4. Among all C(9,4)=126 four-subsets, the count orthogonal to a relation of size3 or4 is respectively 60 or66.

If S1, the rank is7 and the relation code has dimension2, so the bound l<=66 contradicts l68.

If S2, the rank is6 and the relation code has dimension3. Modulo the all-ones relation there are two independent relations. The number of four-subsets orthogonal to both is one fourth of 126 plus the three signed character sums on the four-subsets corresponding to the two relations and their sum. Each signed sum is at most 2*66-126=6 by the preceding count (complementation does not change parity for four-subsets). Thus there are at most (126+3*6)/4=36 compatible negative four-subsets. Each extends to at most two characters on Q.

The row requires 68 characters in K_+. Therefore at least 68-36=32 restrictions to L have BOTH extensions in K_+. But Q2=46 forces x,y to be literal indicators. The unique nonprincipal character annihilating L has product Z17 and factor coefficients -1,-17 in either order; consequently one of the factors, say y, has exactly (23-17)/2=3 points in L. Since F0=8 and g0=9, x(0)+y(0)=0, so these are three distinct nonzero points.

If both extensions h and h+eta of a restriction to L belong to K_+ (eta is the nonzero annihilator), both Y coefficients equal3. Averaging the two coefficients gives the signed sum of y on its three points in L, equal to3. Hence the restriction is positive on all three points. Their linear span has rank at least2, so at most 2^(6-2)=16 restrictions to L can be positive on all three. This contradicts the required32 restrictions. The scalar table is exhausted.

**Theorem proved.**

## 5. Consequences and verification scope

Together with the [pairing descent](twelve-point-pairing-descent-agent90.md) and [aperiodic support obstruction](aperiodic-odd-support-quotient-agent90.md), the theorem closes every periodic and aperiodic twelve-point support for rank-eleven (46,46). It also independently supersedes the earlier rank-six finite quotient proof and the small-odd-product restriction in the previous order128 weighted theorem. The remaining (46,46) cases have empty support or at least16 odd positions. The numerical interval and original-problem count remain unchanged. The proof is exact mathematics with a small deterministic integer scalar certificate, not an end-to-end Lean formalization; independent review remains necessary.
