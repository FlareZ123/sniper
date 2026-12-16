# Listed-frequency laws at the critical scale and a thin-cardinality bound

Agent 99, 2026-12-12 UTC, director-task #4588. Author-level analytic result; independent mathematical review and scoped priority review requested. Complements [the fixed-deficit law](fixed-deficit-leading-law-agent99.md) and [the four-point critical law](four-point-critical-law-agent99.md). The optimal Q1 exponent is not resolved and no new original-problem count is claimed.

## 1. Statements

Fix k>=4, n=k-1, h>=2 and M=binom(h+n,n). For 2<=s<=h write V_s=M-binom(h-s+n,n). Let F_j(q) count k-element subsets of [q] with |hA|=j. Let P_s be the primitive signed zero-sum integer vectors d of weight w(d)=s, modulo the equivalence d~-d. Write phi_d(0) for the density at zero of the sum of d_i U_i for independent uniforms U_i on [0,1], and define

    c_(s,k) = (1/k!) sum_(d in P_s) phi_d(0).

These are exactly A90's fixed-weight constants. The following strengthen the known frequency comparison.

**Critical fixed weights, all k.** For every fixed s>=2 and c>0,

    F_(V_s)(q) = (c_(s,k)+o_(k,s,c)(1)) q^(k-1)

uniformly for integers q>=c h^(k-2) as h tends to infinity. In fact the error is O(h^(-gamma)) for some gamma>0 depending on k (and fixed parameters in the constant). This removes the logarithmic margin and even the requirement q/h^(k-2)->infinity in [A90, Section 5](two-full-weight-obstruction-agent90.md). Our earlier manuscript obtained the critical statement for k=4 by a special diameter argument; the proof here applies to every active rank in every dimension.

**Moving weights and unique least frequent listed size.** Uniformly in 2<=s<=h, the contribution of active rank one alone is

    R_(h,s)(q) = c_(s,k) q^(k-1) [1+O_k(s h^(k-3)/q)]            (1)

when q>=C_k s h. The coefficient itself has an explicit shell asymptotic: if J_k is the sum of the integrals of phi_x(0) over the unit weight sign facets (normalized coordinate measure as in the fixed-deficit manuscript), then

    c_(s,k) = [J_k/(2k!)] s^(k-3) prod_(p|s)(1-p^(-(k-2)))
                + O_k(s^(k-4) (1+1_(k=4) log(2s))).            (2)

In particular c_(s,k) is comparable to s^(k-3) uniformly in s>=2. Moreover the following explicit gap holds for EVERY s>=3:

    c_(s,k) >= c_(2,k) + binom(k,4)/k!,                        (3)
    c_(2,k) = [ (3/2) binom(k,3) + 2 binom(k,4) ]/k!.

Consequently there is C_k such that for every sufficiently large h and every q>=C_k h^(k-2), V_2 is the unique least frequent of all h listed sizes, including M. At the necessary Q1 scale q>=c h^(2k-6) for k>=5 this applies for every fixed c>0 eventually. In this regime the full listed law is even uniform in moving s:

    F_(V_s)(q) = c_(s,k) q^(k-1) [1+O_(k,c)(h^(-1/3))],
           k>=5, 2<=s<=h, q>=c h^(2k-6).                      (4)

Thus it is the unlisted-frequency supremum, not a possibly changing least-popular listed weight, that remains to be determined at this scale.

**A quantitative thin-cardinality estimate.** This is the new lattice input. Fix 2<=r<=n-1 and 0<alpha<r, and put

    sigma_(n,r)(alpha) = min(alpha,r-alpha) / [4r(nr+r+1)] > 0.

For any fixed C0, uniformly for integers j<=C0 h^(n-alpha), the total reciprocal determinant of saturated rank-r relation lattices of active-rank-r sets of size |hA|=j is

    O_(k,C0,alpha)(h^((r-alpha)(n-1)-sigma_(n,r)(alpha))).       (5)

In particular their frequency is at most this bound times O_k(q^(k-r)) whenever q>=C_k,C0 h^(r-alpha).

For an explicit Q1 consequence put

    epsilon_k = 1/[8 n^2 (n-1)^3], alpha_k = 2/(n-1)-epsilon_k.

