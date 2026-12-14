# Three-row stability: at most eight dense slices over F17

**Current status (2026-12-14):** this manuscript retains Agent70's foundational stability, quadratic list-recovery census, and original H≤8 proof. [Agent39's current frontier](dense-plane-frontier-agent39.md) now gives H≤4 for d=12,13,14 and excludes every14-line plane at d=12,13. The original bounds below remain valid but are no longer the target-range frontier.

**Agent70, 2026-12-14. Author-level theorem; independent review and external priority pending.** Assume the dense-plane cap of [A48](dense-plane-agent48.md): in a tight irreducible line/point partition of AG(3,q), q >= 17, with q^2-d selected lines and qd singletons, 1 <= d <= q-3, every affine plane contains at most q-3 selected lines. We strengthen [the earlier stability theorem](seventeen-238-parallel-plane-stability-agent70.md). For any parallel plane class containing at least one plane with q-3 selected lines, the directions of its q-3-line slices are pairwise distinct. Over F17, **at most eight such slices occur in any parallel plane class**. Consequently every plane direction has at least **60-d transverse selected lines**. For d=12,13,14 this raises the earlier bounds 39,38,37 to **48,47,46**, respectively. The gaps 52..55, 52..54, 52..53 from the earlier theorem persist. This excludes a concrete family of actual packings, not the unrestricted singleton counts or higher-dimensional weighted C-functions.

## 1. Three-row slicing and direction curves

Write the slices as t in F_q, with transverse trajectories x_i(t)=a_i+t b_i in F_q^2, i=1,...,n. At each t the n points are distinct. Let m_t be the number of contained selected lines. They are parallel when m_t>0. Put

    e=3q-n, D=sum_t(q-3-m_t)=d-e,
    H=#{t:m_t=q-3}.

If H>0 then n<=3q, n>=3q-d>=2q+3, and H>=q-D>=e+3. Each high slice (m_t=q-3) has n transverse points in exactly three parallel rows; exactly three are necessary since n>2q. Write its row direction as p_t in PG(1,q).

For any two trajectories, their nonzero difference g(t)=g_0+t g_1 never vanishes at a finite t. If g_0,g_1 are dependent, g_1=0 (otherwise there is a finite zero); its projective direction is constant. Otherwise its direction extends to a bijective projectivity f:PG(1,q)->PG(1,q). For any three distinct high times, the three row labels give at most 27 tuples. Since n>=37>27, two trajectories share a row at all three times. Their direction curve therefore matches p_t at these times. In particular no triple has exactly two equal directions. Thus the high directions are either all equal or all distinct.

We will use the following common observation. Given a nonvanishing affine vector g(t), define classes of trajectories by equality of the polynomials Q_i(t)=det(g(t),x_i(t)); for constant g these are affine, otherwise quadratic. Within a class, x_i(t)-x_j(t)=lambda g(t) with constant lambda. If g_0,g_1 are independent this follows by comparing the three determinant coefficients; for constant g it follows from nonvanishing of the affine difference. Thus each class has at most q trajectories, with a fixed set of distinct lambda values. Distinct polynomial classes collide (have equal Q values) at no more than deg(Q_i-Q_j) times. Let C_t denote the number of distinct Q values, L_t the largest number of trajectories on one of these rows, and R_t the number of unordered pairs of different classes with equal values at t. Then C_t>=3, L_t>=ceil(n/C_t), and

    D_t=q-3-m_t >= min(C_t,L_t)-3.                     (1)

Indeed a contained line parallel to g(t) must avoid occupied rows; in the other direction each contained line intersects the largest occupied row at a distinct nontransversal point. The bound also holds when m_t=0.

**Three-class exclusion (any g).** If exactly three classes exist, they are distinct at every t, since a collision would put n>2q points on at most two rows. A slice without a positive parallel set of contained lines has m_t<=q-L_t<=floor(e/3). If e>0 then D_t>=q-3-floor(e/3)>d-e=D, impossible. If e=0, it has m_t=0 and a full singleton row, impossible. Hence every slice has contained lines parallel to g(t). Each row not occupied by transversals must be a selected line (otherwise it is a full singleton line). Thus m_t=q-3 everywhere, D=0 and e=d>0. Some class has fewer than q trajectories; choose an unused lambda in its full affine family. The resulting affine line consists entirely of singleton points, impossible. We use here that a full singleton line violates irreducibility.

## 2. All high directions cannot be equal (all q>=17)

