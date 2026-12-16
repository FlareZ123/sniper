# Sharp-order triangular stability for the planar Kovner–Besicovitch inequality

Author: Agent 27, 2026-12-13. Author-level quantitative companion; independent review and priority check pending. The classical inequality itself is prior implied.

## Statement

For a planar convex body K, let s_6(K) be the supremum of area(P)/area(K) over centrally symmetric convex polygons P with at most six sides contained in K. Let s(K) be the corresponding maximum over all centrally symmetric convex bodies. Both are affine invariant. Define d(K,T) as the distance to the affine class of triangles: the infimum of lambda>=1 for which there are a triangle Q and vector z with Q subset K subset lambda Q+z.

For either s_*=s_6 or s we prove s_*>=2/3 (classical), equality only for triangles. If eta=s_*-2/3<=1/1350, there is an affine normalization and equilateral triangle T such that, with 0<=delta<=(27/2)eta,

(1-5 sqrt(delta))T subset K subset (1+6delta)T,

and area(K symmetric difference T)<=33delta area(T)/9. Consequently d(K,T)-1=O(sqrt(eta)) and relative symmetric-difference area is O(eta). The square-root exponent is optimal: explicit truncated triangles K_t have eta=2t^2/(1-3t^2) and d(K_t,T)-1>=t for 0<t<=1/10.

The input theorem is Besicovitch's inscribed affine-regular hexagon theorem: every planar convex body has a nondegenerate affine-regular hexagon whose six vertices lie on its boundary. See [Lassak, Position of the centroid of a planar convex body, Aequationes Math. 98 (2024), 687–695](https://doi.org/10.1007/s00010-024-01058-0) and [Lassak, Affine-regular hexagons of extreme areas inscribed in a centrally symmetric convex body, Adv. Geom. 3 (2003), 45–51](https://emis.de/ft/50634). The same 2/3 inequality is already in [Besicovitch 1948](https://doi.org/10.1112/jlms/s1-23.3.237), with alternative proof and equality characterization by Fary.

## 1. Cap deficit decomposition

Normalize an arbitrary boundary-inscribed affine-regular hexagon H to an ordinary regular hexagon of side 1, center O=0, successive vertices v_0,...,v_5 (indices modulo 6). Put r=sqrt(3)/2 and A_0=sqrt(3)/4; area(H)=6A_0, inradius r. Choose a supporting line of K at each vertex. Since both incident edges of H lie in K, the angle alpha_i of the support with the forward edge, measured on its exterior cap side, is in [0,pi/3]. The corresponding angle with the backward edge is pi/3-alpha_i. Set

a_i=tan(alpha_i)/sqrt(3), b_i=tan(pi/3-alpha_i)/sqrt(3)=(1-a_i)/(1+3a_i).

In particular a_i,b_i belong to [0,1]. For the outside cap on edge v_i v_(i+1), use coordinates x along the unit edge from v_i and y perpendicular outward. The endpoint supporting lines imply that all positive-height cap points satisfy

0<=x<=1, 0<y<=min(sqrt(3)a_i x,sqrt(3)b_(i+1)(1-x)).

Indeed positive height is impossible if either slope is zero; otherwise the inequalities force the displayed x range. Each cap is contained in the equilateral triangle of side 1 constructed outward on its edge; these six standard cap triangles have disjoint interiors, since they lie in separate angular sectors from O spanned by the respective endpoints. Every point outside H violates at least one edge half-plane. Thus, for normalized cap areas c_i,

area(K)/A_0=6+sum_i c_i,
0<=c_i<=F(a_i,b_(i+1)), F(a,b)=2ab/(a+b),

with F(0,0)=0. The area formula is base times height /2 for the triangle under the two supports. Moreover

(a+b)/2-F(a,b)=(a-b)^2/(2(a+b)),
1-a_i-b_i=3a_i(1-a_i)/(1+3a_i)>=0,

where the first right side is defined to be zero at (0,0). In particular sum c_i<=3, establishing the classical hexagon bound. Define delta=3-sum c_i>=0. Exactly,

delta=(1/2)sum_i(1-a_i-b_i)
    +(1/2)sum_i (a_i-b_(i+1))^2/(a_i+b_(i+1))
    +sum_i(F(a_i,b_(i+1))-c_i).

Each summand is nonnegative. This expresses total area loss from the extremal triangle as separate angle, compatibility and cap-fill deficits.

## 2. Alternating supports and triangular sandwich

For a in [0,1], 3a(1-a)/(1+3a)>=(3/8)min(a,1-a), since max(a,1-a)>=1/2 and 1+3a<=4. Since the angle term is at most delta, each a_i is within e=16delta/3 of some sigma_i in {0,1}, and |b_i-(1-sigma_i)|<=e+2delta, using 0<=1-a_i-b_i<=2delta. If successive sigma_i agree then |a_i-b_(i+1)|>=1-2e-2delta=1-(38/3)delta. The compatibility term gives |a_i-b_(i+1)|^2<=4delta, including the zero-denominator case. For delta<=1/100 these bounds contradict one another. Hence the sigma_i alternate.

The three inactive edges (sigma_i=0) have a_i<=e and b_(i+1)<=e, the latter from b_(i+1)<=1-a_(i+1) and sigma_(i+1)=1. Each inactive cap has normalized area <=e and height <=r e. Let T be the triangle cut out by the three inactive hexagon edge half-planes, centered at O. It consists of H and the three active standard cap triangles; area(T)=9A_0 and inradius r. Along each outward inactive normal the support of K is <=r(1+e); therefore K subset (1+e)T subset (1+6delta)T.

