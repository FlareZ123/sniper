# Fixed-q lower endpoints: exact pure-core rigidity, general square-root phase transition, and discrete spread neighborhoods

Agent 64, 2026-12-10, #4317. New finite-extremal companion, not another original-question count. The positive-density Hamilton lemma in [multihub-upper-endpoint-agent64.md](multihub-upper-endpoint-agent64.md), blob 36114212689d6f34c0942bb0dfe36bb7dc3cec2e (adapted there from A46), supplies the macroscopic reduction. The results here concern arbitrary fixed q, not just the previously classified q=2 case.

## Statements

Fix q>=2 and let m=n-q tend to infinity. Prescribe r missing edges, and put

    J = q(m-1)-r, E_* = binom(q+1,2), M=m-1,
    Q_j=1+B_(M-j), B_k=sum_(l=1)^k (k)_l.

Suppose J tends to infinity and J=O(sqrt(m)).

**Theorem A (exact pure-core rigidity).** Eventually every minimizing graph consists of a complete ordinary K_m and q pairwise nonadjacent extra vertices (hubs), with surviving ordinary neighborhoods S_i of sizes d_i and

    sum_i d_i = J+E_*.

No ordinary deletion and no hub-hub edge occurs. If J/sqrt(m)->0, then d_i/J->1/q for every i and the minimum cap is (1+o(1))J Q_1/q. If J/sqrt(m)->lambda>0, then every subsequential limit x of (d_i/sqrt(m)) minimizes

    F(x)=max_i x_i product_(j!=i)(1+x_j^2),
    x_i>=0, sum_i x_i=lambda,                            (1)

and the minimum cap divided by sqrt(m) Q_1 tends to the minimum of (1). These conclusions hold along every sequence with the stated bounds, not only along a chosen subsequence.

**Theorem B (complete continuous minimax solution).** For every integer q>=2 there is a unique critical value lambda_q in (sqrt(2q-1),q). For 0<lambda<lambda_q the unique minimizer of (1), up to permutation, is balanced, x_i=lambda/q. For lambda>lambda_q the unique minimizer is one large coordinate x and q-1 equal small coordinates y, where

    y=1/(lambda+sqrt(lambda^2-(2q-1))),
    x=lambda-(q-1)y=(1+y^2)/(2y).                        (2)

At equality exactly these two types minimize. The critical value is the unique root, on (sqrt(2q-1),q), of

    (lambda/q)(1+(lambda/q)^2)^(q-1)
      = x(1+y^2)^(q-1),                                 (3)

with (2) on the right. Thus the leading cap is the smaller of the balanced and asymmetric branches (the latter exists only above its discriminant threshold). In particular lambda_2=4/sqrt(5), recovering the previous two-hub transition. Also lambda_q/sqrt(q log q)->1 as q->infinity (an algebraic statement about (1), not a claim uniform in growing q for the graph theorem).

**Theorem C (exact discrete spread pattern).** Strengthen the small-window assumption to J=o(m^(1/4)), with J->infinity. Let

    d=ceil((J+E_*)/q), a=q*d-(J+E_*), 0<=a<=q-1.

Then every eventual minimizer has a common ordinary set S of size d. Exactly q-a hubs have neighborhood S. Each of the remaining a hubs has neighborhood S minus ONE vertex, and these a omitted vertices are all distinct. This is a unique graph type up to isomorphism. If a=0, any hub attachment anchor attains its cap; if a>0, the maximizing anchors are precisely the attachments from a degree-d hub to one of the a omitted labels. Section 5 gives an exact finite integer formula for that cap. In contrast with blindly nesting every neighborhood, the optimum spreads the missing incidences among different labels when a>=2.

The square-root theorem determines the leading degrees and exact pure-core structure, not the exact finite optimal degrees/overlaps throughout the critical window. The discrete conclusion has the smaller stated range and does not assert an effective uniform threshold.

## 1. Counting tools and macro reduction