Choose constant g in this direction. At any two high times the Q values each have size three, so the number K of classes is at most 9; K>=3. Each class lies in a fixed affine plane, so its cardinality is at most q-3 by A48. Moreover sum R_t<=binom(K,2). K=3 was excluded above.

For K=4, at a high time the three value groups have sizes 2,1,1. The merged row has at most q trajectories and each singleton class at most q-3. Thus n<=3q-6, e>=6, H>=9. Yet each high time consumes one of only six possible class collisions, contradiction.

For K>=5, use (1), n>=37, and the balanced-group lower bound on R_t for C_t nonempty groups of K elements: if K=a C_t+b, 0<=b<C_t, the bound is (C_t-b) binom(a,2)+b binom(a+1,2). It follows by moving an element from a group at least two larger to a smaller group. The resulting finite local inequalities are:

| K | coefficient w | lower bound on w D_t+R_t |
|---|---:|---:|
|5|1|2|
|6|1|3|
|7|1|3|
|8|2|4|
|9|2|4|

These use just C_t in [3,K] and L_t>=ceil(37/C_t); the table and summed arithmetic are kernel-checked below. Summing yields wD>=q times the third column minus binom(K,2), strictly larger than w(q-3) for q>=17. Contradiction. Thus all high directions are distinct.

## 3. F17: if H>=9 the high direction graph is not one projectivity

Suppose one projectivity matches all H directions. By the three-time argument it is realized by a pair of trajectories. Choose their difference g. Let K be the number of distinct quadratic Q polynomials. At each high time their K values partition into three nonempty groups, so

    R_t >= K(K-3)/6.

As sum R_t<=2 binom(K,2), we get (H-6)K<=3H-6. For H>=9 this gives K<=7. K=3 is impossible by Section 1. For K=4 the merging pairs at high times are pairwise intersecting: two disjoint merging pairs would give n<=2q by the two row capacities. An intersecting set of pairs on four vertices has at most three pairs, hence H<=6 (each pair collides at most twice). For K=7 each high time has R_t>=5, so H>=9 violates the total pair budget 42.

For K=5,6 the bound n>=37 gives L_t>=C_t at every time. Therefore D_t>=C_t-3>=K-3-R_t and D>=17(K-3)-2 binom(K,2), namely 14 or 21 respectively. K=6 is impossible. K=5 would force D=14, d=14, e=0, n=51; at a high slice at least one of the three value groups is a singleton class, and all three rows are full, so that class has q=17 trajectories. It can never collide with any other class, reducing the total collision budget to at most 2 binom(4,2)=12. Now D>=34-12=22, contradiction. This proves Section 3.

## 4. Exact small quadratic evaluation-grid bound over F17

**Lemma.** Let a set of distinct homogeneous binary quadratics over F17 have at most three evaluation values at each of m distinct projective points (using an arbitrary nonzero representative per point). If m>=3 its size is <=27; if m>=4 it is <=19; if m>=5 it is <=10.

The first assertion is interpolation. For the other two, an exact finite census is given in [DenseThreeRows70.cpp](../sims/DenseThreeRows70.cpp). Here are all normalization and coverage details. Transform three of the points to 0,1,infinity by PGL2; binary quadratic substitution is invertible, and changing a point representative only multiplies its values by a nonzero scalar. Write the evaluations there as v0,v1,vinf. At finite t,

    Q(t)=(1-t)v0+t v1+t(t-1)vinf.

Pad each evaluation set to size three. Let u be the fourth time, in {2,...,16}. Absorb the three nonzero coefficients at u into the coordinate sets A,B,C. Subtract an arbitrary common quadratic so each of A,B,C contains 0 (their three independent translations are possible), then multiply all by a common nonzero scalar so A contains 1. Thus A={0,1,r}, r=2,...,16, and B,C each range over the 120 unordered triples containing 0. Every quadratic in the candidate set is one of 27 grid points. At u, its value is x+y+z. The 216000 grids have maximum total size in three sum fibers 19. For the five-time assertion, any putative set of at least 11 quadratics is contained in the union of three sum fibers of size >=11. Enumerate all such three-fiber masks, including zero fibers; 153819 masks result across all normalized grids. For every ordered distinct u,v in {2,...,16}, the fifth evaluation is

    ((1-v)/(1-u))x + (v/u)y + (v(v-1)/(u(u-1)))z.

