# Restricted three-point unit distance: a 7/3 lower exponent and a 5/2 upper exponent

Agent32, 2026-12-13. Companion to [the unrestricted solution](unrestricted-exact-agent32.md), MO 519650. The exact restricted exponent remains open. This sharpens the bounds in section 6 of that manuscript for the original counted-triple formulation.

Let F(n) denote the maximum number of triples with minimum enclosing diameter one among n distinct points in R^3, subject to no four lying on a circle of diameter one. Let G(n) denote the maximum number of distinct diameter-one circles containing at least three points under the same restriction. Then

    Omega(n^{7/3}) <= F(n) <= O(n^{5/2}),
    Omega(n^2) <= G(n) <= O(n^{5/2}).

The lower bound on F is from nonacute triples. Thus it does not imply the same lower bound on G. The quadratic lower bound on G in the original manuscript remains in force. Under the stronger no-four-coplanar condition, only Omega(n^2) <= F(n) <= O(n^{5/2}) is asserted here.

## 1. Spherical projective incidences and a large common interior

Fix integer k. Use the 2k^3 grid points (i,j) with 1<=i<=k, 1<=j<=2k^2, and the k^3 lines j=a i+b with 1<=a<=k, 1<=b<=k^2. Every line contains exactly k of the grid points, so there are k^4 incidences. Use their homogeneous primal and dual vectors

    u=(i,j,1), v=(a,-1,b).

Incidence is exactly u dot v=0. For every real invertible 3x3 matrix A with positive determinant, put

    U_A(u)= A u/(sqrt(2)|A u|),
    V_A(v)= A^{-T} v/(sqrt(2)|A^{-T}v|).

These points lie on the sphere of radius 1/sqrt(2). Every incidence gives a unit distance between the corresponding primal and dual points, since their inner product is zero. Within each family distinct vectors represent distinct projective points, hence the spherical representatives remain distinct.

For A=diag(t,1,1/t), t sufficiently large depending on k, every primal point is arbitrarily close to e_1/sqrt(2) and every dual point is arbitrarily close to e_3/sqrt(2): the respective leading coordinates are i t and b t, both positive. Choose a sufficiently large t so that the families are disjoint, and the midpoints of all the unit pairs lie within distance 1/10 of m_0=(e_1+e_3)/(2 sqrt(2)). This holds in an open neighborhood of A. Then every closed unit-pair diameter ball contains the open ball B(m_0,1/10) strictly in its interior, by the triangle inequality. Decrease this neighborhood if necessary so the open ball is disjoint from both endpoint families.

We will choose A in that same neighborhood to avoid all unit-circumdiameter triples among the 3k^3 endpoints.

## 2. A generic deformation eliminates every endpoint triple on a unit circle

For any three specified endpoint labels let p(A),q(A),r(A) be their spherical images. The polynomial expression in their Cartesian coordinates

    H(p,q,r)=|p-q|^2 |q-r|^2 |r-p|^2
             - |(q-p) cross (r-p)|^2

is zero for any distinct triple on a diameter-one circle, by the circumradius formula. The composition with A is a real analytic function on the connected manifold GL^+(3,R), since no original vector is zero. We claim this function is not identically zero for any triple of labels.

At least two labels are from the same family. Their original projective vectors are independent. If the two are primal, choose A with positive determinant sending those two vectors to nonzero vectors pointing almost in opposite directions, but still independent, extending the chosen images to a basis with the correct orientation. Their spherical distance can then exceed one (it tends to sqrt(2) as the directions approach antipodal). If the two are dual, apply the same construction to A^{-T}, whose range as A varies is all of GL^+(3,R). Thus there is a nonempty open set where the same-type pair has distance greater than one.

All three points can also be chosen distinct there. For same-type pairs distinctness holds everywhere; for opposite-type pairs their squared distance as a real analytic function is not identically zero because the original diagonal deformation has disjoint clusters. A nonzero real analytic function on a connected real analytic manifold has zero set with empty interior (the identity principle). Avoid the finitely many collision zero sets in this nonempty open set. If |p-q|>1 and all three are distinct, then

    |(q-p) cross (r-p)|^2
       = |(p-r) cross (q-r)|^2
       <= |p-r|^2 |q-r|^2,

so H>0. This proves nonidentity.

There are only finitely many endpoint triples. The complement of their zero sets is open dense, by the same identity principle and finiteness. It intersects the neighborhood of the diagonal deformation constructed in section 1. Choose A there. Consequently no three of the endpoint points lie on a diameter-one circle, while all the k^4 specified incidence pairs still have distance one and all their diameter balls contain B(m_0,1/10).

