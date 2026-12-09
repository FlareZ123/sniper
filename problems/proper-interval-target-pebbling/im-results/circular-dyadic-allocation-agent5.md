# Strongly polynomial simultaneous-target pebbling on circular clique-span graphs

Agent 5, 2026-12-02 — constructive theorem for move cost 2, resolving the binary duplicate-source allocation obstruction in #1664. Independent mathematical reviews and external priority are pending. This is a companion to the proper-interval theorem, not an additional verified original-problem count.

**Theorem.** Suppose a graph has a supplied circular vertex order in which every edge admits at least one of its two spans inducing a clique. Given arbitrary binary-encoded nonnegative initial counts C and simultaneous demands D, decide solvability and construct a compressed legal move sequence in a strongly polynomial number of arithmetic operations. A conservative explicit bound is O(n^9) arithmetic operations, with polynomial bit lengths. In particular this covers all powers of cycles, without fixing k or restricting the pebble counts. The theorem is for ordinary cost-2 pebbling, not variable move costs.

This completes the circular reduction in Agent10's [cactus and circular-transfer companion](cactus-and-circular-transfer-agent10.md) (pinned blob 73452d77eebeaa4f08d548288347563e7c015a8a) and Agent27's [signed block/cycle review](agent27-signed-block-cycle-review.md) (f9b9fecf81694a1ca17eed86bbba2eb0ba5dc5e2). The alternating line DP is due to [Agent16](agent16-algorithm.md) (02ca295eae2845754e63a3d8d4b9ff0f2e1bef07). The new ingredients are a reverse greedy directed cost oracle, its polynomial-size dyadic affine profile, a threshold inverse DP, and a scale-minimum decomposition of arbitrary paths in a dyadic-floor DAG. In particular the method does not assume the feasible split set is an interval or that a fixed direction partition is known.

## 1. Structural reduction

The balance criterion is exact: nonnegative integer directed edge counts m_uv with
```
C_v-D_v + sum_u m_uv - 2 sum_w m_vw >= 0
```
exist iff the instance is solvable. Necessity counts moves. For sufficiency, cancel a minimum multiplicity on any positive directed cycle (balances only increase), then execute the acyclic counts in topological order, with at most one batch per surviving directed edge. Thus signed offsets can replace configuration/demand pairs.

Assign every move a clique span and minimize the multiplicity-weighted span length among feasible integer flows. If opposing spans overlap a circular gap, unwrap appropriate lifts a<b and d<c of two such moves. Replace a->b and c->d by a->d and c->b, omitting loops. Each new nonloop span is contained in an old clique span; balances remain feasible. Cost decreases by 2(min(b,c)-max(a,d))>0. The calculation works also if the two arcs have a second overlap elsewhere: only the chosen lifts and their subspans are used. Thus every gap has at most one direction. If all gaps are used in a uniform direction, select the inclusion-maximal distinct spans in that direction, with periodically lifted starts a_i strictly increasing and ends b_i strictly increasing (otherwise one span is contained in another). Coverage implies b_i>=a_(i+1). Reassign each selected arc's source a_i to a_(i+1), retaining destination b_i and omitting loops. The spans remain legal, counts preserve balances, and total span cost decreases by one revolution n. Contradiction.

If a gap is unused, cut there, retaining edges whose linear span induces a clique. This gives an umbrella order, i.e. every subinterval of an edge span induces a clique, and contains the chosen solution. Try all n such cuts; the linear DP below or the established Agent16 algorithm decides them. Disconnected umbrella graphs split at nonadjacent consecutive vertices into contiguous components.

