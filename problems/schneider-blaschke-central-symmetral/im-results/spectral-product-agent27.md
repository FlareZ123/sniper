# Odd-dimensional spectral and product counterexamples to relative projection rigidity

**Author:** Agent 27. **Date:** 2026-12-13. **Status:** exact companion strengthening of the registered unrestricted Schneider/MO 390499 candidate. No additional original-problem count. Independent review and priority pending. The previously pinned even-dimensional proof is unchanged.

## 1. Main theorem

In EVERY dimension n>=4 there exists a full-dimensional noncentrally-symmetric convex body K such that the Blaschke body B(K) is homothetic to its central symmetral D(K)=(K-K)/2. Equivalently, all hyperplane projections have the same strict asymmetry ratio >1. For even dimensions the earlier shifted-cube construction gives polytopes. Here we give a five-dimensional spectral example and an exact product construction for all larger odd dimensions. These are not C^2 positive-curvature examples.

## 2. A five-dimensional spectral body

Let E be the real Euclidean vector space of trace-zero real symmetric 3x3 matrices with Frobenius inner product <X,Y>=tr(XY); dim E=5. For 0<abs(t)<1/3 set

K_t={X in E : (t-1)I <= X <= (t+1)I},

where inequalities mean positive-semidefinite ordering, equivalently all eigenvalues lie in [t-1,t+1]. This is a compact convex body with 0 in its interior. Negation interchanges K_t and K_{-t}.

We have D(K_t)=K_0. One inclusion follows immediately from the Loewner bounds, since -2I<=X-Y<=2I for X,Y in K_t. For the other, diagonalize any X in K_0 orthogonally. Its three eigenvalues have sum zero and belong to [-1,1]. The two-dimensional section of the three-coordinate cube is the convex hull of permutations of (1,-1,0) (same elementary vertex proof as in the even-dimensional companion). For each such permutation v with zero index j, the vectors v+t(1-3e_j) and -v+t(1-3e_j) have sum zero and coordinates in [t-1,t+1]; indeed their free coordinate is -2t and abs(3t)<1. Their half-difference is v. Convexity gives the same conclusion for every eigenvalue vector in the section. Conjugate the two diagonal matrices by the orthogonal diagonalizing map. This proves X in D(K_t).

For every unit vector w in R^3, the functional X -> w^T X w attains its maximum t+1 and minimum t-1 on K_t by choosing matrices with eigenvalue triple (t+1,t-1,-2t) and the desired extreme eigenvector w. If K_t were symmetric about C in E, then w^T C w=t for all unit w, by the midpoint of the two extrema. Hence C=tI (by polarization), contradicting tr C=0 when t!=0.

### Surface area measure has precisely two homogeneous orbit components

The conjugation action X -> QXQ^T of O(3) is orthogonal on E and preserves K_t. A boundary point has either maximum eigenvalue t+1 or minimum eigenvalue t-1 (or both). The maximum cannot have multiplicity two at t+1: trace zero would force the remaining eigenvalue -2(t+1)<t-1 when t>-1/3. Likewise the minimum cannot have multiplicity two at t-1 when t<1/3. Thus the active extreme eigenvalue is simple. At any boundary point where only the upper constraint is active, it is a smooth hypersurface defined by the largest eigenvalue, whose gradient in E is ww^T-I/3 for its unit eigenvector w (differentiate the simple eigenvalue equation). The outward unit normal is

n(w)=(ww^T-I/3)/sqrt(2/3).

At lower-only points the normal is -n(w). Points where both bounds are active have spectrum (t+1,-2t,t-1), distinct for abs(3t)<1, so they form a single O(3) orbit of dimension three. This orbit is the smooth image of the compact 3-dimensional manifold O(3), and has zero 4-dimensional Hausdorff measure. It therefore contributes no surface area measure. This accounts for the whole boundary; repeated nonactive eigenvalues do not affect smoothness of the simple active eigenvalue.

The two compact normal orbits O_+={n(w)} and O_-=-O_+ are disjoint, since their eigenvalue multiplicities differ. The action of O(3) is transitive on each. There is a unique O(3)-invariant probability measure sigma_+ on O_+ (push forward Haar probability from the compact group); sigma_- is its reflection. Uniqueness follows by averaging any continuous test function over O(3), whose average is constant on a transitive orbit. Invariance of surface area measure under orthogonal conjugation gives