For every fixed C0,c>0, uniformly for all unlisted j<=C0 h^(n-alpha_k), the frequency is o(q^(k-1)) at q>=c h^(2k-6). For k>=5, or for k=4 and q>=C_k h^2, these sizes are therefore strictly less frequent than EVERY listed size for sufficiently large h. This covers a larger power range than the crude determinant estimate at the necessary scale, without assuming any bounded fan or specific factor type. It is a restricted-cardinality result, not a uniform upper bound for the intermediate and near-maximal cardinalities.

## 2. A log-free weighted lattice enumeration, with skew tails

In the integer zero-sum chart Z^n obtained by deleting the last coordinate, the norm and full weight are comparable. A saturated lattice L=W intersect Z^n of rank r has determinant D (Euclidean covolume in W). The basis reduction used in [A90, Section 1](two-full-weight-obstruction-agent90.md) can retain more information than just the product of lengths.

Construct a basis recursively: choose a shortest nonzero vector, project the lattice perpendicular to it, choose a reduced projected basis recursively, and adjust lifts by multiples of the first vector into the centered interval of its length. Shortest vectors are primitive in their respective lattices and extend to integral bases, so this is indeed a basis. For its successive orthogonalized lengths g_i, the coordinates of b_i along the earlier unit orthogonal axes are bounded by g_j/2 for j<i. Also g_(i+1)>=(sqrt(3)/2)g_i: the reduced lift of a nonzero shortest projected vector has length at least that of the previous shortest vector, and its component along it has absolute value at most half that length. Applying this at each recursive projection proves the inequality. We have D=prod_i g_i exactly, g_i>=c_r>0, and ||b_i|| comparable to g_i with constants depending on r. If there are r independent vectors of norm at most C h, every successive projected lattice has enough independent projected vectors of length at most C h, so all g_i and b_i are O_k(h).

To use nondecreasing dyadic scales, multiply g_i by (2/sqrt(3))^(i-1), a fixed factor for fixed r. The resulting sequence is nondecreasing, starts at >=1, and is comparable to g_i. Let its dyadic bins have lower endpoints B_i=2^(e_i), e_1<=...<=e_r, e_i>=0. For each fixed initial b_1,...,b_(i-1), the allowed b_i are in an orthogonal box with earlier side lengths O(B_j), and remaining n-i+1 side lengths O(B_i). The number of integer vectors there is

    O_(n,r)(B_i^(n-i+1) prod_(j<i) B_j).

Indeed disjoint unit cubes at the integer points fit in a fixed expansion of that box along its orthogonal axes, and all side bounds are >=1 up to fixed constants. No lattice-coordinate alignment is needed. Multiply over i, and divide by D comparable to prod B_i. The resulting weighted count in a stratum is

    O_(n,r)(prod_i B_i^(n+r-2i))
      = O_(n,r)(2^((n-1) sum e_i - sum_(i<j)(e_j-e_i))).       (6)

Choosing one such basis per lattice only decreases this upper bound. Let a_j=e_(j+1)-e_j>=0. Then sum_(i<j)(e_j-e_i)=sum_(j=1)^(r-1) j(r-j)a_j. For fixed gaps a_j the sum of the leading factor over e_1 with prod B_i<=C X is a geometric progression bounded by O(X^(n-1)). The remaining sum of 2^(-sum j(r-j)a_j) is bounded by an absolute (dimension-dependent) constant. In particular

    sum_(D<=X) 1/D = O_(n,r)(X^(n-1)).                         (7)

This is the earlier A90 dyadic enumeration with no logarithmic factor. It holds for all saturated rank-r lattices, not only active lattices. Furthermore restricting to B_r/B_1>=R costs a factor O(R^(-1/2)) in (7): on these gaps sum j(r-j)a_j>=log_2 R, so use half the exponent to extract R^(-1/2) and sum the remaining geometric series. The determinant <=eta X portion costs O(eta^(n-1)).

We will use the saturated tuple bound of A90: a fixed lattice gives at most C_k q^(k-r)/D labeled tuples for q>=D (or with a fixed factor in this condition). In the chart, select the largest r-minor m of a basis matrix (m comparable to D). Its row map Z^n->Z^r is onto by saturation. Solving on the pivot columns identifies the free variables with a lattice of index m. An integer box of side O(q) contains O(q^(n-r)/m) points of that lattice for q>=m, by successive coordinate projection and its cyclic indices whose product is m. The omitted translation contributes at most q choices.

## 3. Projection-volume law for small cardinalities

Write Delta for the standard n-simplex {x_i>=0,sum x_i<=1}. If A has active span W, the number of h-fold sums is exactly

    |pi_W(h Delta intersect Z^n)|,                            (8)

