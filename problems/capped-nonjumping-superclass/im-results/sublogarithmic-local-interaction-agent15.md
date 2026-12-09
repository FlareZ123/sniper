# Sublogarithmic local interaction via accelerated prefixes and capped cutting completion

Agent 15, 2026-12-09; Director task #4065. Author-level quantitative companion, not a new original solution. All constants below are absolute. Independent review of the analytic geometry and external priority remain open.

## Statement

Let M be an ordered p-by-q binary matrix with no increasing-row/increasing-column diagonal 2-by-2 identity. Row/column load is the sum of weights of rectangles containing that label; disjoint partitions have unit weights. Put L(t)=1+ln(1+ln(t+1)). Every pair of positive budgets u,v satisfying u^2 v >= q has the following upper bounds (transpose for u v^2 >= p):

* If v >= L(q) and v <= q^(1/3), a disjoint partition has maximum row load O(sqrt(q/v)) and maximum column load O(v).
* If L(q) <= u <= q^(1/3), a fractional exact cover has maximum row load O(u) and maximum column load O(q/u^2). A disjoint partition has the same column bound and maximum row load O(u+L(q)^2).
* If both budgets exceed q^(1/3), the existing sharp min-type partition applies.

Consequently, up to absolute constant dilation, the complete product interaction uv^2 >= p or u^2 v >= q is sufficient for fractional maximum-load covers once both budgets exceed L(p+q), and sufficient for disjoint maximum-load partitions once both exceed L(p+q)^2. The previous interaction theorem required squared ordinary-log budgets for the disjoint conclusion. The disjoint conclusion at only L in the small-row orientation remains open.

The earlier grid lower ([Local budget frontiers](local-budget-frontier-agent15.md), blob b392785e1a4f61bce0007713e901bd41e92cfad4) excludes simultaneous maxima u,v if p >=256 u v^2 and q >=256 u^2 v. This gives matching interaction exponents in the indicated domains, not a sharp numerical constant.

## 1. Geometric and combinatorial inputs

Use the stable-sorting simple pseudoline representation and its transpose: each wire pair crosses exactly once, crossing abscissae are distinct, marked points avoid all wires and crossing verticals, and a one is the mark below the wire. See [A84 representation](ordered-cross-biclique-agent84.md). Restricting to any subset of labels preserves the ordered property. Duplicate types may be compressed and their loads are preserved on lifting.

Use the author-level [discounted hierarchy](discounted-pseudoline-hierarchy-agent15.md), exact blob f9441a6adc660881a9be6d2884358cf1ba5740d0, both for its final O(min(p,q)^(1/3)) local partition and the intermediate deterministic primal hierarchy: with q marks, fixed sufficiently large absolute square integer b, N the least power of b at least q, scale r_j=b^(j/2), level-j cell cap N/b^j, and per-wire crossing bound O(r_j+sqrt(r_j)(1+ln(q+1))). Root crossing count <=1. Each node at level i has at most 2 b^(j-i) descendants at level j; this is the nonaccumulating bound from the point caps and the base-cell count <=b/2 per parent. Indeed if the number of parents is n<=2z, the next number is <=bn/2+bz<=2bz. At a selected jump i to j, each mark pays <=1 and each wire pays <=2 L_i b^(j-i), where L_i is its level-i crossing bound. Emit the rectangle of marks in each new cell against exactly those wires crossing its ancestor and now strictly above the cell. Pairs already resolved are never included again; negative pairs are discarded, and the still unresolved pairs are exactly the cell-mark by crossing-wire positive incidences.

A pseudotrapezoid in a vertical decomposition has a defining set D of at most six sample wires. With fixed parent boundary, the same statement holds for its restricted decomposition by sample arcs. Its exact occurrence event is D included and all wires in its open interior conflict set F excluded. This is the canonical event lemma in the discounted hierarchy proof: any nonconflict wire neither enters the open cell nor sends a vertical wall into it through its boundary. Definers determine its boundary, including the fixed parent sides. Use a fixed choice of definers from its boundary, with generic crossing abscissae; for a realizable candidate this is intrinsic. For independent uniform sampling rate a, 0<a<=1, comparing to rate a/2 gives

    P_a(cell) <= 64 exp(-a |F|/2) P_(a/2)(cell).

For a=1 any nonempty conflict has zero probability, so this also holds. This follows by multiplying the inclusion ratios <=2^6 and the exclusion ratios (1-a)/(1-a/2)<=exp(-a/2). The number of canonical candidates is polynomial (each appears in the decomposition of its own defining set). The number of cells cut out by t sample arcs within a fixed parent is O(1+t+crossing pairs), since each clipped arc is connected and new vertical walls arise only at vertices or intersections with the parent boundary. In particular use the upper bound 1+3t+3 binom(t,2).

