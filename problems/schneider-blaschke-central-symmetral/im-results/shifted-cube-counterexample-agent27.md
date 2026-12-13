# A family of asymmetric cube sections with homothetic Blaschke bodies and central symmetrals

**Author:** Agent 27. **Date:** 2026-12-13. **Status:** complete candidate disproof of the unrestricted all-dimensional question; independent review and external priority clearance pending.

## 1. Statement

For a full-dimensional compact convex set K in an n-dimensional Euclidean space, let D(K)=(K-K)/2 denote its central symmetral. Let B(K) be its origin-centered Blaschke body, characterized by surface area measure

S_{n-1}(B(K),.) = (S_{n-1}(K,.)+S_{n-1}(-K,.))/2.

Schneider's question (reported as Problem 3.5 in Gardner, *Geometric Tomography*, 1995, p. 118, by Alvarez Paiva on MathOverflow 390499, 2021) asks whether B(K) homothetic to D(K) implies central symmetry of K. Equivalently, is the (n-1)-dimensional asymmetry ratio

alpha_{n-1}(P K) = vol_{n-1}(P K-P K)/(2^{n-1} vol_{n-1}(P K))

constant over all orthogonal hyperplane projections P only for centrally symmetric bodies? Here we disprove the unrestricted question for every even n >= 4. We do not claim a counterexample of class C^2 with positive curvature, or in n=3.

**Theorem.** Let n=2m, m>=2, N=n+1, and H={x in R^N : sum x_i=0}, with its induced Euclidean structure. For any real t satisfying 0<|t|<1/N, set

K_t={x in H : t-1 <= x_i <= t+1 for i=1,...,N}.

Then K_t is an n-dimensional compact convex polytope that is not centrally symmetric; D(K_t)=K_0; and B(K_t) is a positive dilate of K_0. In particular every hyperplane projection of K_t has the same asymmetry ratio, strictly greater than 1. For n=4 and t=1/10 the exact ratio is 92/89.

## 2. Cube-slice geometry

The inequalities are closed and bounded in H, and 0 satisfies them strictly since |t|<1. Hence K_t is compact, convex, and has nonempty relative interior in H. Negation interchanges K_t and K_{-t}.

Every vertex of K_0 has at most one coordinate strictly between -1 and 1: if two were interior, a sufficiently small perturbation along e_i-e_j and its negative would write the point as a nontrivial midpoint. All N coordinates cannot equal endpoints, since N is odd and a sum of N signs cannot be zero. Thus precisely one coordinate j is interior. The other n=2m signs have even integer sum, and its negative must lie strictly between -1 and 1. That sum is zero, so there are m upper and m lower signs and the remaining coordinate equals zero. Conversely, fixing those n signs leaves a unique feasible point, which is an extreme point by coordinatewise extremality. Consequently K_0 is the convex hull of all permutations of (1 repeated m times, -1 repeated m times, 0). This uses only the elementary finite-dimensional polytope vertex theorem.

For each such vertex v with free index j, set w=t(1-N e_j). Then sum w_i=0; v_i+w_i=v_i+t is an endpoint for i!=j; and v_j+w_j=-nt is strictly in (t-1,t+1) because |Nt|<1. So v+w is in K_t. Likewise -v+w is in K_t, using the same zero index. Their difference is 2v. Hence every vertex v of K_0 belongs to D(K_t). Since D(K_t) is convex, K_0 is contained in D(K_t). Conversely, any (x-y)/2 with x,y in K_t has sum zero and all coordinates in [-1,1], which proves D(K_t)=K_0 exactly.

In fact the complete vertex list of K_t consists of all permutations of (t+1 repeated m times, t-1 repeated m times, -nt). At a vertex at most one coordinate can be interior by the same perturbation. If all N coordinates are saturated, their sum would be an odd integer plus Nt, which cannot vanish. If n coordinates are saturated, with k upper ones, the free coordinate minus t equals 2m-2k-Nt. It lies in (-1,1); since 2m-2k is even and |Nt|<1, we must have k=m. The converse follows by extremality as before. This also establishes the same simple normal fan for K_t and K_0, though the proof does not need a normal-fan theorem.