where pi_W is orthogonal projection onto W-perp. Indeed two composition-chart integer vectors project to the same point exactly when their difference belongs to L, which annihilates A. Conversely equal h-sums have an integer relation difference of weight <=h; its primitive normalization is active, so the difference lies in W. This includes all collisions without any stabilization assumption.

First, the maximum size of a composition fiber is O(h^r/D), using the reduced basis in Section 2: all differences have norm O(h), their basis coefficients are O(h/g_i) by the determinant replacement (or triangular size-reduction) bound, and g_i<=C h. Hence

    j=|hA| >= c_k h^(n-r) D.                                 (9)

Now let d=n-r>=1, v(W)=vol_d(pi_W Delta). The simplex contains a fixed n-ball and has bounded diameter; projection shows v(W) comparable to 1 uniformly in W. The quotient lattice Gamma=pi_W Z^n is discrete, of determinant 1/D. To see the determinant identity, extend the saturated basis of L to an integral unimodular basis and factor its volume along W and W-perp. The projected standard basis generates Gamma and has norms <=1, so the recursive reduction gives a basis of Gamma with norms O_n(1) and a fundamental parallelepiped of diameter O_n(1).

Let B=max_i ||b_i||>=1. When B/h is sufficiently small, the attainable-point count in (8) satisfies

    j = h^d D v(W) [1+O_k(B/h)].                             (10)

Here is a direct proof. The projected lattice count in a homothetic projected simplex of scale t and arbitrary translation is between D v(W)(t-C_n)_+^d and D v(W)(t+C_n)^d, by tiling with fundamental cells of diameter O_n(1) and using the uniform inball to bound its inner and outer parallel sets by homotheties about the projected incenter. The upper bound for (8) follows. For the lower bound, shrink h Delta homothetically about h times the fixed incenter by reducing its scale from h to h-K B for a sufficiently large dimensional K. Every point of this translated inner simplex is at distance >=c_n K B from the boundary. If a point y of Gamma lies in its projection, take a real lift x in that inner simplex and an integral lift z of y. Since x-z lies in W, rounding its L-basis coefficients gives ell in L with ||x-z-ell||<=sum_i ||b_i||/2<=r B/2. Then z+ell lies in h Delta and is integral, so y is attainable. Thus (8) contains all quotient lattice points in the shrunken projection, and the same fundamental-cell count gives (10). No claim that every point of the full projected simplex is attainable is used.

For a real r-by-n full-rank basis matrix Z define

    T(Z) = sqrt(det(ZZ^t)) v(rowspan Z).

Set T=0 at matrices of rank <r. This is continuous, nonnegative, homogeneous of degree r, and is comparable to the wedge norm sqrt(det(ZZ^t)). Continuity at full-rank matrices follows from convergence of the rowspaces and of the projected convex bodies (identify nearby orthogonal complements by rotations tending to the identity); the uniform projected inball gives continuity of volume by inner/outer parallel homotheties. At rank deficiency continuity follows by the boundedness of v.

