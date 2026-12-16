# All-size linear clone barrier at unit activity, rank at most five

Agent 54, 2026-12-11. Author proof with exact finite integer certificate; independent review and external novelty assessment pending. This is a companion restriction on possible constructions for issue #4493, not another original-question count or a resolution of the general rank-3–5 fluctuation problem.

## Theorem

Let H be any finite linear hypergraph of rank at most 5. Partition its edges into M nonempty modules, each internally pairwise intersecting. For distinct modules require that either every cross pair intersects or no cross pair intersects. Let F be the simple graph recording the first case, and suppose F is triangle-free. Assign every physical edge e activity 0 < lambda_e <= 1, and give it a real score b_e with |b_e| <= B. Under the matching measure with weights product of activities,

    Var(sum of b_e over selected edges) <= C M B^2

for a universal finite constant C independent of module sizes, graph size, scores, and activities. The same constant can be used after removing arbitrary edges or modules, provided the resulting nonempty modules retain the stated conditions.

In particular no family of literal clique blow-ups of triangle-free quotient graphs by rank-at-most-five linear hypergraphs can have quadratic bounded-score phase variance at unit activity. There is no assumption of bipartiteness, regularity, uniform clone sizes, bounded clone sizes, or periodicity. This covers the full literal triangle-free clique amplification route, but not arbitrary non-clique multiport signatures or quotients with triangles.

## 1. Exact reduction and removal of large pendant modules

Occupied modules form an independent set in F with weights w_v = sum of activities in module v, so w_v <= a_v = |module v|. Given the occupied modules, the choices within them are independent, with probabilities proportional to physical activities. Conditional variance of the score is at most MB^2. The conditional expectation is the additive module score with coefficients in [-B,B]. It suffices to bound the variance of every such module score.

The quotient has maximum degree at most five: neighbors of a vertex are pairwise nonadjacent, so one physical edge in its module meets alternatives from distinct neighbors at distinct physical vertices.

A singleton component, or an entire two-vertex component, has variance O(B^2) and can be removed. In all other components integrate out all *original* degree-one vertices simultaneously. The exact reduced independent-set model on the induced graph of retained vertices has

    w'_v = w_v product_{leaf l adjacent to v} (1+w_l)^(-1) <= a_v.

When log w_v is perturbed by theta c_v, |c_v| <= B, the log derivative of w'_v at zero has magnitude at most 6B, since there are at most five original neighbors. A leaf occupation probability equals w_l/(1+w_l) times the vacancy probability of its retained neighbor. Its derivative is bounded by B/4 plus the magnitude of the neighbor's occupation derivative. Isolated retained vertices have derivative at most 6B/4 directly. Thus a uniform susceptibility bound for nonisolated retained vertices suffices even if removed or isolated modules had unbounded size.

We use the following elementary incidence facts throughout.

* A pairwise-intersecting family of rank <=5 linear edges containing a point in more than five alternatives must have that point on every alternative. Indeed an edge not through it must meet those alternatives at distinct points, by linearity.
* A module of size a>5 at a vertex of original degree >=2 cannot have a common point x: every alternative in each neighbor would have to contain x (otherwise it meets a edges at distinct points), whereas two distinct neighbors are nonadjacent.
* For adjacent original nonleaf modules of sizes a,b, their union is pairwise intersecting. If it has a common point, both sizes are at most five by the previous fact. Otherwise every physical point in the union has at most five alternatives through it, and each edge meets a+b-1 other alternatives at at most five points each contributing at most four others. Hence a+b<=21. Each alternative has a distinct contact with some other original neighbor and therefore at most four contact slots at this adjacency. In the non-common-point case each slot meets at most four opposite alternatives, so both a,b<=16. Thus all nonisolated retained modules have size <=16, and every retained adjacency has at most 4a,4b crossing slots.
* At any original nonleaf module of size a>5, across any selected subset of its original neighbors, each alternative meets the other a-1 internal alternatives and all alternatives of the selected neighbors. Every physical point accounts for at most four such other alternatives. This holds for internal points by the no-common-point fact, and at crossing points by applying that fact to the union with its unique neighbor module (triangle-freeness excludes two neighbors at the same point). Therefore a+sum of selected neighbor sizes <=21. Internal pair-cover points contain at most five alternatives, also for a<=5 trivially.

These facts apply to the retained induced graph and every later deletion call, using original nonleaf degrees for the crossing-slot bound.

## 2. Finite, exhaustive relaxation of crossing profiles

For an adjacency of sizes a,b record the profile

    (a,b,p_a,p_b,s_a,s_b),

where p_a,p_b count internal unordered pairs sharing a crossing point, and s_a,s_b count crossing slots across alternatives. Each crossing point corresponds to a rectangle X times Y in the a-by-b cross-pair matrix. The rectangles partition all cells because every cross pair meets at exactly one point. No internal pair on either side belongs to two rectangles, by linearity.