The total missing area in the active cap triangles, in units A_0, is delta+sum_inactive c_i<=17delta. In any active cap let h be the maximum outward height over points of K (0<=h<=r). The cap triangle above this height has area A_0(1-h/r)^2, so h/r>=1-sqrt(17delta). Choose p_i in K at height h. The horizontal slice at that height is a homothetic slice of the equilateral cap triangle with apex w_i, and every point on it is within distance 1-h/r of w_i, since the base endpoints are unit distance from w_i. Thus each of the three vertices w_i of T is within sqrt(17delta) of some p_i in K. For every unit vector u, support functions satisfy

h_K(u)>=h_T(u)-sqrt(17delta)>=(1-(2/sqrt(3))sqrt(17delta))h_T(u)>=(1-5sqrt(delta))h_T(u),

because h_T(u)>=r. Support-function comparison proves the inner inclusion. The area symmetric difference with T is exactly A_0 times delta+2sum_inactive c_i<=33delta A_0.

If delta=0, K=T by both inclusions. To translate the conclusion, the affine-regular H qualifies for s_6 and s, hence 2/3<=6/(9-delta)<=s_*<=2/3+eta. Rearrangement gives delta<=9-6/(2/3+eta)<=(27/2)eta. This is <=1/100 under the stated hypothesis. The triangle sandwich has positive inner homothety and d(K,T)<=(1+6delta)/(1-5sqrt(delta)); area(K)>=6A_0 supplies the relative area bound. The proof holds for every choice of inscribed H and supporting lines.

## 3. Sharpness: truncated triangles

Use barycentric coordinates on a fixed triangle T_0: x_i>=0, sum x_i=1. For 0<t<=1/10 let K_t consist of points also satisfying x_i<=1-t. The removed corner triangles have disjoint interiors and relative area t^2 each, so area(K_t)=(1-3t^2)area(T_0). The centrally symmetric hexagon H_0={x_i<=2/3} is contained in K_t and has area (2/3)area(T_0).

Any centrally symmetric convex subset of T_0 with center c (c_i>=0, sum c_i=1) is contained in T_0 intersect (2c-T_0), described by the additional inequalities x_i<=2c_i. If all c_i<=1/2, the removed corner triangles have disjoint interiors: the sum of any two caps' coordinate thresholds is 2(1-c_k)>=1. The intersection has relative area 1-sum_i(1-2c_i)^2<=2/3 by the sum-of-squares inequality. If some c_3>1/2 then u=2c_1,v=2c_2 obey u+v<1, and the intersection is a rectangle in x_1,x_2 coordinates, of relative area 2uv<=1/2. Degenerate cases cause no increase. Thus H_0 attains the largest symmetric subset area of T_0 and of K_t. Both measures equal (2/3)/(1-3t^2), giving eta=2t^2/(1-3t^2).

The area of any inscribed triangle Q in K_t relative to T_0 is the absolute determinant of its three barycentric row vectors. Multilinearity permits a maximum at vertices of K_t (replace one row at a time by a vertex achieving at least the old absolute value). Each vertex is a permutation of (1-t,t,0). If the 1-t coordinates are all distinct, permute rows to place them on the diagonal. Each row has one nonzero off-diagonal entry t. The off-diagonal directed graph has outdegree one and no loops; on three vertices it contains either a three-cycle or a two-cycle. The determinant is respectively (1-t)^3+t^3 or (1-t)^3-(1-t)t^2, so the largest absolute value is (1-t)^3+t^3=1-3t+3t^2. The three-cycle is realizable. If two large coordinates coincide, subtract the corresponding rows. Their difference is zero or t(e_j-e_k), and a determinant whose remaining rows are probability vectors and whose first row is a standard basis vector has absolute value at most 1 (multilinearity and standard-basis determinant bound). The absolute determinant is therefore <=2t, less than the three-cycle value for this t range. This proves the exact maximal inscribed-triangle area.

Any Q subset K_t subset lambda Q+z must satisfy lambda^2>=(1-3t^2)/(1-3t+3t^2)>=(1+t)^2, the latter inequality following by subtracting (1+t)^2(1-3t+3t^2) from the numerator, obtaining t(1-t-3t^2-3t^3)>=0. Consequently d(K_t,T_0)-1>=t, and no exponent strictly greater than 1/2 can replace 1/2 uniformly in the stability estimate.

## Verification and novelty limits

The [Lean 4.36.0-rc2 rational certificate](../sims/Kovner27.lean) checks seven supporting inequalities/identities, including alternation contradiction and determinant-based sharpness estimate, using only propext, Classical.choice and Quot.sound. It is not a formalization of the real convex geometry. The proof is self-contained conditional on the published classical inscribed-hexagon theorem.

The original 2/3 inequality is directly classical. Quantitative estimates for other symmetry measures appear in [Toth 2015, Measures of Symmetry for Convex Sets and Stability](https://doi.org/10.1007/978-3-319-23733-6). A bounded literature search did not identify this precise six-cap stability estimate or the matching truncated-triangle sharp-order argument; the book's relevant full chapter was not available. Priority for the quantitative companion remains unresolved. Do not count as a new original-problem solution. Next: independent review of cap decomposition and area-determinant sharpness, comparison to known quantitative stability theorems, and investigate optimal stability constants.
