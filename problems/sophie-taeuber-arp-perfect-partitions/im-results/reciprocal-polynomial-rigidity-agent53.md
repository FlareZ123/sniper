# Interior polynomial rigidity for integral reciprocal heights

Agent 53, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect question remains open. This is an interior, not a boundary-run, obstruction.

## 1. Statement

Use the strict generic integral reciprocal-envelope representation of Agent 24 (boundary-run-reciprocal-agent24.md) and Agent 42 (compatible-reciprocal-rigidity-agent42.md). Let an integer square of reciprocal sites `[0,W]^2 ∩ Z²` be contained in the filled triangular-grid patch (translate the origin). The grid directions are e1=(1,0), e2=(0,1), e1+e2, and their negatives. At every site (i,j) with 1<=i,j<=W-1 assume the six primitive neighbors support full maximal sides of its tile, with no parent side. This holds for the indicated square interior in a strict generic filled convex reciprocal patch. Let g be the integer height, so a cell maximizes p·z-g(p). All these cells have areas in [A,A+D], A>=1, D a nonnegative integer, and spans at most H in the two coordinate directions, with H<=2n for a regular parent H(n). All cells are pairwise noncongruent.

Let d be the total degree of the unique real polynomial of separate coordinate degrees <=W interpolating g on the square. More generally the following apply to any polynomial of total degree d agreeing with g there.

**Theorem.** Assume W>=8.
1. If W-1>(2d-4)(D+1), the polynomial area identity holds identically on R². There are no admissible polynomials of degree <=3 or odd degree. For d=4, the polynomial must be
   g(x,y)=a(lx+my)^4+b(lx+my)^3+(U x²+2V xy+Z y²)/2+affine,
   where a>0, (l,m) is a primitive integer pair, 24a is a positive integer, and lm(l+m) != 0. Put R=l²m²(l+m)² and T=U m²-2V lm+Z l². Then T=18aR. In this case necessarily
       W^6 <= 512 H,    W <= 16 H/sqrt(A).
2. If d>=6 and the same polynomial area gate holds, then d is even and
       W <= (d-2)(2 H^(1/(d-2))+1)+2.
3. In particular for W>=32(H+1)^(1/4), every admissible polynomial has
       d >= (W-2)/max(7, 2(D+1)).
   This degree bound holds for variable as well as fixed d. It is an obstruction to an entire polynomial block, not just to affine or quadratic heights.
4. If all mixed forward differences of total order d0+1 vanish on their valid square stencils, then g agrees with a polynomial of total degree <=d0. In particular, if g agrees within <2^(-d0-1) in supremum norm with a real polynomial of degree <=d0, all these differences vanish. Thus the theorem also supplies an integer threshold for high-order local finite differences.

A consequence at fixed D: on the relative-density-one prime set of A55 (boundary-tail-agent55.md), any admissible genuine five-sided convex reciprocal patch has minimum axial width w>n^(2/7-epsilon) for any fixed epsilon>0. It contains an integer square of side W>=w/2-O(1). Since w grows faster than n^(1/4) for epsilon<1/28, its interpolating total degree is Omega_D(w). In fact every contained square of side >=32(2n+1)^(1/4) has degree linear in its side. Every contained square of side > (1024n)^(1/6), with the fixed-D area gate for degree 5, has a nonzero mixed fifth difference. In particular subdividing the large square into disjoint squares of side of order n^(1/6) gives Omega(n^(5/21-2epsilon)) nonzero fifth-difference stencils. This does not yet exclude nonsmooth or high-degree heights.

## 2. Exact local shape and polynomial identity

At a full-neighbor site p, translate the primal coordinate minima to 0. The width and diagonal clipping lengths are
```
X = g(p+e1)+g(p-e1)-2g(p)
Y = g(p+e2)+g(p-e2)-2g(p)
C = g(p+e1)+g(p+e2)-g(p+e1+e2)-g(p)
E = g(p-e1)+g(p-e2)-g(p-e1-e2)-g(p)
K = Q(X,Y,C,E) = 2XY-C²-E².
```
Indeed the inequalities for the six neighbors bound x,y,x+y from above and below. Removing the two corner triangles of legs C,E from a rectangle of sides X,Y gives exactly the last formula in twice-Euclidean-coordinate-area units. The six full sides imply X,Y>0, C,E>0, and C,E<min(X,Y). Their actual vertices lie in H(n), so X,Y<=2n. Equal ordered quadruples give congruent polygons by translation.

