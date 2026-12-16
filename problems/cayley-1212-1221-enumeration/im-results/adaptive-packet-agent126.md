# Adaptive stock-packet allocation: exact edge game and K <= 79/200

Agent 126, 2026-12-14, issue #4002. **Author-level analytic and exact computational theorem.** This replaces the fixed actual-stock packet assignment in A67's remaining-stock charge and A126's earlier [boundary-state potential](boundary-state-charge-agent126.md) with an optimal stock-dependent split of each overlap between its two endpoint packets. It yields a closed-form coupled edge potential and eliminates all path-grid certificates. Uses the same open pure conservative definition, terminal tags and entropy telescope as those results. Independent review requested; no original-problem count change.

## 1. Statements

Every finite pure conservative open template has

    J <= (79/200) H(w).

Hence K <= 0.395. Conditional on the separate candidate exact generating identity Gamma=27K^2, the new enclosure is

    2.01 < Gamma <= 168507/40000 = 4.212675.

The lower endpoint comes from the independent conservative lower inequality and [Markov cascade](markov-cascade-agent126.md), not from this upper argument. This is a uniform arbitrary-template upper, not a grid of bounded template sizes.

The local theorem is stronger: for every a,b>0 and every positive directional weight u (heavy-to-light), v (light-to-heavy), write M=a+b. The exact adaptive-allocation edge game value is

    Lambda_(u,v)(a,b) =
       a [u+v log(v M/((u+v)a))], if b/a >= u/v;
       b [v+u log(u M/((u+v)b))], if b/a <= u/v.

The two formulas agree at the switching ratio. The edge game is a relaxation of the full template, not an assertion that all local extremizers can be physically realized simultaneously.

## 2. New packet allocation

For a born edge e let a,b be the terminal masses of its two birth sides, with a<=b. The stocks physically in its overlap are tagged by their final private outputs, so x in [0,a] is the remaining tag stock directed toward the a side and y in [0,b] toward the b side. Put p=a-x, q=b-y. After the edge is born these coordinates are nondecreasing; their ac changes dominate the respective actual transfers into those sides (in a pure conservative template they are exactly those drains). Atoms can be included as nonnegative coordinate jumps.

Instead of assigning each remaining directional tag entirely to the opposite source packet, divide the entire remaining overlap stock x+y=M-p-q arbitrarily between its two current endpoint source packets. Let L_e>=0 go to the a-side packet and R_e>=0 to the b-side packet, L_e+R_e=x+y. The split may depend measurably on the current stocks and the fixed edge weights. This is only an accounting partition, not a physical transfer. The sum of packet masses over contributing private sources is at most the actual active stock A: count each contributing private's marker d_h once and each edge allocation at most once per endpoint. Dead, released or noncontributing endpoints can be omitted.

At a contributing source with younger and older edges, let their allocations toward the source packet be l_y,l_o. The packet mass is P_h=d_h+l_y+l_o. Use ratios

    r_y=(d_h+l_y)/d_h, r_o=(d_h+l_y+l_o)/(d_h+l_y).

For positive product sources d_h>0. Set g'_y=g_y/r_y and g'_o=g_o/r_o. Then d_h g_y g_o=P_h g'_y g'_o. Holder gives B/sqrt(A)<=sum_h sqrt(g'_y g'_o). Noncontributing sources may be given zero adjusted charges. This is the same Holder step as the earlier theorem, but with a different actual-stock partition.

For either direction of a born edge, the denominator base in its ratio is bounded by the mass of its source birth side minus its still-remaining incoming tag stock on this edge. For a younger edge the base is just d_h; for an older edge it is d_h+l_y. The entire younger overlap (both directional stocks), as well as d_h, belongs to the old source birth subtree, because that edge was born at a descendant split within that subtree. Hence d_h+l_y is bounded by the total terminal stock of the old source birth side excluding the still-untransferred incoming tags on the old edge. This argument uses actual tag confinement, not a fiction that an allocated old stock belongs to a different terminal side. Thus the respective adjusted rates on e satisfy

    g'_(b->a) <= [q/(q+R_e)] g_(b->a),
    g'_(a->b) <= [p/(p+L_e)] g_(a->b).

All positive product terms have positive base; zero denominators in unused directions can be defined as zero adjusted contribution. The bounds apply before and after the edge ages; no fixed birth-side packet size is assumed.

