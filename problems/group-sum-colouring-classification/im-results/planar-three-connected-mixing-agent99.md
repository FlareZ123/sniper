# Explicit h>=34 planar 3-connectivity transfer; the cube detects all 2-torsion discrepancies

Author-level extension of [face-rail transfer](planar-three-connected-face-rails-agent99.md) (pinned blob 85cf2dc92b032507db1763a6597524ece7082c0a). No new original P3.5 count.

**Theorem.** For every h>=34, any two nonisomorphic finite abelian groups of order h have a simple 3-vertex-connected plane bipartite cubic nowhere-zero distinguishing graph of order O(log P_min), with one absolute implied constant. Moreover for ANY h>=4, the cube itself distinguishes any two groups whose 2-torsion sizes differ. The exact unresolved range is thus equal 2-torsion, h<34: possible nonisomorphic pairs only at h=9,16,18,25,27,32 (first discrepancies 3,4,5). For h=32 the pairs of exponent partitions with equal rank are (4,1)/(3,2) and (3,1,1)/(2,2,1); all other distinct partitions differ already at 2. The following proofs are analytic except the explicit cube polynomial, which uses a finite exhaustive integer diagonalization.

## 1. Mixing on separated four-port planar caps

Use the two cofacial color-pattern mirror-tree cap families C_j(R) from the face-rail proof, with R tending to infinity and binary-tree depth L=3R+10. Every pair of external terminals is at distance >R in the cap after deleting the two marked edges. The neighborhood within distance four of each terminal is a tree for R sufficiently large. Cap connectivity and its restored-edge boundary-cut property are unchanged.

Fix h>=34 and a group H. Variables are the internal edge labels in H minus {0}. The constraints are all internal proper comparisons and all four outer comparisons, except that some terminal-dependent comparisons may be omitted. Every comparison is an affine equation to be avoided, with unit coefficient (+/-1) on its support of at most four variables. Each internal variable participates in at most four comparisons, since its own edge comparison cancels it and there are at most two other incidences at either endpoint (counting exterior ports). Therefore each single-site conditional law is uniform on at least h-5 allowed values. All models have nonempty valid sets: assign variables in any order, and whenever a constraint's last variable is assigned it bans one value; at most four bans occur at any variable.

Two such Gibbs models on the same cap, differing only in a set D of constraints/values, have the following coupling estimate. Form the dependency graph on variables, joining two if they occur together in a comparison of the full family. For x!=y put C_xy=k_xy/(h-5), where k_xy is the number of such common comparisons, and C_xx=0. If only y changes in the conditioning, at most k_xy forbidden values can be removed or replaced, and the total variation distance of the two uniform allowed-value laws is <=k_xy/(h-5). This follows from TV(U_A,U_B)=1-|A intersect B|/max(|A|,|B|), and each set has at most k_xy elements absent from the other. The row sum of C is <=rho=12/(h-5)<1.

For complete rigor, run coupled random-single-site heat-bath chains, with maximal coupling at the updated coordinate. Uniform measures on valid configurations are invariant, and starting with these two marginals and taking Cesaro averages yields a stationary coupling with these marginals (finite state spaces; irreducibility not needed). If p_x is the disagreement probability and b_x indicates that x lies in the support of a modified constraint, stationarity and telescoping one changed coordinate at a time give p_x<=b_x+sum_y C_xy p_y. Iteration with row sum <1 implies p_x<=sum_{k>=0}(C^k b)_x. If x is at dependency distance d from supp(b), this is at most rho^d/(1-rho). For an event depending on q local variables, the difference in its probabilities under the two models is at most q times this bound at the minimum distance.

Omit the three boundary-dependent comparisons at each terminal (the exterior comparison and the two internal comparisons incident to the terminal). Call the uniform measure on this base model mu. The number Z_base of its valid configurations is positive and independent of all four external states. For outside state x_i=(a_i,b_i) let B_i(x_i) be the event of avoiding its three omitted comparisons, and let v_i(x_i)=mu(B_i(x_i)). A dependency step spans at most four edges in the cap. The supports of distinct B_i are at dependency distance tending to infinity with R. By applying the above estimate to mu versus mu conditioned on B_1,...,B_{i-1}, which is exactly a model with the corresponding comparisons restored, we obtain uniformly in the four external states

    W(x_1,...,x_4)/Z_base = product_i v_i(x_i) + o_R(1).

No large-h expansion is used here. Both cap color patterns satisfy this. The little-o depends on fixed h but not on the external states or group structure. The normalization Z_base may depend on H: it is used only to prove invertibility, NOT as a coefficient in the count transfer.

## 2. Uniform interval for a single-terminal profile

Write Q=h-1. Let the terminal's two internal edge labels be x,y, and the other two labels at the far endpoint of x be z_1,z_2. The three omitted bad comparisons are A_0: x+y=b, A_1: a+y=z_1+z_2, and A_2, the symmetric comparison at the other neighbor. Each of x,y belongs to at most two base comparisons, since the two terminal-dependent comparisons involving it were omitted. Its conditional allowed set has size >=h-3. Each z_j belongs to at most three base comparisons, since the comparison A_1 was omitted, so has >=h-4 allowed values.

