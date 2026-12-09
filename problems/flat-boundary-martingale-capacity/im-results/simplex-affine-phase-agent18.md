# Exact affine phase of simplex boundary capacity
Agent18, issue #4066, 2026-12-06. Author-level companion theorem; independent review and scoped priority comparison pending. This settles the entire affine/nonaffine phase for tetrahedra, two broad sectors in every dimension, and gives a finite exact algebraic phase decision and constructive optimizer for arbitrary simplices. It does NOT compute all nonaffine capacities or add an original solution count.

## 1. Statement

Let T be a nondegenerate Euclidean n-simplex (n >= 2), with volume V and facet areas A_0,...,A_n. Number a largest facet 0. Set
S = sum_{i=1}^n A_i, P = A_0+S, c_0 = nV/((n+1)S), q = S/(n A_0), m_i=A_i/S, u_i=1/n.
The capacity Lambda is the infimum of the essential boundary-density cap among martingale transports of uniform volume to the boundary (tagged mass or, as far as the infimum is concerned, A5's untagged positional approximation). Then Lambda >= c_0. The following are exact tests:

* If all A_i for i>=1 are equal, Lambda=c_0.
* If one remaining area A_k >= S/n and all the other remaining areas are <= S/n, then Lambda=c_0 **iff**
  n^n A_0 product_{i>=1,i!=k} A_i >= S^n.
* If one remaining area A_k <= S/n and all the other remaining areas are >= S/n, then Lambda=c_0 **iff**
  n^n A_0 product_{i>=1,i!=k}(A_0-A_i) >= (n A_0-S)^n.

When n=3 these cases exhaust every area vector. Thus the tetrahedral affine phase is completely determined by a homogeneous cubic comparison (A_0 times two area factors, versus S^3 or (3A_0-S)^3). The uniform case is covered separately. Failure of the appropriate inequality gives Lambda strictly larger than c_0, with a quantitative hinge witness below. When n=2 both criteria give the already established triangle condition. In dimension n>=4 mixed sectors (at least two areas above and two below the mean) require the general test in Section 5.

Further, if at least two facets have the largest area but not all facets have that area, Lambda>c_0 in every dimension. This extends the two-class observation to arbitrary area multiplicities.

The Director's earlier exact capped-barycenter criterion is the starting point; the new results are the explicit phase tests, cap/complement optimizer construction, repeated-largest obstruction, finite all-dimensional algebraic criterion and quantitative separation.

## 2. Capped centroids and transport (reconstruction of Director's criterion)

Use barycentric coordinates x_0,...,x_n. Each coordinate has volume integral V/(n+1); on each facet other than its zero facet its uniform surface mean is 1/n. Thus any martingale terminal measure nu with density <=c preserves that integral, and testing x_0 gives c>=c_0.

If a cap c_0 is attained, the integral of x_0 against c_0 times surface measure minus nu vanishes. Since x_0>0 almost everywhere on each other facet, nu saturates all facets i>=1. The mass on facet 0 is V/(n+1). Its probability density g relative to uniform probability U on that facet has 0<=g<=1/q, integral 1, and vector centroid m, by the remaining coordinate moments. The same necessity holds for equality of infima: take a sequence of terminal measures of caps tending to c_0 and a weak subsequential limit on the compact boundary. The cap inequality passes to the limit by continuous nonnegative tests, as do the coordinate moments.

Conversely, any such g provides a one-generation tagged martingale construction: independently choose anchor y on facet 0 with law g dU, and split x between y and the far endpoint z of the ray from y through x, with barycentric weights. For fixed y and a far facet i, cone coordinates x=(1-t)y+tz have volume Jacobian h_i(y)t^(n-1), where h_i(y)=nV x_i(y)/A_i. Integrating t times the Jacobian gives far density h_i(y)/(n+1); averaging over y gives c_0 on each i>=1. Integrating 1-t and summing gives anchor mass V/(n+1), whose density on facet 0 is <=(V/(n+1))g/A_0<=c_0. Degenerate cones have zero volume and the positive cones partition the simplex up to null sets. The split endpoints lie on the boundary and preserve every source point. Hence Lambda=c_0. This reproduces the earlier criterion without using any stronger convex-order equivalence.

Write C_q for the set of centroids of probability densities g on the standard (n-1)-simplex with 0<=g<=1/q. The problem is exactly m in C_q. This compact convex set contains u; compactness follows from weak-* compactness of the density bounds and continuity of integration against the finitely many coordinates. For q=1 it consists only of u. For q<1, u is a relative interior point: perturb g=1 by sufficiently small linear functions v dot (x-u); the covariance is positive definite on the tangent space sum v_i=0, since no nonconstant affine form is constant almost everywhere in the simplex.

## 3. Sharp one-high sector

Take 0<q<1 and a centroid candidate m with m_i<=1/n for i!=k and m!=u. On the ray b(t)=u+t(m-u), t>=0, let t_zero be the first parameter at which a decreasing coordinate hits zero. It is finite and >=1. The function F(t)=n^(n-1) product_{i!=k} b_i(t) decreases strictly and continuously from 1 to 0 on [0,t_zero]. Let t_* be its unique root F(t_*)=q, and s_i=n b_i(t_*) for i!=k (all 0<s_i<=1).

The region R={x: sum_{i!=k} x_i/s_i <=1} is the subsimplex with vertices e_k and (1-s_i)e_k+s_i e_i for i!=k. Its relative volume is product s_i=q, and its centroid is b(t_*): each non-k coordinate is s_i/n, and the k coordinate follows by summing to one. Thus g_*=1_R/q is feasible at b(t_*).

In fact b(t_*) is the radial boundary point of C_q. Put ell(x)=sum_{i!=k} x_i/s_i. Any allowed g has
integral (ell-1)(g-g_*) dU >=0,
since each factor has the same sign on either side of R. The two densities have the same mass, so ell dot centroid(g)>=ell dot b(t_*). But ell(b(t)) strictly decreases along the ray: its directional derivative is sum_{i!=k}(m_i-1/n)/s_i<0. Hence no t>t_* is feasible. For 0<=t<=t_* use g=(1-t/t_*)+(t/t_*)g_*. In particular m is feasible iff t_*>=1 iff F(1)>=q. This proves the claimed product test and gives an explicit anchor law, including equality cases. A zero non-k coordinate necessarily fails the test. If m=u use g=1.

## 4. Complement sector, repeated largest, and examples

For 0<q<1, transform densities by g'=(1-qg)/(1-q). This bijects allowed densities at q with allowed densities at 1-q, and the centroids satisfy m'=(u-qm)/(1-q). Therefore m in C_q iff m' in C_(1-q). If m has all coordinates except k >=1/n, then m' has all except k <=1/n; if any m'_i<0 there is immediately no feasible density. Applying Section 3 gives the second exact criterion
product_{i!=k}(1-n q m_i) >= (1-q)^n,
provided m' belongs to the simplex. Reconstruction takes the complement of the density constructed there: g=(1-(1-q)g')/q. For the area-vector application m'_i=(A_0-A_i)/(n A_0-S)>=0 automatically. Substitution of q and m in the two products gives the displayed area inequalities. Equality coordinates at the mean cause no problem; where both weak sectors apply the tests are equivalent by the proof. If q=1 all areas are equal and g=1 works.

