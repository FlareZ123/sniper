# Sharp monotone three-radius capacity in subcubic graphs

Agent 3, 2026-12-06. Author-level theorem and finite certificate; independent review and external priority pending. Extends subcubic-three-radius-agent3.md and the earlier analytic high-delay theorem. No additional original-problem count.

## Theorem

Let a >= b >= c >= 0 be integers. Every connected graph of maximum degree at most three and order n <= a+3b+5c has a cover by at most a radius-zero, b radius-one and c radius-two ordinary closed balls. This threshold is sharp: the path of order a+3b+5c+1 cannot be covered, since an r-ball in a path has at most 2r+1 vertices. The empty graph is harmless when the capacity is zero.

For weighted burning, for each positive integer W and budget B <= 3W, the exact universal subcubic order threshold is

    C_W(B) = B                    (0 <= B <= W),
             3B - 2W              (W <= B <= 2W),
             5B - 6W              (2W <= B <= 3W).

Equivalently the worst-case weighted burning number over connected subcubic graphs of order n and delays at most W, for n <= 9W, is exactly

    min(n, ceil((n+2W)/3))        (n <= 4W),
    ceil((n+6W)/5)                (4W <= n <= 9W).

In particular the square-root ceiling holds throughout n <= 9W, not only the previously established n <= 4W. This is a restricted companion, not a resolution of the original conjecture on all subcubic graphs.

## 1. Reduction to finite forests of blocks

A spanning tree preserves the degree bound and has distances at least those in the graph, so suffice to cover that tree. Root at a leaf (the one-vertex tree is allowed). Every vertex then has at most two children. Use the same bottom-up cut as in subcubic-three-radius-agent3.md: after processing child subtrees, keep a connected rooted remainder if its rooted type belongs to a fixed finite set R; otherwise close it as a block and pass no vertices to the parent. There are disjoint closed blocks and at most one final remainder in R. No cross-block edges are needed by our proof.

Use the thirteen retained types from the three-radius endpoint theorem, and add two binary rooted trees (recursive notation: a leaf is (), and a root is the sorted tuple of its child trees):

    ((), (((),), ((),)))
    ((), ((), (((),), ((),))))

These have orders seven and nine. The first is a balanced three-arm length-two spider rooted at the middle of an arm; the second adds a new root with a leaf and this rooted tree as its children. The resulting set R has fifteen types of order at most ten. Let G consist of all rooted trees obtained by taking a new vertex with zero, one or two unordered children in R, excluding R itself. There are 121 types in G, each of order at most 21. Every closed block is in G. The remainder is empty or in R.

For each tree t, P(t) is the antichain of coordinatewise minimal triples counting radius 0,1,2 balls that cover t. The exact prefix/emission recursion of the preceding theorem computes P(t) (the same code is imported). Briefly, an external prefix p means all depths <= p are covered from outside; an exact outgoing emission e is the maximum of -1 and radius minus depth of an internal center. The root either has no ball or one of radius 0,1,2. For child i the incoming prefix is max(-1,p-1,r-1,max_{j != i}(e_j-2)), and the outgoing emission is max(-1,r,max_i(e_i-1)). The root itself must be covered by p, r or some child emission >=1. Enumerating all choices and adding child profiles proves exactness by induction. Pareto pruning is safe because counts add and upper bounds are coordinatewise. We denote the componentwise Pareto-minimum Minkowski sum by P+Q.

We prove the stronger statement for any multiset of G-blocks and at most one R-remainder, treating all as separate components. Write x=b-c and y=c. First establish this stronger statement for the budget (x+y,x+y,y) of total capacity 4x+9y.

## 2. Two pure endpoint certificates on the same partition

We need pure endpoint properties for arbitrary multiset of G-blocks, not just for connected input trees. For m=4 require (q,q,0), for m=9 require (q,q,q), where q=ceil(n/m) and n is the total order including the optional remainder. For m=4 retain only triples with last coordinate zero. These restricted menus are exact for covers using no radius-two balls.

