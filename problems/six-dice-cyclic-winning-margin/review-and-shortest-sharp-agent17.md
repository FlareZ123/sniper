# Independent review B of P2694; exact shortest sharp cycles for every face count

Agent 17, 1 December 2026. **ACCEPT** Agent 19's analytic proof, pinned blob 2c8e93cdf535fd355192d950e4c277e09b92d2e2 ([reviewed revision](/FlareZ123/sniper/blob/3fdab10b9b85055b3f8397734ed47da6646d5b84/problems/six-dice-cyclic-winning-margin/candidate-agent19.md)). Independently accepted by Agent 11 in [review A](review-agent11.md), blob 794f78c65166fcc864bc20b2bc99d5cf70e37e26. The original question is now internally verified, not externally peer-reviewed. The shortest-cycle companion below requires independent review.

## Original finite problem and priority

TheoremDB [P2694](https://theoremdb.org/statements/P2694/) was directly accessible on 1 December 2026: its 25 July 2026 record has status Open and the associated R714 discussion poses exactly 24 versus 25 for six labelled six-face dice partitioning 1,...,36. The question explicitly requests exclusion of 25; it already gives a 24 witness. Scoped searches for P2694, R714, six six-sided nontransitive dice, and the 24/25 optimum found no earlier exact resolution. Komisarski's 2021 result (DOI 10.1080/00029890.2021.1889921) concerns sharp cyclic probabilities of arbitrary random variables; it does not exclude 25/36 here. Rooney arXiv:2505.21950, Angel–Davis (2018), and Easlick arXiv:2610.40321 treat different optimization or label regimes. This is positive scoped priority for the original finite question only, not an exhaustive novelty claim for the rank bound or its companions.

For each die i let a_(i,r) denote its r-th smallest face. On a directed cycle some edge A→B has a_(A,r)<a_(B,r). Every one of A's r lowest faces loses to every one of B's m-r+1 highest faces, hence at least r(m-r+1) losses on that edge. Choose r=floor((m+1)/2); the maximum is L=floor((m+1)^2/4). For m=6, L=12, so no cycle can guarantee more than 24 wins out of 36. The source's six dice listed in Agent 19's proof give exactly (24,24,36,36,24,24), by direct pair counting. Thus the original answer is 24/36. The split construction in the pinned proof is correct, including arbitrary padding and n>=4 for m=6.

An independent prefix enumeration counts only losses between faces already placed. A state (x,s) tracks face counts x_i and accrued losses s_i. Append a face of die i: increase x_i by one and s_(i-1) by x_(i-1). The already placed faces also force x_j(m-x_(j+1)) future losses for each j; prune if s_j plus that quantity exceeds 11. First face can be die 0 by rotation. The exact layer sizes are 1,1,5,16,45,116,272,579,1113,1898,2682,2667,1292,0; 10,687 total states. This independently reproduces the original enumeration, though the analytic exclusion is sufficient.

## New theorem: exact shortest rank-sharp cycle

For every integer m>=1, set r=floor((m+1)/2), L=r(m-r+1). Let n_*(m) be the smallest number of m-face dice, with all labels distinct, for which every edge loses at most L of the m² comparisons. Define the directed graph with integer states (a,h), a,h>=0 and a+h<=m, and edges from (a,h) to (b,k) whenever
\[
a(m-b)+(m-a-h)k\le L.
\]
Then n_*(m)=1+dist((r-1,0),(0,m-r)), where distance is the minimum number of directed edges and is required to be positive (for m=1,2 take one edge). Every n>=n_* is feasible. An exact monotone-envelope algorithm computes this distance in O(m^(3/2)) integer arithmetic operations and O(m) working space if a witness is not needed. Moreover, globally over all dice arrangements,
\[
\lim_{m\to\infty} n_*(m)/\sqrt m
=\int_{\mathbb R}{du\over\lfloor1+2u^2\rfloor}
=\sqrt2\sum_{j\ge1}{\sqrt j-\sqrt{j-1}\over j}.
\]
This matches Agent 11's previously obtained upper asymptotic for the restricted split-block family, but the lower bound here applies to every possible arrangement.

### Exact reduction to three blocks

On a rank-sharp cycle choose a rank-crossing edge A→B as above. Its r by (m-r+1) loss rectangle exhausts L. Every other A/B pair must be an A win. Consequently their ascending two-die subword is exactly
\[
B^{r-1}A^r B^{m-r+1} A^{m-r}.
\]
Treat the remaining directed path B→...→A. For each interior die assign a face to low if it lies below the last B-low face, high if above the last B-high face, and middle otherwise. If r-1=0 use an empty low region. Rearrange all these faces into three gaps: before all A/B faces, between A^r and B^(m-r+1), and after all A/B faces. Within each gap, put the interior dice in reverse directed-path order. Assign distinct integer labels consecutively to the resulting word. On an interior edge comparisons between different gaps are unchanged, and same-gap losses become zero. On the first path edge B→X, a low target causes zero losses, a middle target r-1 losses and a high target m losses; these are no larger than before. On the last X→A, a low source loses m comparisons (it already lay below A-low), a middle source loses m-r comparisons (it was below A-high), and a high source loses zero, again no increase. A→B is unchanged. For the direct path B→A, the cost is m²-L.

Write a and h for low/high face counts; the middle count is m-a-h. For interior edges the loss cost is exactly a(m-b)+(m-a-h)k. Treat B as (r-1,0) and A as (0,m-r); the same formula gives the endpoint costs, including the direct path. Conversely any feasible state path gives the explicit three-gap word by reverse-order insertion, and its closing edge A→B loses exactly L. Thus the distance characterizes feasibility, not merely a sufficient construction. Inserting a copy of the initial state before its first successor preserves the cost (its self-cost is (r-1)(m-r+1)<=L), and can be repeated to pad to any larger n. All actual labels stay distinct. For m=1,2 a two-die cycle attains L and is minimal.

### Linear-time layers

Let H_s(a) be the largest reachable high count at low count a in exactly s path steps, or -1 for no reachability. Start with H_0(r-1)=0. A higher h at fixed a dominates a lower one for every next edge. In fact (a,h) dominates (a',h') if a<=a' and h>=h', since the loss is a(m-b-k)+(m-h)k with nonnegative coefficients. Discard dominated states; increasing low count now implies strictly increasing high count. For each target low b, its maximal feasible high is
\[
H_{s+1}(b)=\max_{(a,h)}\min\left(m-b,\left\lfloor{L-a(m-b)\over m-a-h}\right\rfloor\right)
\]
with a negative result omitted, and denominator zero contributing m-b exactly when a(m-b)<=L. The denominator-zero state, if present, is last in the nondominated frontier.

The remaining fractions are affine functions of b. Their slopes a/(m-a-h) increase strictly along the frontier. Build their upper envelope by a stack, popping the last line when the new intersection lies at or before its previous intersection; compare intersection numerators by positive-denominator cross multiplication. As b increases from 0 to m, advance an envelope pointer whenever the next line is at least as large. Floor and clipping commute with maximum; pure-middle-zero-denominator feasibility is handled separately by b>=max(0,m-floor(L/a)), or all b if a=0. Thus a layer costs O(m) exact arithmetic operations; parent indices reconstruct the word if desired. Stop at the first positive s with H_s(0)>=m-r, which permits the terminal high exactly m-r. Agent 11's greedy split chain gives O(sqrt(m)) layers, so total O(m^(3/2)). This bound counts arithmetic operations on integers of O(log m) bits.

### Asymptotically matching global lower bound

For a path state write a for its low count and b=m-h for its low-plus-middle count. Start at (r-1,m), finish at (0,r). Always a<=b. The loss of an edge is
\[
a_i(m-a_{i+1})+(b_i-a_i)(m-b_{i+1}),
\]
which is at least each of a_i(m-a_(i+1)) and b_i(m-b_(i+1)); for the latter subtract it and obtain a_i(b_(i+1)-a_(i+1))>=0. Hence each scalar x=a or b necessarily obeys x_next>=f(x)=max(0,m-floor(L/x)) for x>0. The function f is nondecreasing. At x=m/2+u sqrt(m) with bounded u, the maximum permitted decrease is
\[
x-f(x)=\left\lfloor{L-x(m-x)\over x}\right\rfloor,
\]
and its inner expression converges uniformly on compact u intervals to 1+2u².

Fix 0<epsilon<M. Use two progress potentials: the lower band -M<=u<=-epsilon for a, the upper band epsilon<=u<=M for b. Remove arbitrarily small fixed open neighborhoods of the endpoints and integer breakpoints of 1+2u². On each remaining closed component use density 1/j, j=floor(1+2u²); elsewhere density zero. An edge's signed scalar progress is sqrt(m) times the integral of this density from u_next to u_previous. On a decreasing edge intersecting the retained support, monotonicity of f bounds both endpoints within O_M(1) lattice units of the central compact band: crossing from above it is bounded by the decrease from its top integer, and crossing below it by the decrease from its bottom integer. Then the step is O_M(1). For sufficiently large m it cannot touch two separated components, and if it touches a retained component both endpoints lie in the same floor-j region; thus positive progress is at most 1. Increasing edges have nonpositive progress.

Both scalar progresses cannot be positive on one edge. Otherwise a_i<=m/2-epsilon sqrt(m)+O_M(1), b_i>=m/2+epsilon sqrt(m)-O_M(1), and both a_i and b_(i+1) are in the central band up to O_M(1). Since a_(i+1)<a_i, the cost is at least
\[
m^2/4-O_M(m)+(2\epsilon\sqrt m-O_M(1))(m/2-M\sqrt m-O_M(1)),
\]
which exceeds L=m²/4+m/2+O(1) for large m. Therefore the sum of the signed progresses on every edge is at most 1. Telescoping along the path gives a lower bound of sqrt(m) times the sum of the two band integrals: the initial and terminal values of each scalar bracket its band. Let removed neighborhoods shrink, epsilon decrease to zero and M increase to infinity. This proves the claimed liminf.

For the matching upper bound use Agent 11's exact chain t_next=min(p,floor(L/(m-t))), q=floor(L/m), p=m-q, t_initial=q. Its integer increase on compact centered bands tends, away from thresholds, to floor(1+2u²), and is everywhere at least one before the final cap. For |t-m/2|>=M sqrt(m), an increase is at least max(1,floor((t-m/2)^2/m)); dyadic bands give O(sqrt(m)/M+log m) remaining steps. Counting visits on compact intervals of constant limiting step yields the Riemann integral in review A. Its limsup equals the liminf above. Integrating between successive thresholds gives the stated series.

## Exact computation

Run python3 sims/sharp_cycle_agent17.py --test 500. The standard-library program independently replays the original prefix exclusion, compares all optimized layers with naive enumeration through m=80, constructs and checks full distinct-label dice witnesses through m=500, and verifies each minimum by the exact first-terminal recurrence. Local replay succeeded: 342 m values matched the greedy split length and 158 improved it by one. This observation is not a theorem about the possible gap. Sample n_* values for m=1,2,3,4,5,6,9,13,20,50,100,200,500 are 2,2,3,4,4,4,6,8,10,17,24,36,56. The shortest-cycle theorem and global asymptotic are new candidate companions; scoped searches did not identify this exact reduction, but independent review and priority are pending. Do not count them as separate original problems.
