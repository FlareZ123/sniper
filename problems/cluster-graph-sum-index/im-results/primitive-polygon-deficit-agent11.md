# Primitive-direction polygons: larger all-order four-clique deficit coefficient (Agent11)

Issue #2092, Desai–Wang P4.2. The following is an analytic strengthening of the constructive bound in [Agent10's triangular-curvature theorem](sharp-lattice-and-quantitative-deficit-agent10.md), at dimension two.

**Theorem.** For every fixed integer n>=4, put gamma=1 if n=4 and gamma=3/4 if n>4. Then
```
liminf_{t -> infinity} (nt-S(nK_t))/t^(1/3) >= 6 gamma^(1/3).
```
More precisely there exist disjoint integer t-sets with at most
```
nt - 2(n-4) - (6 gamma^(1/3)-o(1)) t^(1/3)
```
restricted sums, for all sufficiently large integer t. At n=4 the coefficient 6 strictly improves 4*3^(1/3); at n=5,6,7 it improves 4*(9/4)^(1/3) to 6*(3/4)^(1/3). For n>=8 the previous higher-dimensional exponent is stronger. This does not claim optimality of 6, an improved unrestricted exponent, or a full solution of P4.2. The classical primitive-direction lattice polygon idea is used here with a new exact-balance/all-order trimming and AP-extension construction; external priority of the application pending.

## 1. Integer convex polygons with exactly balanced parity classes

List all primitive pairs (a,b) of positive integers (gcd(a,b)=1), in increasing Euclidean norm, breaking ties lexicographically. Let D_j be the first j pairs. Define the Minkowski sum
```
P_j = [0,1]^2 + sum_{(a,b) in D_j} conv{(a,0),(0,b),(-a,0),(0,-b)}.
```
It is a convex lattice polygon, symmetric under x -> 1-x and y -> 1-y. Each of its lattice-point reflection orbits has four elements, exactly one per coordinatewise parity class. Put U_j=P_j intersect Z^2 and t_j=|U_j|/4.

The polygon has exactly 4j+4 vertices. Indeed each rhombus contributes its four edge normal directions, distinct from those of every other rhombus by primitivity, and the unit square contributes four more. At each such normal, exactly one summand has a nontrivial support edge, the others support vertices; therefore the Minkowski sum has that edge and no others. All vertices are integer sums of integer vertices. In the first quadrant relative to center (1/2,1/2), the chain starts at (1,1+B), B=sum b, then follows edge displacements (a,-b) in increasing slope b/a, ending at (1+A,1), A=sum a. All these j+1 points are exposed vertices.

The horizontal integer columns have x in [-A,1+A], so let W=2(A+1) be their number. The rectangle [-A,1+A] x [0,1] lies in P_j, since the Minkowski sum of the horizontal segments of the rhombi is [-A,A] x {0}. Every column is symmetric around y=1/2.

## 2. Asymptotics and the coefficient 6

Write R for the norm of the last selected primitive pair. The prefix contains every positive primitive pair of norm <R and at most O(R) pairs on the tie circle may be missing. The usual primitive lattice Riemann sum is
```
R^(-2) sum_{v in Z^2, 0<||v||<=R, gcd(v)=1} g(v/R)
    -> (6/pi^2) integral_{||x||<=1} g(x) dx
```
for every bounded Riemann-integrable g on the unit disk. For completeness, Möbius inversion expresses the left side as a sum over d<=R of mu(d) times the ordinary Riemann sum over the grid d/R, with weight d^(-2). For each fixed d it converges to mu(d)/d^2 times the integral; the tail is uniformly O(sum_{d>M} 1/d^2) because the nonzero lattice count in a radius R/d disk is O((R/d)^2). Hence the limit follows from sum mu(d)/d^2=1/zeta(2)=6/pi^2. The discarded tie pairs contribute o(R^2); their weighted sums are o(R^3).

In particular j~(6/pi^2)*(pi/4)*R^2=3R^2/(2pi). For a unit vector u, the support function of the centered rhombus is max(a|u_x|,b|u_y|), which equals (|a u_x+b u_y|+|a u_x-b u_y|)/2. Thus the support of P_j-(1/2,1/2), divided by R^3, tends to
```
(1/4)*(6/pi^2)*integral_{||x||<=1}|u dot x| dx
    = (1/4)*(6/pi^2)*(4/3) = 2/pi^2 = rho.
```
The factor 1/4 accounts for the four signed primitive vectors per positive pair. The convergence is uniform in u: the normalized support functions are uniformly Lipschitz since sum ||v||=O(R^3), and pointwise convergence on a finite epsilon-net gives uniform convergence. Hence the rescaled centered polygons converge between disks of radii rho-o(1) and rho+o(1). Counting lattice points by unit squares in these bounding disks gives
```
t_j ~ pi*rho^2*R^6/4 = R^6/pi^3,
A+1 ~ rho R^3,
4j+4 ~ 6 R^2/pi ~ 6 t_j^(1/3).
```
The consecutive t_j have asymptotic ratio 1. For example, from the exact first-quadrant count
```
t_j = 1 + (A+B+j)/2 + (sum_i a_i b_i)/2 + sum_{i<k} a_i b_k,
```
where indices are in slope order, adding one primitive direction changes t_j by O(R^4) (A,B=O(R^3), each new coordinate O(R)). The formula follows by summing floor heights along each primitive edge: sum_{i=1}^a ceil(b i/a)=(ab+a+b-1)/2 for gcd(a,b)=1. This also supplies an exact finite construction algorithm.

