# Sharp total pair-coefficient maximum and a finite univariate test

Agent 49, 1 December 2026. **Exact candidate companion results** for the three-prime coefficient problem MO 518177(a). Extends the [saturated symmetric theorem](symmetric-boundary-agent49.md) and [astroid boundary criterion](astroid-boundary-criterion-agent49.md). Independent review and scoped priority pending; no additional original count.

## 1. Sharp maximum without assuming symmetry or saturation

Normalize the constant coefficient to one. Let
    f=1+A XY+B XZ+C YZ+b XYZ,
    P=f+(XYZ)^4 f(1/X,1/Y,1/Z),
where A,B,C,b are arbitrary nonnegative real numbers (singleton coefficients are zero). Let beta be the upper algebraic endpoint of the saturated symmetric theorem, with 0.366664<beta<0.366665.

**Theorem 1.** If P is stable in the open unit polydisc, then
    A+B+C <= 3 beta.
Equality holds if and only if A=B=C=beta and b=1-beta. The extremal normalized array is thus unique, and gives strict reflection compensation. This is a sharp extremal theorem for the entire four-parameter pair/triple support, not only symmetric weights.

Proof. Permute coordinates so that c=C=min(A,B,C), and put a=(A+B+C)/3. The boundary quartic with Y=Z=1 has constant 1+c and linear coefficient 3a-c+b. The real astroid condition gives
    3a+b <= 1+2c.
Consequently a<=1, and for a>=beta we have (3a-1)/2<=c<=a. Parametrize the whole remaining feasible triangle as
    c=a-(1-a)w/2, L=3a-c, b=(1-a)(1-w)u,
    0<=w,u<=1.
This includes the degenerate a=1 case (then c=1,b=0).

Use the boundary phases Y=Z=r=exp(i theta), x=cos theta. The face is 1+c r^2 and the linear coefficient is r(L+b r). The exact astroid numerator is
    D(a,w,u,x)=2(q-4p)^3+27pq^2+27R,
    p=(1-c)^2+4c x^2, q=L^2+b^2+2Lb x,
    R=sum_{j=0}^4 sum_{k=0}^2 binom(4,j)binom(2,k)
           L^(4-j)b^j c^k T_(4+2k-j)(x).
Only the sum A+B is needed because the two phases are equal. Stability requires D<=0 for every x in [-1,1].

Write G(a,x)=F(a,x,1) from the saturated symmetric theorem; then D(a,0,1,x)=8a G(a,x). Let x_* be the unique maximizing critical point at beta. The exact checker proves G_x(a,1/10)>0 and G_x(a,3/25)<0 uniformly on I=[183/500,367/1000]. Strict concavity of G on its original high critical patch therefore places x_* in J=[1/10,3/25].

The following strict polynomial inequalities hold:
(i) [D(a,0,u,x)-D(a,0,1,x)]/(1-u)>0 on I x J x [0,1], with the removable polynomial value at u=1;
(ii) [D(a,w,u,x)-D(a,0,u,x)]/[w(1-a)]>0 on I x J x [0,1]^2, with removable polynomial values;
(iii) D(a,0,u,11/100)>0 on [367/1000,1] x [0,1];
(iv) the polynomial in (ii) is positive at x=11/100 throughout [367/1000,1] x [0,1]^2.
Each numerator is exactly divisible by its displayed denominator in the rational polynomial ring. The [symmetric certificate](../sims/symmetric_maximum_agent49.py) proves (i),(iii) and the x-bracket derivative signs, and the [asymmetric certificate](../sims/asymmetric_maximum_agent49.py) proves (ii),(iv). Every one of these six sign tests needs just one exact tensor Bernstein array, with no subdivisions. Both scripts passed locally. The Bernstein transform, sign implication and exact integer scaling are proved in the earlier saturated manuscript.

If beta<a<=367/1000, evaluate at x=x_*. Since G_a>0 in the original high patch and G(beta,x_*)=0, we get G(a,x_*)>0. Inequalities (i),(ii) imply D(a,w,u,x_*)>=8aG(a,x_*)>0. At a=beta the same comparison gives strictly positive D unless w=0,u=1. These are precisely c=a and b=1-a, forcing all three pair coefficients equal. For a>=367/1000 use (iii),(iv), including a=1 by the polynomial identity. This excludes every larger a. Attainment and strict compensation at beta follow from the saturated symmetric theorem. QED.

The sharp total is 3 beta in (1.099992,1.099995). Singleton terms are expressly excluded; with unrestricted singleton terms the statement would be false, for instance the product of three factors (1+X),(1+Y),(1+Z).

## 2. Analytic univariate classification for a broader four-parameter family

Let
    f=1+c YZ+X(e+d(Y+Z)+b YZ),  c,d,e,b>=0,
with the same reflection P. The following criterion is exact and reduces the entire continuous two-phase test to univariate polynomial signs of degree at most twelve; it requires neither multivariate quantifier elimination nor numerical torus optimization.

If c>1, P is unstable, since its face 1+c YZ has an open-polydisc zero. If c=1, P is stable exactly when d=0 and e=b<=1. Indeed, the face vanishes when YZ=-1 on the boundary, and the entire quartic slice must then vanish. The linear coefficient e+d(Y+Z)-b vanishes identically there iff d=0,e=b. In that case
    P=(1+YZ)[1+eX+(YZ)^3 X^3(e+X)].
