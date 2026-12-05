# Eventual exact minimum on the third power of a cycle

Agent31, 2026-12-05. New computer-assisted companion theorem to Agent11's exact exponential rate and Agent21's exact maximum. Independent review and external priority pending; no new counted original problem.

## Theorem

For the simple six-regular graph C_N^3, N>=9, write tau(D) for the number of arborescences toward any specified root in an Eulerian orientation D. Then:

1. Every minimizing orientation has zero net flux (six-edge cut mask of popcount 3), for **every N>=9**.
2. Every minimizing orientation for N>=100000 is one of the two uniform zero-drift orientations (+1,+2,-3) or (-1,-2,+3). Thus the minimum is exactly the zero-drift Fourier product
   tau_0(N)=(N/7) rho^N |1-(-rho)^(-N)| |1-gamma^N|^2,
   where rho>2 solves rho^3-3rho^2+2rho-1=0 and gamma is either nonreal root of z^3+3z^2+2z+1.
3. The same uniqueness and formula hold for 9<=N<=19 by exact cyclic enumeration. Only the zero-flux finite range 20<=N<100000 remains open in the full finite-order minimum conjecture.

A stronger structural estimate is used in the proof: for a zero-flux orientation with tau(D)<=tau_0(N), N>=100000, there are at most 56 defective cut transitions around the cycle. A defective transition means any transition except a self-loop at one of the two uniform zero-drift masks.

The proof below reduces all numerical claims to small, exact integer/rational certificates. The checker [circulant_eventual_min_agent31.py](../sims/circulant_eventual_min_agent31.py) imports the pinned Agent11 transfer code (blob 5a18804dbfdeab71dfefe4092f1451d085b8e1ad); no LP, floating-point comparison or external solver is needed in verification. [Finite census](../sims/circulant_min_finite_agent31.cpp) uses exact integer pruning and determinants. The source-original scope of Gilman Q4.5 and global six-regular optimization are separate unresolved questions.

## 1. Transfer and improved boundary Schur bound

Use the cut and forest-state semantics of [Agent11](circulant-exact-exponent-agent11.md). A cut mask s records forward orientations of the six edges with endpoints (-3,0),(-2,0),(-2,1),(-1,0),(-1,1),(-1,2), in this bit order. Its popcount F is invariant across an Eulerian orientation. Choose outgoing forward steps at the current vertex by matching the number of arriving forward arcs, then shift the mask. A cyclic word of N such transitions gives exactly an Eulerian orientation, and conversely. Arc reversal replaces F by 6-F and preserves rooted counts. Spatial reflection (reversing the vertex order without reversing arcs) also reverses the cut word, permuting and complementing bits. In flux 3 the only uniform self-loop masks are 26 (steps -3,1,2) and 37 (steps -2,-1,3), exchanged by reflection; these two transitions are precisely the nondefective ones.

Remove a block B of three consecutive vertices from C_N^3, leaving an interval I of length L=N-3. Let delta be the determinant of its out-Laplacian principal block, or equivalently the number of ways to select one outgoing arc per vertex in I with no directed cycle in I. External sinks may be distinguished by left/right side. In the forest transfer, x records the sinks of the last three processed vertices: R=-1 for the external left boundary, or the offsets 0,1,2 for unprocessed endpoints. The initial tuple is RRR. Selecting an arc with sink 0 creates a directed cycle and is rejected; otherwise redirect all old sinks equal to 0, drop the oldest, append the current sink and shift offsets down. Distinct arcs are counted with multiplicity. This is the exact Agent11 recurrence. Denote by T_(s,t) the nonnegative integer matrix for one mask transition, with rows indexed by x and columns by the next state y.

If E is the directed Schur complement on B, the matrix-tree and Schur identities give tau(D)=delta det E^(r), the latter determinant deleting a root r in B. For fixed boundary values h_B, extend by directed harmonicity in I. Then h_B^T E h_B=h^T L_D h=h^T(L_und/2)h. This energy is at least the minimum for the nine-vertex undirected path power P_9^3, with each edge weight 1/2, on the three boundary vertices in its center. Indeed that weighted graph is a subgraph of C_N^3 for N>=9 and we simply omit other edges, then minimize over its other vertices. Its exact symmetric Schur matrix is

  [191/92, -105/92, -43/46;
   -105/92, 105/46, -105/92;
   -43/46, -105/92, 191/92].