## 3. Every sufficiently large order: extrusion and exact orbit cut

For arbitrary t choose j maximal with t_j<=floor(gamma*t), where gamma=1 or 3/4 as above. Then t_j~gamma*t. Let
```
L=ceil((t-t_j)/(A+1)),     Q_j=P_j + ({0} x [-L,L]).
```
Each integer column has gained exactly 2L integer points; hence Q_j has exactly 4(t_j+L(A+1)) lattice points, and the capacity excess over t is less than A+1=O(R^3)=o(t). Vertical extrusion preserves every original vertex direction and the count 4j+4; the first-quadrant old vertices are translated upward by L and the others by reflection. The scaled centered Q_j converge to the disk of radius rho plus a vertical segment [-ell,ell], where ell=lim L/R^3 exists from the preceding asymptotics (ell=0 for gamma=1).

Fix irrational alpha>0, say sqrt(2), and define the reflection-invariant convex function
```
f(x,y)=alpha*|x-1/2|+|y-1/2|.
```
Its values on distinct lattice reflection orbits are distinct, because their absolute coordinates are half-integers and alpha is irrational. Retain the t orbits of smallest f, equivalently take
```
U = Q_j intersect {f<=c_t} intersect Z^2
```
at the t-th orbit threshold. This is a lattice-convex set with exactly t points in each of the four parity classes, with no arbitrary padding or imbalance.

Only o(R^2) of the original 4j+4 exposed vertices are lost. Here is the full argument. The limiting rescaled Q_j has max f equal to rho*sqrt(1+alpha^2)+ell. The cutoff c_t/R^3 must approach that value: if it stayed epsilon below, an open positive-area cap in the interior of the limiting convex body would lie above the cutoff and in Q_j for large R (by uniform support convergence); it would contain Omega_epsilon(R^6) removed lattice points, contrary to the O(R^3) excess. Thus every lost upper/lower extruded vertex corresponds to a vertex p of P_j with f(p)/R^3 approaching rho*sqrt(1+alpha^2). The disk approximation forces its normalized position to approach one of the four boundary points in the directions (±alpha,±1). Any supporting unit normal of such a vertex must approach the same direction, because its scalar product with the normalized position equals the support, tending to rho. Consequently, for every fixed angular epsilon>0, all lost vertices are eventually incident to edges with normals in four epsilon-neighborhoods of those directions. Each edge normal is from a primitive vector of norm <=R, rotated by pi/2, or is an axis normal. The number in those neighborhoods is O(epsilon R^2+R) by covering lattice points with unit squares in the sectors. Let epsilon ->0 to get o(R^2) lost vertices. Retained old exposed vertices remain exposed in U: their original supporting linear functional still has a unique maximizer there.

Every midpoint of distinct lattice points in the same parity class is integral and in the convex intersection, hence in U, but cannot be one of those exposed vertices. Encode by the integer linear map phi(x,y)=x+W*y, injective on the horizontal grid of W consecutive x-values times Z. This maps the four classes to disjoint integer t-sets, each of a single ordinary parity. Their restricted sums are twice the images of their integral midpoints. Therefore
```
S(4K_t) <= 4t - (4j+4-o(R^2))
         = 4t - (6 gamma^(1/3)-o(1))*t^(1/3).
```
For n=4 use gamma=1, proving the claimed coefficient for all integer orders.

## 4. Additional cliques preserve the improved coefficient

For gamma=3/4, the rectangle [-A,1+A] x [-L,1+L] lies in Q_j and survives the orbit cut for all large t. Indeed its maximum f divided by R^3 tends to alpha*rho+ell, strictly below rho*sqrt(1+alpha^2)+ell, the cutoff limit. Its interior vertical rows y=1-L,...,L are midpoints of their two vertical neighbors (in a common parity class), and encode to a consecutive interval of length 2LW=4L(A+1)>=4(t-t_j)>=t. Thus the actual restricted half-palette V contains a run [l,l+t-2].

Apply the established AP extension: double all old labels, then append the odd progression {2l-1,2l+1,...,2l+2t-3}. It is disjoint from all old even labels. Its half-palette is [2l,2l+2t-4], whose even positions are already in 2V. Exactly t-2 new colors are introduced, and a consecutive run of sufficient length persists. Iterate n-4 times. This proves the theorem with gamma=3/4.

## 5. Reproduction and status

[Exact integer construction diagnostic](../sims/primitive_polygon_deficit_agent11.py): primitive directions sorted by rational cross multiplication, exact first-quadrant capacity and height formula, binary search over a rational orbit cutoff with denominator > horizontal coordinate range and odd numerator (so no tied orbits), and exact pair enumeration on small orders. The rational alpha tends to sqrt(2); this diagnostic is not needed in the asymptotic proof. Local PASS: 334 constructions, 4,499,720 restricted pairs, 155 verified extra-clique core flags. Full pair checks for every t=5,...,150, both gamma values; additional large-order capacity/cut checks up to 10^9+987. For example at t=10^9 the gamma=1 construction keeps 5760 exposed vertices (coefficient 5.760); finite small orders need not beat the existing best constructions. Independent mathematical review and scoped external priority pending; no verified original-count increment.