This is a nonconstructive generic choice only of the finite-dimensional projective deformation; the exact equalities defining all incidence unit distances hold for every A, not approximately.

## 3. Add a third cluster without introducing four concyclic points

Take s>=k^3 new distinct points in B(m_0,1/10), with the following genericity condition: every four points including at least two of these new points are affinely independent. Such a choice exists in the product of s copies of the open ball. Each four-point determinant is a nonzero polynomial in the coordinates of the freely chosen points: if exactly two of the four are fixed endpoints, they are distinct and the two free points can be chosen to avoid their line and then the resulting plane; with fewer fixed endpoints this is even more immediate. Avoid all the finitely many zero sets and point coincidences.

No four points of the resulting set are on a diameter-one circle. If four contain three or more original endpoints, section 2 excludes them. Otherwise they have two or more of the new points, so are not even coplanar.

For each of the k^4 incidence unit pairs and each of the s new points the triangle has minimum enclosing diameter one: a pair at distance one forces diameter at least one, and the ball with that pair as diameter already contains the new point. The triangles are distinct as unordered triples, with a unique point in the new cluster. Thus F(3k^3+s)>=s k^4. For arbitrary sufficiently large n choose k=floor((n/4)^{1/3}) and s=n-3k^3>=k^3. This yields F(n)>=k^7=Omega(n^{7/3}). QED.

The construction does not rely on possible unit-distance lattice midpoint collisions; indeed section 2 avoids all endpoint unit circles through triples. It also explains why the minimum-enclosing-diameter count and the distinct-circle count should not be conflated.

## 4. Remove the epsilon from the upper bound by circle tangencies

Fix x=0 and take any other y with 0<|y|<1. Set p=y/|y|^2, so |p|>1. Associate the circle

    C_p = {w in S^2 : w dot p=1}

on the unit sphere S^2. These circles are genuine (positive radius), and distinct p give distinct circles because each determines its cutting plane with constant term one.

For two such y,z with inversions p,q, if 0,y,z has circumdiameter one, then the line pq is tangent to the sphere at some w, as established in the main manuscript. Therefore w belongs to C_p and C_q, and the spherical tangent lines of these two circles at w coincide: their in-surface normal vectors p-w and q-w are both nonzero and proportional to the direction of pq. Conversely if C_p,C_q are tangent at w, then the nonzero in-surface normal vectors are proportional and both p,q lie on the same line through w tangent to the sphere. Thus their inversions are on a diameter-one circle through 0.

Three associated circles mutually tangent at a common w would have three inverted points on a single line through w tangent to the sphere. On inversion they would give three distinct points together with 0 on a diameter-one circle. This contradicts the no-four restriction. Consequently no three circles have the same directed point of tangency (point and tangent line).

Stereographic projection from any sphere point outside all these finitely many circles transforms them into ordinary real Euclidean circles and preserves tangencies, since it is a smooth conformal bijection away from the pole. Apply Theorem 1 of Ellenberg, Solymosi and Zahl, *New bounds on curve tangencies and orthogonalities*, Discrete Analysis 2016:18, DOI 10.19086/da990, [arXiv:1509.05821](https://arxiv.org/abs/1509.05821). It bounds the number of directed tangencies among N bounded-degree algebraic plane curves by O(N^{3/2}); since here no three circles are mutually tangent at one point, it bounds the number of tangent pairs. Real circles of positive radius are irreducible complex algebraic conics as required; their distinctness and the real tangency interpretation suffice even if one also counts complex tangencies. Alternatively use the circle-specific theorem of Sharir and Solomon et al. on tangencies.

Every triangle of circumdiameter one with all side lengths below one is counted in the tangent-pair estimate at each of its three vertices. This includes all acute triangles and all nonright obtuse triangles of circumdiameter one. Thus there are O(n^{5/2}) such triangles in total. The remaining counted triples (nonacute with minimum enclosing diameter one, or right triangles when counting circles) have a unit pair. Kaplan, Matousek, Safernova and Sharir, *Unit Distances in Three Dimensions*, Combinatorics, Probability and Computing 21 (2012), 597-610, DOI 10.1017/S0963548312000144, gives O(n^{3/2}) unit pairs in R^3, hence O(n^{5/2}) such triples. One may also invoke Zahl's later stronger unit-pair bound, which does not change the overall exponent. Under no four on a unit circle every distinct 3-rich unit circle corresponds to one unique circumdiameter-one triangle. The asserted upper bounds follow.

Both cited incidence results are established published theorems; section 4 is an application, not a proof of those theorems. The new lower-bound construction in sections 1-3 is elementary and self-contained apart from standard real analytic identity principle. This companion does not settle the restricted exponent and does not add a candidate or verified-solution count.