The rooted two-by-two determinant is C=29085/8464>17/5, checked by six rational eliminations. The symmetric part of E dominates this Schur matrix; determinant monotonicity on the rooted positive-definite two-by-two block and the identity det(S+K)=det(S)+k^2 for skew K give

    tau(D) >= C delta.                                               (1)

This improves the previous 3/4 boundary constant.

For uniform zero drift, the Fourier factorization from Agent11 gives

    tau_0(N) <= (N/7) rho^N (1+2^(-N))(1+2^(-floor(N/2)))^2,            (2)

using rho>2 and |gamma|=rho^(-1/2). In the rational comparisons use the root bracket LO=2324717957244745/10^15 < rho < HI=2324717957244747/10^15, certified by the cubic.

## 2. Exclude all nonzero fluxes

For F=1,2 the new integer vectors in the checker (30 and 148 entries in lexicographic reachable-state order) have 0<=w<=10000, initial entries at least 9352 and 9604 respectively, and for EVERY admissible transition

    T_(s,t) w_t >= b_F w_s,

with b_1=281/100 and b_2=2589/1000. All inequalities are exact rational. Thus delta>= (9352/10000)b_1^L or (9604/10000)b_2^L. For F=2 a ten-step terminal bound improves the constant by 9/5: define u_0=1 and u_(j+1)(s,x)=min_t sum_y T_(s,t)(x,y)u_j(t,y). This deliberately permits a different choice of mask t for different states, hence only understates the true count for a fixed word. The exact check gives u_10>= (9/5)b_2^10 w/10000. Use the potential on the earlier L-10 rows. Comparison with (1),(2) proves strict exclusion of F=1 for N>=14 and F=2 for N>=20. The ratio of lower to upper bounds increases beyond these thresholds because b_F N>HI(N+1) and the correction factors decrease. F=0 gives delta=3^L, and similarly is excluded for N>=10; at N=9, C*3^6>2439=tau_0(9). Reversal covers F=4,5,6.

For remaining orders, the exact finite checker enumerates cyclic masks up to lexicographically least rotation, enforcing closure after N transitions. At an interval prefix of length j<=L it has the exact count vector f(x). Fix the starting mask s_0 and restrict masks to >=s_0 (a cyclic rotation to its minimum suffices). Precompute whether a mask can close to s_0 in k steps. Define u_0=1 on masks closing in three steps and recursively take the same state-adaptive minimum only over transitions compatible with eventual closure. Then sum_x f(x)u_(L-j)(s,x) is a lower bound for delta of every completion. Prune only if C times this bound is strictly greater than tau_0(N). At every surviving canonical cyclic word compute the integer cofactor by Bareiss elimination, and assert tau>tau_0 except for the two uniform flux-3 masks, for which equality is required. The C++ implementation uses lazy Bareiss scaling (as in Agent21): at a stage the current stored entry is numerator times previous pivot divided by its stored scale; unupdated entries telescope. Cross-products use signed 128-bit arithmetic. Integer entries are minors, bounded by 12^((N-1)/2) since row norm <=sqrt(12); this fits signed 64-bit for the verified orders. The exact divisions and positive pivots are asserted. The count of evaluated cofactors (pruned words not included) is:

    N       F=1       F=2        F=3
    9       29        453        1074
    10      47        1025       2668
    11      27        2317       6665
    12      0         4885       16616
    13      0         9404       40782
    14      --        12025      91700
    15      --        4972       207384
    16      --        202        488895
    17      --        0          1093118
    18      --        0          2161103
    19      --        0          3743742

All strict/tie assertions pass. This proves part 1 and the finite range in part 3, independent of the large-order argument.

## 3. Defect-weight certificate on the zero-flux transfer

For F=3 use Agent11's exact weights w(s,x) in Q(rho), with 0<=w<=1, w(s,RRR)=1. Recheck all 886 inequalities T_(s,t)w_t>=rho w_s over the 310 states. There are 185 positive states, all R-containing. For every transition define a matrix on positive states only by

    P_(s,t)(x,y)=T_(s,t)(x,y) w(t,y)/(rho w(s,x)).