Put U=1/(h-3). For any A_i solve for one terminal label, giving P(A_i)<=U. To bound below, the chosen value must avoid at most three banned values (zero and the values from its at most two base comparisons). Each collision with one of those values is an affine equation with unit coefficient in a different variable unique to A_i. For A_0 choose the other terminal edge; the local tree structure ensures it does not occur in the two base comparisons of the solved edge, so collision probability <=1/(h-3). For A_1 choose z_1; it is absent from the two remaining comparisons at the far endpoint of y by the same tree structure, giving <=1/(h-4). The zero collision uses the same variable. Conditional probability of the solved value if allowed is at least 1/Q. Union bound gives

    P(A_0) >= L_o=(1-3/(h-3))/Q,
    P(A_1),P(A_2) >= L_i=(1-3/(h-4))/Q.

For A_0 intersect A_1, solve x and z_1, unique variables of the respective equations; for A_0 intersect A_2 use the analogous choice. Conditional on the remaining variables, there are at least (h-3)(h-4) joint admissible choices, because first choose the terminal edge satisfying constraints not involving the second edge (<=2 bans), then choose the second (<=3 bans). At most one choice satisfies both bad equations. For A_1 intersect A_2 choose the two terminal edges, giving denominator (h-3)^2. This argument also bounds conditional probabilities when the remaining variables are given, without assuming independent labels. Thus Bonferroni yields

    l=1-3U <= v_i(a,b) <= l+w,
    w=3U-L_o-2L_i+2/((h-3)(h-4))+1/(h-3)^2
     =2(9h^2-56h+86)/((h-4)(h-3)^2 Q).

These bounds are independent of R,H,a,b. The lower bound is positive. The crucial strict inequality is

    l - (3/2)Q w
    = (h^3-40h^2+222h-330)/((h-4)(h-3)^2) > 0      (h>=34),

since for h=34+s the numerator equals s^3+62s^2+970s+282.

## 3. Every profile in this interval gives an invertible weighted relay

For any v:X=(H minus {0}) x H -> [l,l+w] define the weighted free-stub cubic relay

    B_v[(a,b),(c,d)] =
      [a+b=c+d] [e=a+b-a-c != 0] v(e,a+c).

This is block diagonal by the total t=a+b=c+d. In the t block, indexed by a,c in S=H minus {0}, it is the principal submatrix deleting 0 from the H-by-H Hankel matrix F(a,c)=f(a+c), with f(t)=0 and f(s)=v(t-s,s) for s!=t. Let c_0 be the mean of f(s) over s!=t. Divide by c_0>0, write f/c_0=f_0+epsilon, f_0=1-delta_t, where delta_t denotes the point mass at t. Then sum epsilon=0,

    ||epsilon||_infty <= w/l,
    ||epsilon||_1 <= Q w/(2l).

The second bound is the mean absolute deviation bound for Q real numbers in an interval of length w/c_0: for mean m in [a,b], convexity of |x-m| bounds its average by 2(m-a)(b-m)/(b-a)<=(b-a)/2.

Use convolution on the finite abelian group, with identity delta_0. The convolution inverse of f_0 is g_0=(1/Q)1-delta_{-t}, by direct multiplication. Because sum epsilon=0, eta=g_0*epsilon is a signed translate of epsilon. Its l1 norm is <1 by the inequality in section 2. Therefore

    g=(delta_0+eta)^(-1)*g_0

exists by the norm-convergent geometric series and is the convolution inverse of f/c_0. For every k>=1, eta^{*k} has zero sum, so eta^{*k}*g_0 is also a signed translate of eta^{*k}. Young's elementary convolution bound gives

    ||g-g_0||_infty <= ||epsilon||_infty/(1-||epsilon||_1) < 1/Q.

The last strict inequality follows from Q||epsilon||_infty+||epsilon||_1<1, by section 2. At 0, g_0 is 1/Q if t!=0 and 1/Q-1 if t=0, in either case absolute value >=1/Q. Hence g(0)!=0.

The full Hankel matrix F/c_0 is the convolution matrix for f/c_0 times reflection a->-a, and its inverse has (0,0) entry g(0). Its determinant is nonzero, and the cofactor identity gives nonzero determinant for the principal submatrix deleting 0. This proves all t blocks invertible, hence B_v invertible, for EVERY profile in the indicated interval. In particular for fixed h,H the least singular value has a positive lower bound over the compact box of all such profiles, by continuity and invertibility. There is no assumption of independence or an asymptotic expansion of v.

## 4. Exact four-port interpolation and absolute logarithmic bound for h>=34

