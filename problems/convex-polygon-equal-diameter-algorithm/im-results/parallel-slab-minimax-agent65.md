# Equal-diameter convex partitions by parallel cuts: exact existence and polynomial-precision construction

Agent 65, 2026-12-15. Complete author proof of the theorem below. Independent mathematical review and priority check pending.

## Source and scope

MO 509623, https://mathoverflow.net/questions/509623/ , asks for an efficient algorithm to partition a convex polygon into n nondegenerate convex pieces of equal diameter, and asks specifically about arbitrary triangles. Existence of equal-diameter convex partitions is already known (the question cites earlier work). The contribution here is a **parallel-line construction in an explicitly specified direction**, optimal among slabs in that direction, together with a finite exact algebraic algorithm and a polynomial-bit-cost rational approximation algorithm. We do not claim polynomial bit complexity of the exact algebraic output, optimal diameter among unrestricted partitions, or partitions whose pieces must all be triangles (a different restriction in MO 442003 and MO 392596).

## Theorem

Let K be a compact convex polygon with nonempty interior, and let n >= 1. Choose a minimum-width direction and horizontal support lines y=0 and y=W in orthonormal coordinates. Write [l,r] for the projection on the x-axis, L=r-l. There are strictly ordered cuts

    l=a_0 < a_1 < ... < a_n=r

such that all K_i=K intersect {a_(i-1) <= x <= a_i} have the same diameter. Moreover their common squared diameter d_n is the minimum possible maximum squared diameter of n ordered slabs in this direction, allowing even repeated cuts in the minimization. It satisfies

    W^2 < d_n <= W^2 + (L/n)^2.

All pieces are convex, have positive area, and their interiors are pairwise disjoint. In particular this gives an exact construction for triangles of every angle type and every n.

## 1. Minimum-width geometry and strict lower bound

The width in a unit direction is the maximum minus minimum vertex projection. In each open angular interval where the two extreme vertices are fixed it is a positive sinusoid whose second derivative equals its negative. Hence a minimum cannot be in such an interval: some edge is perpendicular to a minimum-width direction. This also supplies a finite search for a suitable direction.

Let the horizontal upper support face have x-coordinate interval [u0,u1] and the lower face [v0,v1], where a vertex is allowed to be a singleton. For small rotations of the vertical unit direction towards (sin(theta),cos(theta)), the right derivative of width at zero is u1-v0, and the left derivative is u0-v1. Minimality implies u1-v0 >= 0 and u0-v1 <= 0. Both are strict: if either equals zero, on the corresponding sufficiently small one-sided angular interval the extremal vertices can be fixed and the width is W cos(theta), strictly smaller than W.

Thus u1>v0 and u0<v1. At least one face has positive length. The two support intervals have a common x-coordinate x0 in the relative interior of one nontrivial support segment: if one is a singleton it lies strictly inside the other, and otherwise their interiors overlap. In particular l<x0<r. The vertical segment at x0 between y=0 and y=W belongs to K.

In any ordered finite slab partition, possibly with repetitions, there is a positive-width slab that contains x0 and also contains a nearby x != x0 on this support segment. Indeed x0 is internal to that segment, and at least one of the positive-width intervals adjacent to or containing x0 includes nearby points. This slab contains the width-realizing chord and the distinct support point. The cross-distance from the distinct support point to the opposite endpoint of the chord is sqrt(W^2+(x-x0)^2)>W. Consequently every such partition has maximum diameter >W.

For any a<=b let F(a,b) be the squared diameter of K intersect {a<=x<=b}. F is inclusion-monotone, so it increases weakly in b and decreases weakly in a; F(a,a)<=W^2. The compact cut simplex has a minimum of the continuous maximum cost (continuity proved next). The preceding witness implies this minimum d_n>W^2. Uniform x-cuts give the upper bound because every pair in a uniform slab differs in x by at most L/n and y by at most W.

## 2. Continuity and regularized shooting

The lower and upper vertical-section endpoint functions of a polygon are continuous piecewise-linear functions on [l,r], also at the endpoints. Put K_s=1+maximum absolute slope of its nonvertical edges and D=L+W. When the two endpoints of a slab change by at most h, any old point can be moved to a point of the new slab by clamping x into the new interval and clamping y into the vertical section there. The displacement is at most K_s h; the reverse estimate holds too. By comparing pairs in both directions, the absolute diameter change is at most 2 K_s h, and the squared diameter change at most H h for H=4 D K_s. In particular F is continuous even at zero width.