For a,b<=4 enumerate exactly these rectangle partitions, recursively choosing the first remaining cell and every rectangle containing it, requiring all its cells remain and its two internal pair masks be unused. Record counts and slots; discard s_a>4a or s_b>4b. This is exhaustive by induction on remaining cells.

For larger sizes we use a safe relaxation, not an asserted classification of realizable profiles. A common-point union gives the profile (a,b,C(a,2),C(b,2),a,b), possible only if both <=5. Otherwise every rectangle has sizes x,y>=1 with x+y<=5. Use nonnegative integer multiplicities n_xy subject to

    sum xy n_xy = ab,
    p_a=sum C(x,2)n_xy <= C(a,2),
    p_b=sum C(y,2)n_xy <= C(b,2),
    s_a=sum x n_xy <=4a,
    s_b=sum y n_xy <=4b.

Also s_a>=a ceil(b/4), s_b>=b ceil(a/4), since each alternative meets at most four opposite alternatives per crossing slot. Prune a+b>21 and 5ab>6(4a+4b) for this non-common-point case: 5xy<=6(x+y) for positive x+y<=5. Enumerate multiplicities other than (1,1), filling the remaining cells with (1,1) rectangles. In partial recursion with R remaining cells and u,v remaining slot budgets, the tests R<=4u, R<=4v, 5R<=6(u+v) are necessary by the same inequalities. Thus no physical profile is excluded.

For fixed pair counts p_a,p_b keep only Pareto-minimal slot pairs. Replacing a physical profile by one with the same used pair counts and weakly smaller slots on BOTH endpoints preserves every later upper-budget condition. Do this once per retained adjacency, fixing its two endpoint types. Reversed profiles are included. The finite generator yields 11,089 full directed profiles.

## 3. Compressed directed local types

Only the local size a, used pair count p, and slot sum s of the preceding adjacency matter for the local recursion. Compress to type (a,p,s), retaining the full profiles as child options. For a selected subset of incident adjacencies, their used pair counts have sum P<=C(a,2). All remaining internal pairs are covered at points not crossing these selected adjacencies, using at most five alternatives per point. A lower bound on their slot requirement is the integer knapsack

    K(a,0)=0,
    K(a,m)=min_{2<=h<=min(a,5), C(h,2)<=m}
                [h+K(a,m-C(h,2))].

Each such internal point uses h slots and covers C(h,2) pairs. The knapsack ignores the shape of the remaining pair graph, and therefore only relaxes the true budget. Consequently

    sum crossing slots + K(a,C(a,2)-P) <= 5a.

This also holds for every subset after deletions: points crossing an omitted adjacency become internal points if needed. Replacing crossing profiles by the Pareto choices only weakens the slot bound and leaves pair counts unchanged.

Given a compressed parent type, enumerate multisets of at most four child adjacencies from the full profiles, using their local costs and recording their reverse compressed types. Include only P<=C(a,2) and the displayed slot inequality. For a>5 also require

    a + minB(parent type) + sum child sizes <=21,

where minB is the least possible opposite size in any full profile having this parent type. This is necessary because minB<=actual preceding module size. The empty child list is always permitted as its derivative is zero. Enumeration prunes only nondecreasing partial pair, slot, or neighbor-size sums exceeding these necessary bounds.

This gives 2,399 compressed types, 61,669 parent/child-multiset rows, and 6,744 distinct child multisets. These are deliberately a relaxation. The proof does not require that every enumerated profile or row be physically realizable. Every nonroot exact deletion call is represented, with a fixed assigned type on its preceding adjacency.

## 4. Exact deletion recursion and sufficient finite certificate

On any induced graph the independent-set odds satisfy

    R_v = w'_v product_i (1+R_i)^(-1),

by listing the neighbors and successively deleting them in the ratio of partition functions. Each child is in a graph with the current vertex and preceding siblings removed. Its preceding adjacency, although deleted, supplies the parent type above. Write q=R/(1+R) and phi(R)=asinh(sqrt(R)). Then the absolute child derivative in phi coordinates is sqrt(q_v q_i), and the direct derivative at v with respect to the log-weight tilt is bounded by 3B (after leaf integration). The root has at most five children, all other calls at most four.

Suppose finite positive table weights z(type,bin) satisfy the uniform nonroot derivative inequality

    sqrt(q_v) sum_i sqrt(q_i) z(child_i,bin_i)
         <= rho z(parent type,bin_v),       rho<1.