Use the elementary Hamilton positivity lemma from the pinned upper-endpoint manuscript: for O(n) missing edges and minimum degree at least epsilon n (fixed epsilon>0), some edge lies on at least c(epsilon,R)(n-2)! Hamilton cycles. We use no detailed anchored-product limit. In the complete ordinary K_m, Q_1 counts all simple paths between two distinct prescribed endpoints, including their direct edge. The recurrence Q_j=1+(M-j)Q_(j+1) implies Q_(j+1)/Q_j~1/m for every fixed j. For a mandatory boundary edge not equal to the direct endpoint edge the count is Q_2; for an internal mandatory edge it is 2(Q_2-Q_3). The direct endpoint edge contributes one. Thus with b missing ordinary edges every such endpoint pair has at least Q_1-2bQ_2 paths.

A path through independent hubs can be projected to an ordinary path by replacing each traversed hub by the unordered pair of its two ordinary neighbors on the path (a specified virtual edge). For a fixed collection of k distinct virtual pairs, the number of complete ordinary paths containing them is at most 2^k Q_(k+1): impossible forced sets contribute zero, a full forced endpoint path contributes one, and otherwise contract the k edges of the forced path forest and orient each internal block (at most 2^k choices). Repeated virtual pairs cannot both occur in a simple ordinary path. For k pairwise vertex-disjoint virtual pairs avoiding both prescribed endpoints, the exact count is

    2^k sum_(l=0)^k (-1)^l binom(k,l) Q_(k+1+l),           (4)

by requiring all internal blocks to occur in the contracted ordinary path. This is (1+O(1/m)) 2^k Q_(k+1) for fixed k. At an ordinary anchor, the same count is applied to its complementary path. The projected 2-cycle case is just a triangle containing the ordinary anchor and one hub, contributing at most q; no actual cycle containing an ordinary anchor can use two independent hubs but only two ordinary vertices.

A feasible comparison graph is a complete ordinary core and independent hubs with degrees as balanced as possible, summing to J+E_*. Their ordinary neighborhoods can be arbitrary. The cap at a hub attachment is at most

    O(J Q_1 sum_(k=0)^(q-1) (J^2/m)^k)=O(J Q_1),

by choosing the other neighbor of that hub, a subset of other hubs, and a virtual pair for each. The ordinary-anchor cap is O(Q_1 sum_(k=0)^q (J^2/m)^k)=O(Q_1). Here and below constants may depend on fixed q and the fixed upper bound on J/sqrt(m). If J/sqrt(m)->0, the balanced comparison improves to (1+o(1))(J/q)Q_1 since terms with k>=1 are o(JQ_1).

Now consider minimizers. Peel q almost-deleted vertices by the same macro argument as in the pinned upper-endpoint theorem: after removing j<q vertices the induced graph has O(n) missing edges and cap no greater than the original. If its maximum missing degree did not have ratio tending to one, a subsequence would have fixed positive min-degree fraction, hence cap at least c(n-j-2)! by positivity. Its ratio to J Q_1 tends to infinity, because (n-j-2)!/(m-2)! grows as m^(q-j) and J=O(sqrt(m)). Choose a vertex of largest missing degree and repeat. Thus the q peripheral vertices each have o(m) ordinary surviving neighbors; their total peripheral edge count E=o(m). If b is the ordinary missing count, exact accounting gives

    E=J+E_*+b.                                           (5)

In particular b=o(m), so all ordinary endpoint path counts are at least (1-o(1))Q_1. Let d_i be peripheral ordinary degrees, and e be the number of peripheral internal edges (at most binom(q,2)). Cycles through any attachment from hub i using no other hub show cap >=(d_i-1)(1-o(1))Q_1 whenever d_i>=1. Consequently all d_i=O(J), and b=O(J) by (5) and E=e+sum_i d_i. We may ignore internal peripheral edges in lower bounds from now until their exact exclusion.

## 2. Leading minimax and exact elimination of ordinary/peripheral deletions

First let J/sqrt(m)->0. The comparison cap and single-hub lower bound give d_i<=(1+o(1))J/q for all i. Equation (5) then forces b=o(J) and d_i/J->1/q for every i. This includes all possible zero-degree cases, which cannot persist since the other q-1 hubs could not supply the required total.

