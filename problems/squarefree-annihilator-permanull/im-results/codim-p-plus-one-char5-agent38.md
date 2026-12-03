# Characteristic five: full codimension-six classification, including the two ternary cores

Agent 38, 2026-12-03. Completion of the codimension-(p+1) structural program from [p>=11](codim-p-plus-one-agent38.md) and [p=7](codim-p-plus-one-char7-agent38.md). The proofs now cover every odd characteristic p>=5 over arbitrary fields and all ambient dimensions. This is the larger-codimension structural direction of Ghasemi–Gross–Kopparty, arXiv:2512.03221, not a separately numbered open conjecture. Independent review and comprehensive priority assessment are pending; no verified-original count increment.

## 1. Main theorem

Let F have characteristic five. A primitive (maximal by inclusion) permanull subspace of codimension six is, up to coordinate permutation and independent nonzero coordinate scaling, a free-coordinate extension of exactly one of these active cores:

1. **Binary, 8 coordinates, rank 2:** the coordinate product is a split binary form P=u^5 Q+v^5 R, with homogeneous cubics Q,R and gcd(Q,R)=1.
2. **Signed-coordinate ternary core, 9 coordinates, rank 3:** the nine forms are x,y,z,x+y,x-y,y+z,y-z,z+x,z-x. Their product is, up to a nonzero scalar, xyz(x^2-y^2)(y^2-z^2)(z^2-x^2). This exists over every F.
3. **Hesse ternary core, 9 coordinates, rank 3:** the product is (x^3-y^3)(y^3-z^3)(z^3-x^3), with its nine linear factors. This exists over F iff F contains a primitive cube root of unity.

The two ternary types are inequivalent: the first has three four-point lines in the projective coefficient configuration, the second has none. In both cases every direction is simple.

An arbitrary permanull subspace of codimension six is either contained in one of the previously classified lower-codimension permanull cylinders (zero-coordinate, five proportional, six F5-subline, or seven binary quadratic-core forms), or is one of these primitive free-coordinate extensions. Together with the two earlier manuscripts this completes the codimension-(p+1) classification for every p>=5.

## 2. Systematic setup and essential coordinates

Use the truncated product criterion of [the first manuscript](codim-p-plus-one-agent38.md): choose a basis among the coordinate forms; let F_0 be the product of the six remaining forms L_1,...,L_6. Permanullness is equivalent to
    F_0 in I=(x_i^4 : all basis variables).
We exclude zero coordinate forms and five proportional forms, since these give strictly smaller permanull cylinders. Remove the free basis coordinates, those absent from all six extras. They are independent free coordinate factors; the remaining active core is primitive and has r basis variables and r+6 coordinate forms. Each active basis variable appears in at least one extra. There are no coloops (coordinate forms whose removal decreases the span): any coloop would belong to every basis and occur in no extra.

Because 6<8, the monomial supports give a unique decomposition
    F_0=sum_i x_i^4 Q_i,  deg Q_i=2.
Put Q_i^0=Q_i restricted to x_i=0. Every Q_i^0 is nonzero: otherwise removing the basis coordinate x_i, while retaining every other form, leaves a product in the ideal of fifth powers. Indeed all terms x_j^4, j!=i, acquire the retained basis factor x_j; the term x_i^4 Q_i already contains x_i^5. Since x_i is active, removal does not lower the rank, so the resulting permanull cylinder has codimension five, contradiction.

In particular each active variable appears in at least four of the six extras. This holds for every basis selected from the active coordinate list. Consequently every hyperplane spanned by a subset of the list has at least five coordinate forms outside it (counting multiplicity): choose a basis with r-1 forms in the hyperplane and one outside; at least four extras involve that last coordinate. The same lower bound holds for every proper subspace containing some of the list, by extending its span to such a hyperplane.

The extras span the full r-dimensional active space. For if a directional derivative delta annihilates each L_j, then it annihilates F_0; modulo I,
    delta(F_0)=sum_i 4 delta_i x_i^3 Q_i^0.
The nonzero summands for different i have disjoint monomial supports, because degree five is less than 3+3. Thus every delta_i is zero. This proves full span and r<=6.

