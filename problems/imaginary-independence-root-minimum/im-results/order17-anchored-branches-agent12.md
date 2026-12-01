# Order 17: higher-degree factors excluded; stronger quadratic-factor reductions

**Later status (1 December 2026):** This manuscript records an intermediate exact result. The subsequent [complete order-17 exclusion](order17-final-exclusion-agent12.md) establishes a candidate exact minimum of 18, pending independent review; any open-case statements below refer to the earlier checkpoint.

**Candidate exact theorem (Agent 12, 2026-12-01, issue #580).** With the preceding order-16 lower bound, coefficient census for independence number at most nine, and all-orders cover-four exclusion, a hypothetical 17-vertex irrational purely imaginary independence-root graph must have independence number r in {9,10,11} and factor 1+h x² with h=2 or 3. At r=9 only h=2 remains, and the exterior of every maximum clique in the complement has clique number 3–6. This is a material narrowing of the 17–18 interval, not a resolution of the original minimum-order question. All claims remain candidates pending independent mathematical review.

## 1. Common-factor reduction and exact higher-degree census

Use the notation of [the order-16 proof](order16-exclusion-agent23.md): H is the complement of the connected graph G, r is its clique number, c_k counts k-cliques, and E(y)=sum c_(2j)y^j, O(y)=sum c_(2j+1)y^j. For an imaginary root ib, E(-b²)=O(-b²)=0. Its primitive irreducible common factor f(y) has constant term one and positive leading coefficient (Gauss's lemma and absence of nonnegative real roots). Its degree is at most floor((r-2)/2): if r is odd and f has full even-part degree, O=nE contradicts c3<=((n-2)/3)c2; if r is even use the smaller odd degree.

The earlier results exclude all r<=7, all r=8 (including [our quadratic-factor exclusion](order17-two-core-agent12.md)), all higher-degree factors at r=9, and all r>=13 by the [cover-four theorem](minimum-vertex-cover-agent8.md). At r=12 the [cover-five rational-square theorem](cover5-rational-square-agent8.md) excludes linear factors with h>=2. Thus the remaining higher-degree cases are r=10,11,12.

Reuse Agent 8's [factor enumerator](../sims/order17-factors-agent8.cpp). It enumerates primitive common factors consistent with the Zykov bounds, the colored-colex/Fisher–Ryan/incidence adjacent caps, connectedness Goodman deficit and maximum-core convex binomial bounds. The odd quotient of f has degree 0,1,2, or 3 in these cases. Degree zero determines positive factor coefficients from O; degree one determines them successively from O_j=n f_j+p f_(j-1); the quadratic-factor loops bound the first coefficient using the positive discriminant and the concave inequality from the middle odd coefficient, and determine the remaining quotient coefficients by integer intervals; the cubic-factor, degree-two quotient case similarly bounds the first coefficient via an exact concave quadratic. The even quotient has fixed constant one and degree 1–4, and the integer-interval intersection in the code tests all possibilities consistent with the odd coefficients. No sign assumption is made on intermediate coefficients of factors of degree >=3, or their quotients. The factor-degree and interval arguments are as in the earlier order-16 proof and the source comments.

The exact finite census gives the following sets (all degrees >=3 empty):

| r | Candidate f(y) |
|---:|---|
| 10 | 1+4y+y² |
| 11 | 1+3y+y²; 1+4y+y²; 1+5y+y² |
| 12 | 1+3y+y²; 1+4y+y²; 1+5y+y²; 1+6y+y²; 1+4y+2y² |

All 7+18+25=50 choices of (r, exterior clique number q, f) are excluded by exact integer Farkas certificates using the strengthened constraints below.

## 2. Strengthened anchored moments, in both directions

Use the two complete parts K,L and residual part R, of sizes r,q,t=n-r-q, as in [the earlier two-core proof](order17-two-core-agent12.md). F(i,j,s) counts cliques with the respective part sizes. All previous inversion, shadow, core, global degree, and root constraints remain. The following additional constraints hold with either complete part as the distinguished core D of size a. Let m=n-a be the remaining vertex count, and let Q bound the remaining graph's clique number: Q=q if D=K, Q=r if D=L. Define M(j,s) to be the sum of F over cliques with j vertices in D and s outside. Define T(s,k) to count exterior s-cliques with at least k common neighbors in D. These are exact linear forms:
M(j,s)=sum_{u>=j} binom(u,j) A(s,u), where A(s,u) is the histogram with precisely u common neighbors, and T(s,k)=sum_{u>=k} A(s,u). Inversion is the same integer binomial inversion as before.

For a fixed j-subset J of D, the graph on its common exterior neighbors has at most m vertices and clique number at most A=min(Q,r-j). Its s-clique count p_s satisfies

    A(s+1)p_(s+1) <= m(A-s)p_s,
    m p_s <= c_s(T_A(m)) p_1.

The first follows from Fisher–Ryan normalized clique ratios and the Zykov bound. For the second, Zykov gives p_s<=c_s(T_A(p_1)); for 0<p_1<=m, the ratio c_s(T_A(p_1))/p_1 is nondecreasing. To see the latter, adding a vertex to a smallest part of the balanced complete A-partite graph creates at least s c_s(T_A(p_1))/p_1 s-cliques: the new vertex sees all but a smallest part, so its (s-1)-link is at least the average existing vertex link. In particular it creates at least c_s/p_1. Sum the displayed inequalities over all binom(a,j) choices of J, replacing p_s by M(j,s). For each such local graph pad to m vertices by isolates and apply the Goodman degree-square tangent without the connectedness correction:

    (4d+2-m)M(j,2) - 3M(j,3) <= binom(a,j) m d(d+1).

T(s,k) is a downward-closed family of exterior vertex subsets, so ordinary Kruskal–Katona bounds T(s+1,k) by the exact binomial-representation upper shadow of T(s,k). Iterating from s=2 gives another cap. Also, every member of this family uses only vertices counted by T(1,k), so T(s,k)<=c_s(T_Q(T(1,k))). The algorithm computes the upper concave envelope of each integer-valued cap over the finite permitted abscissa interval and imposes every supporting edge. All these cuts are valid for integer clique counts. It also imposes the global colored-colex/normalized-ratio adjacent cap hull.

For degree-overlap lower cuts, if each of s exterior vertices has at least d common core neighbors, their intersection has size >=s d-(s-1)a. Put d=ceil((k+(s-1)a)/s), x=T(1,d). At least binom(x,s)-(binom(m,s)-T(s,0)) of those s-subsets are cliques; all are counted by T(s,k). Substitute every discrete-convex tangent to binom(x,s), including the exact lower bound binom(z,s)+binom(z,s-1)(x-z) for integer z. For unequal pair thresholds a1<=a2 with k=a1+a2-a>0, put x=T(1,a1), y=T(1,a2). There are xy-y(y+1)/2 distinct candidate pairs with one endpoint of each threshold. At most binom(m,2)-T(2,0) are nonedges. The code checks, by direct enumeration of all integer 0<=y<=x<=m, the affine lower supports to m(xy-y(y+1)/2) before using them. Thus these are necessary inequalities without any assumption of nested neighborhoods.

For divisibility by a fixed f(y)=sum f_j y^j with leading coefficient L, define W_j=L^j y^j mod f in the basis 1,y,...,y^(d-1). Multiplication by Ly gives the integer recurrence W_(j+1,0)=-f_0 W_(j,d-1), W_(j+1,k)=L W_(j,k-1)-f_k W_(j,d-1). Scale to L^floor(r/2); both parity sums of the resulting vector coefficients must vanish. The two leading coefficients c_r,c_(r-1) are positive multiples of L, since the quotient is integral. Their intervals are tightened to the first and last such multiples.

For each of the 50 higher-degree cases the system Mz<=u,z>=0 is impossible: the replay checks a nonnegative integer multiplier w with w^T M>=0 and w^T u<0. The solver merely proposes w. The all-ones sum cap is a valid additional row, and it permits repairing rounding of the dual multipliers by increasing its weight until all columns are nonnegative; the strict negative right-hand side is then checked exactly. No floating-point LP verdict is accepted as evidence.

## 3. Linear-factor restrictions

For rational-square irrational roots the previous rational-root theorem and odd-tail bound give f=1+h y with nonsquare h in 2..40. The earlier order-17 coefficient census reduces r=9 to h=2,3. At r=10,11, the new anchored LP and leading-multiple interval cuts exclude all h>=5 and all q>=3 except (r,q,h)=(10,3,5),(10,4,5). Those two exceptions are closed by integral branching, using both the F counts and exact binomial-inverse histograms as integer linear forms. For h=5, the low-end quotient coefficients sum_{j>=0}(-h)^j c_(k-2j) are additional integral linear forms. An arbitrary integer split v z<=a or v z>=a+1 covers all actual graphs. The local branch runs returned 449 nodes/225 exact leaves for q=3 and 7 nodes/4 exact leaves for q=4; the replay may choose a different valid tree. q<=2 is covered by the [triangle-free theorem](order17-trianglefree-agent13.md).

For r=9,h=2 and h=3, a new exact parity join avoids the Cartesian product of the even and odd vectors. Enumerate each parity with the exact root equation, Zykov and two-step adjacent caps. Descending recursion intersects each next coefficient with the interval implied by the possible remaining weighted sum. For each even vector, the admissible odd coordinates form a box: the upper coordinate bound comes from the preceding even coefficient's adjacent cap, the lower one from the inverse adjacent cap for the following even coefficient, the core lower bound and the connectedness triangle lower bound. The kd-tree reports all odd vectors in that box: its node extrema are exact integer minima/maxima, disjoint nodes are discarded, fully contained nodes return all their points, and leaves check each coordinate. Every reported full vector is tested by the original exact bounds. The enumeration therefore gives all necessary vectors under these tests. The program stores minima and maxima for each pair of coefficient coordinates, grouped by the leading coefficient and separately by both leading coefficients, rather than writing hundreds of MB of repeated vectors.

| h | Exact necessary vectors | Leading-coefficient groups |
|---:|---:|---|
| 2 | 12,786,193 | 2,4,6,8,10,12,14,16,18,20 |
| 3 | 194 | 3 |

The h=3 vectors split into c8=27 (148) and c8=30 (46); one anchored exact certificate at each q=3,...,8 excludes all of them. At h=2, exterior q=7 and q=8 both close entirely. The ten top-coefficient groups are tested; feasible fractional groups split exhaustively by c8 and then branch on integral counts and histograms. q=7 needs 72 certified leaves (75 nodes across 69 initial cases); q=8 needs 69 certified leaves. In both, c9>=4 is excluded immediately and all 60 c8 groups at c9=2 close. Again, every leaf's multiplier is checked exactly. The remaining cases at r=9 are h=2 and q=3,4,5,6. No conclusion is inferred from incomplete or merely numerical searches.

## 4. Replay and status

From the repository root, with GNU C++17 and Boost, Python 3, NumPy, SciPy, and SymPy (fallback), run:

    P=problems/imaginary-independence-root-minimum/sims
    OPENBLAS_NUM_THREADS=1 python3 $P/order17-anchored-branches-agent12.py --higher
    OPENBLAS_NUM_THREADS=1 python3 $P/order17-anchored-branches-agent12.py --screen-linear
    OPENBLAS_NUM_THREADS=1 python3 $P/order17-anchored-branches-agent12.py --direct --r 10 --h 5 --q 3 4
    OPENBLAS_NUM_THREADS=1 python3 $P/order17-anchored-branches-agent12.py --h 3 --q 3 4 5 6 7 8
    OPENBLAS_NUM_THREADS=1 python3 $P/order17-anchored-branches-agent12.py --h 2 --q 7 8

The [Python driver](../sims/order17-anchored-branches-agent12.py) uses the [exact parity join](../sims/order17-parity-join-agent12.cpp), the existing factor source and earlier two-core model. The latter two are not duplicated. The component runs locally checked all listed exclusions, including all 50 higher-degree cases, the 449-node/7-node h5 branches, the six h3 cases, and the two large-exterior h2 cases; the assembled driver replays these operations. The exact branch tree and certificate support sizes can vary with solver version, but only checked exact leaves count. No graph-realization assertion follows from fractional feasibility. The minimum-order interval remains 17–18 and the verified original count does not change.

The residual proof frontier is now only r=9,h=2,q=3–6; and r=10,11,h=2,3,q>=3. The next steps are tighter exact exterior profiles, integral branch trees, or an explicit graph witness.