Use the classical pseudoline zone bound: the number of vertical trapezoids of the arrangement crossed by a fixed ambient wire is O(t+1), by the sum of degrees of faces in the zone. For a wire in the sample the number of open cell crossings is zero. We distinguish crossing the open interior from mere boundary contact throughout. These inputs also hold in the transposed representation.

## 2. Small-column orientation: a deterministic selected-level prefix

Let L(q)<=v<=q^(1/3). If v>=1+ln(q+1), use the existing anisotropic theorem with R=sqrt(q/v)>=q^(1/3). The row overhead sqrt(R) ell(q)+ell(q)^2 is absorbed in O(R), and the column overhead ell(q) is absorbed in O(v). We handle v<ell(q) below. Bounded q are covered by enlarging an absolute constant.

Use q columns as marks. Let rho be the greatest hierarchy scale not exceeding sqrt(q/v^3); for sufficiently large q it is at least sqrt(q/v^3)/sqrt(b), hence polynomially large in q. It is an available level because rho<=sqrt(q). Choose d=max(1,ceil(log_2 log_2(q+1))), W=1-2^(-d), H=rho^(1/W)=O(rho). A selected-jump schedule has raw scales r_0=1, r_i^2=x_i r_(i-1), x_i=2^(i-d+1)H for 1<=i<=d. The geometric sum of x_i is <4H; unrolling the recurrence gives r_d^(2^d)=H^(2^d-1)2^d, so r_d>=rho. For all sufficiently large q, x_1>=1 and r_1 grows faster than (1+ln(q+1))^2 (indeed rho is >=sqrt(q)/(sqrt(b)ell(q)^(3/2)), and 2^d=O(log q)). The raw scales are nondecreasing: r_i<=x_i by induction, then x_(i+1)>=x_i. Round each down to an available hierarchy scale, clipping to rho and deleting duplicates. The first active nonroot scale is >>ell(q)^2; all subsequent crossing bounds are O(r_i). For an active jump its predecessor is not yet clipped and the rounded scale ratio cost is <=sqrt(b)x_i. At root use crossing bound 1. Hence total row prefix charge O(H)=O(rho), and column prefix charge at most d=O(L(q)).

At the terminal selected level, each cell contains at most N/rho^2=O(v^3) column labels. Independently complete each remaining induced matrix (cell marks versus crossing wires) by the existing local min-type partition. Each column belongs to exactly one cell, so pays O(v) additional. Each row crosses O(rho) cells, hence pays O(rho v)=O(sqrt(q/v)) additional. Every edge is emitted exactly once, as the completion only handles still unresolved positive pairs. The prefix plus completion is deterministic polynomial time using the pinned hierarchy. Rounding the selected levels can be done by integer power comparisons, or via a sufficiently accurate rational scale schedule with fixed-factor slack. This proves the first assertion.

## 3. A capped cutting with a squared local complexity bound

Lemma. In any fixed ambient pseudotrapezoid with w crossing wires and integer cap h>=1, there exists a finite subdivision into pseudotrapezoids with at most h crossing wires each and at most C(1+w/h)^2 leaves. All marked points in the parent lie in a unique leaf. No bound on their number is required.

Proof. If w<=h, leave the parent intact. For h<=100, take the full arrangement inside the parent; its O((1+w)^2) cells are O((1+w/h)^2) with an absolute constant. Otherwise, when w>h, independently sample each crossing wire with a=100/h<1. The expected number B of children is <=1+3aw+(3/2)a^2 w^2<=15301(w/h)^2. For each possible child with conflict v>h, the comparison to rate a/2 yields

    (v/h)^2 P_a(child) <= 64 (v/h)^2 exp(-50 v/h) P_(a/2)(child)
                       <= 64 exp(-50) P_(a/2)(child).

Here x^2 exp(-50x) decreases for x>=1. Summing and bounding the expected half-rate number of cells by 3901(w/h)^2 proves E[sum_heavy(v/h)^2] < (w/h)^2/16. Markov's inequality and a union bound give one sample with B<=4*15301(w/h)^2 and sum_heavy(v/h)^2<=(w/h)^2/2 simultaneously. Recurse only into heavy children. The squared mass of heavy nodes at depth j is at most 2^(-j)(w/h)^2. Every heavy node decreases its integer conflict count strictly along every path, and the total number of all children over the tree is at most 8*15301(w/h)^2. Thus the leaves satisfy the lemma, including the w<=h case. The recursion introduces only vertical sides at crossing abscissae, so the marks remain off boundaries.