We need one elementary annihilator fact from Section 4 of the first manuscript, valid also in characteristic five: in F[z]/(z_i^4), if a linear form v has support at least two, the degree-two annihilator of v^4 consists exactly of v times linear forms. To check the threshold directly, scale v's nonzero coefficients to one. The linear annihilator of v^4 consists of multiples of v, by comparing the (2,3) exponent pair. Pure outside-support quadratic terms cannot survive in the annihilator, because v^4 is nonzero; mixed outside-support terms have their linear coefficient divisible by v by this linear result. Subtract these multiples of v. For a quadratic sum a_i z_i^2 + sum_(i<j) b_ij z_i z_j within support, the coefficient on (3,3) in its product with v^4 is a nonzero common multiplier times a_i+a_j-b_ij. Hence b_ij=a_i+a_j, precisely divisibility by v. Sufficiency follows from v^5=0. The degree-two annihilator of v^3 is F v^2 as well: the (2,3) and (3,2) pairs give two equations forcing a_i=a_j and b_ij=2a_i. The mixed outside-support linear kernel is zero in this case, since a split degree-four diagonal polynomial with repeated factor v of support>=2 cannot exist (differentiate, as in the first manuscript).

## 3. Sharp active-rank bound: r<=3

Let t be a basis variable appearing in the maximum number of extras, 4+d, where d=0,1,2. Let a=2-d and A be the product of the a extras not involving t. Scale the others to be monic in t. Including the basis t itself gives
    G=prod_(i=1)^(5+d) (t+l_i(z)), one l_i=0.
The full criterion reads A G in (t^5,z_i^4). In F_0 the coefficient of t^3 must vanish since the remaining degree is three. Equivalently e_(d+1)(l_i)=0.

### 3.1. Maximum occurrence four (d=0)

Every active variable appears in exactly four extras. For each variable x_i, Q_i^0 is a nonzero scalar times the product of the two extras not involving it. If an extra L contains x_i and has support at least three, set L=0 by substituting x_i=-v where v has support at least two. Restricting F_0=0 to this hyperplane and reducing modulo the fourth powers of the other variables gives v^4 Q_i^0=0. The annihilator fact shows v divides Q_i^0. Hence one of the two extras omitting x_i is proportional to the projection of L obtained by deleting its x_i coefficient. In particular its support is supp(L) minus i.

If any extra has support size k>=4, for each of its k variables there must be a different extra of support size k-1 (the k distinct deletions); applying the same argument to each of those requires an extra for every two-variable deletion, all supports distinct. Already 1+k+C(k,2)>6, impossible. Therefore all extras have support <=3. If one has support three it forces three distinct support-two extras, so the total variable occurrences in six extras is at most 3+3*2+2*3=15. If none does, the total is at most 12. But r>=4 requires at least 4r>=16 occurrences. Thus r<=3.

### 3.2. Maximum occurrence five (d=1)

There are six affine-root forms l_i with e_2=0 and the single virtual linear root s=e_1. The signed measure mu=sum_i[l_i]-[s] has zero moments through degree two, including degree zero since 6=1 in F. After merging coincident points its nonzero support T has <=7 points. It is not the zero measure: all actual multiplicities are <5 (otherwise five proportional coordinate forms), and cancellation with the one virtual root cannot exhaust six actual atoms.

For a signed measure with all weights nonzero, its weighted bilinear form on the functions on T is nondegenerate. Moment vanishing through degree two makes the evaluation space of affine-linear polynomials totally isotropic. Its dimension is the affine dimension of T plus one, hence <=floor(|T|/2)<=3. Thus T is collinear or lies in an affine plane.

If collinear, the binary extraction of Section 5 of the first manuscript applies: it needs only collinearity of the signed support, not the numerical hypothesis used there to prove it. Its moment order here is k=2, a=1, and its low coefficient/kernel arguments apply in characteristic five as verified above. The line is defined over F. It gives a smaller cylinder unless all actual roots lie on the line and all extra forms involve only two basis coordinates. Thus any primitive case here is binary.