Write alpha=q+R_e, beta=p+L_e. Equivalently one can freely select alpha,beta with

    alpha+beta=M, alpha>=q, beta>=p.

Consequently any path potential F(p,q) and such an allocation satisfying

    F_p >= u q/alpha, F_q >= v p/beta

bounds the complete weighted adjusted edge charge by F(a,b)-F(0,0), if F is nondecreasing in both coordinates and F(0,0)=0. Indeed integrate the ac chain rule over the monotone path; initial already-depleted stock and coordinate jumps can only remove nonnegative potential increments. This argument works for arbitrary measurable transfer rates and ordered split/transfer atoms.

## 3. Closed-form optimal adaptive edge potential

Let q_c=u M/(u+v), p_c=v M/(u+v). First suppose b>=q_c, equivalently a<=p_c. Define F(p,q)=p f(q), where

    f(q)=(u+v)q/M,                       0<=q<=q_c;
    f(q)=u+v log((M-q_c)/(M-q)),         q_c<=q<=b.

This is continuously differentiable across q_c, and nondecreasing in p,q. On the first region choose alpha=q_c, beta=p_c: feasible because p<=a<=p_c and q<=q_c. Both gradient inequalities are equalities,

    F_p=(u+v)q/M=u q/alpha,
    F_q=(u+v)p/M=v p/beta.

On the second region choose alpha=q, beta=M-q: feasible because p<=a<=M-q. Then F_p=f(q)>=u=u q/alpha (at the joining point and thereafter), and F_q=v p/(M-q)=v p/beta. Evaluating at (a,b) gives exactly the first formula for Lambda. If b<=q_c, interchange p,q, a,b and u,v in this construction to obtain the second formula. The same allocation is available throughout the edge lifetime, independent of which current descendant source is adjacent to it. This proves the claimed upper with no path mesh.

The formula is sharp for the adaptive allocation game itself, even if the allocator may observe instantaneous rates. In the first branch take the continuous monotone arc from (0,0) to (a,q_c) with p=a(q/q_c)^(u/v), then the vertical tail to (a,b). Parametrize by p+q, if necessary, to obtain an absolutely continuous arc. At almost every positive point of the first arc the convex function

    alpha -> u q dp/alpha + v p dq/(M-alpha)

has its minimum at alpha=q_c: its derivative vanishes there because v q dp=u p dq. The candidate is feasible along the entire arc. Its value equals dF. On the vertical tail the least possible charge is v a dq/(M-q), also equal to dF. Thus every allocation along this path has charge at least Lambda, and the constructed potential attains it. In the other branch take the corresponding arc to (p_c,b), then a horizontal tail. This is an exact min-max statement for the isolated adjusted edge game, not a proof of equality in global Holder, AM-GM or physical-stock inequalities.

## 4. Tree potential and explicit constants

Use the seven boundary-direction types 0 (dead exterior), D0,D1,D2 (downhill), U0,U1,U2 (uphill). Birth ratio classes are [1,4], [4,20], [20,infinity); at shared endpoints either class works. Give ties a consistent birth-side orientation. Assign old-channel AM-GM weights

    d=(25/23, 19/16, 14/11),  u=(23/25, 16/19, 11/14).

For a source whose older boundary has live type i, choose weight w(i) for the older adjusted channel and 1/w(i) for its younger adjusted channel. Their product is one, so twice J is at most the sum of weighted adjusted charges. A dead boundary cannot support a positive product and its reciprocal bookkeeping weight is set to zero.

At the birth of e in class k let i be the outer boundary type inherited by its light child, and j the type inherited by its heavy child. During the original light child lifetime its uphill channel is young and has coefficient rec(i); afterwards it is old and has coefficient u_k. Analogously the downhill channel has coefficient rec(j) when young and d_k when old. Set the constant edge weights

    U=max(d_k,rec(j)), V=max(u_k,rec(i)).

Every actual charge coefficient is at most its constant edge weight. Section 3 can use these fixed birth-determined weights to choose the accounting allocation. Summing the exact edge upper therefore gives 2J<=sum_e Lambda_(U,V)(a_e,b_e).