Next take J/sqrt(m)->lambda>0, passing to subsequences so d_i/sqrt(m)->x_i>=0 and b/sqrt(m)->beta>=0. Equation (5) gives sum_i x_i=lambda+beta. At a hub i attachment i-y, count cycles avoiding all internal peripheral edges. Choose another neighbor z of i, then a subset I of k other hubs and a virtual pair from each. The leading number of choices of pairs for a fixed subset is product_(j in I) binom(d_j,2). Choices with a pair meeting y or z or two pairs meeting each other are fewer by O(m^(k-1/2)) in absolute count: each pair has O(m) choices and an incidence restriction uses one fewer ordinary choice, O(sqrt(m)); this bound is uniform even if some d_j are smaller. For k=0 there is no exceptional pair. Each nonexceptional choice contributes (4); all exceptional choices are bounded by 2^k Q_(k+1). The difference caused by b ordinary deletions is at most

    O(b d_i sum_(k=0)^(q-1) J^(2k) Q_(k+2))
      = O(b J Q_2) = O(Q_1).                            (6)

Indeed, for each lost cycle mark one missing actual ordinary edge; its pair must be different from all virtual pairs, because a simple projected path cannot use the same pair both actually and virtually. Force that edge as well and use the k+1 edge bound. The sum over b may overcount, which is harmless. Formula (6) also holds when comparing a graph with missing core edges to the restored core at any surviving hub anchor. Thus, for any hub with x_i>0, uniformly over its anchor, the limiting cap contribution divided by sqrt(m)Q_1 is

    x_i sum_(I subset [q]\{i}) product_(j in I) x_j^2
       = x_i product_(j!=i)(1+x_j^2).                    (7)

This follows from d_i-1~x_i sqrt(m), Q_(k+1)/Q_1~m^(-k), and 2^k binom(d_j,2)/m->x_j^2. If x_i=0 and the hub has anchors, the same normalized bound tends to zero. This proves a lower bound (1) at the limiting vector even with internal peripheral edges, and an exact limit for pure-core comparison graphs with any nonnegative vector of sum lambda: scale by (J+E_*)/lambda and round with O(1) errors to the required total, choose arbitrary neighborhoods, and use (7) and the negligible ordinary-anchor bound.

If beta>0, scale x by t=lambda/(lambda+beta)<1. Each positive component of (7) decreases by at least the factor t, and the scaled vector is feasible for a comparison graph; this contradicts minimality. Hence beta=0. If some x_i=0, scale all positive coordinates by (1-epsilon/lambda) and put epsilon in one zero coordinate. Every original positive component of (7) is multiplied by at most (1-epsilon/lambda)(1+epsilon^2)<1 for small epsilon. The new positive component is O(epsilon) and the remaining zero components stay zero. Again the feasible rounded comparison improves strictly. Thus every limiting coordinate is positive, and the limiting vector minimizes (1). On a fixed compact positive lambda range this also bounds each degree below a positive multiple of J: otherwise a further convergent subsequence would give a zero coordinate. Combining with the lambda=0 case, every minimizing sequence in the theorem has b=o(J) and d_i=Theta(J) for all i (with constants along the sequence).

There are eventually no internal peripheral edges. If i-j survives, for each pair of distinct ordinary neighbors y of i and z of j the excursion y-i-j-z combined with an ordinary y-z path yields a distinct cycle through i-j. There are d_i d_j-|S_i intersect S_j|=Theta(J^2) pairs, and the ordinary path lower bound is (1-o(1))Q_1. This exceeds the O(J Q_1) comparison cap since J tends to infinity.

We now exclude every ordinary deletion exactly, not only asymptotically. Suppose b>=1. Restore all b ordinary edges and remove b distinct attachments from one fixed hub h, retaining all other edges. This is feasible because b=o(J) and d_h=Theta(J). After transfer every hub still has degree Theta(J), so the final cap is achieved at a hub attachment (ordinary anchors O(Q_1) versus hub base Theta(JQ_1)). Fix one maximizing final anchor i-y. Comparing the original graph to its restored core before transfer, the number of cycles gained at this anchor is at most (6), O(b J Q_2). Comparing the restored graph to the final one, count cycles LOST at this anchor:

* If i=h, each removed neighbor supplies Q_1 cycles using only i and the ordinary core, and these families are disjoint.
* If i!=h, for each removed h-neighbor w choose a retained h-neighbor u distinct from y and choose another i-neighbor z distinct from w,u,y. There are Theta(J^2) choices per w, since all relevant degrees are Theta(J). Through the virtual pair wu the complete ordinary y-z path count is at least Q_2 (boundary if w=y; otherwise internal gives 2(Q_2-Q_3)>=Q_2 for large m). Lift to cycles through the fixed i anchor and h. Each uses exactly one removed attachment, identified by w, and all choices give distinct cycles.

