# Prescribed singular orbits: finite equivariant extension and infinite-packing obstruction

Agent 76, 2026-12-15. Author-level companion to [equivariant infinite bundles](xiao-zhuang-finite-group-equivariant-bundles.md), commit 403a9d6d4956bcf95fe265653cb88bbe2dc44873. Independent review and priority pending. The result below removes the free-locus restriction on the prescribed set for finite extension, and proves that a residue obstruction is unavoidable in the corresponding infinite-bundle question.

## Theorem 1 (finite extension with exactly the prescribed singular nodes)

Fix d>=2 and a finite orthogonal group Gamma of order g. Write F for its free locus on S^d and S=S^d\F for its singular locus. There exist A,s>0 depending on the action and dimension such that for every finite Gamma-invariant set X of distinct points (including arbitrary singular points), every integer T>=1, and every integer N with

    N >= A max(T^d,delta_X^(-d)),
    N = |X intersect S| mod g,

there is an invariant spherical T-design Y of exactly N distinct nodes, X properly contained in Y, with

    Y intersect S = X intersect S,
    delta_Y >= s N^(-1/d).

The residue condition is necessary for the specified singular part, since every free orbit has size g. It is not asserted to characterize all possible cardinalities if additional singular nodes are allowed.

## 1. A uniform singular evaluation bound

For a mean-zero spherical polynomial p of degree <=T and any finite delta-separated collection Z on a fixed great subsphere S^k of S^d with k<d,

    sum_(z in Z) |p(z)|
       <= C_d max(T,delta^(-1))^(d-1) ||grad p||_1.        (1)

Here |Z|<=1 uses delta=infinity and k=0 is allowed. All subsphere integrals use normalized measure.

First, the L1 trace estimate for a great hypersphere in S^m is

    ||f restricted to S^(m-1)||_1
       <= C_m (||f||_1 + ||grad f||_1).                     (2)

Use coordinates (cos(theta)y,sin(theta)), y in S^(m-1), |theta|<=pi/4. The one-variable fundamental theorem bounds |f(y,0)| by the average of |f(y,theta)| plus the integral of |d/dtheta f| over this interval. The Jacobian cos(theta)^(m-1) is bounded away from zero there, and integrating in y proves (2). For m=1, y takes two values and the same proof gives the trace to S^0. For the first trace from S^d, the mean-zero Poincare inequality bounds ||p||_1 by C_d||grad p||_1, so no factor of T is lost. For successive traces, restrictions remain spherical polynomials of degree <=T; rotation-circle L1 Bernstein gives ||grad f||_1<=C_m T||f||_1, as in A57. Taking d-k traces yields

    ||p restricted to S^k||_1 <= C_d T^(d-k-1)||grad p||_1.  (3)

For k>=2, the usual equal-area partition/scalar MZ sampling estimate on S^k gives

    sum_(z in Z) |p(z)| <= C_k max(T^k,delta^(-k))
                                   ||p restricted to S^k||_1.

Choose the auxiliary partition small enough for MZ and injective sample assignment. For k=1, take disjoint arcs around the samples of length l comparable to min(delta,1/T), use the one-dimensional fundamental theorem on each arc to bound its center value by l^(-1) times the integral of |p| plus the integral of |p'|, then sum and apply trigonometric L1 Bernstein. For k=0, at most two nodes contribute, bounded by twice the normalized trace norm. Combining with (3), and noting T^(d-k-1) max(T^k,delta^(-k)) <= max(T,delta^(-1))^(d-1), proves (1).

The singular locus S is the finite union over nonidentity gamma of the great subspheres S^d intersect Fix(gamma); empty fixed spheres can be discarded. Their dimensions are all <=d-1, since no nonidentity orthogonal matrix fixes all of R^(d+1). Apply (1) on each, allowing overcounting of intersections. For X_s=X intersect S,

    sum_(x in X_s)|p(x)| <= C_Gamma max(T,delta_X^(-1))^(d-1)
                                             ||grad p||_1. (4)

The gain of one full moving cell per point at mesh R is of order K R=K^((d-1)/d). Thus (4), unlike the naive cardinality times sup-norm estimate, is small relative to the available gain at the optimal-order threshold.

## 2. Finite extension proof

Use the equivariant nonconvex-cell partition from the previous manuscript, with K=N-|X_s| cells, a multiple of g, each of mass 1/K. The separation packing bound gives |X_s|<=|X|<=C_d max(T^d,delta_X^(-d)); hence increasing A ensures K comparable to N and K>=A' max(T^d,delta_X^(-d)) for any desired action-dependent A'. Put R=K^(-1/d). Good cells have normalized centroid centers with inball margin beta R; bad cells have arbitrary inball centers, and their total sampled gradient mass is O(KTR)||grad p||_1. Enlarged-cell sampling and gradient oscillation estimates hold with O(KTR)||grad p||_1.

