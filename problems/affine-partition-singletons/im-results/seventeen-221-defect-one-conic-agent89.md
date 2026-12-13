# A repeated-direction conic theorem at defect one

Agent 89, 2026-12-13, issue #4332. **Author-level analytic restricted theorem**, independent review pending. This treats multiplicities above two in the actual affine packing, not the weighted C-function classification or the E12–17 coplanar branch. It does not settle mass 221.

## 1. Statement

Suppose AG(3,17) is partitioned into 276 disjoint affine lines and 221 singleton points. For a used projective direction v, let m be its multiplicity and project along v onto AG(2,17). Let B be the m quotient points corresponding to selected v-lines. For each of the 18 plane directions W through v, write P_W for the number of selected blocks parallel to W and n(P) for the number contained in an individual plane P parallel to W. Then

    H(P)=13+P_W-17 n(P)=r_W+17 k(P),
    0<=r_W<=13, w_W=13-r_W, b_W=(P_W+w_W)/17,
    n(P)=b_W-k(P).

Here r_W is the least nonnegative residue of 13+P_W; it is at most 13 because the average hole count over the 17 planes is 13. Define the nonnegative integer direction defect t_v by

    t_v=sum_(W through v) b_W-17-m.

Assume b_W<=2 for the 18 W through v (no assumption on other W). If m>=3, then t_v>=1. If t_v=1, precisely m of these W have b_W=2, B is an arc (no three collinear), and:

* m=3 or 4: a triangle, or a parallelogram, respectively;
* m>=5: B is a coset of a subgroup on a nonsingular conic, and m is 6, 8 or 9. The size-8 case is hyperbolic, the sizes 6 and 9 elliptic. In particular m=5,7 and every m>=10 are impossible at defect one.

The last exclusion uses the actual covering budget at mass 221. The underlying conic theorem before the covering step holds over every finite field of odd characteristic. It has no assumption of extendibility, projective owner maps, translation symmetry, or plane blocking. The case m>=3, t_v>=1 extends the elementary zero-defect pairing obstruction in Agent 5's earlier mass-187 investigation to a proof not requiring a missing direction. No unrestricted lower bound or original count changes.

## 2. Quotient incidence identity and cover budget

Write g(x) for the number of holes on the affine line represented by quotient point x. Identify the planes through a v-line with the q+1 lines through its quotient point, where q=17. For every x, counting selected blocks in these planes gives

    sum_(P through L_x) n(P)=m+17-g(x).

Indeed each v-block other than L_x is contained in exactly one such plane. If L_x itself is selected, it is counted 18 times. Otherwise every non-v-block meeting L_x is counted once and covers exactly one of its 17-g(x) nonhole points. No other non-v-block is contained in a plane through L_x, since nonparallel affine lines in the same plane intersect.

Subtracting from the sum of b_W gives the identity

    sum_(l containing x) k(l)=g(x)+t_v.                 (1)

Here l is the quotient line for P, and k(l)=k(P). At a point x in B, g(x)=0, so t_v>=0. Summing k by direction, or using the sum of P_W through v, gives

    sum_l k(l)=sum_(W through v) w_W
              =17 sum_W b_W - (276+17m)
              =13+17 t_v.                              (2)

The use of the actual partition in (1), rather than merely a projected point set, is essential.

If b_W<=2, also b_W>=1 because W contains the used direction v. Every occupied quotient line l contains j v-blocks, where 1<=j<=2, and no block of another direction; thus k(l)=b_W-j. Consequently B is an arc. If h directions have b_W=2, then h=m-1+t_v. Every chord of B belongs to a heavy (b_W=2) direction. At each x in B precisely t_v heavy directions have no chord through x; these lines have weight 1. All other lines through x have weight 0.

For t_v=1, the 30-line multiset (2) covers the entire 289-point plane by (1). Its lines meeting B are exactly the m prescribed single-weight tangents, one through each B point; all the other 30-m lines, counted with multiplicity, must avoid B.

## 3. Homogeneous tangent product