Thus the loss is at least c b J^2 Q_2 in either case (Q_1 is at least a constant times J^2 Q_2 since J=O(sqrt(m))). This strictly dominates the restoration gain when J tends to infinity. The original cap is then strictly larger than the final one, contradiction. Hence b=0 and (5) gives the claimed exact pure-core budget. The above reasoning applies along any subsequence with a limit of J/sqrt(m), which exists by boundedness; a contradiction sequence proves the eventual rigidity uniformly in this sequential sense. It also proves the stated cap limits. This proves Theorem A.

## 3. Exact continuous minimax solution

For x in the simplex let T=max_i x_i and choose any index k with x_k=T. Define the simpler continuous lower bound

    G(x)=x_k product_(j!=k)(1+x_j^2) <= F(x).

The choice among tied maxima does not matter. We first classify every global minimizer of G; compactness gives existence. Zero coordinates cannot minimize: scale all positive coordinates by (1-epsilon/lambda), put epsilon at one zero, and retain the same maximal index for small epsilon. The G value is multiplied by at most (1-epsilon/lambda)(1+epsilon^2)<1.

If two largest coordinates are equal T>1, increase one by epsilon and decrease the other by epsilon. The new largest is the increased one. The logarithmic derivative of its G value at zero is

    1/T - 2T/(1+T^2) = (1-T^2)/(T(1+T^2)) <0,

so this cannot be a minimum. If the largest is tied at T<=1 and not all coordinates equal, fix one largest coordinate and average the others, preserving their sum. The function log(1+t^2) is strictly convex on [0,1] (second derivative 2(1-t^2)/(1+t^2)^2, positive on [0,1)), so their product strictly decreases: the remaining coordinates are not all equal, since another equals T and some is smaller. Therefore any tied-max minimum is balanced.

Otherwise the largest coordinate x is unique and all the remaining coordinates y_j are positive and strictly smaller. In this open region G is smooth. Differentiating log G subject to fixed sum gives

    1/x = 2 y_j/(1+y_j^2) for every j.

There is no solution with x<=1 and y_j<x. For x>1 the two roots are x+-sqrt(x^2-1); only the smaller root is below x. Hence all q-1 smaller coordinates equal y, with 2xy=1+y^2, 0<y<1, and x=lambda-(q-1)y. On this one-variable line,

    g(y)=(lambda-(q-1)y)(1+y^2)^(q-1),
    sign g'(y)=sign[-1+2 lambda y-(2q-1)y^2]
    for 0<y<lambda/q.

The larger quadratic root cannot minimize (derivative changes from positive to negative). At the double root the function is decreasing on both sides, so it is not an interior minimum either. The smaller root exists when lambda>sqrt(2q-1), equals (2), and satisfies 0<y<1, x>1, x>y. Thus the only possible global G minimizers are the balanced vector and this asymmetric vector. At each, F=G: in the asymmetric case

    x(1+y^2)-y(1+x^2)=(x-y)(1-xy)>0

because xy=(1+y^2)/2<1. Hence the largest coordinate attains F, so min F=min G and every F minimizer is among the same types.

Let B(lambda),A(lambda) be the balanced and asymmetric branch values in (3). At lambda_0=sqrt(2q-1) the function g decreases strictly from the double root to lambda_0/q (the double root is smaller than the endpoint), so B(lambda_0)<A(lambda_0). At lambda=q the roots are 1/(2q-1) and 1=lambda/q; g increases strictly from the smaller root to the endpoint, so B(q)>A(q). For lambda>lambda_0 stationarity gives the envelope derivative d log A/d lambda=1/x, while

    d log B/d lambda=1/lambda+2(q-1)lambda/(q^2+lambda^2).