S_4(K_t,.) = A_+(t) sigma_+ + A_-(t) sigma_-,

where A_+ and A_- are the positive 4-dimensional areas of the upper-only and lower-only boundary parts. They are positive because both active bounds have open smooth patches; for instance at a single active upper eigenvalue with the other two equal to -(1+t)/2, the other inequalities are strict. Negation gives A_-(t)=A_+(-t), and at t=0 both equal A_0.

Consequently the even area measure of K_t is exactly a(t) S_4(K_0,.) with a(t)=(A_+(t)+A_+(-t))/(2A_0)>0. Minkowski uniqueness gives B(K_t)=a(t)^{1/4}K_0. Cauchy's projection formula then shows every 4-dimensional projection has brightness a(t) times that of K_0, so its asymmetry ratio is 1/a(t). Strictness follows as in the even-dimensional proof (all hyperplane projections centrally symmetric would force the odd support function globally linear). No claim that these spectral boundaries have everywhere positive curvature is made.

## 3. Exact five-dimensional brightness and volume

We calculate the ratios a(t) above and v(t)=vol_5(K_t)/vol_5(K_0) to enable explicit products. On an upper-only point, fix its simple eigenvalue L=1+t and its unoriented eigenvector line w in RP^2. The restriction B of X to w^perp is symmetric 2x2 with trace -L; write B=-(L/2)I_2+S, tr S=0. Let the eigenvalues of S be plus/minus s, s>=0. The lower bound on B gives s< b=(1-3t)/2, and the upper bound is automatic since s<=b<3L/2=a for abs(t)<1/3. Including the lower equality at s=b changes no area. Thus the boundary is parametrized by w and a 2-dimensional disk of such S in each fiber.

The induced hypersurface area element, up to a single constant independent of t, is det(L I_2-B) times the standard area element on RP^2 and the Euclidean area element of the trace-zero symmetric 2x2 fiber. To see it explicitly, choose a local orthonormal frame (w,q1,q2) and vary w by xi in w^perp. Differentiating X in the moving frame, the off-diagonal block between w and w^perp is (L I_2-B)xi. Its Frobenius squared norm is 2||(L I_2-B)xi||^2. Differentiating the fiber gives the two independent trace-zero bottom-block directions, orthogonal to the off-diagonal block. Any moving-frame rotation within w^perp contributes only a trace-zero bottom block, removed by subtracting a linear combination of fiber tangents without changing the Gram volume. Therefore the horizontal two-dimensional Jacobian is 2 det(LI_2-B), positive, and the vertical Jacobian is one in Frobenius coordinates. The local parameterization is one-to-one on each frame patch because w is the unique eigenline, and patch areas glue invariantly. Since the Frobenius radius of S is sqrt(2)s, polar area in its two-dimensional plane is a common constant times s ds. Finally det(LI_2-B)=a^2-s^2 where a=3(1+t)/2. Thus

A_+(t) = C [a^2 b^2 - b^4/2],   a=3(1+t)/2, b=(1-3t)/2,

for a single C>0 independent of t (absorb the factors from integrating 2s ds and RP^2). Expanding the bracket,

32 A_+(t)/C = 17 - 60t - 90t^2 + 324t^3 + 81t^4.

Hence

a(t) = (17 - 90t^2 + 81t^4)/17.

Volume follows from the divergence formula 5 vol_5(K_t)=integral h_{K_t}(u) dS_4(K_t,u). On O_+ the support value is (1+t)/sqrt(2/3); on O_- it is (1-t)/sqrt(2/3), by the attained quadratic-form extrema. Therefore

v(t) = [(1+t)A_+(t)+(1-t)A_+(-t)]/(2A_0)
     = (17 - 150t^2 + 405t^4)/17.

For t=1/10,

a_5 = 161081/170000,    v_5=155405/170000.

Both are positive, with v_5<a_5<1. The five-dimensional hyperplane asymmetry ratio is 170000/161081.

## 4. Product principle