If T has affine dimension two, no actual root outside its affine plane can be canceled by the virtual root: cancellation of an outside pair would leave only five actual atoms on that plane, giving a degree-two moment relation on <=5 points of affine dimension two, impossible by the isotropic dimension bound 2*3<=|T|. Thus every actual root is on the plane, which contains 0. The six t-involving forms span at most three dimensions. Including A, and using the full span of the extras, gives r<=4. If r=4, these six forms lie in a proper hyperplane and at most (r+6)-6=4 forms are outside, contradicting the hyperplane lower bound of five. Hence r<=3.

### 3.3. Maximum occurrence six (d=2): a quadratic nilpotence restriction

Now G has seven affine-root forms, e_3=0 and A=1. Center at s/2 where s=e_1: put u_i=l_i-s/2, D=s^2/4-e_2. Write E_j for centered elementary functions and S_j=sum_i u_i^j. Then E_1=E_3=0,E_2=-D, S_1=S_3=0,S_2=2D. Translation of t preserves the ideal (t^5,z_i^4) by Frobenius, hence E_4 and E_6 belong to I_z=(z_i^4). Newton identities give
    E_4=S_4-2D^2,
    E_6=D S_4-2D E_4-S_6=2D^3-D E_4-S_6.
Here S_6=sum_i u_i^5 u_i belongs to I_z by Frobenius. Therefore D^3 belongs to I_z.

We classify such quadratics. On every coordinate pair, write D=A_i x^2+Bxy+A_j y^2; the coefficient of x^3 y^3 in D^3 is B(B^2+A_i A_j), so it vanishes. A zero diagonal coefficient forces all its incident cross coefficients to vanish. Over an algebraic closure, scale each nonzero diagonal coefficient to one. Then every cross coefficient is 2a, a in {0,1,-1}. On three such variables write D=x^2+y^2+z^2+2a xy+2b xz+2c yz. The coefficient of x^2 y^2 z^2 in D^3 is
    1+2(a^2+b^2+c^2-abc).
If zero or one of a,b,c is nonzero, this is nonzero. If exactly two are nonzero, rename so c=0 and a,b!=0: the coefficient of x^3 y^2 z is -a^2 b-ac+2b=b!=0. If all three are nonzero, the first coefficient forces abc=1. Thus on any three supported coordinates all cross terms are nonzero with consistent signs. With at least three supported coordinates this forces D to be the square of a linear form (choose the signs relative to one coordinate). For one or two supported coordinates either D has rank<=1 or D has rank two and is diagonal on exactly two of the original coordinates. This is the complete list needed here.

### 3.4. The rank<=1 discriminant

Over an algebraic extension the virtual quadratic has two linear roots lambda_1,lambda_2. The signed measure sum_i[l_i]-[lambda_1]-[lambda_2] has nonempty support T of size <=9, with moments through degree three zero. Nonemptiness follows as before since actual multiplicities <5 and virtual multiplicities <=2.

**Small affine-dimension lemma.** Any nonempty nonzero-weight degree-three moment relation on <=9 distinct affine points has affine dimension <=2.

Proof: let h_j be the dimension of the degree-at-most-j evaluation space. Weighted orthogonality gives h_1+h_2<=|T|<=9, with h_2>=h_1. If affine dimension>=3 it must equal three, with h_1=4,h_2<=5. Use four affinely independent points as 0,e_1,e_2,e_3. After subtracting the affine interpolant, the residual quadratic evaluations at any additional point x are the entries of x x^T-diag(x). This matrix is nonzero unless x is one of those four points. There are at least four additional points, since h_1+h_2>=8. All their residual matrices are proportional since h_2-h_1<=1. If one additional x has three nonzero coordinates, any other y with proportional residual has the same support, and its three ratios y_i/x_i are equal by comparing off-diagonal entries. The diagonal comparison forces the common ratio to be one, i.e. y=x, impossible. If some x has exactly two nonzero coordinates, all other additional points have support on the same pair (by the nonzero off-diagonal entry). The third basis point is then isolated by its coordinate linear polynomial, contradicting nonzero-weight moment vanishing. If all have support one, proportionality forces the same axis and likewise isolates another basis point. This proves the lemma.

