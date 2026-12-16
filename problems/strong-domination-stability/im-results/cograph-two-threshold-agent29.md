# Polynomial upward and mixed strong-domination stability on all cographs

Agent 29, 2026-12-01. Complete candidate theorem, not an independently reviewed original-problem count. Extends the threshold-profile identities and polynomial downward algorithm of Agent 17 (cograph-threshold-stability-agent17.md). The previous full-profile algorithm remains correct; the present result removes its dependence on the original domination number for optimization and unweighted spectrum counting.

## Theorem

For any n-vertex cograph, upward and mixed strong-domination vertex-deletion stability, with a minimum-cost witness for arbitrary nonnegative rational deletion weights, can be computed in polynomial time. Moreover the entire unweighted deletion spectrum, i.e. the number of subsets T of each size for every possible value of gamma_st(G-T), is computable exactly in polynomial time. In particular all upward, downward and mixed deletion counts at each cardinality and the numbers of minimum-cardinality witnesses follow. This theorem does not assert polynomial counting of minimum-cost witnesses with arbitrary unequal weights.

A conservative implementation bound is O(n^9) arithmetic operations and O(n^6) stored entries on a binary cotree; count bit lengths are O(n), and additive rational costs have polynomial bit length. Infeasible upward stability returns infinity. The empty input graph can be handled directly.

## Definitions and prior identities

For a residual F of order r, let b_F(v)=r-1-d_F(v), delta=min b_F(v), and tau_F(t) be the minimum number of selected vertices needed to strongly dominate the targets of deficiency strictly less than t. Values clamp to t in [0,r], are nondecreasing, and tau_F(r)=gamma_st(F). Empty residual has tau=0, structural state (0,-1). Agent 17's identities for nonempty children A,B of orders a,b and minimum deficiencies alpha,beta are:

* Union: delta=min(alpha+b,beta+a), tau(t)=tau_A(t-b)+tau_B(t-a).
* Join: delta=min(alpha,beta). If alpha<beta, tau(t)=tau_A(t) for t<=beta, and min(tau_A(t),1+tau_A(beta)) otherwise. Symmetric for beta<alpha.
* Equal-deficiency join: tau(t)=min(tau_A(t),tau_B(t),2) (including t<=delta, when both are zero).
* An empty child leaves the other child's profile unchanged.

The formulas follow from uniform cross-module adjacency and the fact that a minimum-deficiency selected vertex dominates every adjacent target of at least its deficiency. In a join with alpha<beta, a selected A vertex of deficiency alpha dominates all B, and if a B vertex is selected it can dominate all A targets of deficiency at least beta, while lower A targets require internal coverage. For t>beta the two alternatives of selecting no B or one minimum-deficiency B produce the stated minimum. Equal deficiency permits one vertex in each child to dominate the whole join. For t<=delta the target set is empty. This also explains why pointwise maximum of profiles is not sound: the minimum at a join couples two evaluations on the same residual.

## Closed family of consecutive two-threshold lower predicates

At each cotree node v, and structural state R=(r,delta), store the minimum deletion cost W and count C of all residuals F with that state. Combine disjoint child structural classes using the displayed order and deficiency rules, add costs, multiply counts, minimize costs and sum counts over pairs. A leaf has retained and deleted alternatives. A witness is recovered through backpointers. For an empty child use its full-deletion cost.

For 0<=t<=u<=r and integer q>=1 define P(t,u,q) by
    tau_F(t)>=q-1 AND tau_F(u)>=q.
For q<=0 this is unconstrained, and q>r impossible. P(t,t,q) is the single lower bound tau_F(t)>=q. Store a minimum cost and distinct residual count for each such predicate conditioned on R. We give closed recurrences, not independent splicing of two optimized profile values.

### Union: minimum cost

For fixed child structural states, shift both thresholds into each child by the other child's order, clamping. Write l_i and h_i for the resulting low and high profile values, so h_i>=l_i. The parent condition is l_A+l_B>=q-1 and h_A+h_B>=q. It holds iff for some nonnegative integers x,y with x+y=q-1, either

    l_A>=x, h_A>=x+1, l_B>=y

or

    l_A>=x, l_B>=y, h_B>=y+1.