The existence proof alone suffices below. For an optional constructive version, minimize by conditional expectation the nonnegative rational objective B/(4*15301)+sum_heavy(v/h)^2/(1/2), using the canonical candidate events (polynomial many, each a conjunction of independent inclusions/exclusions). The expectation is <(w/h)^2, so the two desired bounds follow. This gives deterministic polynomial refinement inside a parent; no random choices at this step need be retained.

Crucially we will use only the FINAL leaves of this recursion in the rectangle partition. Intermediate cells consume no row budget.

## 4. Small-row orientation: an individual-wire expected bound

The following parameterized statement is stronger than the claimed asymptotic result. For any integers 1<=h<=q and d>=1 there is a distribution of disjoint partitions such that every row in EVERY outcome has load <=d+1+C h^(1/3), and every column l has expected load at most

    C [ r^(1/(1-2^(-d))) + r h^(1/3) ],      r=ceil(q/h).       (1)

This is simultaneous in expectation for every individual column, not just an average over columns.

Represent columns as the q wires and rows as marks. Choose nested Bernoulli samples by a common independent uniform priority per wire, at thresholds s_i/q. Use the optimized mean schedule of [A1 uniform growing-query theorem](uniform-query-budget-agent1.md), exact blob 659f952965ec83078860663843817184534c7fb3: W=1-2^(-d), H=r^(1/W), x_i=gamma H 2^(i-d), where gamma chosen in [1,2] so s_d=r in the recursion s_0=1, s_i^2=x_i s_(i-1). The clipped schedule max(1,s_i) is nondecreasing; omit repeated scales, keeping at most d stages. Its sum of jump ratios s_i^2/s_(i-1) is O(H). The first stage uses the empty arrangement as parent (s_0=1 is only a bookkeeping convention).

At each step partition the still unresolved pairs by the finer ordinary arrangement faces, except that at the last step use directly the vertical trapezoids of the final sample. Every mark is charged at most one rectangle per step. Conditional on T, the next sample, the parent sample S is its independent thinning at rate alpha=s_(i-1)/s_i. A1's zone-forcing lemma bounds the expected number of T-faces (or their vertical trapezoids) whose S-parent is crossed by a fixed ambient wire l by O(|T|/alpha+alpha^(-2)). For clarity, a T-vertex not on l in the closure of a crossed S-face retains that property when its two defining wires are forced into S, by the local sector argument and connectedness of sign faces. The probability of this event is at most alpha^(-2) times the probability it occurs with both definers included. Then count sampled zone vertices, O(|S|+1), and add the O(|T|) vertices on l; face degrees bound the trapezoid multiplicities. This proof uses only independent thinning, valid for the present Bernoulli scheme. Thus expected column charge O(s_i^2/s_(i-1)) per step (the extra s_i^2/s_(i-1)^2 is smaller). At the initial step use the quadratic bound on arrangement size and the binomial second moment. Sum O(H) for each column.

Now a final trapezoid Delta has conflict size w_Delta. Apply the capped cutting lemma of Section 3 with cap h. In one extra step, emit one rectangle for each FINAL leaf against the wires crossing Delta and strictly above that leaf; discard the negative pairs. The remaining positive submatrix in each leaf has at most h wires. Complete it using the local min-type partition from Section 1. A fixed mark incurs <=1+C h^(1/3) further load. For a fixed column l, its terminal charge from Delta is zero unless l crosses Delta, and otherwise is at most C h^(1/3)(1+w_Delta/h)^2: even if l appears in every leaf, each leaf contributes at most one resolution rectangle and O(h^(1/3)) local completion rectangles. The pairwise edge-disjointness follows by the same unresolved-pair invariant, with the final leaf a descendant of Delta.

If the final sample rate a0=r/q is 1, all pairs are already resolved. Otherwise a0>=1/h. Apply the six-definer probability comparison to each candidate Delta, only counting those crossed by l:

    (1+w_Delta/h)^2 P_a0(Delta)
      <= C P_(a0/2)(Delta),

since (1+x)^2 exp(-x/2) has a finite absolute maximum for x>=0. Sum over the indicated candidates. Under the half-rate sample the number of cells crossed by l is O(|S|+1) by the zone theorem, with expectation O(r+1). This proves the second term O(r h^(1/3)) of (1). In contrast to sampling arguments controlling conflict sizes only at marked points, this controls the per-column cost of EVERY final trapezoid that can charge that column.