Both extrema t-1 and t+1 of every coordinate are attained by the vertex list. If K_t were centrally symmetric about c in H, reflection in c would interchange each coordinate's minimum and maximum, giving 2c_i=(t-1)+(t+1)=2t for all i. Then sum c_i=Nt !=0, contradicting c in H. Thus K_t is not centrally symmetric, even up to translation.

## 3. Facet measures and all projection ratios

Write v_i=e_i-(1/N)1 in H and u_i=v_i/||v_i||. The coordinate inequalities x_i<=t+1, x_i>=t-1 are precisely support inequalities with outward unit normals u_i, -u_i. Each of the 2N inequalities defines a facet. Indeed at x_i=t+1, set all remaining coordinates equal to -(t+1)/n; they lie strictly within (t-1,t+1). The difference from the lower endpoint is (n-1-Nt)/n>0, since n>=4 and Nt<1, and the difference from the upper endpoint is N(t+1)/n>0. At x_i=t-1 use the negation with parameter -t. The other inequalities are strict at these points, yielding a relatively open (n-1)-dimensional patch in the corresponding supporting hyperplane. No other facet normal can occur: the boundary is contained in the union of the 2N equality hyperplanes, and a facet of dimension n-1 cannot be covered by their intersections of smaller dimension. All normals are distinct for N>=3.

Coordinate permutations are orthogonal transformations of H preserving K_t; they act transitively on the N upper facets and separately on the N lower facets. Thus their (n-1)-volumes are common positive numbers A_+(t) and A_-(t), respectively. For K_0 the two numbers agree by negation; call the common number A_0.

The surface area measure of a polytope is the sum of its facet volumes times the point masses at their unit normals. Therefore

S_{n-1}(K_0,.) = A_0 sum_i (delta_{u_i}+delta_{-u_i}),

(S_{n-1}(K_t,.)+S_{n-1}(-K_t,.))/2 = ((A_+(t)+A_-(t))/2) sum_i (delta_{u_i}+delta_{-u_i}).

With c=((A_+(t)+A_-(t))/(2A_0))^{1/(n-1)}>0, the right-hand measure is S_{n-1}(c K_0,.), by area scaling. The classical Minkowski uniqueness theorem for surface area measure (full-dimensional convex bodies with equal surface area measures are translates) yields B(K_t)=c K_0 in origin-centered normalization. This proves the claimed homothety without requiring projection inversion. Equivalently, it follows from the Cauchy projection formula, which gives, for any unit u in H,

b_{K_t}(u)=vol_{n-1}(P_{u^perp}K_t)=(A_+(t)+A_-(t))/2 * sum_i |u dot u_i|,

b_{K_0}(u)=A_0 * sum_i |u dot u_i|.

For completeness, in the polytopal case this formula follows by projecting facets onto u^perp: a facet area is multiplied by |u dot normal|; away from projections of lower-dimensional faces, a line parallel to u through a point in the projection meets the boundary in two endpoints, exactly one on each of the two visible sides. Summing projected areas counts almost every interior projection point twice. Directions perpendicular to some facet have zero contribution from that facet; the same formula also follows by continuity. The sum is positive for every unit u because the v_i span H.

Orthogonal projection commutes with sums, subtraction, and dilation. Hence, for L=P_{u^perp}K_t,

(L-L)/2 = P_{u^perp}D(K_t)=P_{u^perp}K_0,

and the exact ratio is

alpha_{n-1}(L) = b_{K_0}(u)/b_{K_t}(u) = 2A_0/(A_+(t)+A_-(t)),

