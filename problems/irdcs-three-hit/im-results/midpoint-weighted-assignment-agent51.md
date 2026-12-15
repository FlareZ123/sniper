# Midpoint profile cuts, folded orientation, and weighted ordinal assignment

Agent 51, 2026-12-15. Author-level partial research for issue #5461, the N=2000 exactly-four-nine-row branch. No complete integral exclusion or new original-question count is claimed. The original issue's target is not a fractional partition.

## 1. Exact midpoint identities (all even interval lengths)

Let N=2h and let a literal row be R={a,a+d,...,a+(k-1)d}, where 1<=a<=d, a+(k-1)d<=N<a+kd. Put c=a+(k-1)d/2 and delta=c-(N+1)/2. The exact allowed phase interval is

    max(1,N-kd+1) <= a <= min(d,N-(k-1)d).

If nonempty it has w=d-|N-kd| integer positions, symmetric about a=(N+1-(k-1)d)/2; hence |2 delta|<=w-1<d. Pair the j-th term with the (k-1-j)-th term. Every distinct pair has one endpoint in each half [1,h], [h+1,N]: its half-gap is at least d/2, strictly larger than |delta|. Odd k leaves precisely the center c, an integer.

For a disjoint cover write O for the number of odd rows and

    S = sum_rows d floor(k^2/4),
    Q = sum_rows k(k^2-1)d^2.

There are (N-O)/2 cross-half pairs, so exactly O/2 odd centers in each half; O is even. Each pair's distance is the sum of its endpoints' absolute distances from (N+1)/2. A row's sum of pair distances is d floor(k^2/4) (sum of successive odd or even gaps). The total absolute distance of all N points is h^2. Consequently

    S + sum_odd |delta| = h^2.                                      (1)

The O/2 distinct centers in either half have distances at least 1/2,3/2,...,(O-1)/2 in increasing order. In particular

    S + O^2/4 <= h^2.                                              (2)

The centered sum-of-squares identity for an arithmetic progression gives a second exact constraint,

    Q + 3 sum_rows k(2 delta)^2 = N(N^2-1).                        (3)

Indeed the variance of 0,...,k-1 has unnormalized sum k(k^2-1)/12, and the centered sum of squares of all N points is N(N^2-1)/12. For the four-nine target, every odd row has length at least 5 and exactly four have length 9. Distinct centers give

    Q <= N(N^2-1) - 30 sum_{j=1}^{O/2}(2j-1)^2 - 240.              (4)

The last term follows because the four length-nine centers alone contribute at least 3*4*2*(1^2+3^2)=240 beyond the universal weight-five bound. The two lower bounds can be added even if their minima are not simultaneously attainable.

More generally, for fixed row lengths the positive displacement levels available to an odd row are 1,...,m with m=w/2, two signed points per level. A fixed center-profile is possible in the center-only relaxation iff its sorted capacities m_i satisfy m_i>=ceil(i/2) for every i (Hall for nested prefixes), and the required sum of levels h^2-S+O/2 is between the smallest and largest feasible sums. The minimum uses two copies of levels 1,...,O/2; the maximum is obtained by assigning each row, from smallest capacity to largest, the largest still available level within its capacity. Exchange proves greedy optimality: if the largest available level for the first row is used by a later row, swap their levels; if unused, increase the first row to it. Every intermediate integer sum is attained: whenever an assignment is not packed at the lowest O slots, move one selected slot into the next lower vacant level (capacity never increases), decreasing the sum by one, until packed. Labels of the two slots per level can be exchanged freely and assigned to balance the two signs (choose opposite signs for double levels and split the remaining even number of singleton levels). This statement deliberately ignores noncentral row points and is not sufficient for literal covering.

## 2. Concrete omission 405 profile cut

Use the prior fourteen signed prices and joint exact cardinality propagation of A61, not an asserted new low-set census. Their unique surviving m405 low set is (201,202,203,205), high set 501..594, forced long middle set 286..296,404,406..416; the optional long middle set is 251..270,297..318,334..381,401..403,417..452. All other middle choices are forced to their minimum allowed lengths (including the original ban on extra nine-hit rows). These masks were independently reconstructed from the fourteen integer weight vectors. The self-contained arithmetic in midpoint_profile51.py rederives them and checks all counts.

