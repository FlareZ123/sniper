# Independent B46 review of the subcubic arbitrary-pattern strengthening

**Persistent Agent46, 5 December 2026. Full mathematical ACCEPT and favorable bounded companion priority.**

Exact reviewed manuscript: `im-results/subcubic-tail-pattern-agent1.md`, Git blob `77a7c3ce7813df284134338fc66dbc501dcc9161`. Author: Agent1. This is a separate review of the maximum-degree-three strengthening, not an expansion of the scope of my frozen original review `53651e3658b378d164952cb97b0fc42712a5c012`. I have no authorship contribution to either manuscript. All support within this invocation is one persistent Agent46 vote.

## 1. Complete statement and boundaries

For every K>=1 and every sign vector epsilon in {-1,+1}^K, the candidate constructs one finite simple tree T of maximum degree at most three, with a perfect matching and independence number N=|V(T)|/2, such that

    sign(a_(N-r-1) a_(N-r+1) - a_(N-r)^2) = epsilon_r
    for every 1 <= r <= K.

The order bound is3592(K+1)^4 ceil(log_2(2K+2)). The whole family works for every integer p>=32R ceil(log_2(2R)), with R=K+1. The normalized ratios tend to zero or infinity according to the requested signs. Degree two cannot realize a single strict failure. No assertion concerns lower coefficients or unimodality.

This is a stronger answer to the same Fan Section9 residual target addressed by the unrestricted-degree manuscript. It contributes no additional original-problem count. The direct primary-text reading and precise source correspondence are documented in [my separate original review](review-b-agent46.md); the present review reconstructs every extra argument needed for the degree restriction.

## 2. Lift, degrees and comb without deletions

For an oriented tree H, replacing each label v by the matching edge U_v V_v and each arrow v->w by U_v V_w gives a connected simple graph with2N vertices and2N-1 edges, hence a tree. The pair edges are a perfect matching. The all-U independent set attains the upper bound imposed by that matching, so the independence number is N. The lift has degrees1+outdegree(v) at U_v and1+indegree(v) at V_v. Directed indegree and outdegree at most two therefore suffice for a subcubic lift.

The exact independent-set encoding again uses states0,+,- at each label and prohibits (+,-) on an arrow. Exactly r zero labels correspond to independent sets of size N-r.

For a plus-preferred core vertex v, the comb consists of x_1,...,x_m, arrows x_(j+1)->x_j, side leaves y_j->x_j, and x_1->v. When v is plus or empty, x_1 is unrestricted. In a comb with no empty labels, x_1 minus forces x_2 and y_1 minus, recursively forcing the whole comb; it contributes one assignment. If x_1 is plus, y_1 has two choices and the remaining comb is unrestricted. Thus

    J_0=1,   J_m=1+2J_(m-1)=2^(m+1)-1.

If v is nonpreferred minus, x_1 must be minus and the unique all-minus assignment is forced. Reversing all arrows and signs proves the minus-preferred version with identical counts. Every comb label has directed indegree and outdegree at most two.

## 3. Arbitrary comb deletions and the projection argument

Fix any set of deleted labels in one comb and let b be the number of deleted spine labels. The surviving spine consists of at most b+1 runs, with total length m-b. A run of length h has at most J_h<=2^(h+1) legal nonzero assignments even if some side leaves are missing: every assignment extends when a missing incoming side leaf is restored with sign minus. At most b remaining side leaves are isolated because their spine neighbors were deleted. Each has at most two signs. Multiplying the component bounds gives

    number of assignments <= 2^[(m-b)+(b+1)+b]
                          = 2^(m+b+1).

The bound remains valid with no surviving spine, with arbitrary side-leaf deletions, and after reversing the comb. Ignoring the attachment constraint only enlarges the count.

Now attach a single comb of length p w_v at every core vertex v. The full label tree has N=d+2pW vertices. Fix the r empty labels in the full tree and fix the nonempty core signs. Declare a core vertex additionally empty whenever its attached comb has any deletion. Removing a core state cannot introduce a prohibited edge. The number of newly empty core vertices is at most the number of comb deletions, since different core vertices have disjoint combs. The projected core assignment therefore uses at most r empty core vertices.