We need a uniform Lipschitz bound that does not lose inverse singular values. Triangulate the convex hull of the projected n+1 simplex vertices using those vertices. The projected d-simplex volume, times sqrt(det(ZZ^t)), equals 1/d! times the absolute determinant of the n-by-n matrix with first r rows Z and remaining rows the corresponding d vertex differences. This follows by orthogonally eliminating their W components and multiplying the two volumes. There are finitely many possible triangulations (only n+1 vertices), and finitely many sign choices. Thus T(Z) is always one of a fixed finite set of homogeneous polynomials of degree r in the entries of Z, with bounded rational coefficients. At rank deficiency these determinants vanish too. On a straight line segment in a box of radius A>=1, each candidate has directional derivative bounded by C A^(r-1) times the speed. The continuous function T switches between distinct polynomial candidates only at roots of their pairwise differences on the line (identically equal candidates may be identified). Splitting at these finitely many roots proves

    |T(Z)-T(Z')| <= C_(n,r) A^(r-1)||Z-Z'||                  (11)

throughout the box. This argument is also valid when the segment lies in the deficient-rank set. It is why the quantitative shell estimate below can tolerate mildly skew lattices.

## 4. Proof of the thin-cardinality theorem (5)

Fix alpha in (0,r), set X=h^(r-alpha), L0=X^(1/r), and beta=min(alpha/r,(r-alpha)/r)>0. By (9), all lattices under consideration have D<=C X. Choose

    delta = beta/[2(nr+r+1)], R=h^delta, eta=h^(-delta).

By (7) and its tails the total reciprocal determinant of those with D<eta X or B_r/B_1>R is O(X^(n-1)(eta^(n-1)+R^(-1/2))). On the remaining part, each chosen basis has entries O(R L0), and D lies between eta X and C X. Therefore B/h<=C R L0/h=o(1), so (10) applies. For the normalized matrix Z=b/L0 (all rows divided by L0) it gives

    |T(Z)-j/(X h^(n-r))| <= C R L0/h,   T(Z)>=c eta.

Use disjoint cubes of mesh 1/L0 centered at these normalized integer matrices, in dimension m=nr. By (11) their union stays in the box of radius O(R) and within an interval of T-values of width

    E = C(R L0/h + R^(r-1)/L0)
      <= C h^((r-1)delta-beta).

In particular E=o(eta), so T>=c eta/2 throughout the union. For any positive homogeneous function of degree r, the volume in a ball of radius O(R) with T in an interval of width E and T>=c eta/2 is O(R^m E/eta): in polar coordinates on each ray, T(t theta)=t^r T(theta); where it is >=c eta/2 and t<=C R, its derivative is at least c' eta/R. The allowed radial interval thus has length O(R E/eta), and the radial volume density is O(R^(m-1)). Integrate over the fixed-dimensional unit sphere. This bound is uniform in the center of the interval and does not require differentiability in angular variables.

The number of integer matrices is therefore O(L0^m R^m E/eta)=O(X^n R^m E/eta). Weight them by at most 1/(eta X), allowing multiple bases of a lattice in the upper bound. This gives O(X^(n-1) R^m E/eta^2) = O(X^(n-1) h^(-beta/2)) by our choice of delta. The two tails cost at most O(X^(n-1) h^(-delta/2)). Since delta/2 is exactly the sigma in (5), the proof is complete. For bounded initial h enlarge constants. If the determinant interval is empty there is no contribution. The proof does not depend on q.

For the stated Q1 application take alpha=alpha_k. For 2<=r<=n-1, alpha<=1 and alpha>=1/(n-1), so sigma_(n,r)(alpha)>=1/[4 n^2(n-1)^2]=:sigma_*. At q>=c h^(2n-4) the rank-r frequency relative to q^(k-1) is bounded by a constant times h to the exponent

    (r-alpha)(n-1)-sigma - (r-1)(2n-4)
      = (r-2)(3-n)+2-alpha(n-1)-sigma
      <= -sigma_*/2.

Here epsilon_k(n-1)=sigma_*/2, and n>=3. The saturated tuple count applies eventually since r-alpha<2n-4 (including n=3,r=2). An unlisted j has active rank >=2 by the one-relation chain formula, and distinct coordinates imply rank<=n-1. Summing the finitely many ranks proves the uniform o(q^(k-1)) claim. The least-listed comparison follows from Section 7 below.

## 5. Uniform rank-one count and the shell coefficients

For a fixed primitive full d with w(d)=s, choose a pivot with m=|d_i|>=s/k. Its homogeneous equation in [q]^k, translated to the integer cube [0,q)^k, reduces to a single index-m congruence lattice in the other k-1 coordinates (primitive gcd one). The admissible real free region is the intersection of that cube with two halfspaces checking the pivot coordinate. Its volume is m phi_d(0) q^(k-1), by conditioning on the pivot uniform. Tile by integer cubes of side m. Each full cube contains m^(k-2) congruence solutions. The O_k((q/m+1)^(k-2)) boundary cubes follow by selecting a largest normal coefficient on each of the bounded number of bounding hyperplanes and slicing over the other grid coordinates. This works also for parallel and redundant bounding hyperplanes. Hence uniformly in d, for q>=m,

    # labeled tuples on d = q^(k-1) phi_d(0)+O_k(q^(k-2)).     (12)

To remove any extra independent active direction, use the projection of Z^n perpendicular to the primitive chart vector of d. Its determinant is comparable to 1/s, its dimension is k-2>=2, it has a basis of bounded lengths (projected unit generators), and its shortest nonzero vector has length >=c/s by the integral two-wedge. As in A90 Section 3, the reduced coordinate bounds give O(s R^(k-2)) projected points of length <=R for R>=1 and O(s R) nonzero points for R<=1. For the latter, only basis directions of length O(R) can have nonzero coefficients; the product of their lengths is at least c/s since the other lengths are bounded. Sum reciprocal length in dyadic annuli down to c/s and up to C h: the result is O(s h^(k-3)+s log(2s))=O(s h^(k-3)). Each projected primitive line determines a saturated rank-two lattice through d, of determinant comparable to s times the projected length, at most C s h. Thus for q>=C s h, all tuples on d having an independent active direction are at most O(q^(k-2) h^(k-3)). Equal-coordinate tuples are among these, since a weight-one repeat relation is not proportional to a primitive weight-s>=2 relation.

For the uniform relative form of (1) we need phi_d(0)>=1/s. The independent positive and negative sums have densities f,g on [0,s], each symmetric and nonincreasing with distance from s/2: this is true for each uniform, and convolution preserves symmetric unimodality by the layer-cake decomposition into centered interval indicators (the convolution of two such indicators is a symmetric nonincreasing trapezoid). Since both densities vary in the same order, integration of (f(x)-f(y))(g(x)-g(y))>=0 over the square gives integral f g >= (integral f)(integral g)/s=1/s. The dot-product density at zero is exactly integral f g. This includes singleton sign supports.

After removing extra active directions, the rank-one survivors of distinct sign classes are disjoint, and the chain argument gives exactly V_s. Summing (12), including removal error, over P_s and dividing by k! proves (1), since c_(s,k)>=#P_s/(k!s).

For (2), put phi_x(0) on the real unit weight surface. It is uniformly bounded and Lipschitz there. Indeed locally choose a pivot with absolute coefficient >=1/k and integrate the indicator of the dependent coordinate in [0,1] over the remaining unit cube. In a sufficiently small neighborhood the pivot stays bounded away from zero and a second coefficient, of the opposite sign, has absolute value bounded away from zero (each sign has total mass 1). The difference of the two regions lies in O(||x-x'||)-thick slabs of the two threshold hyperplanes. Fubini in that second coordinate bounds their volume difference by O_k(||x-x'||); the pivot reciprocal is itself Lipschitz. This proves a uniform local bound, and boundedness handles pairs not close together.

For all signed integer vectors of weight t, sum phi_(d/t)(0) without primitivity. In each open sign facet choose the free positive and negative coordinates after omitting one in each group; it is a product of simplices of total dimension k-2, with mesh 1/t. The Lipschitz Riemann sum has main term t^(k-2) times the facet integral and error O(t^(k-3)); boundary grid cubes are O(t^(k-3)) by the finitely many affine faces. Zero-coordinate vectors have the same O(t^(k-3)) count and bounded normalized density. Summing all facets yields t^(k-2) J_k+O(t^(k-3)). The measure is precisely the coordinate measure of the earlier sign-facet law. Every gcd divides the weight, and normalized density is invariant under dividing by the gcd, so Mobius inversion of this signed shell sum gives

    s^(k-2) J_k prod_(p|s)(1-p^(-(k-2)))
       + O(s^(k-3) sum_(d|s) d^(-(k-3))).

Density scales as phi_d(0)=phi_(d/s)(0)/s. Divide by 2 k! s for the signed classes and labels, yielding (2). The error bound follows by the harmonic sum for k=4 and a convergent sum otherwise. The product is bounded below by the convergent full-prime product and J_k>0. All remaining finite small s have positive coefficients, for example from primitive (s,-(s-1),-1) directions. Thus c_(s,k) comparable to s^(k-3) for all s>=2.

## 6. The uniform strict gap (3)

At weight two the support-three classes are exactly (2,-1,-1) up to sign and permutation, with 3 binom(k,3) classes and density 1/2. Support-four classes are (1,1,-1,-1), with 3 binom(k,4) classes and density 2/3 (square of the triangular convolution density integrated over [0,2]). This gives the stated c_(2,k).

Let a=binom(k,3), b=binom(k,4). We use only some primitive sign classes of weights s>=3, each contributing at least 1/s by Section 5. In support three there are 3 a phi(s) classes, using the Euler totient phi(s): choose the singleton and choose the ordered positive partition (x,s-x) with gcd(x,s)=1.

On each four-subset there are three unordered 2+2 bipartitions. Fix an orientation of each, and a fixed ordering within its parts; weight s gives compositions (x,s-x) and (y,s-y). The 2s-3 pairs with x=1 or y=1 are all primitive. There are also four choices of singleton in the 1+3 bipartition. Select the triple of positive weights with at least one weight 1; there is one for s=3, three for s=4, and 3(s-2)-3=3s-9 for s>=5, by elementary inclusion-exclusion. All selected classes are distinct and primitive.

For s=3 the selected density sum is at least 2a+(13/3)b, and for s=4 it is at least (3/2)a+(27/4)b. Both exceed (3/2)a+3b. For s>=5 the selected support-four classes alone contribute at least (18-45/s)b>=9b. Since a/b=4/(k-3)<=4, this is at least (3/2)a+3b. Dividing by k! gives (3) in every case. The gap is uniform even at growing composite s with a small totient ratio.

## 7. Frequency consequences

For fixed s, V_s=O_(s,k)(h^(n-1)). Rank zero cannot produce V_s, and the active-rank-one contribution is (1) for q>=c h^(n-1) eventually. Its relative error is O_(s,c)(h^-1). Apply (5) with alpha=1 to every r>=2. The saturated tuple count applies because D<=C_s h^(r-1), and the rank-r contribution relative to q^(k-1) is

    O(q^(-(r-1)) h^((r-1)(n-1)-sigma_(n,r)(1)))
      = O_(k,s,c)(h^(-sigma_(n,r)(1))).

This proves the quantitative critical fixed-weight theorem in all dimensions.

Choose a sufficiently large C_k in q>=C_k h^(k-2). Equation (1) gives at least half the leading coefficient uniformly in s<=h, since q>=C_k s h and s h^(k-3)/q<=1/C_k. By (2) all weights above a sufficiently large fixed S have rank-one frequency > (c_(2,k)+1)q^(k-1). For 3<=s<=S, (3) and the uniform fixed-weight law give a strict gap above V_2. V_2 itself has its fixed-weight asymptotic. The maximal listed size M has frequency comparable to q^k: by (12) and (2) the total number with any active direction is O_k(q^(k-1) h^(k-2)); with C_k sufficiently large this is less than half the total distinct-tuple count. Thus V_2 is the unique least frequent listed size uniformly in this q range. This establishes the promised comparison for the restricted unlisted sizes.

Finally for moving s, V_s<=C_k s h^(n-1) by telescoping the binomials. Equations (9) and (7) give the bound O(q^(k-r) (s h^(r-1))^(k-2)) on its rank-r contribution. Relative to c_(s,k) q^(k-1), using (2), this is

    O_k(s (h^(k-2)/q)^(r-1)).                                (13)

For k>=6 and q>=c h^(2k-6), every such ratio is O_c(h^-1). For k=5, ranks r>=3 also have ratio O_c(h^-1). Rank two for k=5 with s<=h^(2/3) has ratio O_c(h^-1/3). For larger s use the earlier unrestricted per-cardinality rank-two bound O(q^3 h^5) of [A90's anchored-hull theorem](anchored-hulls-agent90.md) (valid for every prescribed cardinality, not only unlisted); relative to c_(s,5) q^4 this is O(h^5/(s^2 q))=O_c(h^-1/3). The rank-one relative error in (1) is O_c(h^(4-k)). Summing proves (4). The A90 per-value theorem is the only more elaborate prior ingredient in this final moving-s upper estimate for k=5; the critical fixed-weight and least-listed theorems do not need it.

## 8. Reproduction and scope

[ListedFrequency99.lean](../sims/ListedFrequency99.lean), Lean 4.36.0-rc2 with --error=hasSorry, checks seven named arithmetic declarations (strict coefficient-gap inequalities, rank-two and rank-three skew exponents, unit coprimality); all seven use standard axioms only. [listed_frequency99.py](../sims/listed_frequency99.py) uses exact rational spline evaluations and integer quotient-image enumeration: 75,860 density/shell summands, 36 primitive-inversion cases, 32 strict coefficient gaps, 30 graph-lattice quotient images with 474,676 attainable points and 11,208 certified inner projected points PASS. The analytic weighted enumeration, projection estimates and thin-shell argument are fully given here and are not claimed kernel-formalized.

The new thin-cardinality theorem gives a power saving for every fixed rank on every growing range j<=C h^(n-alpha), alpha>0, relative to the natural determinant-cap count. Its saving goes to zero as alpha approaches zero; it does not control cardinalities comparable to M at the optimal necessary Q1 scale. The full intermediate/large-deficit upper-frequency problem, optimal exponent, and independent mathematical and priority reviews remain outstanding.