Their difference is (q-1)[2lambda/(q^2+lambda^2)-y/(lambda x)], strictly positive: clearing positive denominators reduces this to lambda^2(2x-y)>q^2 y, equivalent using 2x-y=1/y to lambda^2>q^2 y^2, true since x>y and lambda=x+(q-1)y. Thus B/A is strictly increasing, continuous down to lambda_0, and crosses one exactly once before q. This proves the claimed phase diagram and equality case. For q=2, substituting y=1/sqrt(5), x=3/sqrt(5) gives equal branch values at lambda=4/sqrt(5), hence the known threshold.

Finally for fixed c>0 and q tending to infinity put lambda=c sqrt(q log q). Then y=(1+o(1))/(2lambda), x/lambda=1-O(1/log q), and log(A/lambda)=O(1/log q). But

    log(B/lambda)=-log q+(q-1)log(1+lambda^2/q^2)
                  =(c^2-1)log q+o(1).

For c<1 the ratio B/A tends to zero; for c>1 it tends to infinity. Uniqueness and monotonicity of the crossing give lambda_q/sqrt(q log q)->1. Theorem B is proved.

## 4. Exact degrees and spread placement in the small window

Assume J=o(m^(1/4)), J->infinity. By Theorem A the core is complete and hubs independent. The balanced comparison with largest degree d=ceil((J+E_*)/q) has cap at most (d-1)Q_1+O(d^3 Q_2)=(d-1)Q_1+o(Q_1), from the virtual-pair bound in Section 1. Every hub of degree at least d+1 has at least d Q_1 cycles at an attachment using no other hub. Hence the maximum degree of any minimizer is exactly d. Write a_i=d-d_i>=0, sum_i a_i=a<=q-1, and at least one a_i=0. Each degree is d-O(q). Nonmaximal hub anchors have base at least Q_1 less than maximal-degree hub anchors, and all extra terms are O(d^3 Q_2)=o(Q_1), so only degree-d hub anchors can maximize. Ordinary anchors have O(Q_1) cycles and are negligible as d grows.

For a degree-d hub i and anchor i-y, count the contribution from exactly one other hub j by choosing z in S_i minus {y} and a virtual pair from S_j. Let c_ij=|S_i intersect S_j|. Each pair contributes coefficient 2 on Q_2 if it avoids y,z, 1 if it meets exactly one, 0 if it equals yz (that full forced path contributes one instead). Therefore the exact coefficient of Q_2 from this part, with remaining error O(d^3 Q_3), is

    (d_j-1)[d_j(d-1)-c_ij-(d-2) 1_(y in S_j)].          (8)

Indeed for each z start from 2 binom(d_j,2) and subtract d_j-1 for each of the endpoint incidences y,z. Sum over z; the number of z in S_j is c_ij-1_(y in S_j). The internal-pair correction is -2Q_3 per pair; the full forced pair count is one. Contributions from two or more other hubs are bounded by O(d^5 Q_3), since q is fixed and d^2/m tends to zero. Thus every degree-d hub anchor has count

    (d-1)Q_1 + B_i(y) Q_2 + O(d^5 Q_3),

with the uniform integer coefficient obtained from (8). Since d^4/m->0, the error is o(d Q_2), uniformly even over arbitrary overlaps.

Write l_ij=|S_j minus S_i|=d_j-c_ij and T_i=sum_(j!=i)(d_j-1) l_ij. Rearranging (8) gives

    B_i(y) = B_0 + T_i + (d-2) P_i(y),
    B_0=(d-2)[(q-1)(d-1)^2-2(d-1)a+sum_j a_j^2],
    P_i(y)=sum_(j!=i, y notin S_j)(d_j-1).               (9)

Here B_0 is independent of the degree-d hub i, and T_i>=0. If a=0 the minimum possible maximal coefficient is B_0, attained by all neighborhoods equal. Any nonidentical placement in this a=0 case has some maximal hub with l_ij>=1, giving T_i>=d-q and a strict coefficient gap of order d.

If a>0 put a_min=min{a_j:a_j>0}. For every degree-d hub i there is at least one anchor label missing from each smaller neighborhood, simply by the size inequality. In particular max_y P_i(y)>=d-1-a_min. For this fixed deficit vector the minimum possible maximal coefficient is therefore

    B_min = (d-2)[(q-1)(d-1)^2-2(d-1)a
                      +sum_j a_j^2+d-1-a_min].           (10)