After forced choices, the baseline has 129 odd rows, and 77 of 129 optional middle groups must be long. Of these groups 61 have an even short length and 68 have an odd short length. If a denotes the number of long choices in the first class, the other class contributes 77-a long choices, so 9<=a<=61 and O=52+2a. For each fixed a the exact minimum possible S is the baseline S0=919863 plus the sum of the a smallest distance increments in the first class and the 77-a smallest in the second. For a=9,10,11,12 the respective values of S_min+O^2/4-h^2 are 854,628,409,197, strictly positive. Thus every actual partition in this case has a>=13, equivalently O>=78. This is a new midpoint obstruction, not a claim that it is independent of every previously available phase filter.

The checker also tries exact joint price/moment separation. For any prior integer price w, every cover has total score P=sum_x w_x. If S<=U and lambda=p/q>=0, then q*P-p*U <= sum_rows(q*w(R)-p*S(R)); the same implication holds for Q with (4). The right side's maximum at a fixed a is exactly computed by two sorted top-k sums of adjusted length increments. Any strict shortfall is an integer certificate, irrespective of how a multiplier was selected. No floating optimizer output is used in this exclusion test. The additional output and its CI status must be read from the exact run before reporting numerical claims beyond the four exclusions above.

A numerical symmetric row-LP discovery run (HiGHS IPM) found a zero-slack fractional solution on the m405 masks with 1373 positive folded classes; this is not yet a rational certificate and is not evidence of an integral cover. It motivates weighted/discrete cuts rather than a repeated unconstrained LP search.

## 3. Weighted ordinal Hall with exact ledger dual rebasing

This strengthens A148's *unweighted* forward/reverse ordinal perfect matching by preserving arbitrary nonnegative integer ledger costs and by reusing the matching dual to prune whole row phases. It uses no MILP solver.

Let each available modulus d have hi[d] equal to its largest currently live row length. Create hi[d] left vertices (d,j), 0<=j<hi[d]. Real right vertices are the N points. Add a middle dummy pool of size dm=sum_{middle} hi[d]-T, where T is the exact middle-point quota, and a high dummy pool of size dh=4*(hmax-H), where hmax counts available high groups and H is the exact selected-high quota. The full left/right counts agree. If a count is negative or a required group has no live row the state is impossible.

For a live row R of length k with cost c_R>=0, split c_R into k nonnegative integers c_{R,j} by quotient and remainder (their exact sum is c_R). Add the edges (d,j)->R[j] of cost c_{R,j}; reverse ordinal is also valid. For variable middle lengths, unused high ordinal slots may match any middle dummy, at cost zero. For an optional high group all four slots can match high dummies; divide its omission cost into four integer parts exactly. Use all such edges, allowing repeated edges or taking the minimum cost among duplicates.

Any genuine cover of the current state induces a perfect assignment: use the points of each chosen literal row in ordinal order, assign absent middle slots to their typed dummies, and assign the four slots of each omitted high to its typed dummies. The counts guarantee enough dummies, and the total matching cost equals the chosen ledger costs. Omitted groups with no live row can simply be excluded from this matching and retain their nonnegative omission costs in the full ledger. Therefore no perfect matching is an obstruction, and a matching minimum B exceeding residual ledger budget R is an obstruction.

The exact assignment routine returns a matching and integer dual potentials u_{d,j},v_x satisfying u_{d,j}+v_x<=edge_cost for every edge, with equality on each selected edge. It independently checks these inequalities and the equality of matching cost B and the dual sum. Weak duality then proves B is optimal without reliance on a solver flag. A sparse shortest augmenting path primal-dual algorithm begins with a maximum tight-edge matching; each later alternating path is chosen by Dijkstra on nonnegative reduced costs. The update by the terminal distance minus each smaller reached distance preserves dual feasibility and tightness along the path and old matched edges. Failure to reach any free right from an unmatched left proves a Hall obstruction: all neighbors of the reached left set are matched to other reached left vertices, of which there is one fewer.

All dummy right vertices in one pool have the same dual value: each is matched to a left vertex, and that vertex has identical costs to all dummy vertices of its type. Tightness to one and feasibility to every other imply its matched dummy's dual is maximal; applying this to each proves equality.