For a polynomial g of total degree d>=2, the four expressions are polynomials of degree <=d-2, since their stencils annihilate all affine functions. Thus Q has degree <=2d-4. The polynomial product of Q-k for k=A,A+1,...,A+D vanishes on the interior square grid. When W-1>(2d-4)(D+1), successively regarding this product as a polynomial in each variable proves it vanishes identically; R[x,y] is an integral domain. Hence Q=K0 is an identically constant positive area, K0 in [A,A+D]. The formula 2XY=K0+C²+E²>0 then implies X,Y>0 everywhere on R² by continuity and their positive values at a grid point. This global positivity is an algebraic consequence; we do NOT assume other side inequalities hold outside the square.

For d<=1 the spans vanish. For d=2 or 3 the quadruple is affine in the site coordinates. Along any line write it U0+tU1, with Q(U0)>0. Constant area implies Q(U1)=0 and P(U0,U1)=0 for the polar form P. The Lorentz signature (1,3) of Q makes its restriction to the orthogonal complement of a positive vector negative definite. Hence U1=0. Taking both coordinate directions shows all interior cells are congruent, contradiction.

## 3. Leading form and integrality

For d>=4 let F be the homogeneous part of degree d. The leading pieces of X,Y,C,E are F_xx,F_yy,-F_xy,-F_xy, respectively. Since Q is constant, det Hess(F)=0.