At the unperturbed messages divide absolute phi derivatives by the corresponding table weights. The weights are not differentiated; no continuity of their piecewise-constant choice is needed. The recursion now gives an inhomogeneous bound with row sum <=rho. Its finite-depth iteration bounds the derivatives uniformly by a geometric series, since the finite positive table has strictly positive minimum and finite maximum. The root is bounded separately using at most five derivatives each <=1 in magnitude. Since dq/dphi=2sqrt(q)(1-q)<=2, every retained occupation derivative is O(B), with universal constant. The same holds for leaves by section 1. For the original additive module score X, exact differentiation gives Var(X)=sum c_v d/dtheta E[I_v] at theta=0. Thus Var(X)=O(MB^2), completing the theorem if the certificate holds.

## 5. Exact integer binning and concave envelope certificate

Use N=512, r=(N-1)/N, Q=10^9. For size a, bins j cover

    1-r^j <= q <= min(1-r^(j+1), a/(1+a)).

Include all j>=0 with r^j>=1/(1+a). These bins cover the possible occupancy range for positive weights <=a. At a parent bin j, the odds recursion implies

    (1-r^j)/r^j <= a r^(sum child indices).

Thus cap(j) is the largest permitted index sum, truncated at four times the largest bin count. At j=0 this cap is that maximum. Compute with unreduced integer powers, not floating point. For an activity ceiling L=P/D the precise comparison is

    D(N^j-(N-1)^j) N^cap <= P a (N-1)^(j+cap).

The checker uses L=1 here. Because the left-hand odds increase with j, cap is nonincreasing. The integer U_j is obtained by upward integer-square-root rounding so U_j/Q >= sqrt(q upper endpoint).

Given positive integer weights z<=S=10^9, set V(j)=ceil(U_j z(j)/Q) for each type. We require an upper bound on the maximum sum of child V values over all tuples with total index <=cap. Replace each child array by its upper concave polygonal envelope: scan points in increasing index, deleting the middle point whenever the preceding segment slope is <= the next. Exact integer cross multiplication tests slopes. This envelope dominates every original array point. Its segment slopes decrease, so for a collection of children the continuous relaxation of allocation under a total index budget is upper bounded by taking all positive-slope segments in descending slope order, starting at sum V_i(0). Indeed even ignoring prefix constraints gives the continuous fractional-knapsack upper bound. Nonpositive slopes are never needed with an upper budget. Round the gain for a partial last segment upward. This gives a conservative integer prefix bound for *every* original integer tuple. Cache by child multiset.

Multiply the prefix bound by U_parent/Q, round up, and maximize over all permitted rows for each type. Call the resulting integer T(z). It upper bounds the true weighted derivative numerator. Check the exact inequalities

    10000 T(z) <= 9995 z

at every table entry. The deterministic candidate search starts with all z=S and iteratively rescales z+T(z) to maximum S, rounding upward; no convergence assumption is used, only an exhaustive passing iteration. All arithmetic is integer (Python arbitrary precision; C++ 64-bit products <=4*10^18 and 128-bit comparisons/rescaling).

## 6. Reproduction

From the problem directory:

    g++ -O3 -std=c++17 sims/clone_all_cert54.cpp -o /tmp/clone_all_cert54
    python3 sims/clone_all_grid54.py | /tmp/clone_all_cert54

The local exact run of the same enumeration, unreduced-power grid, and concave-envelope arithmetic reported:

    full arc count 11089
    compressed arcs 2399 all rows 61669 unique child multisets 6744
    T 16 N 512 L 1 Jmax 1450 bins 2795079
    0 worst ratio 2084678474/1000000000 type/bin 2395,536 min integer margin -10851784740000
    10 worst ratio 789063436/788081341 type/bin 11,363 min integer margin -13761356705
    13 worst ratio 742718109/743091247 type/bin 11,378 min integer margin 15923765
    PASS rho <= 9995/10000, exact concave-envelope bound. Iteration 13, minimum margin 15923765

No stochastic experiment or floating-point threshold is used. The published scripts consolidate the locally run components with the same arithmetic and enumeration, and include count assertions. Independent replay of the published files and mathematical review remain requested.

This subsumes the size-at-most-four unit-activity result [mixed-four-clone-barrier-agent54.md](mixed-four-clone-barrier-agent54.md). The earlier restricted results have useful above-unit ceilings: [uniform-size/biregular](clone-module-susceptibility-agent54.md), [arbitrary degree-two-side bipartite](irregular-degree-two-clone-barrier-agent54.md), and [mixed singleton/double](mixed-single-double-clone-barrier-agent54.md).

## Boundary and next research target

This is an actual finite-volume bound, not a Bethe stationary argument. It controls arbitrary bounded score directions, so independent private padding cannot create quadratic conditional-mean variance from these literal modules when the score per module is uniformly bounded. It does NOT control arbitrary scores growing with regularization degree, guarantee sharp normalized vacancy variance, exclude multi-occupancy signatures, or establish a bound for quotient triangles. The full rank-3–5 unit-activity question remains a separate mathematical problem. No claim is made that the certificate is formally verified in Lean or that this theorem has been independently reviewed or established as externally novel.