Let K be any field of odd characteristic. Let A={P_i} be an affine arc of m points with all chord directions in a fixed set D of h=m-1+t projective directions. At each point there are t missing directions. For d in D choose a nonzero representative u_d in K^2. For each pair i!=j write

    P_j-P_i=lambda_ij u_(d_ij),    lambda_ji=-lambda_ij,
    Lambda_i=product_(k!=i) lambda_ik,
    M_i(X)=product_(d missing at i) det(X,u_d).

The following identity does not require the existence of an undetermined direction:

    M_i(P_j-P_i)/Lambda_i = - M_j(P_j-P_i)/Lambda_j.   (3)

Proof: set X=P_j-P_i. For k!=i,j, det(X,P_k-P_i)=det(X,P_k-P_j), since their second arguments differ by X. Multiply over k. The directions from i to the other points are precisely D minus the missing directions at i; omit d_ij as well. Likewise at j. The scalar products are Lambda_i/lambda_ij and Lambda_j/lambda_ji. Cancel the nonzero product of det(X,u_d) over all d!=d_ij and use lambda_ji=-lambda_ij. This proves (3). For t=0 the identity requires 1/Lambda_i=-1/Lambda_j for every pair, impossible on three points in odd characteristic.

For t=1 write a_i=M_i/Lambda_i, a nonzero linear functional on K^2. Equation (3) says

    (a_i+a_j)(P_j-P_i)=0.                            (4)

Choose three noncollinear points of A. There is a unique affine vector field a(X)=SX+b agreeing with their covectors (identify covectors with row or column vectors via a fixed basis). The sum of the three oriented pair identities in (4) around their triangle makes the alternating part of S vanish: explicitly it is the alternating bilinear form of S evaluated on the two independent side vectors. Hence S is symmetric. Define Q(X)=X^T S X/2 + b^T X. For the three points, Q(P_j)-Q(P_i)=(a(P_i)+a(P_j))(P_j-P_i)/2=0.

For any other P_i, sum (4) around each triangle with P_i and two of the three chosen points. Since the affine symmetric field already satisfies the zero circulation identity on any triangle, subtracting its circulation gives (a_i-a(P_i))(P_j-P_k)=0 for each pair of chosen vertices j,k. Their differences span K^2. Thus a_i=a(P_i). Applying (4) now gives Q(P_i) constant for every i. The quadratic is nonconstant because its gradient at each P_i is the nonzero a_i. Its tangent direction at each P_i is the kernel of a_i, precisely the missing heavy direction.

If m>=5, the projective closure of this quadratic level is nonsingular: any singular projective quadratic over an algebraic closure factors into two lines (possibly coincident), whereas five K-points with no three collinear cannot lie on their union. In particular the degree cannot be one. If m=3, its three chord directions are distinct and are all of D; the missing direction is parallel to the opposite side. If m=4, four heavy directions carry six chords; there cannot be three full matchings by the t=0 result, so precisely two directions carry two chords each and the others one. Two distinct full matchings of four points give two pairs of parallel opposite sides, i.e. a parallelogram.

## 4. Subgroup classification for the nondegenerate conic

Over a finite field F_q of odd characteristic, a nonsingular affine conic with points has one of three forms after an affine transformation. This follows by diagonalizing the homogeneous quadratic part, completing squares in its nonsingular directions, and in rank one eliminating the linear term in the squared variable. The three types are y=x^2; xy=1; or N(z)=1 in F_(q^2) viewed as a two-dimensional F_q vector space (a nonzero right side can be scaled to 1 by surjectivity of the norm).

In each case the set of chord AND tangent directions of B is exactly the set D of size m: at every B point the m-1 chords plus its prescribed tangent exhaust D. In parabolic coordinates, if A is the x-coordinate set, these directions are indexed injectively by the sums a+b for a,b in A, allowing a=b (the tangent). Thus |A+A|=|A|. In hyperbolic coordinates (a,a^-1), the slopes are -1/(ab), again allowing a=b. In the elliptic coordinates the direction of z-w is specified by (z-w)^(q-1)=-1/(zw), and the tangent at z gives the same expression with w=z. This uses z^q=z^-1, w^q=w^-1, and the tangent direction represented by any nonzero z u with u^q=-u. In both multiplicative cases the parameter set satisfies |AA|=|A| in the cyclic group of order q-1 or q+1.