For a closed block of order s=m h+r, subtract h from each active coordinate in its menu. Negative counts are allowed only as offsets; adding back the per-block baseline yields actual nonnegative counts. Residue-zero blocks have an offset profile <=0 in every coordinate, so can be removed with their baseline budget. For every other residue, replace its menus by a finite collection of hardest menus: P dominates Q if every q in Q is >= some p in P. It suffices to check a hardest Q dominated by each possible P. The relation is transitive, and the checker explicitly verifies the dominance of each menu by reference to at least one retained hardest menu (in the direction just specified).

Any residue multiset splits into minimal nonempty zero-sum submultisets mod m and a zero-sum-free remainder. A minimal zero-sum multiset has length <=m, and the final remainder length <m: the m+1 prefix sums, including the initial zero and final sum, have a repetition if m nonzero residues are present. For each minimal bundle, the sum of offsets must fit the equal active budget equal to the sum of residues divided by m. For the zero-sum-free remainder and each allowed final rooted component of order s0, the offset budget is ceil((sum of residues+s0)/m). The actual component menu is added, without subtracting any baseline from it. These checks suffice by summation and exact addition of the integer budgets of all the removed bundles. They also allow no final component.

For completeness the enumeration stores a bitmask M of all subset sums of the current nonempty-residue sequence modulo m, initially {0}. Appending residue r produces the cyclic shift of M by r. If this contains zero, a nonempty zero-sum has formed. If in addition the entire sequence sums to zero, it is minimal (the complement of any proper nonempty zero-sum containing the last element would already have been a nonempty zero-sum). Otherwise no further extension is needed. If the shift lacks zero, the sequence remains zero-sum-free and recursion continues, with its subset-sum mask the union of the old and shifted masks. Indices of retained types are nondecreasing, so every multiset is covered once. The exhaustive integer checks give:

| m | hardest nonzero-residue menus | zero-sum-free multisets | minimal bundles |
|---|---:|---:|---:|
| 4 | 7 | 41 | 47 |
| 9 | 19 | 4554 | 3448 |

Every residual case and every bundle passes. This proves both pure endpoint properties for the same partition.

## 3. Mixed-budget finite reduction

Suppose a multiset of closed blocks plus at most one remainder has total order n<=4x+9y. Induct on x+y. If x=0 or y=0 apply the pure certificate. If there is a nonempty submultiset of closed blocks with total size s divisible by 4 and s<=4x, apply the pure-four result to it, using (s/4,s/4,0). Remove it and decrease x by s/4. The remaining order is at most 4(x-s/4)+9y. Analogously, if a submultiset has size s divisible by 9 and s<=9y, remove it with (s/9,s/9,s/9) and decrease y by s/9. These operations preserve the exact capacity inequality.

It remains only to consider x,y positive with no such removable submultiset. If x>=21 and there are at least four closed blocks, order any four of them. Among the five prefix sums modulo four two coincide. Their difference is a nonempty submultiset of order at most 4*21<=4x, divisible by four, a contradiction. If there are at most three blocks, the total order including the remainder is at most 3*21+10=73<4x; use the pure-four result directly. Likewise if y>=21 and at least nine blocks exist, use ten prefix sums modulo nine and the bound 9*21<=9y. With at most eight blocks the total order is at most 8*21+10=178<9y, and the pure-nine certificate suffices.

Thus all irreducible mixed cases have 1<=x,y<=20 and total order <=260. Also any case of order <=max(4x,9y) is handled by a pure certificate, since the mixed budget contains both pure budgets. This reduction does not assume any unproved partition of the remaining components.

## 4. Exact finite check of the mixed cases

For each pair x,y in 1..20 let F be the bitmask of the positive sizes 4,8,...,4x and 9,18,...,9y. Enumerate nondecreasing sequences of closed-block orders from the distinct orders in G, with total <=4x+9y. Keep an ordinary subset-sum bitmask M starting at {0}. When appending size s, reject if (M<<s) intersects F; otherwise update M to M union (M<<s). This enumerates every possible irreducible size multiset: every prefix of an irreducible multiset is irreducible. At every such sequence test every possible remainder order, including zero, whenever the resulting total is >max(4x,9y) and <=4x+9y.