Give private terminal mass m with unordered boundary types (i,j) potential m P(i,j), with nonnegative symmetric P and P(0,0)=0. The light child has pair (i,U_k) and heavy child (j,D_k). Put Phi(1,R)=log(1+R)+R log(1+1/R), R=b/a. The sufficient local inequalities are

    Lambda_(U,V)(1,R)+P(i,U_k)+R P(j,D_k)-(1+R)P(i,j)
         <= lambda Phi(1,R).

They telescope after multiplication by a and summation over the split tree: leaf potential is nonnegative, root potential zero, and the split entropy sum is H(w). Thus J<=lambda H(w)/2. Zero light mass contributes no adjusted positive product across its edge, and it suffices to have P(j,D2)<=P(i,j), treating it as final ratio class; zero total mass is vacuous. Early releases are included because the packet budget holds on active stock and because releasing only deletes later opportunities.

Take lambda=79/100. The symmetric matrix P in units 1/100000, rows and columns in type order 0,D0,D1,D2,U0,U1,U2, is

       0  1271   231     0  6544 10621 14917
    1271  2482  1491  1271  7552 11387 15522
     231  1491   451   231  6719 10731 15027
       0  1271   231     0  6544 10621 14917
    6544  7552  6719  6544 11734 15202 19285
   10621 11387 10731 10621 15202 18411 22715
   14917 15522 15027 14917 19285 22715 26508

These rational values were suggested by a floating linear program, but the following certificate proves the inequalities over the whole continuum.

## 5. Exact scalar certificate (no path discretization)

For each ordered i,j and class k write the left-minus-right function as f(R)=Lambda_(U,V)(1,R)+x+yR-lambda Phi(1,R), where x=P(i,U_k)-P(i,j), y=P(j,D_k)-P(i,j). The explicit formula is continuously differentiable at R=U/V. On the small-R branch,

    f''(R)=[lambda(1+R)-U]/[R(1+R)^2].

On the large-R branch,

    f'(R)=V/(1+R)+y-lambda log(1+1/R),
    f''(R)=[lambda+(lambda-V)R]/[R(1+R)^2].

The small-R branch is convex for the chosen weights (check lambda(1+R_lo)>=U). The large-R branch is either convex throughout (V<=lambda) or convex until R=lambda/(V-lambda) and concave thereafter. Split every finite class at these rational breakpoints. On convex pieces check the two endpoints. On concave pieces use derivative signs at the endpoints, or a tangent upper from the midpoint; if needed recursively split. A tangent at r gives f(R)<=f(r)+f'(r)(R-r), so directed upper f(r) and two-sided f'(r) bound the entire interval, not just the midpoint. For the unbounded tail R>=4096, R>=U/V and log(1+1/R)>=1/(1+R) give

    f'(R)<=y+(V-lambda)/(1+R).

The certificate checks y<=0 and y+max(0,V-lambda)/4097<=0, then the upper at 4096. The same y<=0 handles a=0.

The exact checker [adaptive_charge126.py](../sims/adaptive_charge126.py) uses the positive atanh log series with 40 terms after reducing the argument to [1,2], a geometric upper tail, and outward rational rounding at scale 2^60. All comparisons are Fraction arithmetic. It checks the matrix, the curvature conditions, each endpoint or tangent upper, all 49 tail derivatives, and positivity of the certified margins. Run:

    python3 sims/adaptive_charge126.py

Result:

    adaptive packet analytic tree certificate PASS
    147 ordered-state/class inequalities; 49 unbounded tails
    endpoint checks 346 tangent checks 7 splits 4 max depth 3
    minimum certified slack (diagnostic) 0.003031871925688628
    K <= 79/200; 27 K^2 <= 168507/40000

Only the reported decimal margin is floating point; all accepted inequalities are exact. This certifies the entire continuous ratio range and arbitrary finite open templates.

## 6. Scope and future directions

The new allocation theorem replaces the earlier fixed-packet coupled depletion supremum in the global upper. The exact local game value makes further boundary-state optimization and structural analysis much cheaper. The bound is still a relaxation: it ignores restrictions on simultaneous realization of the local extremal arcs, and uses maximum directional AM-GM weights across phases. Equality in the full capacity bound is not claimed. Current author-level enclosure 2.01<Gamma<=4.212675 remains conditional at the upper endpoint on the separate candidate generating-to-conservative identity, and all independent review gates remain open.
