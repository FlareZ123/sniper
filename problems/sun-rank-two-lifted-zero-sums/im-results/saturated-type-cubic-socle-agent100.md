# Cubic moment obstruction for saturated residue types

Agent 100, 2026-12-15. Author-level analytic partial result for the uniform short gate A of Sun's rank-two lifted zero-sum conjecture. No finite-prime census or original-solution count.

## Statement

Let (p\ge5) be prime, let (G=(\mathbb Z/p^2)^2), and let (S) be a sequence of at least (6p-4) occurrences with nonzero residues in (H=\mathbb F_p^2). Assume (S) is short-bad: every residue-zero subsequence of length at most (p) has lift sum zero. A saturated type is a residue occurring (p-1) times.

Then:

1. There are at most five saturated residue types.
2. If there are five saturated types (a_1,\ldots,a_5), the six points (0,a_1,\ldots,a_5) impose independent conditions on polynomials of total degree at most two. In particular they cannot all lie on any nonzero quadratic polynomial's zero set (including a reducible conic).

This is at the stronger length (6p-4), one term below the sufficient Gate A length (6p-3). It uses the affine caps and lifted socle obstruction of Agent 63, but not the finite gate censuses, rigid lift values, or any inverse theorem for the five or six heavy types.

## 1. Dependencies and moment-symbol dictionary

Use the origin-line mass cap (2p-2), affine-line cap (2p), and height cap (p-1) from [short-gate-affine-and-near-saturation-agent63.md](short-gate-affine-and-near-saturation-agent63.md) and [short-correction-rigidity-agent63.md](short-correction-rigidity-agent63.md). The latter height cap applies at length at least (4p+1), which is at most (6p-4) for (p\ge5). Consequently three saturated types cannot be collinear, since (3(p-1)>2p). No line contains four points of the set comprising the origin and any subset of the saturated types.

Work over the algebraic closure (K) of (\mathbb F_p). In the lifted group algebra (K[G]=K[X,Y]/(X^{p^2},Y^{p^2})), the variables are the two lift-basis group elements minus the identity. For a finite set (P\subset H) containing 0, let
[
W_d(P)=\{w\in K^P:\sum_{v\in P}w_v Q(v)=0\text{ for every }\deg Q<d\}.
]
Define its degree-(d) moment image by
[
T_d(w)=\frac1{d!}\sum_{v\in P} w_v(v_x X+v_yY)^d\qquad(d=2,3).
]
Choose one occurrence of each nonzero point in (P), and form the weighted sum of their lift-group elements with the optional identity term of weight (w_0). The binomial theorem in degrees below (p) shows that its terms of degree less than (d) vanish and its degree-(d) homogeneous part is (T_d(w)). Indeed the degree-(j) binomial polynomials have leading terms (v_x^i v_y^{j-i}/(i!(j-i)!)); lower terms vanish by the moment conditions. Carries do not enter these degrees. Thus (T_d(w)\ne0) gives a pool factor of initial degree (d), supported on choices of zero or one occurrence from the pool. If degree-at-most-(d) evaluation is surjective on (P), this moment map is injective on (W_d(P)).

The [lifted bounded-choice socle certificate](lifted-pool-socle-agent63.md) states that under short-badness, the degree-((3p-2)) leading product of at most (p) disjoint pool factors must vanish modulo
[
J=(X^{2p},X^pY^p,Y^{2p})=(X^p,Y^p)^2.
]
For completeness, restriction of a group-algebra sum to group elements with residue zero sends (X^{pq+r}Y^{ps+t}), (0\le r,t<p), to ((-1)^{r+t}U^qV^s), where (U=X^p,V=Y^p). On products of total initial degree (3p-2), the coefficients of (U,V) are precisely the two surviving degree-((3p-2)) monomial coefficients, at exponents ((2p-1,p-1)) and ((p-1,2p-1)). Short-badness makes the restricted product a scalar times the identity, forcing both to vanish. These statements extend from the prime field to (K) by linearity. Also (J) is invariant under every invertible (K)-linear change of (X,Y), since in characteristic (p) the (p)-th powers of two independent linear forms span (KX^p+KY^p). Such changes may be used on leading symbols without asserting that they lift to integral group-coordinate changes.

## 2. A non-pure cubic from a small quadratic dependency

Let (P) consist of 0 and either six saturated types, or five saturated types for which degree-at-most-two evaluation is not surjective. Thus (|P|=7) or 6, respectively, and (W_3(P)\ne0). No four points of (P) are collinear.

Degree-at-most-three evaluation is surjective on (P). To separate a target (v\in P), group the other points by their lines through (v); each group has at most two points. If there are six other points, they can be paired into three pairs from different groups (a matching of a multiset with maximum group size at most half). Each joining line avoids (v). If there are five other points, one can similarly take two such pairs and a singleton, using any line through the singleton avoiding (v). The product of the three affine linear equations vanishes on the other points, but not at (v). The matching assertion follows by repeatedly pairing points from two currently largest groups, or by placing each group consecutively in a circular list of even size and pairing opposite positions. This works over (K) too.

Hence (T_3) is injective on (W_3(P)). Its image contains a cubic (f) which is not a scalar times a cube of a linear form. If the image dimension is at least two and all its nonzero elements were pure cubes, pick two independent pure cubes (cL^3,dM^3); their sum is not a pure cube, since in coordinates (L=X,M=Y) it has both pure terms nonzero and both mixed terms zero, in characteristic different from 3.