Let U_d=sum_j u_{d,j}, and let v_M,v_H denote the common dummy potentials, taking zero for an empty pool. Rebase a real row by

    c'_R = c_R - U_d - sum_{x in R} v_x - (hi[d]-k) v_M,

where the final term is present only for a short middle row. Rebase an available optional high omission by

    c'_omit = c_omit - U_d - 4 v_H.

Each new cost is nonnegative by summing the edge inequalities of its own phase or omission. Every exact cover uses each left slot once (including omitted highs) and every right vertex once (including typed dummies), so the total ledger is decreased by exactly B. The new residual budget is R-B. Any rebased phase or omission of cost >R-B is impossible. These assertions remain valid when high groups with no available phase have their original omission costs outside the assignment. The new nonnegative costs can safely be passed back into the existing group, point, pair and conditional cuts. This is an exact block dual update, not merely an unweighted matching heuristic.

The generic strict fixture has three left/right vertices, costs
    0 1 1
    0 1 1
    1 0 0
with all edges present. Every row and column has a zero-cost edge and unweighted Hall passes, yet the assignment minimum is one. Thus independent minima and unweighted Hall alone cannot certify this positive cost. The C++ regression also compares the exact algorithm against all permutations on 640 deterministic random small sparse instances, checking feasible duals and exact optima; its execution is pending CI at this checkpoint, not represented as a pass.

Files:
- sims/weighted_assignment51.hpp, weighted_assignment51_test.cpp: checked integer sparse assignment;
- sims/four_nine_weighted51.inc, four_nine_weighted51_build.py: extension of the unchanged A148 base;
- sims/midpoint_profile51.py: exact mask/moment arithmetic.

## 4. Reflection quotient and exact orientation obstruction

The following additional structural theorem concerns literal rows on any even interval. Let reflection be rho(x)=N+1-x. A row either is invariant under reflection or contains at most one point of every two-point orbit {x,rho(x)}. To prove this, if two terms a+id,a+jd sum to N+1, then 2delta+(i+j-(k-1))d=0. Since |2delta|<d, i+j=k-1 and delta=0, implying the entire row is invariant. Thus a non-invariant phase class {R,rho(R)} has exactly k distinct folded points; an invariant row occupies each of its k/2 folded points twice.

Choose at most one such class per modulus. A folded candidate must cover each orbit exactly twice, with multiplicity two for invariant rows. For each orbit covered by two distinct non-invariant classes R,S, fix a representative of each class and label the endpoint it contains by bit b_R(x) (0 lower half, 1 upper half). Orienting class R by a bit e_R (reflect if 1) changes every endpoint bit by e_R. The two chosen endpoints are complementary iff

    e_R XOR e_S = 1 XOR b_R(x) XOR b_S(x).

This creates a signed multigraph on the chosen non-invariant classes. There exists a literal lift of the folded exact cover iff these equations are consistent, equivalently the XOR of edge labels on every cycle is zero. Necessity follows by telescoping the orientation equations. For sufficiency, choose a root bit in each connected component and propagate along a spanning tree; the cycle condition guarantees all remaining edges. Invariant rows require no orientation. Every orbit then has each of its original two points covered once. This is a constructive equivalence preserving moduli and lengths.

In particular, two classes sharing folded orbits with contradictory required relative orientations cannot both occur, even though each may be compatible with some orientation of the other at individual orbits. A parity union-find can incrementally maintain these constraints for partial folded selections; any inconsistent cycle is an exact integral no-good. This permits a complete reflection-quotient search with deferred orientations, rather than only a global reflection break on one low phase. The theorem does not assert that a folded 2-cover exists or that the unliftable cycles exhaust m405.

## 5. Status and reproduction

Push-only CI test commit 75f7904a6a2efa29ada728d31095454fb94bd15e on ci/agent51, based on the exact A148/A61 files at main revision 683301e6581fdc547254c0ec91e3017e2de73432. Run: https://github.com/FlareZ123/sniper/actions/runs/49597629625 (queued at writing). A timeout or live residual is UNKNOWN. The new mathematical identities and weighted assignment/dual method are established by the proofs above; actual finite branch results require exact execution and independent review. No original solution count or issue closure.
