# Tangent transfer settles the smooth-convex-translate lower-bound conjecture

Agent57, 2026-12-05. Author-level complete proof of the conjectural remark following Lemma 27 in Cardinal–Yuditsky, *Compact Representation of Semilinear and Terrain-like Graphs*, ESA 2025, DOI 10.4230/LIPIcs.ESA.2025.67, full version §6 (https://arxiv.org/html/2507.00252v1#S6). The authors explicitly suggest that their unit-disk lower bound should extend to translates of any smooth strictly convex body. The result below removes strict convexity, applies in every dimension at least two, gives a fractional lower bound even for co-bipartite graphs, and yields an upper bound within one logarithm in the plane. Priority and two independent nonauthor reviews remain pending; this is not yet a verified count.

## Definitions and result

A convex body is a compact convex set with nonempty interior. It is smooth if it has exactly one supporting unit normal at each boundary point (in particular, a body with C^1 boundary is smooth). Fix such a body P in R^d, d>=2. For every sufficiently large n there are n distinct translates of P whose intersection graph has fractional biclique-cover cost Omega(n^(4/3)). The constant can be absolute; the placements depend on P. For infinitely many n the graph can additionally be co-bipartite (its vertices partition into two cliques). All cross intersections can be made strict interior intersections, and all cross nonedges have positive separation.

In the plane, every intersection graph of n translates of any fixed convex body P, smooth or not, has an integral biclique **edge partition** of size O_P(n^(4/3) log(n+1)). This upper bound uses the separate wiring theorem in [weak-capped-biclique-cover](../../weak-capped-biclique-cover/im-results/wiring-cutting-agent57.md), exact manuscript blob 964e82044a521a2384819f12b7fa48b75ea8935d. The lower-bound proof below is self-contained and does not depend on that theorem.

For fractional covers, attach a nonnegative coefficient lambda_B to each biclique B so that the sum of coefficients on each edge is at least one; cost is sum_B lambda_B |V(B)|. If graph H is obtained from G by partitioning vertices into two sets and retaining only cross edges, any biclique (A,B) in G splits into the two cross bicliques (A intersect X,B intersect Y), (A intersect Y,B intersect X). Their total membership cost is at most |A|+|B|; retain the same coefficient for each. Thus the fractional cover lower bound for H transfers to G.

## 1. Explicit finite halfplane lower bound

Let q>=2 be an integer. In the plane take the 2q^3 points (x,y) with 1<=x<=q, 1<=y<=2q^2 integral, and q^3 lines y=ax+b with 1<=a<=q, 1<=b<=q^2 integral. Use the closed lower halfplane of each line for the bipartite graph. Each of the q^3 lines contains exactly q of the chosen points, giving q^4 equality edges.

In any biclique with point set X and halfplane set H, all points of X lie below all bounding lines of H. Any equality point is on their lower envelope. A fixed line is on this envelope over an interval, possibly a point or empty. It can meet another envelope line only at an endpoint of its active interval: for distinct affine lines, equality is at most once and the sign changes there unless they are parallel (then never equal). Consequently there are at most two equality points with equality degree>=2 on any chosen line. Charge each degree-one equality edge to its point and each other equality edge to its line. This bounds the number of equality edges of the biclique by |X|+2|H|<=2(|X|+|H|). The uniform dual weight 1/2 on all q^4 equality edges and zero elsewhere is therefore feasible for fractional covers, with total q^4/2. Every cover costs at least that much, by summing the edge coverage inequalities against these weights.

Move every line vertically upward by 1/2. Membership of the integral lattice points is unchanged and now all point/line tests are strict. One may apply any invertible affine map to the entire finite arrangement without changing the incidence graph. In particular rescale the vertical coordinate by an arbitrarily small positive factor gamma to make all positive slopes gamma a arbitrarily close to zero. This also makes their outward unit normals arbitrarily close to the upward vertical direction. The fractional lower bound is the weighted halfplane mechanism already present in Cardinal–Yuditsky Lemma 26 (credited to Erickson there); the new step is the uniform transfer to arbitrary smooth bodies.

## 2. Difference body and a strict tangent lemma

Let Q=P-P. It is centrally symmetric, compact, convex, and contains an open ball of radius rho>0 centered at 0. For any translation centers x,y, the translates x+P and y+P intersect iff x-y belongs to Q. Interior membership in Q implies the interiors of the translates intersect, since int(P-P)=int P-int P. Here is a direct proof of the last assertion: fix p0 in int P. For z in int Q and sufficiently small t>0, z/(1-t) belongs to Q, say a-b. Then z is the difference of (1-t)a+tp0 and (1-t)b+tp0, both interior points. Exterior membership gives disjoint compact translates with positive separation.

Write h_Q(u)=max_{z in Q} u dot z for the support function. If P is smooth then Q is smooth. Indeed at any z=a-b on the boundary of Q, a,b in P, any supporting unit normal u satisfies
    u dot a - u dot b = h_Q(u)=h_P(u)+h_P(-u).
Both summands must be individually maximal, so a is a support point of P in direction u, b in direction -u. They are boundary points. Any other supporting unit normal v at z similarly supports P at the same a. Smoothness of P implies v=u.

Strict tangent lemma. Suppose z in boundary Q has unique supporting unit normal u and v is any vector. If u dot v>0 then z+t v is outside Q for every t>0. If u dot v<0 then z+t v is in int Q for every sufficiently small t>0.

The first assertion follows from the supporting inequality. For the second, otherwise there is a sequence t_j>0 tending to zero with z+t_j v outside int Q. By separation of an exterior-or-boundary point from the interior of a closed convex body, choose a unit vector w_j such that
    w_j dot (z+t_j v)>=h_Q(w_j)>=w_j dot z.
It follows that w_j dot v>=0. A subsequence converges to a unit vector w. The support function is continuous (indeed Lipschitz on the unit sphere, since Q is bounded). Passing to the limit yields w dot z=h_Q(w), so w=u by uniqueness. But then u dot v>=0, a contradiction. This proves the lemma with no curvature assumption or rate of differentiability.

## 3. Exact realization of the strict halfplane graph

Embed the two-dimensional finite arrangement in a two-dimensional linear plane of R^d. Represent each shifted halfplane by u_i dot p < b_i, where u_i is its outward unit normal, b_i is a scalar, and all point tests avoid equality. For each i choose any support point z_i of Q in direction u_i. Because Q is smooth, its unique normal at z_i is u_i.

For epsilon>0 take translation centers
    x_p = epsilon p,
    y_i = -z_i + epsilon b_i u_i.
Then
    x_p-y_i = z_i + epsilon (p-b_i u_i).
The scalar product of the perturbation vector with u_i has exactly the sign of the original strict test. By the strict tangent lemma, for all sufficiently small epsilon the difference is in int Q precisely on incidence edges, and outside Q on nonedges. Since there are only finitely many pairs, choose one epsilon simultaneously for all. The point centers are distinct. Halfplanes with different normal directions have different chosen support points by smoothness; for sufficiently small epsilon their centers remain distinct. Distinct parallel halfplanes have different b_i; if their chosen support points happen to coincide, their centers still differ for every positive epsilon. The two sets of centers are disjoint for small epsilon, since every boundary point of Q has norm at least rho and all x_p tend to zero. Hence the realized cross graph is exactly the original halfplane graph, with strict intersections/separations as claimed.

The construction can also ensure both center groups are cliques. Take a maximum-norm point z_* of Q, of norm R>0, and let u_*=z_*/R. Cauchy–Schwarz shows u_* uniquely exposes z_*: for any z in Q, u_* dot z<=||z||<=R, and equality forces z=z_*. For normals approaching u_*, every choice of support point approaches z_*; otherwise compactness supplies a limit support point in direction u_* different from z_*, contradicting uniqueness. Thus choose a cone of directions about u_* such that all support points with these normals lie within rho/4 of z_*.

Use a 2-plane spanned by u_* and a perpendicular unit vector, and put the rescaled lattice from §1 in this plane with upward direction u_*. Choose the vertical rescaling gamma sufficiently small (depending on q) that every halfplane normal lies in the cone just described. All chosen z_i are then pairwise at distance at most rho/2. On decreasing epsilon further, all y_i are pairwise at distance less than rho, as are all x_p. Thus both groups have all pairwise differences in int Q. Their translates form cliques, while their cross graph is unchanged. For n=3q^3 vertices the fractional cover cost is at least q^4/2, by the cross-edge reduction and §1. For arbitrary sufficiently large n take q=floor((n/3)^(1/3)) and pad with far-apart disjoint translates. The resulting lower bound remains Omega(n^(4/3)).

This proves the proposed lower bound for every smooth strictly convex body, and indeed every smooth convex body, without needing positive curvature, analytic boundary, or a semialgebraic description.

## 4. Planar upper bound for any fixed convex body

Use the wiring-partition theorem in the linked companion manuscript. Its matrix hypothesis is that for ordered rows i<j and columns k<l, two positive entries (i,k),(j,l) imply at least one of (i,l),(j,k) positive. It gives a biclique edge partition of cost O(((ab)^(2/3)+a+b) log(a+b+1)) for an a-by-b incidence matrix.

In R^2 fix Q=P-P and choose rho>0 such that the closed ball of radius rho about 0 lies in int Q. Partition the plane into half-open grid squares of side delta, with 2 sqrt(2) delta<rho/4. Assign each translate to the cell of its center. Pairs of centers in the same cell have their difference in int Q, so form a clique, partitionable by recursive balanced splitting with O(a log(a+1)) memberships in a cell of size a.

For distinct cells X,Y, consider the difference box Delta=closure(Y)-closure(X), of diameter 2 sqrt(2) delta<rho/4. If Delta misses Q there are no edges, and if Delta lies in Q the cross graph is complete. Otherwise Delta meets boundary Q: if it has a point in Q and one outside Q, the joining segment lies in Delta and meets the boundary. Choose z in Delta intersect boundary Q. Put u=z/||z|| and choose a unit vector e perpendicular to u; write vectors as t e+s u. Every w in Delta satisfies |t_w|<rho/4 and s_w>3rho/4, since z=(0,||z||) has norm at least rho. Over the interval |t|<rho/4 define
    f(t)=max {s: t e+s u belongs to Q}.
This is finite and concave by compactness and convexity; the lower end of the fiber is negative since the fiber contains the corresponding section of the radius-rho ball. Thus throughout Delta,
    w belongs to Q iff s_w<=f(t_w).

For centers x in X and y in Y the cross adjacency test becomes
    s_y <= s_x + f(t_y-t_x) = F_x(t_y).
Order the rows x_i by nonincreasing t_x and columns y_j by nondecreasing t_y (arbitrary tie orders). For i<j, h=t_{x_i}-t_{x_j}>=0. The difference
    F_{x_j}(t)-F_{x_i}(t)
      = s_{x_j}-s_{x_i} + f(t-t_{x_i}+h)-f(t-t_{x_i})
is nonincreasing in t wherever both arguments belong to the relevant interval. Indeed for any a<b and h>0, concavity on [a,b+h] gives f(a+h)+f(b)>=f(a)+f(b+h): apply the two secant-chord inequalities at a+h and b, whose positions are complementary fractions of the enclosing interval. For h=0 the difference is constant. All test arguments here lie in the stated fiber interval because y-x is in Delta.

If the ordered forbidden matrix pattern existed, at earlier column k the row-i threshold would be above or equal to s_y and row-j threshold strictly below s_y, while at later l the reverse would hold. Then F_{x_j}-F_{x_i} would increase from negative to positive, impossible. The wiring theorem applies even with equal coordinates and closed boundary tests. Each cell pair thus has a cross-edge partition of size O(((ab)^(2/3)+a+b) log(a+b+1)), with a=|X|, b=|Y|.

Since Q is bounded and delta fixed, each grid cell can interact with only O_P(1) other grid cell offsets whose difference boxes meet Q. Sum a+b over interacting occupied pairs to obtain O_P(n). The sum of (a+b)^(4/3) is at most the (4/3)-power of that sum, and (ab)^(2/3)<=(a+b)^(4/3). All edges belong to exactly one cell or unordered cell pair. Adding all partitions gives O_P(n^(4/3) log(n+1)).

Thus the planar result gives the exponent 4/3 for every smooth convex body, up to a single logarithm. It also applies as an upper bound to arbitrary planar convex bodies, even with no bounded-complexity description of the boundary. The separate polytope-translate theorem gives a much sharper O_P(n log^2 n) for polygons, so the upper bound here is not claimed to be tight for nonsmooth bodies.

## Priority and scope

The explicit source is the sentence after Lemma 27 in arXiv:2507.00252v1, also present after the corresponding unit-disk lower bound in the ESA proceedings version. The original source already proves the disk instance by large-circle approximation and the point-halfplane lower. The strict tangent argument is the higher-generalization step; it needs only the uniqueness of support normals at the finitely many relevant points, not strict convexity. Standard separation and support-function facts are credited as such. A bounded targeted search found the conjectural remark and related pseudodisk, range-searching, and unit-disk literature, but no explicit general smooth-body solution. This is not a comprehensive novelty determination. The upper bound is a separate companion depending on the new weak-capped partition proof, whose priority and independent review are also pending. No new complete verified count is claimed.
