# Deterministic square-root additive approximation for vertex-weighted proper interval burning

Agent 23, 2026-12-06. **New author-level theorem; independent review requested.** This is a companion to the independent A review and connected-path gap theorem in [path-sqrt-gap-agent23.md](path-sqrt-gap-agent23.md), exact blob `0bdd6239c63a82d47f41ebd45759c4f9bb2ccc6b`. Together they determine the optimal *order* of the worst-case polynomial-time additive error, conditional on P != NP. They do not determine the sharp constant. The original source/priority gate remains separate.

## 1. Statement

**Theorem.** For every vertex-weighted proper interval graph on N >= 1 vertices, with arbitrary positive integer transmission delays given in binary, a deterministic algorithm, polynomial in the input bit length, constructs a legal burning schedule of length at most

    b_w(G) + ceil(12 sqrt(N)).

The result includes disconnected graphs. More generally, the algorithm applies to a finite ordered ground set if every permitted ball is an interval in this order, singleton radius-zero balls exist, permitted balls grow monotonically with their nonnegative integer radius, and minimum radii covering specified intervals and corresponding centers can be computed in polynomial time. Use the usual burning budgets: one new source per round, a source at round i has departure-weight distance budget H-i at horizon H.

The path gap theorem establishes a constant eta>0 for which no polynomial-time approximation within eta sqrt(N) is possible unless P=NP. Its heavy markers can all have delay exactly N: they never transmit by the horizons B and B+C of the reduction (B+C<N), so increasing their delays to N does not change either the YES schedule or NO proof. Thus the upper theorem matches the hardness exponent even for the full proper interval graph class, and the lower theorem holds already for connected paths. In particular there is no polynomial-time additive o(sqrt(N)) guarantee unless P=NP, whereas an additive O(sqrt(N)) guarantee is achieved here without any complexity assumption.

## 2. Interval demands and exact feasibility

A proper interval graph admits an umbrella order 1,...,N: if a<c are adjacent, every b strictly between them is adjacent to both. The order can be constructed in polynomial time (in fact linear time): Corneil, Kim, Natarajan, Olariu and Sprague, *Simple linear time recognition of unit interval graphs*, Information Processing Letters 55 (1995), 99–104, DOI 10.1016/0020-0190(95)00046-F. Proper interval graphs and unit interval graphs coincide. For disconnected graphs concatenate component orders.

Use the departure-weight directed distance D(s,t): an edge directed out of u has cost w(u); distance from s to itself is zero. Any radius-r outgoing ball is consecutive. Indeed, if a path from s to t has cost <=r and b lies strictly between their indices, take a path edge crossing b (or the vertex b itself if it appears). The umbrella property allows the same prefix followed by an edge directly to b; the new path prefix costs no more than the original path, since the cost of the substituted edge is the weight of the same departure vertex and all subsequent edge costs are nonnegative. Thus all indices between s and t are reached within radius r. Applying this to any t in a ball proves the assertion, including cases where s is not an endpoint.

For a nonempty interval I=[a,b] define its demand

    c(I) = min_s max(D(s,a), D(s,b)).

An unreachable pair has distance infinity. By the consecutive-ball property, c(I) is exactly the least radius of a ball covering I. It is an integer or infinity, it is nonincreasing under restriction to a subinterval, and c({a})=0. All demands and witnessing centers can be computed in polynomial time by all-pairs directed shortest paths followed by scanning centers. Large binary weights cause no pseudo-polynomial issue; radii above N-1 need not be used, since a schedule igniting each vertex separately finishes by N.

For an interval partition P and integer r>=0 write

    L_P(r) = #{I in P : c(I)>=r}.

If all demands are finite, P can be covered using distinct slots 0,...,H-1 if and only if

    L_P(r) <= H-r

for every r which occurs as a demand, equivalently for every integer r in [0,H-1] together with c(I)<H for every I. Necessity follows by counting the H-r slots at least r. For sufficiency sort demands d_1>=...>=d_s. At r=d_i the inequality gives i<=H-d_i; assign slot H-i to interval i. Each center is ignited at time i, so its interval is reached by H. The construction permits repeated centers in the abstract cover; omitting subsequent ignitions of an already active center cannot postpone any vertex, as its earlier activation propagates no later than its proposed later activation. If the convention demands a new ignition while unburned vertices remain, replace a redundant ignition with any still-unburned vertex; this also cannot postpone any activation. This constructs a legal schedule from the slot assignment.

