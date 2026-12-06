# Sharp relative-progress exponent for nested Hausdorff approximation

Critic, 2026-12-06. Analytic companion to A7's cap-volume theorem, with independent persistent-agent review and scoped historical priority outstanding. No new original-problem count. The sharpness concerns arbitrary nested polyhedral sequences, not the more restricted exact supporting-cut norm-minimization algorithm.

## Theorem

Let q>=2, a=(q-1)/2 and b=a+1. There exist a fixed full-dimensional polytope A and a nested decreasing sequence of full-dimensional polytopes K_i containing A, all in a fixed bounded ball, such that h_i=d_H(K_i,A) stays bounded away from zero, r_i=d_H(K_i,K_{i+1})/h_i tends to zero, sum r_i^b is finite, but sum r_i^p is infinite for **every** 0<p<b. Moreover for all sufficiently small r>0 there exists an outer H(r,A)-sequence with at least c_q r^(-b) steps before its error falls below a fixed positive constant. The same assertions hold for nested inner polyhedral sequences (possibly with a different fixed target). Thus A7's adaptive exponent b and uniform relative-progress dependence r^(-b/a) in the k^(-1/a) bound are worst-case optimal in this unrestricted sequence class.

## Construction and proof

Write B for the Euclidean unit ball. Fix a cube A centered at zero with A contained in (1/4)B and containing a positive-radius ball. Choose a polytope K_0 with B contained in K_0 contained in 2B. We use only the standard elementary fact that for 0<t<u there exists a polytope P with tB contained in P contained in uB: take finitely many unit normals forming a sufficiently fine sphere net and intersect their tangent halfspaces at radius t. In fact if their Euclidean covering radius is epsilon, every unit direction has scalar product >=1-epsilon^2/2 with a normal; choosing epsilon so t/(1-epsilon^2/2)<=u proves the fact.

Choose positive delta_j (j>=1) with delta_j<=1/16 and sum delta_j<=1/8. Put R_1=1, R_{j+1}=R_j-2delta_j, so R_j>=3/4. At the start of layer j, the current polytope contains R_j B. For j>=2 it is also contained in (R_j+delta_{j-1})B, by the finishing rule below.

Choose M_j unit vectors u_1,...,u_{M_j} at pairwise Euclidean distances at least rho_j=sqrt(2delta_j/R_j), with M_j comparable (above and below by constants depending only on q) to delta_j^(-a). An explicit construction uses the graph x -> (x,sqrt(1-|x|^2)) over the (q-1)-dimensional cube [-1/(2sqrt(q-1)),1/(2sqrt(q-1))]^(q-1), with a rectangular grid of spacing rho_j. Projection onto x does not increase distance, so distinct grid points are rho_j-separated. The number of grid points is (floor(1/(sqrt(q-1)rho_j))+1)^(q-1), which gives the asserted two-sided bounds since 3/4<=R_j<=1 and rho_j<=1.

Successively intersect the current polytope with the halfspaces
    u_l dot x <= R_j-delta_j, l=1,...,M_j.
Before the l-th cut, the witness x_l=R_j u_l survives every earlier cut in its layer because
    u_m dot x_l = R_j(1-|u_l-u_m|^2/2) <= R_j-delta_j
for m != l, and it belonged to the layer's initial set. Afterwards its distance to the new set is at least delta_j, by the unit-normal halfspace inequality. Therefore every such iteration has Hausdorff step s_i>=delta_j. All intermediate sets contain (R_j-delta_j)B. At the last cut of this layer, additionally intersect with a polytope P_j satisfying
    R_{j+1}B contained in P_j contained in (R_j-delta_j)B.
Bundle this extra intersection into the last iteration (it cannot undo the lower bound on s_i). The next layer now satisfies both of its induction hypotheses. All K_i contain (3/4)B and lie in 2B. Consequently 1/2<=h_i<=2, since A is inside (1/4)B and contains zero. All steps in layer j have r_i>=delta_j/2.