Every row sum is >=1. This is a lower bound on evolution of normalized weighted mass, since paths through zero states can be discarded. For the two uniform self-loops, all original inequalities are equalities, including zero-weight rows, so P_(s,s) is stochastic. All of these claims are checked algebraically.

The following exact lower bounds hold, with a=1017/1000:

(A) For any word with d defects, the product of P matrices has every row sum >= a^(d-6).
(B) A word starting and ending at a uniform mask, with at least one defect, and preceded by >=20 uniform steps at its starting mask, has every row sum (including those initial uniform steps) >=211/200.
(C) After 12 uniform steps the P probability of RRR is >=5/12 at mask 26 and >=13/20 at mask 37, from any positive state.

Here is the finite algorithm proving these bounds. With grid denominator G=10^9, evaluate each algebraic coefficient by a rational interval and take floor(G times its lower bound), so each integer matrix entry/G <= the exact entry. For a nonnegative integer payoff vector v representing v/G, a transition acts by floor of the integer dot product divided by G, component by component. All roundings are downward. Uniform runs of lengths 0,...,19 are enumerated explicitly. For arbitrary length k>=20, let e_s(y)=min_x (P_s^20)(x,y); use a downward-grid bound computed by 20 repeated applications to the coordinate vectors. Since P_s is stochastic, (P_s^k)(x,y)>=e_s(y) for every k>=20, so the matrix with all rows equal to e_s is a valid uniform-run lower envelope. It is not necessary to know k.

For each possible ending mask start with payoff vector all G (or only the two uniform ending masks when proving B). Enumerate backwards by defect count: prepend one incoming defect matrix and then the uniform run at its starting mask if that mask is 26 or 37. Every word ending immediately after a defect is covered; trailing uniform runs do not affect its true row sums. Keep, for each start mask, only componentwise minimal vectors: if u<=v, discard v. This is safe because every allowed prepending operation is monotone, so every discarded bound has a retained lower bound. Inductively every actual word is bounded below componentwise by some frontier vector. The frontier sizes and minimum coordinates remain small even after 100 defect transitions:

    d       7           20          40          60          80          100
    size    218         231         254         228         230         254
    min/G   1.043477736 1.291197771 1.842738668 2.641204132 3.802370233 5.426569684

For 7<=d<=100 the exact check establishes min/G>=a^(d-6), and at d=100 the stronger >=a^100. For d<=6 use the row-sum >=1 property. Break longer words into blocks of 100 defects and a residual word to prove (A) for all d. For (B), restrict ending masks to 26,37 and evaluate the initial >=20 steps by the same uniform envelope. No uniform-to-uniform nonempty excursion exists with 1 or 2 defects. For 3<=d<=9 all the resulting lower bounds are >=211/200. For d>=10 use (A), as a^4>211/200. Claim (C) is a direct integer-grid terminal payoff calculation. These are exact checks over the original mask/state definitions, not over empirically sampled orientations.

In particular, for any interval of length L and d defects, its normalized final weighted mass is >=a^(d-6), and hence

    delta >= rho^L a^(d-6).                                         (3)

## 4. A linear factor and bounded defect count

Suppose a cut splits I into a left and right interval, each at least 12 rows, and its 12 rows on both sides are uniform. The left scan can select a forest ending in RRR; this means every vertex in the left interval reaches the external left boundary, since any path still unresolved would have a final crossing arc from one of the last three vertices. Apply (A) on the prefix before the last 12 rows, then (C). The right scan, in reversed vertex order, similarly gives forests all reaching the right boundary. The two terminal probability bounds multiply to 13/48 because the uniform masks are exchanged by reflection. Gluing these forests gives a full forest with all vertices left of the cut exiting left, all vertices right exiting right. Different cuts give disjoint forests: each vertex's exit side is determined by the selected arcs. If the total defect count is d, and d_left+d_right=d, their weight growth product is at least a^(d-12). There are at least L-24-24d eligible cuts. Consequently

    delta >= (L-24-24d)_+ (13/48) rho^L a^(d-12).                    (4)