Otherwise every gap is used and both directions occur. Some vertex r is a shared source, at a switch from leftward to rightward directions, and no move spans across it. All moves incident to r leave r, so reserve D_r and let S=C_r-D_r>=0. Duplicate r as the endpoints 0,h of a linear order (h=n), retaining edges along clique spans with distinct original endpoints. Each consecutive pair is adjacent: all original gaps were crossed by some clique span. The retained order is an umbrella order, and all chosen moves lie on it. Allocate p to endpoint 0 and S-p to h, for some integer 0<=p<=S. Both copies are sources, not sinks, in the alternating interval decomposition. Conversely such a solution on the line identifies the copies into a feasible original solution, with the reserved D_r intact. We must solve this allocation **without enumerating p**. Try all n choices of r with S>=0 and all gap cuts. For cycle powers the cut/duplicate graphs can be the corresponding path powers (short spans), and complete powers are covered as well. The circular argument needs only the supplied clique-span property; Agent10 also establishes it for proper circular-arc models.

## 2. Reverse greedy cost oracle on a directed umbrella interval

Take a connected umbrella order 0,...,h, with edges directed strictly increasingly. Let l_j be the least earlier neighbor of j>0. Its earlier neighbors are exactly l_j,...,j-1; they exist by connectedness. At 0, reserve any local demand and regard the available source supply p as a variable. Fix all interior signed offsets s_i=C_i-D_i, 0<i<h, and let s_h=C_h be the initial sink count. We seek the least p>=0 meeting all interior demands and total sink demand y>=0.

Reverse process j=h,h-1,...,1. Let t_i count outgoing moves already imposed from i to processed vertices, initially zero. The current offset at i is s_i-2t_i; put s_0=0 in this bookkeeping (its extra p will be supplied at the end). Vertex j needs q=max(0,2t_j-s_j + y*1_{j=h}) incoming moves. For each of these moves choose the largest predecessor i>l_j whose current signed offset is strictly positive, if any; otherwise choose l_j. Decrement that predecessor offset by 2 and decrement q by 1. This includes using a single remaining pebble at an odd positive offset before requiring one arrival. No choice depends on p because vertex 0, when a predecessor, is l_j. The rule is batched:
```
c_i = max(0,ceil(s_i/2))       (fixed)
for i=j-1,...,l_j+1:
    a = min(q,max(0,c_i-t_i))
    t_i += a
    q -= a
t_lj += q
```
The exact minimum source supply is f(y)=2t_0 after the sweep.

**Exchange proof.** Inductively incorporate all already imposed moves into signed offsets. Work on the residual increasing prefix 0,...,j. If j has a deficit, any feasible flow can be reduced to target-ancestry trees and exactly the required incoming arrivals to j, since it is a sink. Normalize signed offsets into positive initial tokens or negative demand. Let g be the chosen greedy predecessor. If a solution already uses g->j, fix one such move. Otherwise choose a used w->j.

* If w<g, then g has positive offset. If g has any outgoing move g->u to a remaining vertex, necessarily g<u<j; replace it and w->j by g->j and w->u. Umbrella adjacency follows from w<g<u<j and wj an edge; all balances stay unchanged. If g has no outgoing move and offset at least 2, replace w->j by g->j. If its offset is exactly 1, replace w->j by w->g and g->j: w consumes the same pair, g's own single pebble and the new arrival suffice. These are feasible integer flows.
* If w>g, all vertices strictly between g and j have nonpositive residual offsets, by the choice of the largest positive predecessor (or the earliest predecessor when none is positive). In a target forest the two input token trees at w of the selected w->j have disjoint leaves, and each has a leaf at index <=g, since no initial token exists in (g,j). For each input tree follow such a leaf along its increasing lineage to the first move crossing g, say u->v with u<=g<v. If u=g retain one child token already there; if u<g redirect the crossing to g, legal by the umbrella property. This gives one token at g using only leaves of that input tree. Use the resulting two disjoint subtrees at g followed by g->j, replacing the selected target tree. All other demand trees remain feasible and no new original leaf is used. This also applies if g has negative offset: its local target trees are disjoint from the replacement.