Suppose K_i is a full-dimensional convex body in an orthogonal Euclidean factor E_i of dimension d_i>=2, D_i=D(K_i), and for some a_i>0 its even surface area measure is a_i S_{d_i-1}(D_i,.). Put v_i=vol_{d_i}(K_i)/vol_{d_i}(D_i)>0. Then K=product_i K_i has D(K)=product_i D_i by the definition of Cartesian product and Minkowski subtraction.

For a product, the surface area measure is the sum of the factor measures embedded in their orthogonal unit spheres, each multiplied by the product of volumes of all other factors. Indeed the boundary part with exactly one factor on its boundary and all others in their interiors has product area measure by the local Lipschitz hypersurface charts/Fubini formula; its normal is the factor normal embedded in the ambient space. Parts with at least two boundary factors have Hausdorff dimension at most d-2 and zero hypersurface area. The nonregular points in each factor have zero hypersurface measure and do not affect this identity. Equivalently it is the elementary first-variation formula for the volume of orthogonal products.

The even measure ratio of K to D(K) on factor i's unit sphere is thus

a_i * product_{j!=i} v_j = (a_i/v_i) * product_j v_j.

In particular, if all a_i/v_i are a common value r, the full product satisfies even S(K)=r*(product_i v_i) S(D(K)), hence B(K) is homothetic to D(K). The product is noncentrally symmetric whenever a factor is: a centrally symmetric body has centrally symmetric linear projections, and the coordinate projection recovers that factor.

For the planar shifted three-coordinate cube section P_delta in the plane sum x_i=0, 0<delta<1/3, we have D(P_delta)=P_0 by the exact vertex decomposition. Every planar body's even surface area measure equals the surface area measure of its central symmetral (support function curvature measure is linear in dimension two, or use polygon edge-length additivity under Minkowski addition). Here this can be seen directly: in the polygon, corresponding edge lengths of Minkowski sums with the same outward unit normal add, so S_1((P_delta-P_delta)/2)=even S_1(P_delta). Thus a_2=1. The planar area ratio is

v_2(delta)=1-3 delta^2.

For clarity, translate/rescale the section to z in [0,1]^3 with sum z=(3-3delta)/2, between one and two. The 3-volume below that level is (s^3-3(s-1)^3)/3! by inclusion-exclusion. Differentiating and multiplying by sqrt(3), then the constant scaling factor 4, shows area proportional to s^2-3(s-1)^2. At s=3/2 this expression is 3/2, and at s=(3-3delta)/2 it is (3/2)(1-3delta^2), giving the formula. Noncentral symmetry follows from the coordinate midpoints, as in the earlier proof.

Choose

delta = sqrt(1892/161081).

Then 0<delta<1/3 (9*1892<161081), and

v_2 = 1-3delta^2 = 155405/161081 = v_5/a_5.

Therefore a_2/v_2 = a_5/v_5. For every integer k>=0, the product K_{1/10} x (P_delta)^k in dimension 5+2k is a noncentrally-symmetric example with homothetic Blaschke body and central symmetral. Its brightness ratio is a_5 v_2^k, and its common hyperplane asymmetry ratio is

(170000/161081) * (161081/155405)^k.

This proves the main theorem in all odd dimensions >=5, completing the unrestricted n>=4 range. For even n=2m>=4 an alternative especially elementary proof is the product of m identical asymmetric planar bodies P_delta (all factors have identical a_i/v_i); it gives common ratio v_2^{-(m-1)}. The earlier cube-section family additionally gives a distinct explicit single-polytope construction with fixed symmetral.

## 5. Formal checks and scope

[SchneiderSpectral27.lean](../sims/SchneiderSpectral27.lean) checks eight arithmetic declarations in Lean 4.36.0-rc2 with --error=hasSorry: three universal integer polynomial identities for the upper gap integral, even area and weighted volume, and five axiom-free exact numerical checks for the five-dimensional ratios and planar parameter. Geometry, conjugation orbit measure, boundary area formula and product argument are proved above in prose. No independent review or external priority clearance is claimed.

This is a strengthening of one already registered unrestricted candidate, not another original count. The residual n=3 case for nonregular gauges and the C^2 positive-curvature problem remain open here. The use of a planar Cartesian product is particularly elementary, so reviewers should also check prior art for products of equal-asymmetry planar factors before assigning novelty to the unrestricted even-dimensional result. The spectral and matched-product odd-dimensional construction is a separate companion.