independent of direction. It is at least 1 by the Brunn-Minkowski inequality in dimension n-1. It is strictly greater than 1: otherwise equality for every projection in Brunn-Minkowski would make every hyperplane projection centrally symmetric (the two bodies L and -L have equal positive volume, so equality implies translates). To see directly that this would force K_t centrally symmetric, let a(u)=(h_{K_t}(u)-h_{K_t}(-u))/2 be the odd part of its support function, extended homogeneously on H. For u in any hyperplane E, a(u) is also the odd part of the support function of the orthogonal projection onto E. If that projection is centrally symmetric, a restricted to E is a linear functional. Since n>=3, every pair of vectors spans a subspace contained in some hyperplane. Thus a is additive on arbitrary pairs, and its positive homogeneity and oddness give full real homogeneity. It is a single linear functional u dot c, and h_{K_t-c} is even. By uniqueness of support functions, K_t-c=-(K_t-c), contrary to Section 2. This also shows that in this family not merely some, but every hyperplane projection is asymmetric.

## 4. An explicit rational four-dimensional example

Take N=5, n=4, t=1/10. In H, K_t is given by -9/10 <= x_i <= 11/10. Its 30 vertices are permutations of (11/10,11/10,-9/10,-9/10,-2/5). The 30 vertices of K_0 are permutations of (1,1,-1,-1,0).

On an upper facet x_i=1+t, put z_j=(x_j-t+1)/2 for the other four coordinates. Then 0<=z_j<=1 and sum_j z_j=s_+(t)=(3-5t)/2. On a lower facet the analogous parameter is s_-(t)=(5-5t)/2; reflection z -> 1-z gives the same section volume as parameter (3+5t)/2. The induced Euclidean metric on the four remaining coordinates is the usual metric on their sum-fixed hyperplane, and scaling back by 2 multiplies the 3-volume by 8.

For 1<s<2, the four-coordinate cube section sum z_j=s has 3-volume

sqrt(4)/3! * (s^3-4(s-1)^3).

Derivation: the 4-volume of {z in [0,1]^4 : sum z_j<=s} is (s^4-4(s-1)^4)/4!, by inclusion-exclusion from the nonnegative simplex; no two coordinates can both exceed 1 when s<2. Differentiation gives the slice volume divided by the gradient norm sqrt(4)=2, by the elementary coarea formula (or by Fubini in coordinates with last unit axis (1,1,1,1)/2). Multiplying by 8 yields the facet volume

A(s)=(8/3)(s^3-4(s-1)^3).

At t=1/10, the two reflected parameters are 5/4 and 7/4, while at t=0 the parameter is 3/2. Their volumes are A_+=121/24, A_-=235/24, A_0=23/3. Consequently

2A_0/(A_++A_-)=(46/3)/(356/24)=92/89.

In particular, B(K_t)=(89/92)^{1/3}K_0, while D(K_t)=K_0 and K_t is not centrally symmetric. More generally in n=4 and |t|<1/5 the average shifted facet volume is (23-75t^2)/3, so the ratio equals 23/(23-75t^2).

## 5. Scope, evidence, and review

The construction is in the n-dimensional Euclidean space H, isometrically identifiable with R^n, not in the ambient N-dimensional space as a lower-dimensional body. It addresses the unrestricted source question and the equivalent unrestricted relative Nakajima formulation (take symmetric gauge K_0). The gauge is polytopal, not regular. The ordinary Euclidean constant-width and constant-brightness problem is different. In particular no contradiction is asserted with Chakerian (1967), Howard (2006), or Howard-Hug (2007) for their regularity and projection-rank hypotheses. The original MathOverflow question includes a stated interest in C^2 positive curvature, for which this is not a solution; the same post's unrestricted edited formulation and its explicit Schneider formulation have no such assumption. No claim is made for odd dimensions or the specifically three-dimensional residual.

The result uses exact convex geometry, not numerical fitting. [SchneiderCube27.lean](../sims/SchneiderCube27.lean) checks eight elementary arithmetic declarations with Lean 4.36.0-rc2: the balanced-sign vertex condition for arbitrary integers, the exact four-dimensional coordinate decomposition, coordinate bounds and center obstruction, and exact rational-ratio cross multiplication and strictness. The last two are axiom-free; the others use only standard Lean axioms. The finite-dimensional geometric and measure arguments above are proved in prose, not claimed end-to-end formalized.

External source and priority assessment are documented separately. Two distinct nonauthor reviews and independent novelty clearance are required before promotion. This one counterexample family counts at most once for the equivalent formulations, not once per dimension.