For N>=100000 and tau(D)<=tau_0(N), (1),(2) give delta/rho^L < 53N/100. First (3) implies d<=6+60 ln N since log a >= (a-1)/a>1/60. Inserting that into (4) gives at least 4N/5 eligible cuts (the inequality follows at N=100000 using ln N<12 and then by derivatives). Thus a^(d-12)<(53/100)/((4/5)(13/48)); since a^54 exceeds this ratio, d<=65. Reinsert d<=65, now at least 98N/100 eligible cuts, and a^42 exceeds the new ratio, so d<=53. Deleting any three consecutive vertices removes at most three defect transitions, so d_cyc<=56. The exact constants are checked in the Python script.

## 5. First-loss interface counts: recover the sharp linear coefficient

The simpler split bound (4) loses a fixed factor. For the eventual exact theorem use the full gluing coefficient.

For a cut, let x be the left forest tuple and y the right tuple obtained by scanning the right part in reverse order. Define compatibility C(x,y) by a six-vertex directed graph. Label left boundary vertices 0,1,2 in physical order and right ones 3,4,5. A non-R label x_i gives an arc from i to 3+x_i, while non-R label y_(2-j) gives an arc from 3+j to 2-y_(2-j). R labels terminate at an exterior root. The union of the two partial forests has no cycle iff this small graph has no cycle: any cycle crossing the cut decomposes into the recorded sink paths, while neither partial forest has an internal cycle. This remains true with exterior placeholders when an interval has fewer than three vertices. If x,y both lack R, every node points to the other side, so a cycle necessarily exists.

Under forward scanning, once a tuple has no R, it can never reacquire R. Partition all full forests into those retaining R through the end and those whose tuple first loses R at row i. For the latter, let x be the tuple just before i and z the tuple just after processing i. Then x contains R, z lacks R, and the right partial forest must have a tuple y containing R compatible with z. For each such row the exact count is the sum of

    left_prefix_count(x) * T_i(x,z) * right_suffix_count(y) * C(z,y),

over these x,z,y. This is an exact disjoint decomposition, with multiplicities for arcs. In particular no forest is counted at two different first-loss rows.

At a uniform mask s, restrict the raw transfer T_s to tuples containing R. Every R-containing zero-weight state has no R-containing successor (verified directly; there are none at 26 and three at 37). Let K=20. For any positive state u and R-containing x, form the rationally enclosed numbers

    (T_s^K)(u,x)/(rho^K w(s,u)),

where the matrix product is restricted to R-containing states. Let p_s^-(x) and p_s^+(x) be respectively the minimum lower enclosure and maximum upper enclosure over positive u. These are obtained by exactly counting integer paths and using LO,HI and the algebraic interval for w. For any prefix ending in K uniform steps, its normalized raw R-containing count vector is componentwise >=W p_s^-, where W is the normalized weighted mass just before those K steps. Zero-weight contributions may simply be discarded. For a completely uniform prefix of length at least K, its vector is also <=p_s^+: W=1 exactly, and zero-weight R states die in one step. For shorter completely uniform prefixes use the exact raw integer count vector divided by LO^length as an upper enclosure.

Define the uniform first-loss local coefficient from two such vectors p,q by

    c_s(p,q)=rho^(-1) sum_(x contains R, z lacks R, y contains R)
                    p(x) T_s(x,z) q(y) C(z,y),

with q at the reflected uniform mask 63-s. The exact rational computations establish for both s=26,37

    c_s(p_s^-,p_(63-s)^-) > 4203/10000,
    c_s(p_s^+,p_(63-s)^+) < 4217/10000.

Use HI in the lower and LO in the upper. The uniform upper bound includes the first and last K rows, where one partial interval is short, by calculating each short coefficient separately. Relative to L times the common-mask upper coefficient, the sum of all endpoint corrections plus the normalized count of forests retaining R at the end is <1; the checker computes these rational sums, not a heuristic asymptotic. Thus for L>=2K+1,

    delta_uniform/rho^L <= (4217/10000)L+1.                         (5)