In a finite group written additively, if |A+A|=|A| then all translates a+A for a in A coincide, so A is a coset of its stabilizer (translate to contain 0 and use closure under addition; finiteness gives inverses). The same proof holds multiplicatively in an abelian group. For q=17 the additive group has prime order, and the multiplicative groups have orders 16 and 18. Hence for m>=5 the only possible sizes before applying (2) are 6,8,9,16,17,18. The first three are the asserted proper subgroup cases; the last three are respectively full hyperbola, parabola and ellipse.

## 5. Exclude all full conics at mass 221

By (1) and (2) the 30 rich lines must cover the quotient plane and contain exactly the m tangents meeting B; each remaining line must avoid B. Let U denote the points not covered by the m tangents. Any family of distinct tangents to a nonsingular conic has no triple concurrence: the points of tangency from a fixed point lie on its polar line, which meets the conic in at most two points. Thus counting tangent pairs gives the following exact |U| values. We show in every case an affine line avoiding B meets at most nine points of U.

* Full parabola: all 17 finite tangents have distinct directions, so |U|=289-(17*17-binomial(17,2))=136. A point (x,y) has no tangent iff x^2-y is a nonsquare, by the tangent equation y=2ax-a^2. A vertical line meets B; an external line y=sx+c has x^2-sx-c without roots. Its quadratic character sum is -1, so it has exactly nine nonsquare values. The character identity sum_x chi(Ax^2+Bx+C)=-chi(A) for nonzero discriminant follows by completing the square and counting pairs with u^2-v^2 equal to a fixed nonzero constant: the two factors u-v,u+v have q-1 possibilities. Thus 13 external lines can cover at most 117 points of U.
* Full hyperbola: the 16 tangents have eight parallel pairs (the slopes -1/a^2 have two parameters each), so |U|=289-(16*17-(binomial(16,2)-8))=129. A point (x,y) is uncovered iff 1-xy is nonsquare or (x,y)=(0,0): solve ya^2-2a+x=0 for nonzero a; when either coordinate is zero but not both a nonzero solution exists. Vertical or horizontal lines avoiding B are just the two coordinate axes; each contains only one point of U. For any other external line y=sx+c with s nonzero, the quadratic 1-x(sx+c) has no roots. By the same character identity it has at most nine nonsquare values. If it contains the origin (c=0), externality forces s nonsquare. Since -1 is square in F17, -s is then nonsquare, and the quadratic has eight nonsquare values; adding the origin still gives at most nine. Thus 14 external lines cover at most 126 points of U.
* Full ellipse: 18 tangents, nine parallel pairs (opposite norm-one parameters), give |U|=289-(18*17-(binomial(18,2)-9))=127. All projective conic points and their tangent contacts are affine. Any affine line avoiding B is projectively external. Each of the 18 projective tangents intersects it in a point, and each intersection has exactly two distinct tangents. The latter follows since the quadratic giving the contacts has one rational root and hence both rational, and a repeated contact would make the intersection point itself on the conic, impossible on an external line. Therefore there are exactly nine projective points on the line incident to no tangent. Its affine portion has at most nine points of U. The remaining 12 lines cover at most 108 points of U.

All three contradictions are strict, even when rich lines may repeat. This proves the claimed classification of a higher-multiplicity used direction at defect one, under the local b cap. The exact arithmetic of the budget and the cardinality list is checked in [DefectOne89.lean](../sims/DefectOne89.lean), Lean 4.36.0-rc2, six declarations (standard logical axioms only). The finite geometry and algebra above are analytic, not fully Lean-formalized.

## 6. Consequences and next proof obligation

Every used direction with m>=3 and local b_W<=2 is charged at least one unit of the dual defect; if m is outside {3,4,6,8,9}, it is charged at least two. This gives a new pruning condition for E>=20 without assuming plane blocking or any symmetry. No existence of the surviving cases is asserted. The remaining high-excess obligations are to exploit higher defects via the homogeneous degree-t tangent products, to handle b_W>=3, or to obtain a global packing contradiction. The current mass-221/238/255 unrestricted interval remains unchanged.