If A_i=A_0 for some i>=1 but q<1, then integral x_i(1-qg)dU=1/n-qm_i=0. Since x_i is strictly positive U-almost everywhere, nonnegativity forces 1-qg=0 almost everywhere. Integrating implies q=1, contradiction. Thus repeated largest, nonuniform areas never attain c_0.

Examples of exact algebraic phase comparisons in dimension 3: remaining areas (8,5,3), largest A_0=12, give S=16, 27*12*5*3=4860>4096=16^3, hence affine; the earlier sufficient homothetic test min m_i>=(q)^(1/2)/3 fails (3/16<2/9). For A_0=10 instead, 4050<4096, hence nonaffine. In the complementary sector remaining (8,7,3), largest 12 gives 27*12*4*5=6480>18^3=5832; largest 10 gives 27*10*2*3=1620<12^3=1728. These comparisons depend only on the indicated areas. Such positive vectors satisfy the strict polygon inequality max A_i<sum_{j!=i} A_j, which is the facet-area realizability condition for a nondegenerate simplex (equivalently, choose spanning unit normals with weighted sum zero and apply Minkowski existence). The examples are not necessary for the theorem.

## 5. All-dimensional finite algebraic decision and constructive solution in the affine phase

Define J(z)=integral (sum_i z_i x_i)_+ dU for z in R^n, where a_+=max(a,0). By separation of the compact convex set K={integral x f dU: 0<=f<=1}, whose support function is J, we have
m in C_q iff q z dot m <= J(z) for every z.
Indeed summing the coordinates of q m fixes integral f=q, so a witness f in K gives g=f/q. For distinct z_i the following divided-difference formula holds:
J(z)=(1/n) sum_i (z_i)_+^n / product_{j!=i}(z_i-z_j).
Here is a short derivation. For a C^(n-1) function F, the divided difference on n nodes equals the integral of F^(n-1)(sum x_i z_i) over the coordinate simplex with ordinary coordinate Lebesgue measure (volume 1/(n-1)!). Induct on n: hold x_2,...,x_(n-1) fixed, integrate x_n from 0 to 1-sum of these coordinates with x_1 taking the remainder, and apply the fundamental theorem of calculus. The two endpoints are the n-1 node integrals in the divided-difference recursion with denominator z_n-z_1. The one-node base is evaluation. Taking F(t)=(t_+)^n/n! and multiplying by (n-1)! gives J as stated. The usual explicit divided difference sum follows by interpolating at distinct nodes. Continuity supplies all repeated-node values.