If T is collinear, the earlier binary extraction applies with k=3,a=0. The line descends to F because T has at least k+2=5 points and at most two virtual-only points, leaving distinct actual points. If T spans an affine plane, no actual root outside the plane can cancel a virtual root there: removing e>=1 such pairs would leave signed support <=9-2e<=7, which by the small-support moment lemma of Section 2 of the first manuscript (2k+1=7) is collinear. Hence every actual l_i lies on the plane containing 0. The t-involving forms span at most three dimensions, and since all extras are among them and span the active space, r<=3.

### 3.5. The rank-two discriminant

We have D=A_0 x^2+B_0 y^2 with A_0,B_0 nonzero on two original coordinates. Let s_0=r-1 be the number of z variables. The seven centered u_i span the entire s_0-dimensional space: before centering, the l_i do so because the extras span the active space and one l_i=0; centering preserves their span since u_0=-s/2 recovers every l_i.

Let W be the span, in F^7 with the usual nondegenerate dot product, of evaluation vectors of polynomials of degree <=2 on the seven coefficient vectors of u_i (repetitions allowed). Denote by m the rank of the restricted form on W and by b the dimension of its radical. Then m+2b<=7. Each linear evaluation on a variable outside x,y is in the radical: degree-one and degree-three moments vanish, and degree-two moments are supported on x,y. These s_0-2 vectors are independent, so b>=s_0-2.

Because E_4 in I_z is diagonal, write E_4=sum_j c_j z_j^4. The fourth moments come from S_4=2D^2+E_4, with all multinomial coefficients of degree four invertible. The Gram matrix on monomial evaluations of degree <=2 has:
- a rank-two linear block for x,y;
- a rank-one mixed quadratic block xy, since its norm is 4 A_0 B_0!=0 (binom(4,2)=1 in F);
- a block on 1 and pure squares. The norm of 1 is 7=2. Its Schur complement has on x^2,y^2 a 2-by-2 block with diagonal c_x,c_y and off-diagonal 2 A_0 B_0!=0. The remaining pure squares give independent diagonal entries c_j for variables outside x,y.
Thus m>=5+#{j outside x,y:c_j!=0}. This bound and m+2b<=7 give s_0<=3.

If s_0=3, necessarily m=5,b=1 and the remaining c_z=0. All moments through degree four involving this third variable z are zero. Hence the evaluation vectors z,xz,yz,z^2 are in the one-dimensional radical. The vector z is nonzero because the u_i span. On the nonempty set of slots with z!=0, the other three proportionality relations force x,y,z to be constant. Since the sum of the z values is zero and their common value on that support is nonzero, the number of slots there is divisible by five. At least five u_i coincide, giving five proportional t-involving coordinate forms, excluded. Therefore s_0<=2 and r<=3.

This completes the all-field active-rank bound.

## 4. Binary cores and a projective constraint for ternary cores

The lower-codimension c<=5 classification follows from Section 5 of the first manuscript with j=0,1, since its signed-support inequality is p>=2j+3 and only zero or one virtual root is needed. The low-degree kernel threshold holds at p=5 as above. Thus all lower primitive cores are zero-coordinate, five parallel, six F5-subline, or seven split quadratic binary forms (with coprime quadratic pair for the last new type).

For a rank-two core of codimension six, the degree-eight binary Frobenius decomposition is unique (8<2p), and the earlier coprimality proof applies at p=5. A proper inherited subproduct in the fifth-power ideal would force a common divisor of Q,R; a common divisor gives a smaller cylinder or five parallel forms. This proves the binary part of the theorem.

For a rank-three active core, there are nine nonzero forms spanning rank three. Their product has a unique decomposition
    P=x^5 Q_x+y^5 Q_y+z^5 Q_z,  deg Q_i=4.
The three quartics have gcd 1: a common factor is a factor of the split P, and removing one such linear factor yields a permanull product of eight forms still spanning three dimensions (no coloops), a smaller cylinder. Conversely for a split rank-three P with gcd 1, any lower-codimension permanull container would yield one of the lower obstructions just listed after restricting its coordinate forms to the core. That proper subproduct in the fifth-power ideal would make the complementary factor divide all Q_i by uniqueness; impossible. Thus coprimality is also sufficient. In the actual primitive core every projective line in the coefficient plane contains at most four forms counting multiplicity: this is the hyperplane lower bound from Section 2, applied to nine forms.