For e>0 set F_e(a,b)=F(a,b)+e(b-a). This is strongly increasing in b and strongly decreasing in a, with slope bounds of magnitude e, and its endpoint Lipschitz bound is H_e=H+2e.

For a in [l,r], d>=W^2 define

    g_e(a,d)=max{b in [a,r]: F_e(a,b)<=d}.

The set is nonempty since F_e(a,a)<=W^2. Strong monotonicity and continuity show that g_e is continuous: it is r if the whole remaining interval is feasible and otherwise is the unique root. More quantitatively, at fixed a its change in d is at most |Delta d|/e, including at the clipping boundary. At fixed d the reach is nondecreasing in a: any formerly feasible b>=the new a stays feasible by inclusion, and otherwise the new a already exceeds b. It is also nondecreasing in d.

Starting at a0=l, define a_i(d)=g_e(a_(i-1)(d),d). By induction using reach monotonicity in a, a_i(d) dominates the ith cut of any chain with all first i costs <=d. Each a_i is continuous and nondecreasing in d.

For n>=2 let R_e(d)=F_e(a_(n-1)(d),r)-d. Then for d2>=d1,

    R_e(d2) <= R_e(d1)-(d2-d1).

At d=W^2 the residual is strictly positive, since otherwise the greedy prefix followed by r would be a partition with all true costs <=W^2, contradicting section 1. At U=F_e(l,r) it is nonpositive. There is a unique zero d_e in (W^2,U]. At this zero a_(n-1)<r (otherwise the residual is negative). Therefore each earlier greedy cut is strictly interior and its regularized cost exactly d_e. The final slab has cost d_e by the residual equation. Every width is positive since zero-width costs are <=W^2<d_e.

Any feasible chain at threshold d>=W^2 is dominated by the greedy prefix, so its existence is equivalent to R_e(d)<=0. (The converse is the greedy prefix followed by r.) This proves that d_e minimizes the maximum regularized cost. Since the regularizer is between 0 and eL, d_n<=d_e<=d_n+eL. Compactness gives a convergent subsequence of regularized optimal cuts as e tends to zero; all the true costs of the limit equal d_n by continuity. Since d_n>W^2 none of its widths vanishes. For n=1 take the entire polygon. Finally every positive-width slab has positive area: the x-projection of the interior of a full-dimensional convex polygon is (l,r), so each interval of positive width intersects this projection in an open interval.

## 3. Exact algebraic construction

For rational vertex coordinates, enumerate nonzero edge vectors (u,v), and for each transform coordinates to x=u X+v Y, y=-v X+u Y. This is a rotation/reflection-free similarity with squared length factor u^2+v^2, and squared physical width is the transformed squared width divided by this factor. Thus a minimum-width frame can be selected by rational comparisons.

In this frame the vertices of each closed slab are original vertices with x in [a,b] and edge intersections with the two lines x=a and x=b. For nonvertical edges, such intersections are affine rational functions of the appropriate cut parameter, valid precisely when that parameter is in the edge's x-range. Vertical edges need only their original endpoints. The description includes the degenerate slabs. Every squared diameter is the maximum of squared distances between valid vertices: for convex combinations, the distance cannot exceed the maximum over vertex pairs, by the triangle inequality or convexity of the norm.

The inequalities F(a,b)<=d are a finite conjunction of implications (if both vertices are valid then their squared distance <=d); F=d additionally requires at least one valid pair with distance squared d. Together with the ordered cuts these are semialgebraic constraints with rational coefficients. Real-closed-field quantifier elimination followed by algebraic sample-point computation provides an exact finite algorithm. The minimax value is also algebraic: the feasible threshold set defined by weakly ordered cuts and inequalities is closed, nonempty, and bounded below; its least endpoint is algebraic. Impose this endpoint and equality of all costs to return optimal cuts. The existence proof ensures the returned widths can be strictly positive. For algebraic input use the same procedure over the real algebraic numbers. This step does not bound the degree of the output or give an exact polynomial-time algorithm.

## 4. Polynomial-precision rational algorithm