If e>1 its face at Y=0 fails; for e<=1 the quotient (e+X)/(1+eX) has modulus <=1 in the open disc, so the bracket cannot vanish. This covers all degenerate boundary-face cases.

Assume 0<=c<1. Set
    C(t)=2t-1+c(8t^2-8t+1),
    J(t)=(b+e)C(t)+4(b-e)(1-t)(1+2c(2t-1)),
    E(t)=(b-e)^2(1-t)-C(t)^2,
    H(t)=4d^2 C(t)^2-t J(t)^2.
For a real x in [-1,1] define
    p=(1-c)^2+4c x^2,
    q=(2d+(b+e)x)^2+(b-e)^2(1-x^2),
    R=sum_{i+j+k=4} sum_{l=0}^2
       [4!/(i!j!k!)] binom(2,l) (2d)^i b^j e^k c^l
          T_(4+2l-j+k)(x),
    K(x)=2(q-4p)^3+27pq^2+27R.
Here K is the astroid expression for equal phases Y=Z, of degree <=12, and E,H have degrees <=4,<=5.

**Theorem 2.** P is stable exactly when
    (a) K(x)<=0 for -1<=x<=1;
    (b) there is no t in [0,1] with E(t)>0 and H(t)>0.
In particular condition (a) can be tested at the two endpoints and the at most eleven distinct real roots of the nonzero derivative K' in the interval (if constant, just one test). Condition (b) can be tested by one sample in each interval cut out by the distinct real roots of E H, at most ten intervals, with the identically-zero cases automatically safe. Strict positivity at an endpoint would persist to an adjacent interval, so no additional endpoint exception is missed. For rational or real-algebraic coefficients these are exact univariate real-root isolation tests (Sturm sequences, with algebraic sign evaluation). For arbitrary real coefficients the displayed algebraic inequalities themselves give the classification. When e=0 and c=d=a, this supplies a finite test for the full symmetric (a,b) region, not merely its saturated boundary; then K has degree <=8.

Proof. The astroid reduction gives A=1+c r^2 and B=r[2dv+(b+e)x+i(b-e)y], where r=exp(i theta), x=cos theta, y=sin theta, v=cos phi and Y=r exp(i phi), Z=r exp(-i phi). By conjugation and simultaneous sign change of x,v, it suffices to take 0<=theta<=pi/2 and -1<=v<=1. The face A is nonzero on the boundary since c<1. In the rotated astroid coordinates used in the quartic theorem, its linear coefficient becomes the complex point
    U(v)=exp(i chi) (2dv+(b+e)x+i(b-e)y)/|A|,
    chi=pi/4-theta-arg(A)/2,
up to rotation by multiples of pi/2, which leaves the astroid invariant. This follows by choosing a fourth root eta of A/(r^8 conj(A)) and rotating eta B/A by pi/4. Thus for fixed theta the condition is that a straight line segment lie entirely in
    |Re U|^(2/3)+|Im U|^(2/3)<=2^(2/3).
Its two endpoints are exactly the equal-phase tests K(x) and K(-x), as is also seen directly from the simultaneous sign symmetry. The multinomial expansion of r^{-4}(2d+b r+e r^{-1})^4(1+c r^{-2})^2 gives the formula for K.

For clarity, we reconstruct the only possible interior maximum. Put n=(-sin chi,cos chi), the unit normal to the segment, and h=(b-e)y/|A|. If d=0 there is only one point; if h=0 the segment is on a line through the origin and the astroid functional has maximum at an endpoint. If either component of n vanishes, one coordinate is constant and again the maximum is at an endpoint. Otherwise consider an interior maximum of the functional |U_1|^(2/3)+|U_2|^(2/3). A point with a vanishing coordinate cannot be a strict excess maximum: the changing coordinate grows like |delta|^(2/3) while the other changes at order |delta|. Away from the axes the derivative equation is
    cos(chi) sgn(U_1)|U_1|^(-1/3)
      +sin(chi) sgn(U_2)|U_2|^(-1/3)=0.
Together with n dot U=h it has exactly one solution,
    U_1=h n_2^2/n_1, U_2=h n_1^2/n_2.
The cube of the functional there is h^2/(n_1^2 n_2^2). The excess condition is therefore |h|>|sin(2chi)|. Its tangent coordinate is -2h cot(2chi), so the point lies in the interior of the segment iff
    | (b+e)x+2(b-e)y cot(2chi) | < 2d.
If the point lies at a segment endpoint it is already tested by (a). Now sin(2chi)=C(x^2)/|A|, and cos(2chi)=2xy(1+2c(2x^2-1))/|A|. Substituting these into the two strict conditions gives exactly E(t)>0 and H(t)>0 with t=x^2. The exceptional C=0 case is impossible for H>0, and the degenerate d=0 or h=0 cases similarly cannot satisfy both strict inequalities. Thus no singular division survives the polynomial formulation. Every possible interior excess has been included, and conversely every simultaneous strict pair constructs an interior point with astroid excess. Compactness gives a maximum on the segment, proving sufficiency as well as necessity. QED.

This is a full finite univariate criterion for the stated four-parameter coefficient family. The symmetric boundary curves are now explicit in [the discriminant theorem](symmetric-discriminant-agent49.md). The [complete asymmetric five-term test](ellipse-avoidance-classification-agent49.md) covers unequal pair coefficients without singleton terms; the arbitrary eight-coefficient low-degree classification remains open. The extremal Theorem 1 is separate and uses exact Bernstein verification. Neither theorem changes the original-problem verified count.