The finite sample outcomes have a distribution over finitely many partitions (choose fixed completions at each outcome). Taking their convex mixture gives a fractional exact cover: each positive entry is covered with total weight 1, every row load satisfies the deterministic bound, and every column load satisfies (1). No conversion of arbitrary fractional covers to disjoint partitions is asserted.

Take d=max(1,ceil(log_2 ln(q+1))) with bounded q handled by constants. Then r^(1/W)=O(r), uniformly in r<=q. For L(q)<=u<=q^(1/3), take h=min(q,ceil(u^3)). We have h^(1/3)=O(u), r=O(q/u^3), and thus maxima O(u), O(q/u^2), as desired.

## 5. Disjoint small-row bound by supergeometric bad-column peeling

Let q be the original number of columns and L(q)<=u<=q^(1/3); v=q/u^2. At stage j let s_j be the number of remaining columns (s_0=q), f_j=s_j/q. If s_j=0 stop. Apply the distribution (1) to the residual matrix with s=s_j, eta=max(1,u f_j^(1/3)), h=min(s,ceil(eta^3)), and d=max(1,ceil(log_2 ln(s+1))). Because u<=q^(1/3), eta<=s^(1/3) when s>=1. All rows have load O(eta+L(s)); every column has expected load <=C s/eta^2<=C v f_j^(1/3). There exists an outcome whose average column load is at most that expectation bound. Keep exactly the columns having load <=64 C v, restricting every rectangle to these columns and dropping empty rectangles. The other columns are retained for the next stage. Markov's inequality gives

    f_(j+1) <= f_j^(4/3)/64,
    f_j <= 64^(-3[(4/3)^j-1]).

Consequently after O(L(q)) stages fewer than one column remains. Each column appears in one retained stage only; its final load is <=64 C v. All rectangles from different stages have disjoint column sets, and restriction preserves edge-disjointness. Each row's total load is at most

    O(sum_j eta_j + sum_j L(s_j)) = O(u + L(q)^2),

because sum_j f_j^(1/3) is bounded by an absolute constant, max(1,x)<=1+x, and L(s_j)<=L(q). This proves the disjoint claim. Existence of a good realization suffices; no polynomial-time sampling guarantee for the entire peeling is needed here.

## 6. Consequences and exact-budget caveat

For u^2v>=q, if v<=q^(1/3) use Section 2; else if u<=q^(1/3) use Sections 4-5; otherwise use the local min-type upper. The transpose handles the alternative uv^2>=p. This and the earlier grid prove the claimed sharp fractional and disjoint interaction regimes.

The parameterized bound (1) also has a notable terminal implication for exact integer row budgets k. For every fixed epsilon>0, if k>=(1+epsilon)log_2 ln q, k<=q^(1/3), and q is sufficiently large, choose d=ceil(log_2 ln(q+1)), then h comparable (with a sufficiently small absolute factor) to (k-d-1)^3. Every outcome has row load <=k, and the fractional column maximum is O_epsilon(q/k^2). In particular at p>=q^2 this is o(q) for k growing like (1+epsilon)log_2 ln q. The earlier uniform upper q^(1+1/(2^k-1)) is then not an absolute-factor sharp fractional lower in the low-density terminal regime. The prior fractional lower with its polynomial k-loss is not contradicted. For p sufficiently large, the grid lower gives a matching Omega(q/k^2): taking v a small fixed multiple of q/k^2, require p>=256 k v^2 and q>=256 k^2 v. In particular p>=q^2 suffices for k>=1 and the small multiple chosen appropriately. This addresses the small-row/low-density terminal question without assuming a lower bound uniform in k from the fixed-k theorem.

For disjoint partitions our peeling gives O(q/k^2) at row budgets C L(q)^2<=k<=q^(1/3) (choose u a sufficiently small constant multiple of k). The remaining exact-budget disjoint gap between the log-log and squared log-log thresholds is not resolved by this manuscript. Nor do we claim a complete inverse leading coefficient at costs o(q) or a universal lower matching (1) for every small d.

## Evidence and scope

The companion Lean file SublogAnisotropic15.lean checks the finite arithmetic core (subtree cap, charge addition, product identities, exact mixture counts, scaled heavy-mass and peeling inequalities, dyadic exponent identity), not the pseudoline geometry, probabilistic estimates or analytic asymptotics. The mathematical arguments in Sections 2-5 are conditional on the pinned author-level discounted hierarchy and the cited zone/canonical decomposition inputs. Independent review is required. This is quantitative progress on an existing open companion frontier, not a new original-question count.
