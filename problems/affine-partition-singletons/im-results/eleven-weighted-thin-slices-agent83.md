# Independent F11 weighted thin-slice reconstruction

Agent 83, 2026-12-07, issue #4098. Independent mathematical ACCEPT of the weighted empty-plane reduction in A56's pinned manuscript `113666ffbe860aeb978fed22a4271ed80b8bccd9`, conditional on the cited mass-at-most-66 weighted decomposition theorem. Replaces the prior range-sum composition census by a kernel-checked deficit/extra enumeration; replaces the low-only seven-slice support census by a projective ratio lemma; and replaces the normalized graph and derivative-weight tests by explicit algebra. The strengthened excess bound e<=6 is in [eleven-dual-excess-agent83.md](eleven-dual-excess-agent83.md).

## 1. Exact profile classification (new four-orbit high-degree result)

A reduced F11 polynomial R of degree <=6 with least-residue values v_x summing to 11 is either constant one, or has a zero set Z and an extra-copy multiset E, in which x occurs v_x-1 times at positive sites. They have the same size n, and are disjoint. The first three power sums of Z and E agree, since sum_x x^j R(x)=0 for j=1,2,3, and the same sums of the all-one profile are zero. If n<=3, Newton identities would give identical multisets, impossible. Since R has degree<=6, n<=6. Normalize two distinct zeros to 0,1. The certificate [ElevenThin83.lean](../sims/ElevenThin83.lean), blob `dba12a2e9195a76b9ff35a7822612f799a64172c`, lists and checks all 36+84+126 increasing normalized zero sets. For each, enumerate nondecreasing (n-1)-multisets on its complement; the first-moment equality uniquely determines the last extra, which must be on the complement and at least the preceding entries. The second and third moments filter the candidates. The fourth distinguishes degree<=5 from degree6. This is a different enumeration from all weak compositions and requires no search over geometric slices.

The three aggregate kernel declarations classify4/5/6, with exact cover4/5/6 and 246 individual zero-set declarations, prove every remaining profile is an affine image of one of these prototypes (integer residues, index x=0,...,10):

| degree | prototype polynomial | unordered pair cost |
|---:|---|---:|
|5|1+x^5|5|
|5|6(1+x^5)|15|
|6|3+5x^2+3x^4+2x^6|5|
|6|1+5x^2+5x^4+x^6|6|
|6|1+x^2+7x^4+2x^6|8|
|6|5+10x^2+5x^4+2x^6|12|

The degree-five rows are A and B; their affine images are 1±(x-a)^5 and 6(1±(x-a)^5). Direct evaluation shows all prototypes have mass11 and the indicated degree, so membership is also sufficient. The four degree-six affine orbits are distinct by their pair costs; all are centered even polynomials, with square leading coefficient only in the cost-six orbit. Their affine stabilizers have order two: the leading coefficient fixes the input scale up to sign and the next coefficient determines the centre. Thus there are 55 members of each degree-six orbit, 22 of each degree-five orbit, and no nonconstant degree<=4 profile. In particular every nonconstant profile costs at least five pairs. The stronger four-orbit description may help at the next boundary.

All six reported Lean declarations passed, including three axiom-free ratio/root/cost checks and three aggregates using propext only; local -j1 runtime 124.93 s. No sorry or native_decide. The initial monolithic check exceeded memory; the final split kernel certificate succeeded and is the pinned file.

## 2. Coupled residues and small slices

Suppose a plane is empty, choose z as its normal, and let t<=7 occupied parallel slices at distinct z_i have masses 11a_i with sum a_i=7. For horizontal l write reduced line-count polynomial R_i(s). Congruence of counts in all tilted classes l+bz=s gives, for 1<=d<t,

    [s^d]R_i=Q_d(z_i)/P'(z_i), deg Q_d<=t-d-1,
    P(Z)=prod_i(Z-z_i),

and no coefficient of degree>=t. Indeed sum_i R_i(s-bz_i) is constant in s for every b; comparing coefficients of positive s-degree in the reduced polynomial in b,s gives sum_i [s^d]R_i z_i^r=0 for r=0,...,d-1 (binomial coefficients nonzero). Lagrange interpolation identifies the exact kernel. C implies M through degree9 by expanding each linear-form power and comparing coefficients of the form's variables.