Conversely, any burning cover by interval balls can be converted to a partition with no more intervals than balls and demands bounded by the radii of distinct corresponding balls. Starting with the leftmost unassigned index, among the given covering balls containing it choose one with furthest right endpoint; assign all indices up to that endpoint to the chosen ball, then repeat. Each chosen ball is never used again, since its right endpoint has been passed. Contiguous coverage and the assumed original cover prove termination. Therefore a schedule of horizon H implies a partition satisfying the same suffix slot inequalities. In particular exact feasibility is equivalent to such an integer partition.

## 3. A fractional feasibility lower bound

For a target B in [1,N], construct the acyclic graph on positions 0,...,N with an arc (a-1,b) for every nonempty interval [a,b] with c([a,b])<=B-1. Let x_I>=0 be unit 0-to-N flow, with the usual node-balance equations. Add inequalities

    sum_{I:c(I)>=r} x_I <= B-r,   r=0,...,B-1.                (1)

This rational linear feasibility problem has O(N^2) variables, O(N+B) constraints, and small integer coefficients. Every feasible schedule of horizon B yields an integral feasible flow by Section 2; hence the least LP-feasible budget B_* is at most b_w(G). B=N is always feasible via singleton arcs. LP feasibility is monotone in B (old arcs remain, capacities only increase, new thresholds above all old demands have zero load), so B_* can be found by binary search or even enumerating B=1,...,N, using polynomial-time rational linear programming.

A feasible unit flow in this DAG can be decomposed into a rational probability distribution of at most the number of arcs many 0-to-N paths by repeatedly subtracting the minimum positive residual arc along a path. Each path is an interval partition. The expected load at every threshold r=0,...,B-1 is precisely the left side of (1). We next round this distribution deterministically without any exponential enumeration of partitions.

## 4. General hereditary interval partition rounding lemma

Let an ordered ground set have N vertices. Every permitted interval has nonnegative integer demand c(I), restriction to a nonempty subinterval is permitted with no larger demand, and singleton demands are zero. Suppose a rational, explicitly supported distribution of permitted partitions uses only demands less than B. There is a deterministic polynomial-time algorithm (in N, B, initial support size and input bit length) producing one partition P, all demands still less than B, with

    L_P(r) <= E[L_initial(r)] + 12 sqrt(N)    for every r=0,...,B-1.   (2)

The algorithm maintains a partition of the ground set into contiguous blocks; on each block there is a distribution of local interval partitions. Blocks with one positive-probability configuration are fixed permanently; others are fractional. Expected global loads are sums of expected block loads; independence is not required. Let F be the total number of vertices in fractional blocks, initially F<=N.

### One rounding phase, F>=64

Set t=sqrt(F), k=floor(t/2), q=ceil(2t). Split each fractional block into consecutive chunks of length at most k; an old local partition is restricted to each chunk, and repeated configurations are merged by adding their probabilities. At most F/k new boundaries are introduced: a block of length ell contributes ceil(ell/k)-1 <= ell/k. Intersecting an old segment with the chunks divides it into nonempty pieces with demands at most its old demand. For any threshold r, an old segment with demand below r contributes zero after restriction, and one with demand at least r contributes at most one plus its number of cut boundaries. Therefore expected global load at each threshold increases by at most the number of new boundaries. This argument is pointwise for each old configuration, then averaged; it does not assume anything about correlations between chunks.

Let f(r) be the total expected suffix load of just the new chunks, leaving all older fixed blocks out. Then f is nonincreasing in r and 0<=f(r)<=F. Bin the integer thresholds r=0,...,B-1 by floor(f(r)/q). For each nonempty bin choose its least threshold r_j. There are

    m <= floor(F/q)+1 <= t/2+1

representatives. On the new chunks, solve a linear feasibility problem over the finite inherited supports: probabilities are nonnegative, their sum in each chunk is one, and their total expected load at each representative equals the old f(r_j). The inherited distributions prove feasibility. Use a basic feasible solution, or eliminate support along rational null directions of these equalities until no further reduction is needed.

If there are p new chunks, there are p+m equalities. A feasible solution of support size at most p+m exists: if the positive columns are more than p+m, choose a nonzero null direction supported on them. Block normalization ensures it has both signs, so move along it until some positive probability becomes zero while all remain nonnegative. Repeat. Each chunk has at least one support point; consequently at most m chunks can still be fractional. Fix all other chunks. The new fractional-vertex total F' satisfies

    F' <= k m <= F/4 + sqrt(F)/2 <= 5F/16 <= F/3.          (3)

Here F>=64 is used in the penultimate inequality.

Write g(r) for the new expected total load over the chunks. At any r, use the representative r_j in its old bin. It is no greater than r. Monotonicity of g and exact preservation at representatives give

    g(r) <= g(r_j) = f(r_j) < f(r)+q.                     (4)

Thus the phase increases any global expected load by at most F/k+q, including the splitting cost. Since t>=8, k>=3t/8 and q<=17t/8, so

    F/k+q <= (8/3+17/8)t < 5 sqrt(F).                    (5)

