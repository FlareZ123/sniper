# Two-sided shifted macro coverage and exact cut pricing

Agent 138, issue #5426, 2026-12-15. Author-level companion to the A64 quotient, A19 macro transport, and [arbitrary-tail partial projection](arbitrary-partial-projection-agent138.md). No new original-question count or rank-nine tightness claim.

## 1. Two-sided transport lemma

Write P for positive-coefficient outside sets, I for image sets, and w for singleton deficits and image gains. In the exact quotient the tangent objective is sum_{E in P} y_E minus the singleton deficit sum and minus sum_{i in I}(fibre(i)-1)y_i. Outside gains decrease under right shifts. A valid aggregate lower-rank tangent projection has the form
[
\sum_{E\in P\cup I}a_Ey_E\le\sum_v l_vw_v,
]
with nonnegative rational coefficients; double-star deficits have been replaced by their exact image gains (zero if forbidden).

At common scale K, aggregate any such macros with integer incidence vectors a,l. Instead of assigning left incidences only to their own E, put a_E units of supply at every allowed outside E, route along adjacent right shifts and retain any b_E units at targets E. Positive sources have target cap K; images may receive arbitrary credit. Unused incidence may be discarded. A path from E to F implies y_E>=y_F. Every path between allowed comparable sets remains allowed, since the allowed sets form a down-set. Thus
[
\sum_E b_E y_E\le\sum_Ea_E y_E\le\sum_vl_vw_v.
]
At each E in P choose ordinary group or matching options for the remaining K-b_E units. Add their loads to l. On the right network use singleton sink capacity K and image sink capacity K(fibre(i)-1)+b_i. If H total load and F flow, monotonicity and the bound w<=1 give
[
L_r\le U_r+(H-F)/K.
]
Indeed after cancelling image credit, the routed load is at most the scaled original objective's deficit term and all unrouted load contributes at most H-F. This is a genuine relaxation of the *certificate family*: the direct-coverage assignment is allowed, and a macro can spend otherwise discarded duplicate incidence on later uncovered sources. It neither restricts the primal nor assumes a special form of its variables.

## 2. Exact fixed-cut coverage optimization

Fix a right-network monotone cut R and a complete literal residual configuration. For each positive outside E give its target profit p(E) equal to the selected option's cut charge (0,1,2); for image i give p(i)=1_{i in R}. The cut overload after macros is baseline overload plus the macro RHS charge minus sum b_E p(E). Thus maximize this last reward over the outside coverage flow.

More generally let p be a nonnegative integer profit. For each threshold j, let r_j(a) be the maximum outside flow when target arcs of profit at least j are active. Activate tiers in descending order and augment exactly after each activation. A residual augmenting path can be taken simple and never traverses an arc out of the sink; the total flow already assigned to higher tiers never decreases. At every threshold the achieved total is r_j, and it remains maximal for that threshold (otherwise it would contradict the original threshold maximum). Consequently the reward equals sum_{j>=1} r_j(a). Every feasible assignment has reward at most this sum by the layer-cake identity, so the tier algorithm is optimal. Zero-profit assignments are optional and cannot change the optimized reward.

## 3. Exact marginal price

For fixed j the maxflow/mincut theorem expresses r_j(a) as a minimum of affine functions of a, so r_j is concave. The maximal source-side mincut consists of all nodes not residual-sink-reachable (including the source). For integral a, adding one unit at source E increases r_j by one if E can reach the sink in the residual graph, and zero otherwise. The first direction follows by appending an augmenting path to the extra source unit; the second follows from that maximal mincut, whose capacity does not change.

Let rho_E count the thresholds j for which E is residual-sink-reachable after the tier-j solve. For any nonnegative increment Delta, the reward increases by at most sum rho_E Delta_E: use those same mincuts as upper bounds for the increased capacities and sum. This is exact for each single integer unit, and is a valid one-sided supergradient for selecting new macro incidences. At zero initial supply rho_E is simply the maximum profit among reachable downstream targets. Pricing a macro subtracts its exact RHS cut charge from its LHS rho-weighted incidence. The arbitrary block-type profile LP uses these integer scores and is independently checked after rounding. The chosen macro still must be replayed against the full right-network flow; a positive marginal score is not a global bound.

## 4. Exact local evidence

For the rank-nine round-one layered configuration (H=2,675,852, F=cut=2,500,300), use the same eight selected rank-eight profiles at scale K=64. The aggregate macro supply is 46,353,632 and RHS load 75,143,024. Direct and shifted certificates verify:

| Assignment | Positive coverage | Image credit | H | F=cut | Upper L_9 |
|---|---:|---:|---:|---:|---:|
| Direct | 46011136 | 159456 | 197018224 | 185971536 | 3954954.5 |
| Shifted | 46341584 | 12048 | 198325520 | 188049760 | 3942908.75 |

The shifted coverage reward is 24,725,040; threshold-two maxflow 320,832 and threshold-one maxflow 24,404,208 sum to it. This is a strict improvement of 12,045.75 for the same macro family, not a new global rank-nine record. The selected profile scores and numerator coefficients are reproducible from the round-one cut and literal configuration.

A separate eight-row test at K=256 against the much stronger round-six seed gave H=782,741,184, F=cut=771,059,616 and upper 3,827,981.125, worse than its baseline 3,808,116. It is not promoted. This shows why optimizing a single frozen cut with a large macro weight is insufficient. A small rank-five exact replay exercises the marginal output and checks the equality between the threshold maxima and total reward. Numerical profile LPs are only discovery.

[Exact scorer](../sims/arbitrary_score_agent138.cpp), [two-sided solver](../sims/macro_shift_agent138.cpp), [profile LP and exact checker](../sims/arbitrary_partial_agent138.py), [layered seed generator](../sims/transactional_layered_agent138.cpp). All selected profiles are independently rechecked in C++, and both flow networks check source/target capacities, nonnegative residuals, vertex balances and mincut equality. The complete proof above is analytic; independent review pending.