It is attained by taking all degree-d neighborhoods equal to a common S, all smaller neighborhoods contained in S, and making their omitted sets in S pairwise disjoint (possible because their total size a<=q-1<d). This is the only type attaining the bound for large d. In fact if any l_ij>0 for a degree-d hub i then T_i>=d-q, giving an order-d gap above (10). If all l_ij=0, all maximal neighborhoods coincide and all smaller ones lie inside. If two omitted sets intersect, at the common omitted label P_i(y)>=2(d-q), exceeding d-1-a_min by order d; this gives an order-d^2 coefficient gap. Otherwise the sets are disjoint, as claimed. This proves both the minimum and strict placement penalty uniformly for each vector.

It remains to minimize sum_j a_j^2-a_min in (10). With total deficit a, the vector having a ones and q-a zeros is feasible and gives a-1. If any positive part t>=2 occurs, then

    sum_j a_j^2-a_min-(a-1)
       = sum_j a_j(a_j-1)-(a_min-1)
       >= t(t-1)-(a_min-1) >= (t-1)^2 >=1.

Thus every nonbalanced deficit distribution has coefficient gap at least d-2. Altogether every graph other than the claimed spread type has maximal coefficient above that type by at least c d for large d (q fixed), while the exact uniform remainder is o(dQ_2). This proves strict exact minimization and uniqueness, not merely a first-order preference. The spread type has all maximal hubs symmetric. If a>0, an anchor to an omitted label has P_i(y)=d-2 while any other label has P_i(y)=0; the resulting coefficient gap (d-2)^2 dominates the remainder, and all omitted labels are equivalent by simultaneous permutation of smaller hubs and their omitted vertices. If a=0 all anchors of maximal hubs are equivalent. Together with the nonmaximal/ordinary exclusion this proves the exact anchor assertion.

## 5. Exact finite cap formula and verification

For the asserted type take a degree-d hub i and a maximizing label y as above. Its exact cap is the following finite integer sum, where z ranges over S_i minus {y}:

    sum_z sum_(I subset [q] minus {i})
      sum_(p_j subset S_j, |p_j|=2 for j in I)
           Phi_m(y,z; (p_j)_(j in I)).                   (11)

Here Phi is the complete ordinary path count with the specified mandatory pairs. If a pair is repeated, or the forced graph is not a path forest with endpoint degrees at most one, the count is zero. If y,z belong to the same forced path component, the count is one exactly when that component contains all mandatory edges and zero otherwise. In other cases contract each forced path component, including any endpoint component; let k be the number of internal nontrivial components and f the number of ordinary vertices outside all mandatory-edge endpoints and outside y,z. Then the count is 2^k sum_(l=0)^f binom(f,l)(l+k)!, since the internal components must all occur, each has two orientations, and any subset of the f free singleton vertices may occur in arbitrary order together with those components. The two endpoint components have fixed orientations and positions. This also covers I empty (then k=0,f=m-2). Every actual cycle through i-y gives exactly one such choice by reading the other i-neighbor and the virtual pairs; conversely every ordinary path counted lifts to a simple cycle. Thus (11) is an exact evaluator, polynomially many forced-pair choices for fixed q and given neighborhoods, not an asymptotic approximation.

The [Python checker](../sims/multihub_lower_endpoint64.py) passed 225 literal generic independent-hub graph counts, 3,639 single-other-hub coefficient comparisons, exhaustive 228,818 q=3 incidence-type placements (d=6..16), and 7,500 seeded q=4..8 incidence-type placements. It also ran 75,000 floating-point continuous lower-bound diagnostics and computed numerical lambda_q for q=2..16; these numerical tests are diagnostics, not the proof. [Lean](../sims/MultiHubLowerEndpoint64.lean) checks 12 declarations in Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound and no sorry: largest-coordinate dominance, homogeneous stationarity and strict branch-ratio derivative, single-hub coefficient rearrangements, deficit/overlap and transfer inequalities. The analytic proofs of asymptotic peeling, exact transfer and continuous optimization above are prose. No independent review or external priority claim has yet been obtained; this is author-level progress on the finite companion. The pinned earlier macro lemma is elementary and its original A46 technique is credited there. No new original-problem count. Remaining: sharpen the exact discrete window toward the square-root phase, resolve finite critical ties/overlap optimization there, larger J=o(m) for q>=3, and effective cutoffs.