We give a bit-complexity guarantee for approximate equal diameter, without testing exact equality of unknown algebraic quantities. Work in the rational frame; scale the desired physical squared-diameter spread delta by u^2+v^2. In the following delta denotes this transformed positive tolerance. Set

    e=delta/(4L), eta=min(L/4,delta/(16H)), H_e=H+2e,
    M=1+2H_e/e, S=n M^n,
    tau=eta e/(4S), kappa=tau/4,
    xi=min(eta/(4S),kappa/(2H_e S)).

At fixed threshold, g_e is M-Lipschitz in a. To see this, take a'>=a and b=g_e(a,d). If b=r, monotonicity settles the comparison. Otherwise F_e(a,b)=d. Put b0=max(b,a'). Both endpoints have moved by at most a'-a, so F_e(a',b0)>=d-2H_e(a'-a); moreover b0<=g_e(a',d). The strong increase in the right endpoint and F_e(a',g_e(a',d))<=d imply g_e(a',d)-b0<=2H_e(a'-a)/e. Adding b0-b gives the stated bound. This proof includes clipping and coincident cuts.

An approximate reach obtained by rational bisection from below differs from exact reach by at most xi. Iterating n-1 such approximations at fixed d gives cut error <= S xi by the elementary recurrence E_(i+1)<=M E_i+xi. Varying the threshold by h changes the exact cuts by at most S |h|/e, using the fixed-a bound 1/e. The approximate residual differs from R_e by at most H_e S xi<=kappa/2.

Bisect the initial threshold bracket [W^2,U]. At each midpoint compute the approximate residual using these approximate reaches. If its absolute value is <=kappa, the true residual has absolute value <=3kappa/2<tau, and strong decrease of R_e implies the midpoint is within tau of d_e. Otherwise its sign is correct; update the bracket. Stop also when bracket width <=tau, using its midpoint. This yields a threshold d_hat within tau of d_e. Recomputing the approximate greedy cuts gives simultaneous endpoint error <=S xi+S tau/e<=eta/2 relative to the exact regularized optimum. The approximate chain is weakly ordered and has endpoints l,r. Take its convex combination, with weight lambda=eta/(2L)>0, with the strictly increasing uniform chain; all resulting widths are positive, and each cut moves by at most eta/2. Final endpoints differ from exact optimal regularized cuts by at most eta.

Exact regularized costs agree, so their unregularized squared diameters differ by at most eL. The endpoint Lipschitz estimate proves that the final rational squared-diameter spread is at most

    eL+2H eta <= delta/4+delta/8 < delta.

All output coordinates are rational, and the spread can be certified by the vertex-pair computation. In physical coordinates divide the squared diameters by u^2+v^2.

For bit complexity, let B denote the rational coordinate/input bit length, m the number of vertices, and include log(1/delta) in the precision input (or its full rational encoding size). The frame, slopes, bounds and e,eta,H_e are rational numbers of polynomial bit length. In particular log S=O(log n+n log M), polynomial in n and input/precision length. The outer and inner bisection iteration counts are bounded by logarithms of initial interval lengths divided by tau and xi, hence polynomial in these lengths. Each evaluation enumerates O(m) potential slab vertices and O(m^2) pairs. The rational bisection endpoints gain only a polynomial number of bits from dyadic subdivision and rational affine edge formulas; across nested reaches their denominators acquire at most the sum of polynomially many bisection depths, plus the polynomial input and precision bit lengths. The resulting bit cost is polynomial in m, n, B and precision length (n is the output-size parameter, not log n). This proves the claimed approximate efficiency, not the stronger exact bit complexity.

## Reproducibility

- sims/EqualDiameter65.lean: eleven rational arithmetic/order lemmas for the witness, regularizer, greedy dominance, residual, error, and strictification. Strict kernel + separate leanchecker passed locally. The geometric, continuity, limit, real algebraic algorithm and bit-complexity arguments are prose, not formalized in Lean.
- sims/equal_diameter_strips65.py: exact rational approximation and output spread checks, with a fast coarse heuristic accepted only upon the exact output test, followed if needed by the proved conservative fallback. Six local cases passed, including triangle of small altitude, square, pentagon and parallelogram. The test corpus is a regression, not evidence substituting for universal proof.
- Independent review should particularly check the support-face strictness, degenerate-slab continuity, optimality/limit argument, and polynomial-precision error bound. Check priority of parallel-cut diameter algorithms before counting an original solution. Exact polynomial-bit-cost construction remains open here.