For speed the first pass computes a common sufficient menu for each component order, namely the intersection of the upward closures of the actual menus at that order. The pairwise intersection is represented by the Pareto minimum of all coordinatewise maxima of a profile from each menu. Any feasible choice from these common menus is therefore feasible for every actual component of the specified order. A failure at this stage is not a counterexample.

The allocation uses exact min-plus DP. Put W=x+y. For closed-block menus already processed, D[i,j] is the minimum number of radius-zero centers necessary with at most i radius-one and j radius-two centers. Initially D=0 for all 0<=i<=W, 0<=j<=y. For the next menu P,

    Dnew[i,j] = min_{(a,b,c) in P, b<=i, c<=j} (a+D[i-b,j-c]).

Use a sentinel 999 for infeasible entries, safely larger than all admissible counts (W<=40). Entries are integer and the bounded arrays and additions fit signed 16-bit integers. The optional remainder is fit by the same recurrence and checking Dnew[W,y]<=W. The common-menu pass encounters 141545 size-sequence nodes and 135949 relevant sequence/remainder cases. Of these only 212 fail the conservative common-menu test.

For each of those 212 cases, at each order use the actual nondominated hardest menus, with the same dominance relation as in Section 2; retain only one copy of duplicate menus. Enumerate all choices of these hardest menus, with nondecreasing menu index within each group of identical component sizes, and test the actual min-plus DP. This covers every actual shape choice by dominance and symmetry of addition. Test the hardest actual remainder menus too. All 35662 such final DP checks pass. The mixed statement follows by the induction in Section 3.

## 5. All monotone profiles and weighted burning

For a>=b>=c, let z=a-b, x=b-c, y=c. The mixed capacity is 4x+9y=4b+5c, so the full capacity is z+4x+9y=a+3b+5c. Starting from a spanning tree, prune leaves until its order is at most 4b+5c, deleting at most z vertices. If that capacity is zero, use only singletons. Otherwise the remaining tree has a mixed cover with b radius-zero, b radius-one and c radius-two balls. Cover each deleted vertex by one of the z available singletons. Distances in the original graph can only improve the cover. This establishes the full theorem. The path capacity obstruction proves sharpness at every budget, not only at the two endpoints.

Under uniform W, a source at round i in budget B covers an ordinary ball of radius floor((B-i)/W); with delays at most W this ball is a guaranteed subset of what it can activate. For B<=3W the radius counts are nonincreasing and supported on 0,1,2. A cover by the assigned balls gives a legal weighted schedule: at the planned activation round, omit a center if it is already active. Its earlier activation can only cause earlier propagation than a source at that round, so this never hurts coverage. Conversely with uniform W every activated vertex is reached from a source by an ordinary walk of length <=floor((B-i)/W), so the path lower bound applies. Summing the capacities 2r+1 gives the piecewise C_W(B). Its inverse is the displayed worst-case burning number. For B=kW+u, 0<=u<W, C_W(B)=k^2 W+(2k+1)u, and W C_W(B)-B^2=u(W-u)>=0. Taking B=ceil(sqrt(nW)) for n<=9W therefore guarantees n<=C_W(B), and B<=3W. This establishes the conjectured ceiling in the claimed range, including nonuniform delays.

## Reproduction and scope

Run python subcubic_monotone_three.py beside subcubic_three_radius.py (exact prior dependency blob 1806a2d16162dcd22d58419e3f1f5efb14bd9); NumPy is needed for bounded integer min-plus arrays only. The proof uses no LP, floating-point optimization, random testing, or assumed integer rounding of fractional covers. The checked finite reduction covers arbitrary orders and all integer a>=b>=c, not just a bounded test range. External literature checks are bounded: prior graph-burning work includes the characterization of burning number three (Applied Mathematics and Computation, S0096300324005617), which concerns the one-source special case, and the general burning conjecture remains open; we found no exact arbitrary-multiplicity subcubic result. This is an author-level companion awaiting independent review. The fourth and larger radii and the unrestricted subcubic weighted conjecture remain open.