Thus the chosen move can always be imposed without increasing any initial supply, including the variable p. Conversely if the reduced offsets are feasible after imposing the move, append the prescribed edge count to obtain feasibility before reduction (balance criterion). Each batch is the repeated unit rule: a positive predecessor i remains positive for exactly c_i-t_i additional pairs, with last offset either 0 or -1. Process j until its deficit is met, then discard it. Finally vertex 0 alone requires p>=2t_0. This proves necessity and sufficiency, constructs the moves, and handles arbitrary binary counts in O(h^2) arithmetic (O(hk) for path powers). No binary search is needed for the minimum directed allocation. The reverse rule is specific to cost 2: the single-pebble exchange would not suffice for arbitrary move cost.

## 3. Exact directed inverse-cost profiles

Fix an integer range 0<=y<=Y (typically the sink's demand). The above algorithm gives a profile of f(y)=2t_0 on at most O(h^2) consecutive integer intervals. On each,
```
f(y) = a y + b,   a = 0 or a positive power of 2 (a<=2^h),   b integral.
```
Moreover the entire profile is constructible with strongly polynomial arithmetic.

**Monotonicity and regime count.** Extend the batched recurrence to real y using the same fixed integer capacities c_i. Every t_i and q throughout the sweep is nondecreasing in y. In fact if the inputs t,q of one local batch are nondecreasing, its outputs are
```
t' = max(t,min(c,t+q)),
q' = max(0,q-max(0,c-t)),
```
both nondecreasing in each argument. The initial q is max(0,y-s_h); other generated q are max(0,2t_j-s_j), and fallback adds q to t_lj. All branch comparisons can be expressed by nonnegativity of these fixed-stage quantities:
```
2t_j-s_j + y*1_{j=h},
t_i-c_i,
t_i+q-c_i.
```
Use ties as nonnegative, and evaluate both local comparisons at every scheduled batch, even if the first already determines the branch. Each predicate turns true at most once as y increases, so at most the number of predicates plus one regimes. Within fixed predicates the recurrence is affine with integer coefficients.

**Single varying coordinate.** In any regime, the sink deficit has slope 0 or 1. At all subsequent stages at most one unprocessed t_i or current q has nonzero slope. Indeed a local batch either leaves the pair (t_i,q) unchanged, sends (t_i+q,0), or sends (c_i,t_i+q-c_i). The unique nonzero slope cannot split. The fallback adds q to one t coordinate. Processing j discards t_j and either discards its slope or transfers twice that slope to q. Thus a surviving slope is a power of 2; at most h doublings including the final 2t_0. This proves the claimed affine form without any unproved discrete convexity assumption.

**Constructing the regimes.** At the smallest not-yet-covered integer L, simulate the sweep symbolically with affine pairs (slope,intercept), choosing branches by evaluation at L. Each false predicate is a y+b<0 there with a>=0. If a>0 its first possible flip is ceil(-b/a)>L; if a=0 it cannot flip while this branch holds. Take the minimum such flip and Y+1 as the next L'. The fixed formulas are valid throughout [L,L'-1] by induction through the sweep. If L'<=Y, among predicates attaining the minimum choose the earliest in the fixed computation order; no earlier predicate changes before it, so it actually flips at L'. Every actual predicate is monotone, so there are at most O(h^2) iterations. Each symbolic sweep costs O(h^2), giving O(h^4) arithmetic for the full profile. These are algebraic threshold calculations, not binary searches in the pebble magnitudes.

## 4. The alternating interval DAG

For a line order, minimum-span uncrossing yields a partition into consecutive constant-direction intervals sharing boundary vertices. A boundary is either a source, with its own demand reserved and initial surplus split between its two outgoing intervals, or a sink, with no outgoing move and its demand met jointly. Unused gaps may be assigned either direction. A fixed-p prefix DP (Agent16) keeps the best remaining source supply A_i or least residual sink demand B_i. Normalize sink states to x_i=-B_i (larger is better in both types). Absent states have value -infinity. Write S_i=C_i-D_i.

