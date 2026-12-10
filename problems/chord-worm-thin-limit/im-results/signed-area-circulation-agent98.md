# Sharp order-independent signed-area inequalities for balanced circulations (A98)

Author-level structural theorem, 10 December 2026. A companion to [weighted-path lower certificates](weighted-path-lower-agent98.md) in the unrestricted thin-worm lower-bound lane of [#4220](https://github.com/FlareZ123/sniper/issues/4220). The complete global numerical bound is separately recorded in [improved-global-lower-agent98.md](improved-global-lower-agent98.md). This theorem is independent of the worm model; external priority and independent review are pending.

## 1. Sharp triangular extremizer theorem

Let W=(w_ij) be a real skew-symmetric n by n matrix with every row sum zero. For planar points p_1,...,p_n, put

    S_W(p) = (1/2) sum_(i<j) w_ij det(p_i,p_j),
    H(p) = area(conv{p_i}).

For subsets A,B of the index set write w(A,B)=sum_(i in A,j in B) w_ij. Define

    k(W) = max_(A,B,C partition of the indices) w(A,B).

Empty parts are permitted. Then

    |S_W(p)| <= k(W) H(p),                             (1)

and k(W) is the smallest possible universal factor. More explicitly,

    k(W) = max_(A subset indices) sum_(j notin A) max(0,sum_(i in A) w_ij)
         = (1/2) max_A sum_(j notin A) |sum_(i in A) w_ij|.             (2)

The optimum signed-area-to-hull-area ratio is attained by placing the indices at the three vertices of a triangle, with all indices in each part sharing one vertex. This includes arbitrary repeated positions, self-crossing cycles and mixtures of cycles, without imposing any order of x or y.

Proof. The row-sum condition makes S_W invariant under simultaneous translation of all points: the terms linear in the translation are the row-sum weighted determinants, hence zero. Under any orientation-preserving nonsingular affine map S_W and H scale by the same positive determinant. If H=0 all points are collinear, translate the line through the origin to obtain S_W=0.

For H>0, the ratio has a maximum over all configurations. Indeed choose a largest-area triangle among the n points and apply an orientation-preserving affine normalization taking its vertices (in counterclockwise order) to (0,0),(1,0),(0,1). Every other point lies in the bounded closed set |x|<=1, |y|<=1, |1-x-y|<=1 by comparing the triangle areas with each of the three base edges. There are finitely many choices of normalized triple. For each triple, the other points range over a compact set, H>=1/2, and both numerator and denominator are continuous. Normalization of all original configurations is included in this finite union, while any configuration in the union is still an allowed planar configuration. Thus a global maximum r is attained.

Choose a maximizer with the least possible number of distinct positions. If any distinct position q is nonextreme in the hull, hold all other positions fixed and move the entire group of indices at q together. S_W is affine in q (within-group determinants are zero), and the hull is unchanged when q moves to an extreme vertex since that extreme vertex is already occupied. Some extreme vertex gives at least the previous affine value, by expressing q as a convex combination. Moving there yields a maximizing configuration with fewer distinct positions, contradiction. Therefore all distinct occupied positions are extreme.

Suppose their number is at least four. Freeze all groups except one at q. In an open neighborhood of q the same extreme positions remain in the same cyclic hull order. On that neighborhood both S_W and H are affine in q, the latter by the shoelace formula in the fixed cyclic order. The affine function S_W-rH is nonpositive and vanishes at an interior point. Hence it is identically zero as an affine function. Move q along the segment toward the midpoint of its two adjacent occupied hull vertices. Up to the first boundary at which strict extremeness or distinctness is lost the same hull formula applies. By continuity S_W-rH remains zero at that boundary, and H is positive because the frozen positions include three noncollinear extreme vertices. The boundary either merges positions or makes some occupied position nonextreme, reducing the count by the previous argument. Contradiction. Thus the least-distinct maximizer has precisely three positions.

Normalize their triangle to (0,0),(1,0),(0,1), and let A,B,C be the indices occupying those vertices. Its signed-area ratio is w(B,C). Balance gives w(A,B)=w(B,C)=w(C,A), by summing the row sums over each part (within-part terms cancel). Therefore r is the maximum over partitions. Swapping the second and third labels reverses the sign, giving the absolute bound. If a maximizing partition has an empty part its cut is zero; if k(W)>0 the attaining partition necessarily has all three parts nonempty. If k(W)=0 every singleton/singleton cut is zero and W=0, so sharpness is also immediate.

For each fixed A, maximize w(A,B) by placing in B exactly those j outside A with positive incoming net from A. The sum of the incoming nets over the complement is zero by balance, giving the second equality in (2). This proves all claims.

## 2. Consequences and exact examples

For a single directed simple n-cycle, k(W)=floor(n/3). Indeed for any three labels the net flow across all three cyclic pairs is the same integer k. If k>=0 there must be at least k forward transitions of each type, requiring at least 3k edges; equality is obtained by assigning successive vertices cyclic labels and using repeats for the remaining n mod 3 vertices. In particular every polygonal cycle of at most five points has absolute signed area at most its convex-hull area, even if the pentagon is a self-crossing pentagram. The general factor floor(n/3) is sharp.

For a weighted sum of cycles, (2) may be strictly better than summing the individual factors. For example sum the two directed 6-cycles

    (0,1,2,3,4,5,0), (0,1,3,5,4,2,0).

Their combined integer circulation has nonzero upper-triangle weights

    (0,1,2), (0,2,-1), (0,5,-1),
    (1,2,1), (1,3,1), (2,3,1),
    (2,4,-1), (3,4,1), (3,5,1).

Its exact subset maximum is 2 rather than the sum 4 of the individual factors. This follows by the 64-subset integer computation in (2), and the checker can independently enumerate them. Normalizing the combined weights by 2 gives an order-independent area inequality as strong as area itself.

For a difference of two probability path flows from a common start to common end, W is the net circulation. Write p_e,q_e for the two forward edge masses in the chosen directed acyclic graph and let sigma(x) be their shared signed crossing count. At almost every actual horizontal coordinate, the total positive signed crossing mass equals half the sum of absolute net edge masses crossing x, since the total net signed crossing is zero. It is

    phi(x) = sigma(x) + sum_(backward edges crossing x)(p_e+q_e)
                        - sum_(all edges crossing x) min(p_e,q_e).

Thus the signed path difference is at most integral phi(x) times the vertical thickness of K. In particular phi<=1+sum_(backward edges crossing x) max(p_e,q_e), so the backtracking penalty of the earlier path theorem can validly replace p_e+q_e by max(p_e,q_e). This is an additional refinement; the committed original path fixtures still use the weaker sum penalty. For arbitrary known circulations, use the smaller of the universal cut factor (2) and the actual-order crossing bound whenever applicable.

## 3. Application to continuous shift boxes

Use the graph normalization, shift polytope S, endpoint polygons E_i, and placed points x_p=t_p+s_i, y_p=f_p+(1-t_p)e_i0+t_p e_i1 from the weighted-path proof. A balanced circulation on any selected subset of knots has signed integral

    J_W(s,e) = sum_(p<q) w_pq (x_q-x_p)(y_p+y_q)/2.

Balance cancels the diagonal x_p y_p terms; hence J_W=-S_W. The theorem gives J_W<=k(W) area(K) for every placement, with no backtracking penalty or assumed order. For fixed e the integral is affine in s, and for fixed s affine in e. Therefore

    area(K) >= (1/k(W)) min_(c in V(S)) [
      constant(c) + sum_i min_(v in V(E_i)) linear_i(c,v)
    ],                                                        (3)

for k(W)>0. All calculations are rational for rational weights, knots and intervals, using the explicit shift-corner list proved in the earlier manuscript. This is a penalty-free certificate, distinct from the midpoint-rounding or path-backtracking certificate. It can be combined with those bounds but does not uniformly dominate them.

The [implementation](../sims/lifted_lower98/circulation98.py) computes the exact cut factor in O(n 2^n) integer operations by traversing subsets in Gray-code order. It also checks skew-symmetry and zero row sums, then computes (3) in common-denominator integer arithmetic. For proposals it maximizes a rational lower-bound LP over signed weights with balance, corner and endpoint minimum constraints, and linear cut inequalities w(A,B)<=1. The cut inequalities are separated numerically by the subset formula; every accepted proposal is rounded to integer weights, exactly balanced using one distinguished vertex, and normalized by the independently recomputed exact k(W). No numerical separation completeness is used for validity. The exact checker is standard-library only, while proposal generation uses NumPy/SciPy.

Local tests passed the sharp simple-cycle factors for n=3,...,12 and the explicit combined 6-cycle example. On the two hard six-graph shift boxes certified by the earlier weighted-flow proof, the active-envelope circulation proposal with 16 and 17 vertices did not reach 73/200 within the tested 30 LP rounds (the first relaxed LP already fell below the target, while the second retained a large cut-factor gap). Thus there is no numerical global bound improvement attributable to this circulation theorem at present. It supplies a rigorous geometric reduction, a new exact certificate family and a potentially useful route for small active vertex sets. The actual improved unrestricted bounds 723/2000 and 29/80 were obtained by the complete midpoint tree, not by this new method.

No complete original solution, independent review, formal kernel proof of the geometric theorem, or external priority claim follows.