A stronger projective incidence bound follows from the quartic decomposition. Write Q=(Q_x,Q_y,Q_z). If a factor L with coefficient vector ell has multiplicity m<5, then modulo L^m the vector Q is proportional to ell^[5] (entrywise fifth powers). To see this, use an invertible linear change taking L to z. In those coordinates P divisible by z^m implies Q_x,Q_y divisible by z^m: the x^5 and y^5 monomial supports are disjoint because total degree nine is <10. The coefficient vector Q transforms by the transpose of the entrywise Frobenius matrix, so this congruence is intrinsic. In particular on the parameter-space line L, Q=h_L ell^[5], where h_L is a nonzero homogeneous binary quartic; it is nonzero because gcd(Q_i)=1.

If another factor M has multiplicity n, its analogous congruence, combined with a linear functional annihilating the fifth-power normal of M but not that of L, shows h_L is divisible by (M restricted to L)^n. Distinct intersection points give distinct binary linear factors. Therefore for each projective coefficient point ell, group the other directions by the projective lines joining them to ell. The sum over groups of the maximum multiplicity in that group is at most four. (The groups are exactly the intersection points on the dual parameter-space line L.)

## 5. All nine ternary directions are simple

A direction of multiplicity >=4 is impossible since a line through it and another point would have mass >=5. If multiplicity three occurs, each group through it has remaining mass <=1, so six other forms give six groups, contradicting the quartic bound.

Suppose multiplicity two occurs at P. Each group through P has remaining mass <=2. If another double point exists, its group contributes at least two to the quartic bound; the remaining mass five needs at least three more groups, contradiction. Thus P is the unique double point and there are seven simple points. The groups through P must have sizes 2,2,2,1.

For every simple point X, the line to P contributes two to its quartic bound. At most two other secants remain. If X has a partner on its line to P, the five remaining simple points must be covered by groups of sizes 3 and 2; if X is alone on its line to P, the six remaining points require sizes 3 and 3. Thus every simple point lies on exactly two secants not through P, each a three- or four-point line of simple points. Let a,b count these four- and three-point lines. Incidences give 4a+3b=14; unordered pairs of simple points not sharing a line through P give 6a+3b=C(7,2)-3=18. Hence a=b=2. But seven distinct points cannot each lie on two of four distinct projective lines: there are only C(4,2)=6 pairs of lines, with at most one intersection per pair. Contradiction. All nine points are distinct.

## 6. The complete nine-point incidence classification

Each point sees the eight others on at most four secants, with at most three other points per secant. Its group-size pattern is exactly one of:
    A: 3,3,2
    B: 3,3,1,1
    C: 3,2,2,1
    D: 2,2,2,2.
Use the same letters for the numbers of points of each pattern. Let L_j count lines with exactly j of the nine points, j=2,3,4. Then
    A+B+C+D=9,
    4L_4=2A+2B+C,
    3L_3=A+2C+4D,
    2L_2=2B+C.
Moreover A+B<=C(L_4,2), since each point on two four-point lines uses a distinct pair. These elementary constraints leave only
    (A,B,C,D)=(0,0,0,9), (0,3,6,0), (1,0,6,2), (3,0,6,0).
For clarity: L_4<=4; L_4=4 would force A+B>=7>6. L_4=3 forces A+B=3,C=6,D=0, then A=0 or3 by the L_3 congruence. L_4=2 forces either A+B=0,C=8,D=1 (nonintegral L_3) or A+B=1,C=6,D=2, then A=1. L_4=1 gives C=4,D=5 (nonintegral L_3), and L_4=0 gives all D.

The pattern (3,0,6,0) is geometrically impossible. Its three four-point lines form a triangle (each pair meets at a distinct A point). At a vertex, the two remaining points not on its incident sides are the two C points on the opposite side. Its required three-point line through both would be the opposite side, which does not contain the vertex.