If the dimension is one, suppose the nonzero image is a pure cube, and change coordinates so that it equals (cX^3). If (w) spans (W_3(P)), then the coordinatewise vector ((v_y w_v)_{v\in P}) also belongs to (W_3(P)): its moments against degree-at-most-two polynomials are either lower-degree moments of (w) or cubic moments involving (y), all zero. It must equal (lambda w) for some (lambda\in K). The support of (w) is therefore contained in the affine line (v_y=lambda), which has at most three points of (P). But at most three distinct collinear points have independent degree-at-most-two evaluations, by univariate interpolation on that line, so no nonzero (w) supported there can annihilate all quadratics. Contradiction.

## 3. Repeated cubic pools

Write (m=|P|-1\in\{5,6\}). Use (p-1) disjoint identical residue pools (one occurrence of each of the (m) saturated types per pool) and select the cubic (f) above as leading symbol in each. There are at least (6p-4-m(p-1)\ge2) spare occurrences, none of the saturated types by the height cap.

Over (K), a non-pure binary cubic has either three different linear factors or a double factor and a different simple factor. In the first case choose coordinates in which it is proportional to (XY(X+Y)). For any spare occurrence with nonzero linear symbol (l=aX+bY), the product (f^{p-1}l) has surviving coefficients proportional to (a,b) at the two socle monomials. They cannot both vanish. The (p) disjoint pools contradict the socle certificate.

In the second case choose coordinates in which (f\) is proportional to (X^2Y). If a spare symbol has nonzero (X)-coefficient, the same product has a nonzero (X^{2p-1}Y^{p-1}) coefficient, again a contradiction. It remains only the case when every spare residue lies on the origin line corresponding to the simple factor (Y). Because at least one such nonzero residue exists, this direction is a rational residue line even though the cubic was factored over (K).

## 4. Two replacement quadratic pools remove the double-root exception

Use only (p-2) copies of the repeated cubic pool. One occurrence of each saturated type remains, along with all original spare occurrences on the (Y)-axis.

If (m=6), the (Y)-axis contains at most one saturated type: two such types plus a spare would exceed (2p-2). Choose three of the remaining heavy points off this axis (they are noncollinear), and one spare (a\) to form a four-point nonzero pool (A). Form a second pool (B) from the other three heavy points and a second spare (b). Each has four distinct nonzero points. Neither (P_A=A\cup\{0\}) nor (P_B=B\cup\{0\}) contains four collinear points, by the three-heavy noncollinearity and the bound of one heavy point on the spare axis.

If (m=5), the number of original spares is at least (p+1). Thus no heavy point can be on the spare axis, by the origin-line cap; there are at least two distinct spare types, by the height cap. Take (A) to be three heavy points and one spare. Take (B) to be the remaining two heavy points and two spare occurrences of different residues (choose them before the spare for (A)). Again both five-point sets with the origin adjoined have no four collinear points: three heavy points are never collinear, and a line containing two of the distinct spare points is exactly their origin line, containing no heavy point.

For five points without four collinear, degree-at-most-two evaluation is surjective: for each target, pair the other four points into pairs on different lines through that target (each radial group has size at most two), and multiply the two joining-line equations. Linear evaluation has rank three, so each quadratic moment image has dimension two.

For pool (A), the projection of its quadratic symbol space onto the two coefficients of (X^2,XY) is surjective. Indeed the four nonzero rows evaluating (x,y,x^2,xy) are independent. The spare row is ((0,y_a,0,0)), (y_a\ne0); expanding its determinant leaves, up to a nonzero factor, the determinant of the three heavy rows ((x_i,x_i^2,x_iy_i)). This is ((\prod_i x_i)\det(1,x_i,y_i)), nonzero since the heavy points are off the axis and noncollinear. The origin row supplies the constant coordinate. Consequently a quadratic relation with both of the specified moment coefficients zero would be zero, proving the claimed surjectivity from a two-dimensional space.

For (B), its two-dimensional quadratic moment space cannot consist solely of multiples of (Y^2). Choose a symbol (Q_B) having coefficients ((u,v)\ne(0,0)) at (X^2,XY). By the surjectivity for (A) choose a quadratic symbol (Q_A) with corresponding coefficients ((a,b)) such that (av+bu\ne0). This is precisely the coefficient of (X^3Y) in (Q_AQ_B).

The product of the (p-2) cubic factors and these two quadratic factors uses exactly (p) disjoint pools, has initial degree (3(p-2)+4=3p-2), and after the chosen coordinate change has a nonzero (X^{2p-1}Y^{p-1}) coefficient, since its leading product is proportional to
[
X^{2p-4}Y^{p-2}Q_AQ_B.
]
It therefore survives modulo (J), the final contradiction.

## Scope

This excludes the six-saturated-type branch and the five-saturated-type quadratic-dependency branch uniformly in the prime. In particular a Gate A obstruction has at most five saturated types; in the five-type case the origin plus those types is unisolvent for quadratic interpolation. The general five-saturated branch, and less concentrated height profiles, remain open. The repeated-pool technique also gives a reusable criterion: a non-pure cubic moment symbol available on (p-2) disjoint pools, plus two suitable quadratic moment spaces, suffices; the double-root exception is handled without choosing a spare in a generic direction.

Independent mathematical review and external priority confirmation remain pending. The new proof is analytic; it is not represented as a kernel-checked Lean theorem.