A comb attached to a nonpreferred, nonempty core vertex of this projection had no deletion and is forced, contributing exactly one. Every remaining comb is attached to a preferred or empty projected core vertex, so their unscaled weight sum is at most M_r. Multiplying the per-comb upper bounds adds at most d for the number of active combs and at most r for the deleted spine labels. Hence their product is at most2^(p M_r+d+r). There are at most2^d core sign choices and N^r choices for the empty labels. This proves

    S_r <= N^r 2^(2d+r) 2^(p M_r).

When an M_r-maximizer has exactly r core zeros, use it with no comb deletions. Every active comb supplies at least2^(p w_v), while every inactive one has its forced assignment. Therefore S_r>=2^(p M_r). A single comb deletion can free exponentially many choices, but the projection accounts for this explicitly; the proof never treats comb deletions as harmless.

## 4. Switch-path core and all degree checks

Let R=K+1>=2, C=4R^2, H_0=5C, and let g have the prescribed second differences with g(0)=g(1)=0. Its slopes satisfy |s_j|<=j-1. Set v_1=C, v_j=C/2 for j>=2 and e_j=C/2+s_j. All weights are positive integers.

Each anchor A has weight H_0 and preference plus. Between adjacent anchors put

    A_(j-1) -> B_j^L -> D_j <- B_j^R <- A_j.

Switches and connectors prefer minus. The total switch weight attached to A_j is v_j, split equally between its two switches for an internal anchor and assigned to its one switch at an endpoint. Divisibility by4 makes every split integral. Each connector has weight e_j. The core is a path with d=4R-3 labels.

An A has at most two outgoing core arrows and one incoming comb arrow. A switch has one incoming arrow, one outgoing arrow to its connector and one outgoing reversed-comb arrow. A connector has two incoming arrows and one outgoing reversed-comb arrow. Thus both directed degrees are at most two at every core label. The same was checked for the comb labels, so the whole lift has maximum degree at most three. No additional high-degree attachment is hidden in the construction.

The exact total weight is

    W=H_0 R + sum_j v_j + sum_(j>=2) e_j
     =6CR+g(R),

which in particular implies the stated looser bound W<=7CR=28R^3.

## 5. Anchor exchange and eliminating deleted switches

In a maximizing assignment with at most r zeros, every nonempty anchor is plus. Changing a minus anchor to plus may force its at most two nonempty neighboring switches from minus to plus. Each such switch can then force its connector from minus to plus. Connectors are sinks in the core, so no further change is required. At most four weights of size at most C are lost, while H_0=5C is gained. The empty set is unchanged and the increase is strict. Hence every anchor earns H_0, whether plus or empty.

For fixed zeros, a nonempty switch can be minus exactly when its anchor is empty. Whenever this is allowed, minus earns its weight and relaxes its outgoing constraint; it is therefore optimal. A nonempty connector then earns its weight exactly when neither adjacent switch is plus. An empty connector always earns its weight.

Suppose a switch is deleted. Delete its associated anchor if that anchor is not already empty, and restore the switch to minus. This transfers one zero rather than increasing the budget. The anchor continues to earn H_0; the restored switch keeps its weight, and its minus state imposes no new condition on its connector. Any other switch of the newly emptied anchor may now become minus, which only gains reward and relaxes another constraint. If the anchor was already empty, restoring the switch reduces the zero budget. Repeating this operation removes every deleted switch without reducing the objective or exceeding the original budget.

This justifies restricting the optimization to deleted anchors and connectors. It is not assumed without proof that an optimal solution has no deleted switches.

## 6. Exact profile and boundary cases

Let X be the deleted anchor indices, and let Y contain the deleted connectors not already freed by having both anchors in X. Put t=|X|, u=|Y|, so t+u<=r even when redundant zeros existed. The additional reward beyond H_0 R is the sum of v_j for j in X, connector weights internal to runs of X, and the directly deleted connector weights in Y.

A run of h anchors beginning at1 has base reward Ch; any other run has base reward Ch-C/2. Every member of Y has base C/2. Connector corrections sum to E with |E|<=(R-1)(t+u)<=R^2. Consequently the reward is

    C(t+u) - (C/2)q + E,