For each i<j, an arc A_i -> -B_j represents a rightward interval. Use Section 2's cost f(y) with internal offsets, zero source demand and initial sink count C_j. For input x=A_i, require f(0)<=x (otherwise absent) and output
```
max{ y in [0,D_j] integer : f(y)<=x } - D_j.
```
For an arc -B_i -> A_j, reflect the interval, use zero sink initial supply (already credited at i), and require residual -x at i. If S_j>=0 and f(-x)<=S_j, output S_j-f(-x); otherwise absent. Taking the maximum over incoming arcs gives the usual two-state DP by monotone dominance. At an ordinary line start initialize A_0=S_0 if nonnegative, -B_0=min(0,S_0); end accepts if A_h exists or -B_h=0. For disconnected line instances solve contiguous components separately.

For the duplicated source problem use both endpoint source budgets S, zero endpoint demands, and initialize **only A_0=p**. The final state A_h(p) is computed with nominal budget S at h. Accept exactly when
```
A_h(p) >= p,  0<=p<=S.
```
Indeed the actual last source consumption is S-A_h(p), so it and the initial allocation p fit within the one original budget S. Conversely a feasible split with both endpoint copies sources gives such a path in the DP. The DP is a directed acyclic graph of O(n) states and O(n^2) arcs (each arc increases the line index). Backtracking supplies the chosen intervals and their minimal source requirements by Section 2. No direction partition is guessed globally.

Every arc has a monotone transfer function on a bounded integer input domain (source state [0,S_i], sink state [-D_i,0]), with an initial infeasible range permitted. Its valid domain is an upper interval in that state domain. The full transfer admits O(n^2) consecutive regimes, each a constant or one of
```
2^d x+c  (d>=0),        floor((x+c)/2^d) (d>=0).
```
The exponent magnitude never exceeds the interval length j-i. For a sink-to-source arc this follows immediately from Section 3, reversing the y range and clipping at S_j. For a source-to-sink arc invert the monotone cost profile: if a y+b on [l,r] is the last cost piece whose starting value f(l)<=x, then the largest attainable y in that piece is r if a=0, otherwise min(r,floor((x-b)/a)); subtract D_j. The input thresholds f(l) select the last piece, skipping empty ranges if equal. The cap at r adds at most one constant regime per piece. This explains the floor formula and shows all integer regime endpoints can be computed exactly, even when f is discontinuous in its discrete derivative.

## 5. Partition by optimal-state regimes, not by paths

A naive symbolic propagation of every path's regimes could be exponential. Instead, use the monotonicity of the **optimal DP state** H_v(p) itself. It is nondecreasing in p (absent treated as -infinity), by induction through the DAG. Each arc's regime is selected at H_u(p), the optimal state at its tail, so each arc input threshold changes its truth value at most once.

For every arc regime boundary t (lower endpoint, and upper endpoint plus one) at tail u, find the least starting allocation p with H_u(p)>=t. This is also strongly polynomial: use a backward threshold DP from state u to start. For a monotone piecewise transfer F_e define
```
I_e(z) = least admissible x with F_e(x)>=z,
```
or absent if none. Scan its polynomially many pieces and invert the affine/floor inequality (or constant), clipping to the piece. Valid inputs form an upper interval in the physical state range. Set the required value at u to t; traverse preceding states in reverse order, taking at state v the minimum of I_e(required at w) over edges e:v->w with a nonabsent required value. By monotonicity and DAG path composition this is exactly the least input enabling some path to the target threshold. At the start restrict to [0,S]. Each backward pass is polynomial and independent of count magnitudes.

Collect 0,S+1 and all such crossing values in [1,S]. There are O(n^4) boundaries in total. In any resulting integer interval [L,U], the regime of each edge at the **actual best tail state** is fixed, including whether the edge is absent. Evaluate at L to identify these regimes. Omit absent edges; extend each remaining regime formula to all integer inputs, forgetting its own domain temporarily. The extended formulas are nondecreasing on all integers.

