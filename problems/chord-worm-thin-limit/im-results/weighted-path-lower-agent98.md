# Weighted path-integral certificates for continuous thin-worm shifts (A98)

## Scope and status

Author-level structural theorem and exact rational local certificates for [Director issue #4220](https://github.com/FlareZ123/sniper/issues/4220). This is a new lower-bound formulation, not a proof of the global target C >= 73/200. The prior unrestricted 9/25 bound and the upper bound in the problem dossier are unchanged. Independent review and external novelty assessment are pending.

The variational constant C is the infimum of area of compact convex bodies containing a placement of each graph of a function f in the unit ball of H^1_0[0,1] with norm ||f'||_2. Placements allow horizontal translations, vertical affine addition, and the two reflections. The reduction from the prescribed-chord worm question is in [thin-limit-agent98.md](thin-limit-agent98.md).

## 1. Normalization and finite placement polytopes

Fix a prospective lower-bound target A_* > 1/4, with M=2 A_* and D=4 A_*-1. Suppose a universal compact convex body K has area A < A_*. Let W be its horizontal width and H_K its largest vertical slice width. The centered unit-energy tent has vertices (0,0),(1/2,1/2),(1,0); even after the allowed placement its hull has a vertical segment of length 1/2. Hence H_K >= 1/2. The slice-width function is nonnegative concave, so A >= W H_K/2 by integration of the triangle below it through its maximum. Consequently W <= 4A < 4 A_*. All unit-length graph starts differ by at most W-1 < D.

Anchor one particular admissible symmetric positive PL graph P with endpoints (0,0),(1,0) by an inverse allowed placement. The body then contains its horizontal base segment. The triangles from that segment to a highest and a lowest point have disjoint interiors and total area equal to half the ordinary vertical span. Thus this span is <=2A<M. Translate vertically so the minimum ordinate is zero. The anchored graph now has its original shape plus a common vertical offset. This gauge is different from the tilted strip used in the earlier rounding proof.

For a fixed finite set of graph orientations, list every knot as p=(i,t_p,f_p), with graph index i. Its placed coordinates are

    x_p = t_p+s_i,
    y_p = f_p+(1-t_p)e_i0+t_p e_i1.

The anchor has s_0=0 and e_00=e_01=u. Its allowed u is [0,M-max P], since P>=0 and its endpoints vanish. All other endpoint pairs lie in independent bounded polygons

    E_i = {(e0,e1): 0 <= f_p+(1-t_p)e0+t_p e1 <= M at every knot p of i}.

Because each graph is PL, these inequalities hold between knots as well. The graph endpoints give 0<=e0,e1<=M. The finite family used below has unit energy checked in exact rational arithmetic; for any unit-energy H^1_0 function, |f(v)-f(u)| <= sqrt((v-u)(1-v+u)) <= 1/2 (subtract the mean from the interval-indicator in the derivative inner product). Thus E_i is nonempty for the present M=73/100, and the anchor interval is nonempty. The product E of these independent endpoint sets does not depend on the shifts.

At a branch of the translation search, restrict a_i<=s_i<=b_i, including a_0=b_0=0. Impose |s_i-s_j|<=D. Write S for this compact shift polytope. If S is empty the branch is excluded. Otherwise every actual placement in the branch satisfies

    W >= W_min = 1+max(0,max_i a_i-min_i b_i),
    H_K <= M/W_min = H.

These are deliberately relaxations, so an impossibility certificate for S times E proves an impossibility for a universal body below A_*.

## 2. A path-area inequality valid through horizontal order changes

For a polygonal path P of contained points put

    I(P) = sum_(p->q in P) (x_q-x_p)(y_p+y_q)/2,
    B(P) = sum_(p->q in P) max(0,x_p-x_q).

Let R be any other polygonal path with the same initial and terminal points, not necessarily monotone in actual x. Then

    I(P)-I(R) <= A + H_K (B(P)+B(R)).                (1)

Proof. Convexity ensures every path segment lies in K. For a.e. horizontal coordinate x, let n_P^+(x),n_P^-(x) count forward and backward crossings of P, and similarly for R. The signed crossing count of each equals the oriented indicator sigma(x) of the interval between the common endpoints, by telescoping the endpoint indicators. In particular sigma<=1 even when the endpoint order reverses. With U(x),L(x) the top and bottom slice ordinates, the integrand of I(P)-I(R) is bounded above by

    U(x)(n_P^+ + n_R^-)-L(x)(n_P^-+n_R^+)
      = (U(x)-L(x))(sigma+n_P^-+n_R^-).

The common crossing count on the right is nonnegative. Integration, sigma<=1, U-L<=H_K, and integral n_P^-=B(P) establish (1). Vertical segments contribute zero. This argument also allows self-intersections and requires neither a fixed horizontal order nor an area determinant of a presumed simple polygon.

In particular, for two probability distributions alpha,beta on finite simple paths having the same two endpoints, define

    F(s,e) = sum_P alpha_P I(P) - sum_R beta_R I(R)
             - H (sum_P alpha_P B(P)+sum_R beta_R B(R)).

Then A >= F(s,e) for any actual placement in the branch. Rational nonnegative path masses, independently normalized to total one, suffice.

## 3. Exact corner certificate, no global rounding penalty

For fixed e, every edge integral is affine in the shift vector s, whereas its backward length max(0,-dx) is convex in s. Therefore F(s,e) is concave in s. Its minimum over S is attained at a vertex. For fixed s the expression is affine in the endpoint variables e, and the independent endpoint polygons can be minimized separately. Thus

    L(alpha,beta) = min_(c in V(S)) [
      k(c) + sum_i min_(v in V(E_i)) (a_i(c) v_0 + b_i(c) v_1)
    ]                                                       (2)

is a rigorous area lower bound on this branch, where k,a_i,b_i are obtained by expanding F(c,e). For the anchor use the two endpoints of its one-dimensional interval in the pair representation. The exact path/backtracking value, not a secant majorant, is used at every corner. This is stronger than treating the path integrals as ordinary midpoint-rounding estimates. No uncertain x-order assumptions or numerical LP optimality are needed for checking (2).

The following explicit finite corner list contains V(S). Include all feasible original box corners. For every number

    ell in {a_i,b_i,a_i-D,b_i-D: all i},

with ell<=0<=ell+D, intersect the original box with [ell,ell+D] in every coordinate and include its corners, omitting empty clipped boxes. Every listed point is feasible in S. To prove coverage, at any vertex with all pairwise difference constraints inactive, each nonanchor coordinate must be at its own box bound. Otherwise the diameter equals D (the case D=0 is trivial). All active difference constraints join coordinates at the shared minimum ell to coordinates at ell+D; every other coordinate must be at a box bound or can be perturbed independently. At least one extremal coordinate must be at a box bound, including the fixed anchor, since otherwise all extremal coordinates can be translated together a sufficiently small distance while preserving active differences and all other slack constraints. Hence ell is in the displayed finite list. Every coordinate of this vertex is either a box bound or ell or ell+D, so it is a corner of the corresponding clipped box. This also proves coverage if the box or S is lower dimensional.

Endpoint polygon vertices are obtained by intersecting all pairs of independent active boundary lines and retaining the feasible intersections; bounded nonempty polygons, even degenerate ones, have their extreme points among these intersections. All calculations in (2) are rational.

If L(alpha,beta)>=A_*, the branch cannot arise from the hypothetical universal K of area below A_*.

## 4. Finding the path weights by one LP

Choose a subset of knots, order them by midpoint-shifted horizontal coordinate (break ties by index), and use the DAG of forward edges between them. The initial and terminal vertices are the first and last. Two unit flows on this acyclic network represent two distributions on monotone-in-this-order paths by ordinary flow decomposition. Let p_e,q_e be their edge masses. For each shift corner c, write d_e(c) for the actual signed horizontal edge length. The weighted expression is

    F(c,e) = sum_edges [
       (p_e-q_e) d_e(c)(y_p+y_q)/2
       - H(p_e+q_e) max(0,-d_e(c))
    ].

For each corner c and each graph i introduce an auxiliary lower bound m_ci on its affine endpoint contribution; impose m_ci <= that contribution at every vertex of E_i. Require z <= the constant part of F(c,e) plus sum_i m_ci, for every corner. Maximizing z under these linear constraints and the two unit flow equations is a finite rational LP (quadratic many edges in the selected vertex count, and finitely many corner/endpoint rows). This produces the best certificate within these two chosen DAG flow families. One may use a subset of corners or edges to propose weights, but the checker always uses all true shift corners and all endpoint polygon vertices. The floating solver is only a proposal engine. It decomposes its flows into paths, rounds the path masses to positive integers, then the exact checker renormalizes and verifies (2). Inherited paths can be used after further splitting even if their actual order changes.

## 5. Convergence and exactness of finite-family relaxation

For a finite family with V>=2 vertices let r be the largest shift-interval half-width and m the vector of their midpoints. Define h(s,e) as the area of the convex hull of all placed knots, and h_* = min_(s in S,e in E) h(s,e). The maximum difference of two hull areas at identical e and shifts differing by at most r in every coordinate is at most 2rM: each hull is contained in the other's horizontal Minkowski expansion by [-r,r], whose added area equals 2r times vertical projection length <=2rM (horizontal slices).

At fixed midpoint m, the common-first/last ordered DAG contains upper and lower hull boundary paths, including any needed vertical extreme edges; index tie-breaking can order the extreme vertical edges from the first or to the last. Thus h(m,e) is exactly the maximum of I(P)-I(R) over the two ordered paths. All backward penalties vanish there. Minimizing this maximum of finitely many affine forms over the compact polytope E is an LP. By finite LP duality there are probability distributions on the two paths such that min_e F(m,e)=min_e h(m,e), using the marginals of a distribution over pairs. Rational m and E admit rational optimal path weights.

For each edge of these paths, changing from m to an actual s changes dx by at most 2r, hence changes I by at most 2rM and adds backward penalty at most 2rH<=2rM. Each path has at most V-1 edges. Uniformly for all e in E and s in S,

    F(s,e) >= F(m,e) - 8rM(V-1).

The midpoint m need not be feasible in S, but for any feasible s its hull area differs by at most 2rM. Combining these estimates proves, for either penalty height H<=M used above or the larger penalty M, that

    L_opt >= h_* - (8(V-1)+2)rM.

For the M-penalty version, applying (1) with the actual hull (whose slice widths are at most M) also gives L_opt<=h_*. Thus this version converges uniformly from below to h_*. For the smaller H=M/W_min, the same lower approximation holds, and its soundness for exclusion of the hypothetical universal body is unchanged. Do not assume it bounds arbitrary relaxed hulls from below: those hulls may have vertical slices larger than H. The smaller-penalty certificate can only be stronger for the exclusion problem.

This yields finite exact bisection certification whenever a fixed finite family has minimum hull area strictly above A_* on every orientation assignment and feasible shift vector. The proof is quantitative and independent of success of a particular numerical branching heuristic. It does not imply any fixed small finite family already determines C.

## 6. Related exact joint product lift

Another useful formulation of the same shift geometry is the convex hull of (s,e,q), with q=s e^T, over S times E. It is represented exactly by nonnegative weights lambda_c summing to one on the above corner list and conditional endpoint vectors u_c in lambda_c E:

    s=sum_c lambda_c c, e=sum_c u_c, q=sum_c c u_c^T.

Indeed decompose any s into corners while using the same e, then use convexity; conversely each nonzero lambda_c defines the actual endpoint vector u_c/lambda_c in E. At zero weight, boundedness gives u_c=0. This can strengthen ordinary separate McCormick product relaxations. The path-flow LP of Section 4 instead exploits exact backtracking at corners directly.

## 7. Reproducible exact local results

The [graph pool](../sims/lifted_lower98/graph_pool.py) contains 83 distinct orientation orbits, with all energies checked, including the anchored PL parabola sampled at multiples of 1/24, the unit zigzag and the centered tent. [flow98.py](../sims/lifted_lower98/flow98.py) implements (2) and the optional SciPy flow LP. [shift_corners98.py](../sims/lifted_lower98/shift_corners98.py) implements the finite vertex-covering list. From the problem directory:

    python sims/lifted_lower98/flow_examples98.py

The committed literal path-mass [fixture](../sims/lifted_lower98/flow_examples98.json) is replayed with the Python standard library alone. Optional --generate uses NumPy/SciPy to regenerate proposals, whose exact rational bounds may differ. The exact local run on 10 December 2026 produced

    PASS 1 vertices 51 corners 32
      205231155122976389/559999999440000000 = 0.3664842059432278...
    PASS 2 vertices 51 corners 32
      877718547184382179/2400000000000000000 = 0.3657160613268259...

Both boxes contain the anchor and five further fixed oriented graph placements, with explicitly listed rational start intervals in the replay script. These bounds exceed the target 73/200, certifying exclusion of those continuous shift boxes. They do not prove that the entire orientation/shift search closes. The numerical adversarial graph oracle and the midpoint comparison subroutine in the same code directory are search support, not premises of these two exact certificates.

A remaining objective is to close a complete exhaustive tree at an improved unrestricted target, using the cheap tilted-rounding test on easy boxes and weighted-flow certificates on hard boxes. A global bound must be stated only after independently reconstructing and replaying all branches. No original-solution count increment follows from this partial theorem.