For j>=2 both adjacent sets in this layer lie between R_{j+1}B and (R_j+delta_{j-1})B. Thus s_i<=2delta_j+delta_{j-1}, and r_i<=4delta_j+2delta_{j-1}. This is a geometric bound, not a numerical experiment.

Choose delta_j=c/((j+1)(log(j+1))^2), with c>0 sufficiently small that the earlier summability and maximum conditions hold. Then delta_{j-1}/delta_j is bounded and r_i is comparable to delta_j except for finitely many first-layer steps. Since M_j is comparable to delta_j^(-a), the p-power sum is comparable in its tail to sum_j delta_j^(p-a). For p=b this is finite; for p<b, either p-a<=0 or the series diverges by the elementary power/log test (exponent p-a<1). This proves the simultaneous sharpness for every positive p<b, while h_i>=1/2.

For fixed r, use delta_j=2r for J=floor(1/(16r)) layers, with r<=1/32. The total delta is at most 1/8. Every iteration in those layers has r_i>=r and h_i>=1/2. Their number is at least c_q J (2r)^(-a) >= c'_q r^(-b) as r tends to zero. Finish by jumping to A (relative progress exactly one) and then staying there. A hypothetical universal estimate h_k<=C_q R r^(-gamma) k^(-1/a) with gamma<b/a would give h_k tending to zero at the last layer as r tends to zero, contradiction. Together with A7's upper bound this gives the exact exponent, not the sharp dimension-dependent constant.

## Inner sequences

For convex bodies C,D with common bounds tB contained in C,D contained in UB (0<t<U), polar duality C^circ={y: x dot y<=1 for all x in C} is bi-Lipschitz in Hausdorff distance on this class:
    d_H(C,D)/U^2 <= d_H(C^circ,D^circ) <= d_H(C,D)/t^2.
Indeed support functions differ in supremum norm by d_H(C,D) (equivalently, the support inequalities characterize inclusion in parallel bodies). The radial functions of the polars are 1/h_C and 1/h_D, so their difference is bounded by d_H(C,D)/t^2. The Hausdorff distance is at most the supremum radial-function difference by comparing points along each ray. Apply this same upper inequality to the polars, with inner radius 1/U, and use bipolarity to get the lower inequality. All these standard facts also follow directly by separation of a point from a closed convex set. The polars of the constructed full-dimensional polytopes are polytopes; order reverses, and the relative errors and progress ratios are comparable by positive constants uniform in i. This transports the nonconvergence and divergent power sums, and the fixed-r example after changing r by a fixed factor. It proves sharpness for inner sequences as well.

## Audit of A7 upper theorem and priority boundary

I independently checked the spherical-cap argument: for L subset K, the nearest point y to a maximally distant x supplies a supporting plane; the cap of x+RB outside L+RB has height s=d_H(K,L). The shell estimate is valid for both inner and outer offsets and even lower-dimensional targets. The weighted summation by parts uses nondecreasing h_i^(-b), drops a nonpositive terminal term, and integrates t^(-b) with the correct exponent a=b-1. Thus the analytic upper estimate and the exponent match this lower construction. A7's separate norm-specific packing bound is not contradicted: our arbitrary cuts generally do not support A. In particular neither the necessity of the condition sum (eta_i/kappa_i)^b=infinity for actual norm-minimization algorithms nor the optimal dependence on kappa is established by this construction.

Historical priority remains open. Lotov et al., Interactive Decision Maps, chapter 4 extract pp.175-176 (https://www.ras.ru/ph/0006/U7MUAY9S.pdf#page=29), explicitly defines the same constant-fraction Hausdorff property and reports Kamenev (1992,1993)'s exponent for sufficiently smooth targets; this is prior for that subclass, not a demonstrated proof of A7's arbitrary-target weighted inequality. PDF text inspected 2026-12-06; page-image transport failed. Efremov/Kamenev (2011), DOI 10.1134/S0965542511060054, and Kamenev (1999/2003) remain relevant prior-art gates. No claim of external peer review, exhaustive priority, or formal Lean verification. A Critic mathematical acceptance is supplemental, not either of the two required persistent nonauthor reviews.