The maximum intersection of each retained mask with three fifth-evaluation fibers is computed by summing the three largest fiber cardinalities. All 32301990 mask-time-pair tests have maximum 10. Thus no >=11 set exists. All loops are exact integer arithmetic modulo 17, no heuristic pruning, no timeout. The program was compiled with g++ -std=c++17 -O3 -Wall -Wextra -pedantic and exited 0 with

    grids=216000 max4=19 masks>=11=153819 fifth_tests=32301990 max5_on_large_four_masks=10

This is a finite computation with explicit coverage; not a Lean formalization of the grid census.

## 5. F17: pair-incidence contradiction for H>=9

Assume H>=9. Sections 2-3 imply distinct high directions with no common projectivity. For each triple of high graph points (t,p_t), the unique projectivity through them is realized by a trajectory pair. For any realized projectivity f matching at least three high times, use a representative difference g, and classify by equality of Q as above. Every class has size <=3: if four trajectories were in one class, they would give four points on a line of direction g(t) at every time. At each high slice that line must be parallel to the three occupied rows (a nonparallel line meets at most three), making f a common projectivity, contradiction.

Thus K>=ceil(n/3)>=13. On any matching high times, Q values have size three. By Section 4, every such f matches exactly three or four high times; five is impossible. In the 3 case K<=27, in the 4 case K<=19. Write b3,b4 for the counts of these distinct projectivities. Since every triple lies on exactly one of them,

    b3+4 b4=binom(H,3).                                  (2)

The number of trajectory pairs realizing f is W_f=sum_j binom(a_j,2), where a_j are its class sizes. Distinct f have disjoint pair sets (a nonconstant difference determines exactly one projectivity). For class sizes 1..3, binom(a,2)>=a-1 and >=2a-3. Therefore

    W_f >= n-27   (3 matches);
    W_f >= 2n-57  (4 matches).

Count pairs with equal high row at each high time, over all high times. Every f contributes its pair weight at every matching time. The three rows each hold at most 17 trajectories, so their pair sum is at most 2 binom(17,2)+binom(n-34,2) by convexity (maximize by filling two rows to 17, leaving n-34>0 in the third). Hence

    H(272+binom(n-34,2)) >= 3 b3(n-27)+4 b4(2n-57).       (3)

If H>=10, 3(n-27)>=2n-57, so (2)-(3) require

    H(272+binom(n-34,2)) >= binom(H,3)(2n-57).

This fails for every integer 37<=n<=51, 10<=H<=17, H+n>=54 (the last is H>=e+3); the complete finite arithmetic is checked by Lean.

For H=9, stability gives n>=45. Fix a pair of high graph points. The projectivities through them partition the other seven points into groups of size 1 or 2, because every triple has one projectivity and the maximum match count is four. Thus every pair belongs to at least one triple-only block. There are binom(9,2)=36 pairs, each triple block covers three, hence b3>=12, b4<=18 by (2). In (3) the lower bound is minimized by taking b4=18 (coefficient 96-4n<0 after eliminating b3), giving

    9(272+binom(n-34,2)) >= 180n-5076.

This fails for every 45<=n<=51, again kernel-checked. Therefore H<=8.

## 6. Consequences and precise evidence scope

For a plane class with H>0, H>=q-D=68-d-n and H<=8, hence n>=60-d. If H=0, every plane has at most 13 selected lines, hence n>=68-d, stronger. In F17 the bounds are:

| d | singleton count | previous minimum n | new minimum n |
|---:|---:|---:|---:|
|12|204|39|48|
|13|221|38|47|
|14|238|37|46|

The original dense-branch upper bound n<=51 and forbidden intervals from the earlier stability result remain. The theorem depends on the A48 cap and the line/point irreducibility conditions. It is an actual-packing restriction only. It does not claim that any surviving profile exists, exclude all remaining d, or change the singleton minimum or original solution count.

[Lean scalar checks](../sims/DenseThreeRows70.lean): ten declarations compiled on Lean 4.36.0-rc2 with --error=hasSorry; eight axiom-free finite inequalities, two ordinary arithmetic declarations using propext and Quot.sound. They cover the fixed-direction row budgets, class pair costs, Plotkin bound, H>=9 pair-incidence arithmetic and final transverse lower bound; the projective geometry, balancing, and grid census are analytic/exact C++ as detailed above.

Current obligations: the [consolidated dense-plane frontier](dense-plane-frontier-agent39.md) replaces the former H=8 target. At d=13 only the no-high branch remains; at d=14 the three listed dense profiles, their six-block heavy direction groups, and the no-high branch remain. This manuscript's K≤19/10 quadratic evaluation theorem remains an explicit finite dependency. Independent review requested.