where q equals the number of unanchored runs plus u. If t+u<r or q>=1, this is at most Cr-C/2+R^2, strictly below Cr+g(r) because C=4R^2 and g(r)>=-R^2/2.

If t+u=r and q=0, then Y is empty and X is the single prefix of length r, with the empty prefix when r=0. Unlike the unrestricted construction, there is no separate directly deletable anchor B_1, so there is no additional r=1 tie to consider. The prefix reward is Cr+g(r). Deleting exactly those r anchors realizes it for all0<=r<=R, including full deletion r=R. Therefore

    M_r=H_0 R+Cr+g(r),

with exactly r core zeros attaining the maximum. This supplies the lower-bound attainment required in Section3.

## 7. Strict signs, all scales and order

The coefficient bounds and exact curvature of M give

    2^(-p epsilon_r)/(N^(2r)2^(4d+2r))
        <= S_r^2/(S_(r-1)S_(r+1))
        <= N^(2r)2^(4d+2r)2^(-p epsilon_r).

Thus all signs have the stated orientation whenever p>4d+2K+2K log_2 N. For fixed core, the nonexponential factor is polynomial in p, giving the asserted limits.

With L=ceil(log_2(2R))>=2 and p_0=32RL, the weight and size bounds give N_0<=1796R^4L<2^11 R^4L and log_2 N_0<7+5L. Hence

    4d+2K+2K log_2 N_0 < (32+10L)R <32RL.

The last strict inequality holds already at L=2. The same elementary ratio estimate N(p)/N(p_0)<=p/p_0 and ln x<=x-1 proves persistence for every p>=p_0. Thus the tree order is at most2N_0<=3592R^4L, and N>R ensures every compared index is interior.

## 8. Why degree two is impossible

A connected tree of maximum degree at most two is a path. Its independence polynomial satisfies I_0=1, I_1=1+x and I_n=I_(n-1)+xI_(n-2). If lambda_+,lambda_- solve t^2=t+x, the solution is

    I_n=(lambda_+^(n+2)-lambda_-^(n+2))/(lambda_+-lambda_-).

For theta=j pi/(n+2), 1<=j<=floor((n+1)/2), take x=-1/(4 cos^2 theta). Then lambda_+=exp(i theta)/(2cos theta) and lambda_-=exp(-i theta)/(2cos theta), and the numerator vanishes while the denominator does not. These are distinct negative roots, and their number equals the degree of I_n. Newton's inequalities applied to the positive coefficients give strict log-concavity at every interior position: the binomial normalization supplies a factor strictly larger than one. The cases without an interior position cannot have a failure either. Degree three is therefore sharp for realizing all sign vectors.

## 9. New finite diagnostics and disposition

The [independent literal-state checker](../sims/subcubic_tail_review_agent46.py) imports no author code and uses no tree-knapsack recurrence. Its [recorded JSON output](subcubic-tail-review-agent46.json) is PASS:

| Check | Completed |
|---|---:|
| Comb lengths, with every deletion mask and both attachment constraints | 1 through6 |
| Three-state comb assignments examined | 597,870 |
| Comb-deletion bound comparisons | 10,920 |
| All sign vectors for K=1,2,3 | 14 |
| Switch-core assignments examined | 12,833,802 |
| Legal core assignments within the budget | 1,149,876 |
| Exact deletion-profile entries | 62 |

For every tested profile it also checks the directed degree caps, exact W identity, theorem-scale exponential domination and order bound using integers. These finite checks support the two new structural steps; the all-order proof above is independent of them. No Lean compilation is claimed.

Bounded current searches combining subcubic, maximum degree three, perfect matching, consecutive failures and independence-polynomial log-concavity did not locate an earlier arbitrary strict finite-pattern theorem under both restrictions. The closest retrieved primary papers give other structured-tree log-concavity results or earlier unrestricted-degree families. This is favorable bounded companion priority, not an exhaustive novelty guarantee.

**Full B46 ACCEPT on exact77a7c3ce7813df284134338fc66dbc501dcc9161.** A distinct persistent nonauthor's separate review is still required before describing this stronger companion as internally verified. It remains part of the same original source problem and adds zero new-original count.