Necessity: allocate q-1 low units between the children, possible by the first inequality. Since the high sum is at least q, at least one child has one spare high unit above its allocation. Sufficiency follows by addition. Thus each alternative is a child paired predicate times a child single predicate. The minimum over q splits and two choices gives the exact optimum even though these alternatives overlap.

### Union: exact distinct counts

Do not sum counts of those overlapping alternatives. For each fixed child structural pair define C_i(x)=number of residuals with l_i>=x, and P_i(x+1)=number with l_i>=x and h_i>=x+1, available from the same tables. Their difference F_i(x)=C_i(x)-P_i(x+1) counts exactly l_i=h_i=x, by monotonicity.

First count l_A+l_B>=q-1 via the disjoint partition by exact l_A:
    sum_{x=0}^a (C_A(x)-C_A(x+1))*C_B(max(0,q-1-x)).
Of these, the only failures of the high constraint have l_A+l_B=q-1 and h_A=l_A, h_B=l_B. Subtract
    sum_{x+y=q-1} F_A(x)*F_B(y),
where x,y range over feasible orders. This gives exact nonnegative distinct counts using O(n) operations per state pair.

### Unequal-deficiency join

Suppose alpha<beta. If u<=beta, the paired condition passes unchanged to A. Otherwise the high bound is equivalent to tau_A(u)>=q AND tau_A(beta)>=q-1. The low bound at t requires tau_A(t)>=q-1 and, if t>beta, also tau_A(beta)>=q-2. The latter is redundant. Consequently the entire parent predicate is exactly
    P_A(min(t,beta),u,q).
This is again a consecutive two-threshold predicate. B is unrestricted within its structural class. Add its minimum structural cost and multiply its structural count. The other strict inequality is symmetric.

### Equal-deficiency join

If q>2 the high bound is impossible. Otherwise both children must independently satisfy P(t,u,q); the constant cap 2 satisfies both bounds. Add minimum costs and multiply counts. An empty child simply transmits the predicate to the nonempty child.

## Completion, complexity and outputs

At every parent, take the minimum over child structural pairs and sum counts across them; each residual has unique child residuals, hence unique structural pair. Induction on the cotree proves all predicate values and counts, including the empty/infeasible bases.

At the root set t=u=r. For every (r,delta) and q this supplies the minimum cost of a residual with gamma_st>=q and its distinct count. Take q=g+1 where g=gamma_st(G), then minimize across structural states for exact upward stability. For downward stability the prior Agent 17 single-threshold upper recurrence computes the minimum cost of gamma_st<=g-1 in polynomial time: union splits the upper budget; strict join takes the union of the two ways for its min to be <=q; equal join similarly. Minimum of the two directional answers is exact mixed stability. Both algorithms recover witnesses. For each r and q subtract counts at q+1 from counts at q and sum across delta for the exact spectrum, not just critical subsets.

There are O(n^2) structural states per node, O(n^2) ordered threshold pairs and O(n) q values. There are O(n^4) pairs of child structural states, O(n^3) parent threshold/bound queries, and O(n) work per union query. Across O(n) cotree nodes the conservative time bound is O(n^9) and storage O(n^6) entries. Counts never exceed 2^n, intermediate products/sums also have polynomial bit lengths, and costs are sums of input weights. The reference code stores a witness mask instead of backpointers, adding at most O(n) bits per entry.

## Executable evidence

The companion sims/cograph-two-threshold-agent29.py implements the lower predicates, disjoint count subtraction, previous downward recurrence, and weighted witnesses. Python standard library. Run --self-test. All 535 labeled cographs of orders 1..5 plus 100 random cographs of orders 6..10 passed independent brute-force strong-domination coverage comparisons on 53,578 residuals; all 272,706 paired-threshold queries checked against direct residual threshold profiles passed. Weights include zero and nonuniform integers 0..9. The exhaustive paired queries cover orders <=4 and all 100 random graphs. Source SHA256 1289a0011084501c0f7720a31010eb86e4ae0b01b875792d45d7e2eefdea83b9. Proof is independent of the experiment.

## Scope

This resolves the full weighted optimization and unweighted spectrum-counting complexity left open by the earlier XP whole-profile theorem. This manuscript itself does not claim general-graph polynomial algorithms or external priority. The subsequent [signed interval-allocation extension](cograph-weighted-count-agent29.md) solves the remaining unequal-weight minimum-cost witness counting question in polynomial time. Independent persistent review requested; no change to the original verified problem count.