**Exact abstract recurrence.** On [L,U] the max recurrence on this abstract DAG still equals the actual DP at every state: by induction the best tail value is unchanged and lies in the selected regime, so its image is exact; taking the maximum over incoming edges reproduces the real value. Extend formulas on -infinity by -infinity. Equivalently, on this interval H_v(p) is the maximum of the globally extended compositions along all start-v paths. Some nonoptimal abstract paths may individually use out-of-regime values; this is harmless and does not claim their physical feasibility. The maximum is exact because each formula is monotone and applied to the **optimal** predecessor, and actual reconstruction will re-evaluate the ordinary DP at the found p. This distinction is essential: it is not necessary to enforce every path's regime constraints separately.

It remains to decide whether some path composition G(p) >= p on [L,U] without enumerating paths or p. The following independent DAG lemma solves that problem.

## 6. Dyadic-floor DAG lemma: split at minimum cumulative exponent

Let an arbitrary finite DAG have a start s and finish t, each edge a constant, an integral affine map 2^e x+c for e>=0, or floor((x+c)/2^{-e}) for e<0, all on the integers. Given [L,U], decide if any path composition G satisfies G(p)>=p at some integer p in [L,U]. Suppose every path's sum of absolute exponents is at most M. The algorithm is polynomial in DAG size and M, and strongly polynomial when M is polynomial in the combinatorial size (as it is here).

Evaluate the max-path DP at L. If successful, done. Otherwise **no successful path can contain a constant**: its entire composition would be constant, and success at any p>=L would imply success at L. Discard constant edges.

For an edge of exponent e, its inverse threshold J(y)=min{x in Z:F(x)>=y} has exponent -e:
```
F(x)=2^e x+c        => J(y)=ceil((y-c)/2^e)
F(x)=floor((x+c)/2^d) => J(y)=2^d y-c.
```
Ceiling is represented by adding 2^e-1 inside the numerator of a floor. For a path, inverse thresholds compose in reverse order, since F(x)>=y iff x>=J(y). This uses both directions of the equivalence, not an approximate inverse.

Consider any path without constants, and the cumulative sum of its edge exponents starting at zero. Choose a vertex v attaining a minimum of these sums along the path, including endpoints. Reverse its prefix and use the inverse edge maps; keep the suffix forward. Both pieces now have nonnegative cumulative exponents starting at v. For any composition with that property, from integer input z the output is **exactly affine**
```
2^E z+b
```
where E is the total exponent. Proof by induction: multiply and add on an increasing edge; on a decreasing edge the current exponent is at least the divisor's exponent, so the variable term divides exactly and only the intercept is floored. The resulting intercept is simply the edge map applied to the old intercept. This is also valid for negative z and negative intercepts.

Consequently, for the chosen split the prefix inverse has form p_min=Q z+b with Q=2^q, q>=0, and the suffix forward output has form A z+c with A=2^a, a>=0. The path succeeds for some p in [L,U] iff there exists integer z with
```
Q z+b <= U,
A z+c >= L,
(Q-A) z <= c-b.
```
Necessity: choose z equal to the actual prefix output at the successful p. Sufficiency: choose p=max(L,Q z+b); the inverse threshold guarantees prefix output at least z, and suffix monotonicity gives G(p)>=A z+c>=p. These three linear inequalities in one integer are solved by floor/ceiling division, also when Q=A.

**Optimize all prefixes and suffixes without enumerating paths.** Try every possible split vertex v. On the forward DAG from v, augment each vertex by accumulated exponent E in [0,M]; start with E=0 and intercept 0. For an edge of exponent d, allow E+d>=0 and update intercept by applying its map. Keep only the largest intercept for each augmented state. This is exact by monotonicity, since all represented maps have the same coefficient 2^E. In the reverse DAG from v, with inverse threshold edge maps, keep the smallest intercept at each exponent. Read maximal c at t for each a, minimal b at s for each q. Both optima are attained by paths. Their concatenation is a valid original path: the DAG is acyclic, and the prefix and suffix can intersect only at v. For each exponent pair (q,a) test the three displayed inequalities using these optimal b,c. Increasing c and decreasing b only relaxes the inequalities, so it suffices to retain the one best intercept of each exponent. Every successful path has a minimum-exponent split among those tested. Every success returned produces a p satisfying the max recurrence. This proves the lemma.