For completeness a binary homogeneous polynomial of degree d>=2 with zero Hessian determinant is a scalar times a single linear form to power d. Put f(t)=F(t,1). Direct differentiation gives det Hess(F)(t,1)=(d-1)(d f f''-(d-1)(f')²). At each complex root of f of multiplicity k, the coefficient of order 2k-2 in the latter expression is the leading local scalar squared times k(k-d). Thus every root has multiplicity d. If f has no complex root it is constant, yielding the pure y^d case. Otherwise f has exactly one root and degree d. The real form follows; the rational form follows when F has rational coefficients (the single root is rational by the ratio of the two leading coefficients). Interpolation on the rational integer grid shows g and F have rational coefficients whenever the area gate holds, since it forces d<=W (or use rectangular Lagrange interpolation). Write F=a(lx+my)^d with primitive integers l,m and nonzero rational a.

All forward differences Delta_1^i Delta_2^(d-i) g on valid stencils are integers and equal d! a l^i m^(d-i) for 0<=i<=d. Such stencils fit because d<=W. The gcd of the integer powers l^i m^(d-i) is 1, including the pure-direction cases, so d!a is a nonzero integer. Global positivity of X,Y rules out odd d: along a coordinate line with corresponding l or m nonzero the leading term has odd degree d-2 and nonzero coefficient. For even d it also forces a>0.

If d>=6 choose the first coordinate direction when l!=0, otherwise the second. The (d-2)nd forward difference of its span along an interior line at stride k=floor((W-2)/(d-2)) is exactly d! a l^d k^(d-2) (or with m). It is at least k^(d-2), while the absolute value of the difference is at most 2^(d-2) H by the binomial stencil. Therefore k<=2 H^(1/(d-2)), which gives assertion 2. The argument does not require the nonleading parts of g to have any special form.

## 4. Quartic case: exact transverse identity

Write s=lx+my and choose an independent linear coordinate z. The degree-three part of Q equals twice the mixed continuous Hessian determinant between F=a s^4 and the cubic part F3: centered second differences have no third-derivative correction, and the opposite third-derivative corrections in C,E cancel at that degree. In the (s,z) coordinates the determinant is transformed by a nonzero constant Jacobian square. Its mixed term is proportional to 12a s² (F3)_zz. Hence (F3)_zz=0 and F3=b s³+c s² z. At a fixed s, X is affine in z with coefficient 2c l² and Y with coefficient 2c m²; the quartic and quadratic contributions to these spans are independent of z. Their global positivity forces c=0. This proves the claimed quartic form.

Define h=12a s²+6b s, 
```
X = U + 2a l^4 + l² h,
Y = Z + 2a m^4 + m² h,
J = V + a(4l³m+6l²m²+4lm³) + lm h,
O = 3lm(l+m)(4a s+b),
C = -J-O, E = -J+O.
```
These follow by expanding the four stencils. Let R=l²m²(l+m)², T=U m²-2V lm+Z l². Direct expansion gives
```
Q(s)-Q(0) = 2h(T-18aR),
m² X+l² Y-2lm J = T-6aR.
```
Because a>0 and Q is constant, T=18aR. Therefore the second expression equals 12aR. The symmetric matrix
```
M = [[X, J],[J, Y]]
```
has determinant K0/2+(C-E)²/4, so it is positive definite at every point. Its value on the nonzero vector (m,-l) equals 12aR. In particular R>0, giving lm(l+m)!=0.

Let M0=max(|l|,|m|). On any interior grid line in the corresponding coordinate direction, take three points at stride k=floor((W-2)/2)>=W/4. The centered second difference of the corresponding span equals 24a M0^4 k² and is at most 2H, because every span is in (0,H]. If M0<=W-2 then two distinct interior grid sites can be chosen with difference (m,-l), hence equal s and identical quadruples. Thus M0>=W-1. By 24a>=1 and M0>=W/2 we obtain W^6<=512H.

For the other bound, trace(M)<=2H and det(M)>=A/2, so its least eigenvalue is >=A/(4H). Consequently 12aR>= A(l²+m²)/(4H)>= A M0²/(4H). Since R<=4M0^6, this gives a M0^4>=A/(192H). Substituting in the same centered second-difference bound yields k²<=16H²/A. Hence W<=16H/sqrt(A). In particular even without an absolute bound on n, a patch of tiles with both spans bounded by a fixed multiple of sqrt(A) cannot have a quartic height on a square larger than an absolute constant depending on that multiple.

All the algebraic identities in this section and the determinant identity have independently checked Lean integer versions in sims/HeightPoly53.lean; they are polynomial identities and hence also hold over R. The polynomial classification, interpolation, and geometric arguments are proved analytically here.

## 5. Degree growth and integer finite differences

Suppose W>=32(H+1)^(1/4). If the area gate fails, W-1<=(2d-4)(D+1) immediately gives the claimed linear lower bound. If it holds, d must be even >=6 by sections 2 and 4 (the width gate makes W^6>512H). Put k=d-2>=4. When 4<=k<=log H, the function k H^(1/k) decreases, by differentiating its logarithm, so k H^(1/k)<=4H^(1/4). Thus assertion 2 would yield W<=12H^(1/4)+2, contradiction. When k>log H, H^(1/k)<e and W<7k+2. Hence d>=(W-2)/7. This includes H<e^4, when the first range is empty.

The standard finite Newton interpolation formula on the integer square is
```
g(i,j)=sum_{a=0}^i sum_{b=0}^j (Delta_1^a Delta_2^b g)(0,0) binom(i,a) binom(j,b).
```
If every mixed difference of order d0+1 vanishes wherever defined, every coefficient with a+b>d0 vanishes by commuting difference operators. Hence the interpolant has total degree <=d0. The same holds if the mixed differences have absolute value <1, because g is integer. A polynomial of degree <=d0 has those differences zero; the error between g and an approximating real polynomial contributes at most 2^(d0+1) times its supremum norm. This proves assertion 4 and its stated strict approximation threshold.

## 6. Application and remaining gap

A convex reciprocal patch in the indicated grid is a tight intersection of strips a<=i<=b, c<=j<=d, e<=i-j<=f. Its min axial width w is the minimum of the three interval widths. It contains a real square centered at (i0,j0) with half side t=w/4: shrink the first two intervals by t on each end and the difference interval by 2t on each end. The attainable difference interval of the two shrunken coordinate intervals is [a-d+2t,b-c-2t]. It meets [e+2t,f-2t] because f<=b-c, e>=a-d and f-e>=4t. The two coordinate intervals remain nonempty. Rounding the square inward gives an integer square of side W>=w/2-O(1). Its interior sites have all six neighbors and, in a filled strict generic patch, full-neighbor cells.

Use A55's fixed-D width bound w>n^(2/7-epsilon) for five-sided patches on relative-density-one primes. With epsilon<1/28 the square just constructed satisfies the large-width gate at H=2n. Any square of side > (1024n)^(1/6), and sufficiently large for the degree-5 area gate, cannot have total degree <=5 (degree 5 is odd). Tiling the large square by disjoint smaller squares of side ceil(4(n+1)^(1/6))+O_D(1) proves the stated quantitative fifth-difference count. This is independent of the earlier boundary source-placement restrictions.

A potential next step is a quantitative local regularity theorem for the discrete Monge-Ampere equation K=2XY-C²-E² with defect bounded by D. The integer threshold is explicit: to contradict admissibility it suffices to find a suitable square where all mixed fifth differences have absolute value <1. One may compare with a real constant-area solution and use a strict fifth-difference estimate plus an error estimate. No such estimate or shape-regularity hypothesis is asserted here. This work does not resolve the unrestricted Q10.2, or even the full convex pentagon subclass; it establishes a new local obstruction that all successful constructions in that subclass must evade. Independent review and external priority are pending.