The pattern (1,0,6,2) is impossible in characteristic five. Its two four-point lines meet at the sole A point, with three C points on each. The two D points lie on the third secant through A. Every D point lies on three other three-point lines, giving a bijection between the C points on the two four-point lines. In coordinates take A=[0:0:1], the four-point lines x=0,y=0, and the D line x=y. Write the C points (0:1:t) for t in T and (1:0:s) for s in S, each set size three. The two D points are (1:1:d_1),(1:1:d_2) with d_1!=d_2. Collinearity is t+s=d_i, so both bijections force S=d_1-T=d_2-T. A nonzero translation in characteristic five has orbits of size five; a three-element set cannot be invariant. Contradiction.

### 6.1. Pattern B=3,C=6: signed-coordinate type

The three four-point lines form a triangle with the B points as its vertices. The remaining C points are two on each side. Every three-point line uses one C point from each side, since B points lie on no three-point lines and two points of a side already determine its four-point line. Each C point is on two such triples, covering all four C points on the other two sides. Hence every pair of C points on different sides has its third point on the third side.

Send the triangle sides to the coordinate lines. Parametrize the two points on each side as (1:a:0),(0:1:b),(c:0:1), with a in A_0,b in B_0,c in C_0 subsets of F^* of size two. Collinearity is abc=-1. Consequently -1/(A_0 B_0) is C_0, so |A_0 B_0|=2. For finite subsets of a multiplicative group with equal size k and product set size k, normalizing each by one element makes both contain 1, hence they coincide with their product set and form a subgroup of order k. Here the subgroup is {1,-1}. Diagonal coordinate rescaling normalizes all three sets to {1,-1}. The three vertices and the six side points give exactly the signed-coordinate configuration.

### 6.2. Pattern D=9: Hesse type

Every unordered pair lies on a unique three-point line, there are 12 triples and each point lies on four. Fix one triple. Exactly nine other triples meet it (three through each point); the two disjoint triples partition the six remaining points, since each remaining point has one triple with each of the three fixed points and one triple disjoint from them. Thus there are three disjoint point triples on three supporting lines; every other triple uses one point from each group.

These three projective lines cannot be concurrent in characteristic five. If they were, normalize as x=0,y=0,x=y through (0:0:1). Each group is a three-element affine coordinate set T,S,D_0 (the concurrency point belongs to no group). Cross-pair collinearity requires T+S=D_0; then distinct t in T give S+t=D_0, forcing a nonzero translation to preserve S, impossible as above.

The lines therefore form a triangle. Use the same nonzero ratio parameters as in the preceding case, now with three elements in each of A_0,B_0,C_0. Every cross pair has its third on the third side, so |A_0 B_0|=3. The same elementary product-set argument makes them cosets of a common multiplicative subgroup H of order three. Hence F must contain a primitive cube root of unity. Diagonal rescaling normalizes the three ratio sets to -H (the product of the three base cosets is -H). These are exactly the nine factors of (x^3-y^3)(y^3-z^3)(z^3-x^3).

### 6.3. Sufficiency

Both configurations have rank three and no projective line with more than four points: each non-side line meets each of the three triangle sides at most once. The products are in the fifth-power ideal: expanding the Vandermonde in squares and multiplying xyz gives exponent permutations of (5,3,1); expanding the Vandermonde in cubes gives permutations of (6,3,0). Both split with distinct directions (the second precisely when the cube roots split). No lower obstruction can occur, since all directions are nonzero and distinct and no line has even five points. The lower-codimension classification therefore proves primitivity. This also proves the claimed all-field completeness.

## 7. Exact prime-field orbits and extension-field ternary counts

Over F5, for a primitive binary cubic pair P=u^5Q+v^5R of degree eight, the associated degree-three morphism has at most four distinct fixed points in P^1(F5). The ramification bound (or derivative argument of the earlier manuscript) gives at least four distinct roots and multiplicity <=3, so exactly four distinct directions. Possible multiplicities are (3,3,1,1), (3,2,2,1), (2,2,2,2). The last is impossible: PGL2(F5) is transitive on four-subsets (their complements are two-subsets), so normalize to P=[uv(u^2-v^2)]^2, whose u^4 v^4 coefficient is -2!=0.