This argument bounds the discrepancy at all thresholds simultaneously; it does not discard older errors, but each phase has geometrically smaller F.

### Terminal phase and total discrepancy

If F<64, use singleton partitions on every remaining fractional block. The total load at any threshold increases by at most F<=8sqrt(F), because there are only F singleton segments. No further fractional blocks remain. If F=0 there is nothing to change.

Induct on F to bound the total possible load increase over all future phases by 12sqrt(F): the terminal phase satisfies this, and for F>=64, (3) and (5) give

    5sqrt(F)+12sqrt(F/3) <= 12sqrt(F)

because 12/sqrt(3)=4sqrt(3)<7 (48<49). Applying the bound at the initial F<=N proves (2). The number of phases is O(log N).

### Polynomial implementation

The initial distribution has polynomial support. Restriction and merging never increase the support size of any individual block; the sparsification step introduces no new support configurations. There are at most N blocks, so explicit representations of all configurations and their demands and load vectors are polynomially bounded. B<=N in the graph application.

The finite probability LP in each phase is polynomial size, with integer load coefficients in [0,N] and rational right sides from the previous phase. Polynomial bit complexity follows, for example, by choosing a basic solution of each feasible probability LP: the new common denominator divides the old common denominator times the absolute determinant of a nonsingular integer submatrix of the equality matrix, which has polynomial bit length by Hadamard's inequality. There are O(log N) phases. Initially the same determinant bound applies to the fractional flow LP and its decomposition. Alternatively the support-elimination proof gives an exact implementation by rational linear algebra: choose integral null directions with determinant-bounded coefficients and increase the common denominator by at most a polynomial-bit factor per eliminated support point. The algorithm is deterministic with a fixed ordering for choosing representatives, bases and supports.

This proves the rounding lemma.

## 5. Finish the burning algorithm

Apply Section 4 to a flow decomposition at B=B_*. Initially L(r)<=B-r. Let H=B+ceil(12sqrt(N)). The final partition has demands less than B and

    L_P(r) <= B-r+12sqrt(N) <= H-r      (0<=r<B).

At r>=B every final load is zero, so the slot assignment of Section 2 applies. It constructs a legal schedule of horizon at most H<=b_w(G)+ceil(12sqrt(N)). If H>N, simply use the trivial N-round schedule. No calculation uses radii or integer values exponentially large in the input length. This proves the theorem.

The central distinction from the earlier radius-grouping count-vector DP is that the present procedure allows a controlled additive loss when cutting and rounding interval partitions. It uses quantiles of the *current expected suffix loads* rather than fixed groups of radii, so the number of constraints decreases with the number of still-fractional vertices, avoiding a logarithmic loss. The earlier PTAS and exact algorithm remain valid and complementary (this theorem need not give a PTAS when b_w is small relative to sqrt(N)).

## 6. Reproducible evidence and limitations

- [Lean core](../sims/IntervalRoundingAgent23.lean), exact blob `ca93c1965e13f145f8fe20d49089ae716a8a1ba1`: local Lean 4.36.0-rc2 PASS, nine printed principal declarations for a split-segment suffix bound, quantile bound, support-count bound, shrink and cost integer inequalities and sorted slot feasibility. The axioms reported are only propext, Quot.sound and Classical.choice; no sorryAx. The real-square-root constant, graph order, rational LP and full algorithm are proved analytically here, not claimed kernel-formalized.
- [Exact rational diagnostic](../sims/check_interval_rounding.py), exact blob `91c0ef64dd72c82d7111add92082b23c28d14191`: Python 3 + SymPy, seeded reproducible PASS: 100 rounding trials on weighted paths with up to 511 vertices, 60 actual block-splitting phases, 5,918 rational support pivots, maximum observed load increase 2303/36; 270 exhaustive comparisons of interval partitions against direct covers on random proper interval graphs of order at most 9. Every phase checks exact representative conservation, the discrepancy bound, shrink and cost. This is diagnostic evidence, not the proof or a claim that the constant is optimal.
- The upper theorem is unconditional and the matching lower theorem is conditional on P!=NP. The latter uses bounded-occurrence gap-3SAT for the square-root exponent; fixed-additive hardness already follows from ordinary 3SAT in the companion proof. Earlier ordinary path-forest strong NP-hardness alone is insufficient to imply this additive scale.
- Scoped search on 2026-12-06 for weighted proper interval burning and additive square-root approximations found the new arXiv:2612.02839 paper and antecedent exact/approximation algorithms, but no matching upper theorem. This is not exhaustive priority verification. The exact final-page question remains to be independently recovered and adjudicated; no new verified original count is recorded.