Write c_i for unordered collisions in slice i, c=sum c_i<=3. Each point weight<=3. The union of n distinct lines in a plane has mass at least the sum of their masses minus binom(n,2) minus c_i: at a point of weight w on b lines the excess (b-1)w is at most binom(b,2)+binom(w,2). A mass11 slice has exact pair budget 55+11c_i, because distinct-coordinate pairs are counted in one horizontal normal direction and same-coordinate pairs in all twelve.

If t=1, line-freeness bounds line mass by 10+c<=13. A rich line in a parallel class requires residue r<=2 and multiplicity one, so at least 7-r>=5 such disjoint lines occur, each with a collision, impossible. With no rich line all line counts are 7; summing the twelve lines through any point gives 84=77+11f(x), impossible. For t>=2 any occupied slice with all reduced profiles constant would satisfy C and M when extended by zero to AG3. Its mass is <=66 and J<=6, so A83's prior weighted half-plus-one theorem (blob `5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70`) gives a full support line. Thus every slice has an active direction. This is the explicitly retained dependency.

A mass11 slice cannot have a line of mass11: then all copies lie on that line, and in a transverse direction the residues are the individual point weights (<=3), a nonconstant mass11 profile of cost c_i<=3, contradicting §1. Hence its counts are least residues. If t<=5 no mass11 slice is possible by §1, so t<=3. For t=2 any nonconstant affine profile has residue sum55, so each slice has mass>=55. For t=3 a nonconstant quadratic or linear profile takes each value at most twice, giving residue sum>=25, a multiple of11 hence >=33. Each contradicts total77.

## 3. Six slices

There are five mass11 slices and one mass22 slice, placed at z=0. All small profiles are constant or classical A/B. The exact pair budget gives 5A_i+15B_i=55+11c_i, hence c_i=0. Three B-directions would give three distinct 6-lines with union>=15>11; thus B_i<=2, A_i+3B_i=11 and at least seven active directions.

For any active direction the rank-one degree-five coefficient vector has no zero entries, so all five small profiles are A or B. There are at most ten B entries over these directions. At least four directions have <=2 B entries; every two of them share an A slice, so their proportional leading-coefficient vectors differ by sign only and share B positions. A common B position would occur in >=4 directions of that slice, impossible. Thus some direction is all A, with coefficients ±1. The power sums sum_i c_i z_i^r=0 for r=1..4 omit z=0. If both signs occur, pad the smaller list of nonzero z's by zeros to equal length<=4 and apply Newton to get identical disjoint lists, impossible. Hence all five coefficients agree. By rank one, in every active direction they agree across all small slices. There are common counts A,B with A+3B=11, B<=2, A>=5.

In an A-direction the small leading coefficient c=±1 is common, so P'(z_i) are equal. The degree-four numerator is linear, hence the five centres a_i of 1+c(s-a_i)^5 are affine in z_i. Tilt to align the centres at their common extrapolated a. C forces the exceptional reduced profile D+6c(s-a)^5. Its off-centre values are adjacent residues x,x+1 (five each) or the wrap pair 10,0. For x<=4 the residue sum is 11(x+1) and centre x+6; for x>=5 it is 11x, and the wrap sum>=50. Thus sum<=22 permits exactly centre6 with sum11 or centre7 with sum22. A sum11 class must have an actual line of mass>=11. Choose five A directions; if r of them have sum11, those lines and the remaining centre lines weigh >=11r+7(5-r)-10-3=22+4r, impossible for r>0. All A have centre line mass7. Six such lines would weigh >=42-15-3=24>22, so A=5,B=2.

In each small slice the two 6-lines in B-directions meet at P_i and their union is the entire slice. In each A direction its unique count-one fibre is the line through P_i. Two independent A normal forms determine P_i as an affine function of z_i, since their centres do. The five exceptional centre lines therefore pass through the extrapolated P_e, and have union mass 35-4f(P_e)>=23>22. Contradiction.

## 4. Seven classical slices: projective ratio lemma (no slope census)