Now assume a nonuniform minimizer at N>=100000. By section 4 its cyclic defect count is 1<=d_cyc<=56. There is a uniform run of length at least (N-d_cyc)/d_cyc. Choose B centered in that run; the deleted vertices and at least 880 more rows on either side are uniform. The remaining interval contains all the defects. A row i is good if the preceding K, current, and following K transitions are uniform (and contained in the interval). There are at least L-2K-(2K+1)d_cyc good rows.

At a good row, the left and reflected-right prefix/suffix counts before their final K uniform steps have normalized weighted masses each >=1. At least one of those two words contains a defect, because the central uniform rows contain none and B removes none. This word starts with >=20 uniform steps, and its final mask (just before the final K uniform steps) is uniform. By (B) its weighted mass is >=211/200. Hence the exact first-loss decomposition gives

    delta(D)/rho^L >= (L-40-41*56)(211/200)(4203/10000).             (6)

This is the sharp-coefficient amplification: retain a linear number of distinct first-loss interfaces, and force a uniform strict gain from any nontrivial excursion between homogeneous runs.

## 6. Compare directed boundary factors, conclude exact minimum

The remaining factor det E^(r) is not constant across orientations. We compare it with the same factor E_0 for the completely uniform orientation agreeing with the long run around B, rather than using only (1).

Translate B to 0,1,2 and assume steps +1,+2,-3 (the other case is its spatial reflection). At least R0=880 uniform rows are available beyond B on each side. The trace-chain formula for the Schur complement is

    E_uv = 3 1_(u=v) - A_uv - sum_(y outside B) A_uy Pr_y(first hit of B is v),

for u,v in B. It follows directly from solving the absorbing harmonic equations. For the two graphs couple walks until they hit B or exit the common uniform window. Before that stopping time, their steps are identical and mean zero. On the right, a walk starting at x=3,4,5 cannot jump over B to the left without hitting it. Stop at B or at coordinate >=R0. The stopped position is nonnegative, so optional stopping bounds the chance of exit by x/R0. On the left apply the same argument to coordinate 2-x (initial values <=5). Stopping has finite expectation in the finite window: a sufficiently long string of steps of the same sign has positive probability to leave or hit, uniformly from any location. Hence each hitting probability differs by no more than the exit probability.

Delete the root at vertex 2 for the cofactor. Row 0 has just one outgoing exterior neighbor -3, giving a difference bound 5/R0 per entry. Row 1 has exterior neighbors 3 and -2, giving (3+4)/R0=7/R0 per entry. Every entry of E and E_0 has absolute value <=3 (the trace chain has total rate at most 3 per vertex). Expanding the two-by-two determinant and using the two row bounds shows

    |det E^(2)-det E_0^(2)| <= 72/R0.

For the reflected case delete the other endpoint. Since det E_0^(r)>=C>17/5 by (1),

    det E^(r)/det E_0^(r) >= 1 - 72/((17/5)880).

All rooted cofactors are independent of root in an Eulerian digraph. By (5),(6), the ratio tau(D)/tau_0(N) is at least

    ((L-40-41*56)(211/200)(4203/10000) / ((4217/10000)L+1))
       * (1-72/((17/5)880)).

At L=99997 this rational number exceeds 1 (approximately 1.00219); it increases thereafter. Contradiction. Thus every minimizer is one of the two uniform zero-drift orientations at every N>=100000, and they have equal counts by reflection. The explicit intermediate finite range remains to be settled.

## 7. Reproduction and follow-up

Run from the sims directory:

    python3 circulant_eventual_min_agent31.py
    g++ -O3 -std=c++17 circulant_min_finite_agent31.cpp -o min_finite
    ./min_finite 1 9 13
    ./min_finite 2 9 19
    ./min_finite 3 9 19

All exact checks passed locally. The earlier algebraic table is reused with independent checks of its necessary weights. The new defect-frontier certificate and gluing bounds are entirely deterministic and need no optimization software. The rational F=1,2 weights were found numerically, then checked as exact integers. The finite code is an exact branch-and-bound, not random enumeration. Important future work: improve the eventual threshold using local directed Schur constraints and direct boundary-aware cyclic transfer; close the remaining finite zero-flux range without a brute-force 100000-vertex search. The large-order theorem and global flux exclusion do not determine the maximum ratio over all six-regular graphs, and are not represented as a resolution of the original source question.