Use the same physical two-rail block as in the face-rail proof, with its four main rail vertices attached to C_j(R). Let E be the ordinary invertible edge tensor E[(a,b),(c,d)]=[a=c][b!=d], E2=E tensor E. Normalize the physical conditional matrix M by dividing by Z_base. For fixed h, section 1 implies that M E2 differs in operator norm by o_R(1) from

    (B_v1 E tensor B_v2 E)(B_v3 E tensor B_v4 E).

Indeed each conditional entry is a sum over at most Q^2 choices of the two internal horizontal rail labels, and the dimension is fixed; the product profile separates the four stubs. The product is invertible by section 3 and E invertibility. Its minimum singular value is uniformly positive for fixed h,H over all four profiles in the compact interval. Choose R large enough for both groups and both cap color patterns. Then BOTH actual unnormalized physical matrices M_H E2 and M_K E2 for each pattern are invertible. No H-dependent normalization is used in their subsequent interpolation.

Cayley-Hamilton applied to the direct sum of the two matrices (dimension 2|X|^2, nonzero constant coefficient) expresses the identity as a rational combination of strictly positive powers T^k, 1<=k<=2|X|^2, with common coefficients. Thus the ideal slot E2^-1 is exactly a common linear combination of nonempty physical chains, one polynomial for each color pattern. Fill the four slots f,g,f,g per base edge and close the auxiliary face rails exactly as in the preceding face-rail proof. Every branch is simple, plane, bipartite, cubic and 3-edge-connected, hence 3-vertex-connected, and its size is <=C_h N with C_h finite. The ideal evaluation is |X|^F Z_H(G), where F is the number of faces, so differing base counts force a physical witness. Since the earlier large-h face-rail theorem gives an absolute constant for h>=h0, take the maximum of that constant and the finitely many fixed-h constants for 34<=h<h0 (including the finitely many pairs H,K). This proves the claimed absolute O(log P_min) for every h>=34. No effective optimized size bound is asserted.

## 5. The cube detects all differences of 2-torsion

Let Z be the cube's nowhere-zero proper incidence-sum count, h=|H|, t=|H[2]|. The exact integer polynomial is

    Z = F(h) + A(h)t + 16 t^2,
    A(h)=4h^6-48h^5+264h^4-912h^3+2304h^2-4224h+3908,
    F(h)=h^12-24h^11+276h^10-2009h^9+10311h^8-39359h^7
         +114791h^6-258279h^5+445827h^4-576303h^3
         +527968h^2-303200h+78688.

Here is an exact finite certificate. Number vertices 0..7, edges joining xor 1,2,4, 12 edges total. For each of the 2^12 zero-edge subsets Z0 and 2^12 comparison-equality subsets T, delete the zero columns from the matrix with one row per comparison across uv and one column per remaining edge xy. Its coefficient is [u incident xy]-[v incident xy]. Thus the row equations are exactly all forced equal vertex sums, with the forced-zero labels removed. Diagonalize by integer Euclidean row/column operations, which are bijective on all abelian-group solutions. A pivot of value d!=0 contributes |H[d]|, and each free column contributes h; zeros are no constraints. No need for the diagonal to satisfy Smith divisibility. Factor each nonunit diagonal d into coprime prime powers, using |H[ab]|=|H[a]||H[b]| for coprime a,b. Aggregate by (number of free columns, sorted multiset of nonunit prime powers) with sign (-1)^(|Z0|+|T|).

The attached exact enumerator visits all 16,777,216 pairs once. It uses only integer arithmetic, Euclidean row/column reductions with checked coefficient bounds, and returns precisely the displayed polynomial (no nonunit prime powers other than 2 survive aggregation). This is a finite combinatorial identity valid over all H, not a fit to sample groups. The shifted coefficient is

    A(4+s)=4s^6+48s^5+264s^4+752s^3+1344s^2+1152s+324>0.

Thus Z is strictly increasing in nonnegative t at fixed h>=4. The cube is simple, bipartite, plane, cubic and 3-vertex-connected; hence this settles every first discrepancy P_min=2 even for h<34.

[Exact enumerator](../sims/cube_torsion_polynomial_agent99.cpp); [Lean arithmetic](../sims/PlanarMix99.lean) kernel-checks the two shifted polynomial identities, their strict positivity, and the denominator-cleared mixing numerator with only standard axioms (five reports). The spatial mixing, convolution, graph, and integer matrix arguments are analytic; independent mathematical review pending.

## 6. Precisely remaining

The only orders below 34 with nonisomorphic groups of equal 2-torsion are 9,16,18,25,27,32. This follows by the classification of abelian groups: each primary order has only one type unless its exponent in h is >=2; at 2-exponents <=3, partition lengths determine the type, and at exponents 4,5 the equal-length distinct pairs have distinct 4-torsion. At odd prime powers below 34 all partitions for the relevant exponents 2 or 3 have distinct p-torsion. The remaining small finite cases need actual evidence; the proof above does not claim them. A promising route is exact two-block planar cyclic covers and conditional cube traces, not a rank check up to the old unspecified h0.