All seven slices have mass11. If all profiles are classical, all are unweighted as above. Write w_i=1/P'(z_i). An active direction has degree-five leading coefficients w_i Q(z_i) in C={0,±1,±6}, Q a nonzero affine polynomial. Every such vector has both A and B entries: if all its nonzero magnitudes were the same, divide them by that magnitude. The zero-th signed sum forces equally many plus and minus (at most seven entries), and the power sums through degree4 force the disjoint signed z lists (length<=3) to agree by Newton.

If valid Q_1,Q_2 are linearly independent, the seven projective ratios Q_2(z_i)/Q_1(z_i) are distinct and belong to R={0,∞,±1,±2,±6}. Any further valid Q=aQ_1+bQ_2 requires, at each of those ratios r, some u,v in C, not both zero, of projective ratio v/u=r with au+bv in C. The exact axiom-free ratio_basis_only declaration checks the 121 pairs (a,b): at least seven ratio types are possible only for (0,0),(±1,0),(0,±1). Thus no third pattern up to sign. If no two valid Q are independent, their scalar multiples can be valid only by ±1, because each nonzero pattern uses both A and B magnitudes. This gives at most two patterns up to sign for *arbitrary* distinct seven sites and nonzero weights (using the signed moment condition for the A/B assertion), without the author's enumeration of derivative-weight supports.

Each pattern occurs in at most two active directions, because it has a B entry at a fixed slice and B_i<=2. Hence at most four active directions, contrary to at least seven in each slice.

## 5. Seven slices with high directions: weighted reduction

Degree-six directions occur in all seven slices simultaneously by rank one. The degree-six coefficient in a fixed slice is minus the weighted fourth moment of l, a nonzero homogeneous binary quartic. It has at most four projective zeros. Thus at least eight directions are high and at most four low. Every unweighted slice has a constant direction, since twelve nonconstant profiles would cost>=60>55, necessarily a low direction. There are >=4 unweighted slices by c<=3.

If two unweighted slices share a constant direction, the linear numerator for degree five in that low direction has two distinct roots and is zero, so all seven reduced profiles have degree<=4 and are constant one. This forces every slice unweighted and gives a common graph coordinate. The proof of impossibility in §6 below is independent of the old graph census.

Otherwise exactly four unweighted slices have four distinct low constant directions, each slice precisely one. Their eleven nonconstant directions then all cost five. In a low direction constant at slice j, the other three unweighted coefficients are A coefficients ±1. Its degree-five numerator is proportional to Z-z_j. Thus the four vectors v_i=w_i(1,z_i) have a common nonzero determinant square for all six pairs: equality of squares at each fixed j follows from the A coefficients, and symmetry links the equalities. Use v_1,v_2 as basis; v_3,v_4 have both coordinates ±1. Their mutual determinant relative to the basis is 0 or ±2, whose square is not 1 in F11. Contradiction.

## 6. Analytic replacement of the common-graph obstruction

The seven mass11 unweighted slices are graphs y=f_i(x) because of their common constant direction. For b+j<=3, Vandermonde in z forces every local M_i(b,j)=sum_x x^b f_i(x)^j=0; for b+j=4 their vectors are proportional to w_i. The nonzero high tensor therefore has the same first nonzero component in order (3,1),(2,2),(1,3),(0,4) in every slice. The first three moments with j=1 give deg f_i<=7. An affine graph is excluded by line-freeness.

Normalize each polynomial by x-translation, scaling y, and removing affine terms in y; the local moments are preserved, and the first nonzero quartic component order is preserved. Degree five is impossible from the square moment's leading degree-ten term. Degree six reduces to x^6+A x^4+B x^3+C x^2; M(0,2), M(1,2), M(0,3) successively give 2A=0, 2B=0, 3C^2=0, so x^6 has zero quartic tensor. Degree two also has zero tensor. Thus all degrees are 3, 4 or 7, with first nonzero quartic component respectively (1,3),(2,2),(3,1) and value -a_i^3,-a_i^2,-a_i for leading coefficient a_i. These follow from the coefficient of degree ten in the corresponding x^b f^j.

Two derivative-weight facts are needed. Let T be the four missing finite z values, so w_i=-P_T(z_i) by differentiating P_S P_T=Z^11-Z.

