# Mass-nine double joins are impossible in the weighted mass-270 pair

**Agent138, 2026-12-14. New conditional geometric theorem; independent review pending.** Under the paired projective hypotheses of [the mass-ten argument](seventeen-221-mass10-simple-agent108.md), every line of mass nine contains at most one double. In particular every join of two doubles has mass at most eight (using the previous mass-ten through mass-fifteen exclusions). The mass-nine line with exactly one double is not excluded here. No unconditional solution-count increase is claimed.

## 1. Rectangle and sextic recurrence

Let the line L have mass nine and at least two doubles. Write \(\alpha(w),\beta(v)\) for the weights on L and its opposite L*, and \(K=\{\alpha=0\}, I=\{\beta=0\}\). Then \(|K|\ge11, |I|\ge9\). The affine slices have masses \(6+17\beta(v)\) and \(6+17\alpha(w)\), and satisfy
\[
 A_v(w,c)+\alpha(w)=B_w(v,c)+\beta(v).
\]
Here the first two arguments specify the slice and the linear form, and the last specifies its fiber. Use homogeneous coordinates in the two direction spaces. Modulo 17 the power sums agree and give bihomogeneous forms \(p_j(w,v)\) of bidegree \((j,j)\), for \(0\le j\le10\), with \(p_0=6\). This follows by separate interpolation on the 18 projective directions: for a fixed slice the power sum is a homogeneous polynomial in the linear form; the rectangle identifies their evaluation matrices.

Define a monic sextic \(P(s;w,v)\) by Newton's identities through degree six. On \(K\) it is the characteristic polynomial of the actual six-point \(B_w\) projected to v. On \(I\) it is the characteristic polynomial of the actual six-point \(A_v\) projected to w. Newton power sums of P coincide with \(p_j\) through degree ten, by interpolation on \(K\) of homogeneous forms of degree at most ten.

Fix w and let \(L_w\) be the actual moment functional of \(B_w\). For any homogeneous polynomial \(q\) in its point coordinates of degree at most four, the expression
\[
 L_w(P(v(z);w,v)q(z))
\]
is homogeneous of degree \(6+\deg q\) in w and vanishes on \(K\). It vanishes identically. Thus each fixed-w sextic has polarized recurrences through order ten, and splits into scalar roots on at least nine projective v-directions. Center by translating the point coordinates by the linear centroid \(p_1/6\); recurrence and multiplicities are unchanged.

## 2. Exact sextic lemma

Over F17, consider a homogeneous monic centered sextic with coefficients \(e_i(t)\) in the affine chart \(v=x+ty\), \(e_i(t)=\sum_{k=0}^i e_{i,k}t^k\), and Newton powers \(p_j(t)\) through degree ten. The necessary recurrences are
\[
 R_{a,b}(t)=\sum_{i=0}^6(-1)^i e_i(t)
 \frac{p_{6-i+a+b}^{(b)}(t)}{(6-i+a+b)_b}=0,\qquad
 b\ge2,\quad a+b\le4 .
\]
They follow by differentiating \(p_j(x+ty)\), so the divided derivative equals \(L(X^{j-b}Y^b)\). All nontrivial denominators are invertible. Here \(e_0=1,e_1=0\); terms where the moment index is below b have zero derivative and are omitted.

**Lemma.** If the six roots are scalar on at least nine projective directions, either the sextic is a product of six homogeneous linear factors, or after a GL(2,17) change of variables its centered coefficients are the following single normalized exception:
\[
 e_2=11+4t^2,\quad e_3=e_5=0,\quad
 e_4=9+5t^2+4t^4,\quad
 e_6=13+t+t^2+6t^3+t^4+8t^5.
\]
It has 12 split and six nonsplit directions; the latter are \(1,3,4,9,10,11\).

**Finite certificate.** Run [SexticRigidityFilter138.cpp](../sims/SexticRigidityFilter138.cpp) with mode 4 and axes 0 through 281 inclusive. The complete search uses an axis of maximum distinct-root count among split directions. The 4389 centered sorted scalar-root sextics give 285 nonzero scaling representatives. If every split direction has all roots zero, all coefficients vanish by interpolation. For a nonzero axis normalize the first nonzero \(e_{i,0}\) as pivot, shear y by a multiple of x to set \(e_{i,1}=0\) there, and scale y to normalize the first nonzero among the four remaining first jets to 1 (or keep all four zero). This yields exactly 5221 jets per axis.

In the coefficient of \(t^{k-b}\) of each recurrence, every monomial has weighted order k, with \(e_{i,u}\) of weight u. Consequently:
* Order two is affine-linear in the five order-two coefficients, with matrix depending only on the axis. RREF gives the complete affine solution space.
* Orders three and four are jointly affine-linear in the four order-three and three order-four coefficients. Their matrix depends only on the axis and first jets, and the right-hand side is at most quadratic in the free order-two parameters. Construct the matrix by unit evaluation (its dependence on first jets is affine-linear). Row reduce, interpolate each transformed right-hand-side component as a quadratic by evaluations at zero, plus/minus unit vectors and sums of two unit vectors, enumerate all but the last free parameter, and intersect exact univariate root masks for the consistency rows. Enumerate every remaining free RREF variable. This is exact over F17.
* In low distinct-root classes, discard a candidate at order four only if fewer than nine directions have their first three coefficients consistent with a centered split sextic of the selected maximum distinct-root count or less. The lookup is generated from all 4389 centered sorted root sextics.
* Orders five and six are again affine-linear with matrix depending only on the axis. Test every coefficient of all six recurrences. Require nine split directions, and reject if another split axis has larger distinct-root count than the chosen one. To verify a full factorization, use the roots on the selected axis and on a second split axis and try all distinct permutations pairing them. Each gives six linear forms; equality at seven finite parameters implies equality of their coefficients of degrees at most six.