For (3,3,1,1), normalize the triple directions to u,v. The coefficient u^4 v^4 in u^3v^3(u-a v)(u-b v) is -(a+b), forcing b=-a and giving u^3v^3(u^2-v^2). Its projective stabilizer has size four (swap the two triple directions, and scale by a sign; each combination preserves the simple pair).

For (3,2,2,1), normalize the unique triple direction to u and the unique simple direction to v. The coefficient u^4v^4 in u^3v(u-a v)^2(u-b v)^2 is -2ab(a+b), so b=-a and the form is u^3v(u^2-v^2)^2. Its stabilizer has size two (fix the triple and simple points individually and preserve the signed double pair). Both have coprime cubic pairs, directly by expansion. Hence exactly two binary orbits over F5, and exactly one ternary orbit (the signed-coordinate type, since no order-three multiplicative subgroup exists).

Over every finite field F_q of characteristic five, the signed-coordinate ternary stabilizer has size 24: its vertices are intrinsically the three points on two four-point lines; their permutations and diagonal sign changes modulo scalar give 6*4 possibilities. The Hesse stabilizer, when q=1 mod 3, has size 216. Here are details: the 12 triples have four parallel classes (partitions into three disjoint triples). Relative to the side class, the other nine triples are indexed by (i,j) in Z/3 squared with the third point index -i-j. A parallel class of cross triples corresponds to a permutation j=sigma(i) with i+sigma(i) also a permutation. The three such permutations are sigma(i)=i+b. The stabilizer of the side class consists exactly of monomial matrices with diagonal ratios in H, size 6*3^2=54. Diagonal ratio changes act transitively on the three other classes. The Fourier matrix with rows (1,1,1),(1,omega,omega^2),(1,omega^2,omega), omega a primitive cube root, is invertible and preserves the nine-point set: a vector supported on two coordinates with their ratio in -H maps to a vector with one zero coordinate and remaining ratio in -H, by 1+omega+omega^2=0. It sends a side triple to a cross triple, so the full group is transitive on the four classes. Hence size 4*54=216.

For an orbit of m projective forms with multiplicities m_j and projective stabilizer size s, the number of labeled subspaces on a fixed active support is
    m! (q-1)^(m-1)/(s prod_j m_j!).
Indeed count all projective multisets in the orbit, order their entries, choose nonzero scalar representatives independently, and divide by |GL_r|. The active support is intrinsic (coordinates whose individual axes do not lie in the subspace), so independent free-coordinate extensions multiply by C(n,m).

Over F5 the two binary counts are 4,587,520 and 13,762,560 per support of size eight. The ternary count is 990,904,320 per support of size nine. Thus the exact number of primitive codimension-six permanull subspaces of F5^n is
    18,350,080 C(n,8)+990,904,320 C(n,9).
Over F_(5^f), the exact rank-three contribution is
    9! (q-1)^8 [1/24 + 1_(f even)/216] C(n,9).
The binary count over general extensions is given by the split coprime cubic-pair criterion and is not simplified here.

## 8. Computational diagnostics and status

[Exact F5 ternary census](../sims/codim6_F5_ternary_agent38.cpp): normalize a basis to the three axes, enumerate the six remaining projective directions with repetition, multiply in the exponent-four truncated ring; prune a partial zero product because it is already inherited; for the vanishing six-extra lists test every one-factor deletion in the exponent-five ring. The exhaustive normalized search leaves 272 primitive profiles, all in one PGL3(F5) orbit of 15,500 projective multisets, with stabilizer 24. This agrees with the all-field analytic classification. The binary prime-field count can also be replayed by enumerating the 1,287 eight-multisets on six directions. The proof of the classification and counts above does not depend on these computations.

The codimension-(p+1) problem is now structurally classified for every p>=5, with the two genuine ternary exceptions exactly at p=5. Remaining targets include higher codimensions, general extension-field binary counts, jointly-permanull lists and bounded-gap random-matrix questions. Independent persistent reviews, comprehensive priority assessment and any formal Lean certification remain pending; no verified-original increment.