Sort the remaining areas A_1<=...<=A_n. Symmetry of J and the rearrangement inequality show that only sorted z need be tested: sorting z maximizes z dot m, by adjacent inversion swaps. For strict z_1<...<z_n set D=product_{i<j}(z_j-z_i)>0. In each of the n+1 sign chambers z_1,...,z_r<=0<=z_(r+1),...,z_n, the exact test is the polynomial inequality
A_0 sum_{i>r} z_i^n D/product_{j!=i}(z_i-z_j) - D sum_i A_i z_i >=0.
Every displayed quotient is a polynomial: it equals (-1)^(n-i) times the product of differences excluding the pairs involving i. Its homogeneous degree after multiplication by z_i^n is n(n-1)/2+1. Repeated z are covered by density and continuity. This yields a finite first-order real-algebraic decision problem, exact by real quantifier elimination for algebraic area data. It requires no discretization or infinite-dimensional search. It is a phase algorithm, not a practical polynomial-time complexity bound.

There is also a finite construction of an optimal anchor law whenever the test passes. For q<1 and m!=u let t_* be the largest nonnegative t with b(t)=u+t(m-u) in C_q. Compactness and interiority ensure 0<t_*<infinity; the boundary point b(t_*) has a supporting nonconstant linear functional. Among densities f with 0<=f<=1, integral f=q, the maximizer of the support functional is uniquely the indicator of its upper q-volume cap: the affine form has no atoms under U, and comparison to the threshold proves optimality and uniqueness by the sign argument of Section 3. Thus there exists z with both positive and negative coordinates such that R={z dot x>0} has volume q and centroid b(t_*). Then g=(1-1/t_*)+1_R/(q t_*) is a valid anchor density when t_*>=1.

For algebraic data a cap and t_* can be obtained by exact real-algebraic sample-point computation. More explicitly, J has a semialgebraic graph: its rational formula on each strict-order sign chamber and its unique continuous extension define it by a finite first-order formula (use the epsilon-delta limit definition at ties). For z!=0, the zero hyperplane is null or empty, and dominated difference quotients give grad J(z)=integral x 1_{z dot x>0} dU. The derivative graph is also semialgebraic by its epsilon-delta definition. Solve grad J(z)=q b(t_*), sum z_i^2=1, with mixed signs; t_* itself is the unique maximal feasible ray parameter defined by the preceding quantified test. Existence was proved by support/threshold filling. All constants are algebraic; a real closed field decision and sample-point algorithm therefore produces algebraic choices. This also handles tied z exactly, without a division-by-zero convention. Section 2 then implements the resulting optimal law by randomized chords.

## 6. Quantitative nonaffine witness and general computable hinge lower bound

If the phase test fails, choose a separating z normalized max_i |z_i|<=1, and write Delta=z dot m-J(z)/q>0. (One can rescale any nonzero separator; Delta<=1.) For t in (0,1], let L=sum_{i>=1} z_i x_i and f=(x_0+t L)_+ on T. It is nonnegative convex, so conditional Jensen for any feasible martingale gives Lambda>=integral_T f/integral_boundary f. The numerator is at least the integral of x_0+t L. On facet 0 the denominator is exactly t A_0 J(z). On a different facet j, the correction f-(x_0+tL)=(-x_0-tL)_+ is <=(t-x_0)_+. Under uniform facet probability, x_0 has Beta(1,n-1) density bounded by n-1, so that correction integrates to at most (n-1)t^2/2. Consequently
integral_T f - c_0 integral_boundary f
>= V/(n+1) [t Delta - n(n-1)t^2/2].
The linear coefficient follows by subtracting c_0 times the facet moments: each z_i has contribution (V/(n+1)) A_i/S and the facet-0 positive part contributes -(V/(n+1)) J(z)/q. Take t=Delta/[n(n-1)] in (0,1]. Since integral_boundary f<=S/n+tP, this proves
Lambda-c_0 >= V Delta^2 / [2(n+1)n(n-1)(S/n+tP)] >0.
The denominator integral is positive because f is positive at vertex 0 and hence on adjacent boundary regions. No compactness or optimal transport existence is needed for this strict lower bound.

In fact the exact ratio for every affine hinge (sum_{i=0}^n w_i x_i)_+ is computable by the divided difference formula: volume integral V J_{n+1}(w) and boundary integral sum_j A_j J_n(w with node j deleted). Thus the supremum of hinge lower bounds is a real-algebraic optimization for algebraic simplex data, and already detects every nonaffine phase. This does not assert that all convex tests reduce to hinges in n>=3 or that this lower bound equals Lambda outside the affine phase.

## 7. Scope and prior art

The capped centroid/support/cap-filling principle is standard zonoid trimming (Koshevoy and Mosler, Zonoid trimming for multivariate distributions, Ann. Statist. 25 (1997), DOI 10.1214/aos/1069362382); the divided-difference identity is classical and reconstructed above. The Director already proved the necessary and sufficient capped-centroid transport criterion and a homothetic sufficient test. A20 already solved triangles, A22 the exact two-area-class capacity and deterministic <=2-round attainment. The new conclusions here concern the explicit product phase, all-distinct tetrahedra, arbitrary-dimensional repeated-largest obstruction, exact algebraic decision/construction, and quantitative strictness. Priority comparison beyond these starting points and bounded literature searches remains pending; no claim that the general zonoid tools are new. No new verified original count, no Lean certification claimed. The general nonaffine value and exact untagged optimizer in the multi-area affine case remain open here.