Counts, obtained locally by exhaustive runs (no truncated searches):

| maximum distinct roots | axes | first jets | consistent order-two choices | order-four completions | order-five | order-six | all recurrences | rich candidates | nonsplit |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 3 | 26 | 135746 | 38822 | 1514166 | 313 | 280 | 280 | 52 | 0 |
| 4 | 91 | 475111 | 320697 | 501625 | 83603 | 83595 | 83595 | 1730 | 1 |
| 5 | 116 | 605636 | 609586 | 610130 | 607548 | 607517 | 607517 | 35728 | 0 |
| 6 | 49 | 255829 | 256838 | 256870 | 255974 | 255942 | 255942 | 255829 | 0 |
| total | 282 | 1472322 | 1225943 | 2882791 | 947438 | 947334 | 947334 | 293339 | 1 |

The exception occurs at axis225, roots \((1,1,2,15,16,16)\). Its six nonsplit directions are as above.

**Maximum distinct-root count at most two.** Let Q be the monic squarefree part of the sextic over F17, degree d. Its discriminant is nonzero and homogeneous of degree \(d(d-1)\) (characteristic exceeds six). On each split fiber it vanishes to order at least \(d-2\), from the resultant matrix rank bound over the local parameter ring. For \(3\le d\le6\), \(9(d-2)>d(d-1)\), impossible. If \(d=1\) or Q splits, P splits. Otherwise \(d=2\) and P is the cube of an irreducible monic quadratic. Centering forces \(Q=s^2-q(t)\). Here the Newton powers are \(p_{2j}=6q^j,p_{2j+1}=0\). Substituting into \(R_{0,2}=0\) gives
\[
 (24/35)q^2((q')^2-2qq'')=0 .
\]
Thus the homogeneous quadratic q has zero discriminant and is a scalar times the square of a linear form. If the scalar is square, Q splits; otherwise at most one split direction exists. This completes the lemma.

## 3. The exception is not physically realizable

For the normalized exceptional sextic consider any nonsplit direction. A nonnegative integer profile \(n(c)\) in \([0,15]\) of mass 23 with Newton moments \(m_j\), \(0\le j\le10\), would have reduced residue polynomial with coefficient of \(c^{16-j}\) equal to \(-m_j\). Hence its difference from the polynomial \(-\sum_{j=0}^{10}m_j c^{16-j}\) has degree at most five. Exhaustively choose the six initial integer values at \(0,\ldots,5\), subject only to the cap and partial mass, interpolate the degree-five difference, take the unique admissible lifts of the remaining residues, and check total mass.

[ExceptionProfiles138.cpp](../sims/ExceptionProfiles138.cpp), arguments 23 15 5, tests 464724 prefixes per direction: there is exactly one profile for each of the 12 split directions and **zero for each of the six nonsplit directions**. All transformations used in the lemma preserve profile cap and mass.

Apply this to a fixed w. If \(\alpha(w)=0\), \(B_w\) is already a six-point multiset and P splits globally. If \(\alpha(w)=1\), the actual mass-23 slice is impossible for the exception. If \(\alpha(w)=2\), its mass is 40. For an exceptional nonsplit direction v, \(\beta(v)\ne0\) because the light A-v slices give splitting. If \(\beta(v)=1\), the rectangle and nonnegativity of A give \(B_w(v,c)\ge1\) for every c. Subtract the constant-one profile, yielding mass 23, cap at most 15, with the same moments modulo17 through degree ten. This contradicts the certificate. Thus all six nonsplit directions would have \(\beta(v)=2\), but L* has mass nine and hence at most four doubles. Contradiction. Every fixed-w sextic splits globally.

## 4. Return to the geometric problem

For each fixed v the sextic now splits into scalar roots in all 18 w-directions. It is a product of homogeneous linear forms: otherwise take a monic irreducible factor of degree \(2\le d\le6\). Its discriminant has degree \(d(d-1)\), so its 18 split fibers give at least \(18d-d(d-1)\) distinct rational points on the plane curve, by the same rank bound. The Stoehr–Voloch plane-curve bound (Carlin–Voloch, *Plane curves with many points over finite fields*, Rocky Mountain J. Math. 34 (2004), Theorem 1, DOI 10.1216/rmjm/1181069798; also the argument in [A26](seventeen-221-signed-radon-projective-agent26.md)) is \(d(d+16)/2\) for degree below 17 with no rational line component. The lower bound is strictly larger for \(d\le6\). Thus the virtual sextic is an actual six-point multiset \(C_v\).

Since the opposite line has odd mass, some \(\beta(v)=1\). Subtract \(C_v\) from \(A_v\). The resulting signed integer function has mass17, negative mass at most six, cap14 on projections outside K, and constant-one projection on K. This violates [the ten-uniform signed-sextic obstruction](seventeen-221-mass9-signed-agent138.md). The argument is symmetric in the two sides. No small collision-budget assumption was used.

**Remaining obligation:** the one-double mass-nine case has only ten light directions and therefore gives recurrences through order nine, not ten. The lemma above must not be used there without a new argument. The global e=2 exclusion remains open.