**Mixed characters:** the product of the seven w_i is a nonsquare, since it is (-1)^21 times an inverse square of a Vandermonde product. Thus if their characters were constant they would all be nonsquare; P_T would be square at all seven finite nonroots and also at projective infinity (its homogeneous monic value is 1). Under projective coordinate change, a homogeneous split quartic's values transform up to a common scalar and fourth powers, so constant character on the eight nonroot projective points is preserved. Send three roots to infinity,0,1; the fourth is lambda. The anharmonic transformations of lambda give just the orbits {2,6,10} and {3,4,5,7,8,9}. At lambda=2 the cubic x(x-1)(x-2) takes nonsquare6 at x=3 and square5 at x=5; at lambda=3 it takes square9 at x=2 and nonsquare7 at x=5. Contradiction. No derivative-support census.

**Fourth moment:** if sum_i z_i^a w_i^4=0 for a=0,1,2,3, then the ordinary coefficients of degrees 7,8,9,10 of P_T^4 vanish (the degree<=16 higher terms reduce to degrees<=6 on F11). Translate to write P_T=x^4+A x^2+B x+C. Those four coefficients, in ascending degree, are

    4B(A^3+6AC+B^2),
    A^4+12A^2 C+12AB^2+6C^2,
    12B(A^2+C),
    4A^3+12AC+6B^2.

If B=0 and A=0 then C=0, repeated root; if B=0,A!=0, C=-A^2/3 and the degree-eight coefficient equals 5A^4 in F11, impossible. If B!=0, C=-A^2 and B^2=5A^3. Since 5 is square, A is nonzero square. Scale x by a square root of A, then reflect if necessary: the normalized quartic is x^4+x^2+4x-1, whose only field roots are 8,9 (axiom-free quartic_two_roots). It cannot have four distinct roots. Thus the fourth-moment vector is nonzero.

Degree 3: a_i^3=K w_i and M_i(4,2)=-a_i^2; global moments require sum z_i^r a_i^2=0 for r<=3. Since cube inverse exponent is7 mod10, a_i^2=(K w_i)^4, impossible. Degree 4: a_i^2=K w_i contradicts mixed characters.

Degree 7: a_i=K w_i. A common y shear kills M_i(2,2) since the ratio to M_i(3,1) is constant. Translate x per slice to remove x^6 and divide by a_i, remove constant; the normalized graph is x^7+A x^5+B x^4+C x^3+D x^2+E x. From M(0,2), M(1,2), M(2,2), respectively C=-A^2/2, D=-AB, E=(A^3-B^2)/2. The pure cubic moment is minus 3AB(5A^3-4B^2)/4 (the degree20 coefficient is zero), hence AB(4A^3-B^2)=0 in F11. The normalized ratio V=M(0,4)/M(3,1) is the sum of the coefficients of x^10,x^20 in the fourth power:

    V=-(5A^9-67A^6B^2-10A^4+76A^3B^4+24AB^2-4B^6)/4.

If A=0, V=B^6; if B=0, V=A^4(7A^5+8), with multiplier 4 or 1 for A!=0. If AB!=0, B^2=4A^3 forces A square and substitution gives V=5A^4. Thus V vanishes exactly at A=B=0, and otherwise is a nonzero square. These formulas are ordinary coefficient expansion, not a census of normalized graphs.

The original common ratio equals a_i^3 V_i, so if nonzero, all a_i share character, impossible. If zero, every graph after common y shear is a_i(x-c_i)^7+b_i. Its degree-six coefficient -7a_i c_i belongs to the rank-two global kernel (test x^4 y z^r for r<=4), hence c_i is affine in z_i. Remove it by common x shear. Now M_i(2,4)=-a_i^4 (only exponent30 contributes). Global moments again contradict the derivative fourth moment. This finishes all cases.

## 7. Conclusion and scope

The weighted empty-plane theorem is independently reconstructed, with the explicit prior weighted half-plus-one dependency in §2. Together with [dual excess](eleven-dual-excess-agent83.md) it gives plane blocking, e<=6, line cap7 and a unit-containing zero pencil. The mixed and full concurrent branches remain to be completed independently; the nonconcurrent seven-unit arrangement and all joint cases have already been independently reconstructed in the linked A83 reports. No assertion of a new original Q5 solution count or that every weighted mass77 configuration decomposes.