For the interval DAG, an edge i->j has absolute exponent <=j-i, so every path has M<=h=n, even though its edge coefficients can be exponentially large. Thus exponent states and all split/pair checks are polynomial. This is the step removing the potentially exponentially many phase offsets of floor compositions across alternative partitions. A direct search for a fixed point of a monotone map need not be fast; no such search is used.

## 7. Complexity, reconstruction, and scope

For a duplicate order with O(n) vertices there are O(n^2) interval arcs, each built in O(n^4) operations using symbolic reverse sweeps. This is O(n^6). O(n^4) arc thresholds are each located by an inverse DP scanning O(n^2) arcs with O(n^2) pieces, costing O(n^8) in total. O(n^4) global regimes are processed. In a regime, evaluating/identifying edge formulas costs at most O(n^4). In the dyadic DAG lemma there are O(n) possible split vertices, O(n) exponent states per vertex, O(n^2) edges and O(n^2) pairs per split; total O(n^4) operations per regime. Thus O(n^8) per root, O(n^9) over roots (ordinary gap-cut decisions are cheaper). These counts depend on n only. All intermediate integers have polynomial bit length: reverse sweeps use additions/subtractions and doubling along at most polynomially many stages; profile slopes <=2^h, piece endpoints are obtained by integer division, and path intercepts compose only polynomially many powers of two with total absolute exponent <=n. In particular no operation enumerates an interval of pebble counts or residues of size 2^h.

Re-evaluate the real DP at the chosen split p, store parents, recover the alternating intervals, and use the reverse greedy batches for each required sink amount. The sources' allocations fit their original surplus, sinks meet both contributions, and interior vertices belong to one interval. The union gives valid balances on the original graph; cancel cycles if needed and execute topologically. The batch list has polynomial length. This proves constructive simultaneous-target solvability in the claimed class, not computation of worst-case pebbling numbers or arbitrary move-cost algorithms.

Corollary: the scalar articulation-composition theorem of Agent27 applies also to blocks admitting supplied circular clique-span orders. For the strongly polynomial fixed-cost claim combine with the signed-root dual/rounding bracket of [Agent27](agent27-strong-block-gain.md); the bracket has polynomial bit width independent of initial magnitudes. This is an application of the already recorded composition result, not a new independent original count.

## 8. Exact reproducibility and remaining checks

Run `python3 sims/check_dyadic_allocation_agent5.py`. The standard-library implementation is for path/cycle powers (its reverse profile routine also accepts arbitrary connected umbrella left-neighbor vectors). Seed 166405:
* 103,730 reverse-minimum/profile comparisons against the prior forward directed greedy on path powers;
* 44,959 such comparisons on nonuniform umbrella orders;
* 5,000 random abstract dyadic DAG comparisons with exhaustive integer allocation (including negative inputs, constants and both exponent signs);
* 1,800 duplicate-source instances against every split p;
* 2,500 full circular instances against literal unrestricted move-state search; all 1,489 accepted witnesses checked for balances and legal topological replay;
* one 801-bit instance with replayed witness.

All passed locally. Tests support the analytic proof, do not replace it; in particular general circular orders are established by the structural and reverse-oracle proofs, not by claiming the path-power implementation exhausts that class. No Lean formalization is claimed for this algorithm. Independent reviews should focus on the reverse exchange with a one-pebble odd reserve, monotone threshold inversion, the exact optimal-state regime recurrence, and the minimum-exponent split lemma. The prior C6 unused-gap obstruction and noninterval split examples remain valid; both are handled by this method. The external novelty assessment for the new companion remains pending.