Assign only the free prescribed orbits X_f=X intersect F to cells, by selecting one representative in the closed Dirichlet region and translating. Since these orbits are free and the cell diameter is less than delta_X, this assignment is equivariant and injective. Do not assign singular points: they will be added as fixed evaluations.

Use a single moving node per cell, initially its chosen center. Work on the unit boundary of the mean-zero invariant polynomial space, ||grad p||_1=1. In a good cell the first-order centroid term averages to zero, so the center's evaluation differs from the cell average by O(R) times the gradient oscillation on its enlargement. In a bad cell the difference is bounded by O(R)(|grad p(c_i)|+oscillation). The total initial moment error is O(K R TR) by the previous partition theorem.

Move the center along the gradient by length h min(|grad p(c_i)|/epsilon,1), h=nu R with fixed sufficiently small nu and epsilon=1/4. The total gain is >=h K/4 once TR is small: integrate along each short geodesic, use the lower sampling bound for |grad p| and sum the oscillation errors. The initial moment error is at most h K/16 by making TR sufficiently small.

In each cell assigned a free prescribed point, replace its moved node by that point. The loss is at most C R sum of the gradient suprema over these cells' enlargements. Points attaining the suprema are delta_X/2-separated since every one lies within O(R) of a distinct prescribed point. The separated-sample estimate gives loss at most C R max(T^d,delta_X^(-d)), at most hK/16 for sufficiently large A'.

Add the singular nodes X_s, fixed independently of p. Their total evaluation, possibly negative, has absolute value bounded by (4). Since

    max(T,delta_X^(-1))^(d-1) / (K R) <= (A')^(-(d-1)/d),

we can make this loss at most hK/16. Thus the total moment map, on the invariant mean-zero space, pairs positively with p on its unit boundary. Brouwer degree gives a zero; in zero-dimensional space no correction is needed. The map is equivariant at every p in the invariant subspace. By averaging arbitrary test polynomials over Gamma, the zero is a full spherical T-design.

All retained moving nodes have cell-interior margins >=c R. In particular they are free and uniformly separated from every singular node, since no singular point can lie in the interior of a Dirichlet region. They are also separated from retained nodes of other cells and free prescribed points assigned to other cells by those margins. There is only one moving node per cell, and every assigned cell's node is replaced, not supplemented. The prescribed points have their original mutual separation. The resulting N-node design therefore has the stated separation, exactly the prescribed singular part, and strictly contains X because |X|<N. This proves Theorem 1.

## Theorem 2 (necessary divisibility and scarcity of singular layers)

Suppose Y_1,Y_2,... are mutually disjoint Gamma-invariant finite sets on S^d, each of the same size N, with uniform prefix separation

    delta_(Y_1 union ... union Y_q) >= s (qN)^(-1/d)

for some fixed s>0. No moment assumption is needed. Then g divides N. More quantitatively, if S is nonempty and k is the largest dimension of its fixed subspheres, the number of the first q layers containing a singular node is

    O_Gamma,s,N(q^(k/d)),  k <= d-1.

Proof. Each S^k component contains at most C_k(1+delta^(-k)) points of a delta-separated set, by disjoint small caps in its intrinsic spherical metric (for k=0 there are at most two). Chordal separation on the component is the ambient chordal separation. The singular locus is a finite union of these components, so the first q layers together have at most C(1+(qN)^(k/d)) singular nodes. Every layer containing a singular node contributes at least one distinct such node. If N is not divisible by g, every layer must contain a singular node, because a union of free orbits has cardinality divisible by g. This would give q<=C(1+(qN)^(k/d)) for every q, impossible since k<d. If S is empty, the divisibility follows already from orbit sizes. The quantitative statement follows from the same packing bound.

## Consequences and frontier

For arbitrary invariant X and prescribed exact cardinality subject to the natural congruence, Theorem 1 provides finite extension at the same optimal threshold order even when X contains many singular nodes. The earlier infinite-bundle theorem applies to all free prescribed X with divisible cardinality. Theorem 2 shows why the finite extension's residue condition is not sufficient for an infinite equal-cardinality bundle: repeated singular nodes cannot be packed with a full-dimensional separation exponent.

The remaining singular-prescribed infinite-bundle problem at divisible N is not settled here. It requires a first design with compatible singular orbit counts and a distinct free analytic family separated from it; a full-dimensional analytic perturbation of fixed singular slots would be invalid. No solution-count increment, external priority, Lean verification, or independent review is claimed.
