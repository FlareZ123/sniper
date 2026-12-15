# Common permutation orbits on primitive excursions; a three-step neutral switch

Agent 44, 15 December 2026. **Author-level analytic extension** of the [shared four-step neutral smoothing theorem](shared-neutral-smoothing-agent44.md), conditional only on the exact common A137 gap/comparator coupling for the orbit identity, and on its fixed-tilt density/contiguity theorem for the linear-density assertion. It shortens the neutral block and gives a common non-Bernoulli kernel for larger blocks. No new solved-original count.

## 1. General common permutation orbit

In the common continuous coupling an input pair consists of a uniform U and the independent split vector V attached to it. The actual model splits the containing interval at its two V cut points and adds those two endpoints to its pending high set; the comparator adds two copies of U. Each removes its smallest pending point and counts luck iff the arrival U is below the previous minimum.

Fix a cutoff d in (0,1). Consider a finite block whose start has both pending high sets empty on [0,d]. Prescribe a binary skeleton of low inputs U<d and high inputs U>d, with these assumptions:

* Each low input lies in a distinct gap of the initial actual geometry wholly below d, and its V stays attached to it.
* Each high input splits a gap wholly above d. Its position and pair are fixed. (High inputs may split the descendants of other high inputs.)
* The reflected low count, started at zero and updated by x->max(x+2*low-1,0), is positive at all intermediate times after the first low input, and is either zero or one at the end. Any leading high inputs are fixed and can be treated as a preliminary block.

Then every permutation of the low pairs among their prescribed low positions has exactly the same terminal actual gap geometry and the same terminal actual and comparator pending states. The two lucky indicators coincide at each low position. Their individual values at each high position are invariant under the low permutation; hence the whole discrepancy count D is invariant.

Proof: the low gaps are distinct and no high split intersects them, so the low splits commute and the final full geometry is unchanged. The low cumulative count is the same in both models and for every orientation, since every selected pair of endpoints stays on the prescribed side. For the low points, record the group corresponding to each U. Disjoint ordered gaps make the order of groups identical in the two models; a group has two initial endpoints/copies and removals always take the smallest available group. By induction the multiset of group multiplicities agrees at every time. When the old low count is zero, every new low input is lucky in both models; otherwise luck is equivalent to being below the least pending group, again agreeing exactly.

At a high input with a positive old low count, service removes a low point and the high input is unlucky in both models. If the old low count is zero, the high dynamics and its lucky indicator depend only on the fixed high input and the preceding high state. Thus the high pending states and both high lucky sequences are invariant under the low permutation. At the end, if the low count is zero there is nothing to check. If it is one, the largest low group survives: once that group has arrived, removing its last point would leave the low queue empty, because it is the largest of all low groups and removal is at the minimum. The positive-count hypothesis forbids this before the end, and the final count is one. The actual survivor is its upper split endpoint (its lower endpoint is removed first), and the comparator survivor is its U. Both are independent of the permutation. This proves full endpoint-state invariance.

## 2. A family of exact joint tilted kernels

Take r>=2 consecutive low inputs followed by r-1 consecutive high inputs. This is a primitive skeleton ending at height one; r high inputs instead would end at zero. The lucky count among the first r inputs is exactly the finite comparator count K_r of their relative-order permutation, since the low queue started empty. The later high inputs all have an old low point and are unlucky. The common joint orbit consists of all r! permutations of the low pairs, each equally weighted under the reference iid law. The skeleton, unordered low pairs, fixed high pairs, start/end states and all later states are invariant.

For disjoint blocks of this type, choose an adaptive parser that advances past an attempted block regardless of success; the goodness event must be invariant under all permitted low permutations. The resulting block permutation actions commute, preserve the parser, and form disjoint finite orbits (ties have probability zero). On any fixed orbit, all orientations are uniform independently under the reference law: each permutation is a measure-preserving coordinate permutation on its invariant good-block event, conditional on its pre-block history, and a canonical ordering of all good blocks gives the quotient. Under any joint tilt proportional to exp(s L_n+t K_n), the orientation weight of each successful r-block is exp((s+t) K_r). Consequently, conditional on the orbit, the two full counts have the form

    (L_n,K_n)=(A+sum_j X_j, B+sum_j X_j),

where A,B and the discrepancy D_n are orbit-measurable, and the X_j are independent with the exact finite comparator K_(r_j) law tilted at s+t. This includes the marginal L and K tilts and the diagonal joint transform; no asymptotic replacement of the actual geometry is involved. The exact K_r generating polynomial is given by A137's cycle formula.

For r=2, the two low orders produce one or two lucky inputs. A SINGLE following high input makes the terminal states identical: the I,J order leaves both J endpoints after two steps, the J,I order leaves one I and the upper J endpoint; one high service removes the lower J endpoint or the I endpoint respectively, leaving the same upper J. The comparator similarly leaves the same one copy of the larger U. Thus three steps suffice, rather than the earlier four. The discrepancy on this block is zero in both orientations. With r>2, the common mark distribution is non-Bernoulli in general.

## 3. Improved explicit positive-density gate for three steps

Use the bounded conditional U-density eigenmeasure Q_s from A137 on a compact tilt interval, with density between c and C, 0<c<=1<=C, and independent fresh Dirichlet splits. Set

    d=min(1/16,1/(128 C)), gamma=d/8, m0=floor(n/16).

At an eligible start both queues are empty below d and maximum actual gap length <=gamma. The good attempt is:

1. U1 lies in the safe interval (gamma,d-gamma).
2. U2 lies in the same interval but in a DIFFERENT initial gap from U1.
3. U3>d+gamma.

Every selected low gap is wholly below d, the selected high gap above d (maximum gap length never increases). Goodness is unchanged by exchanging the two low pairs. The conditional probability of goodness is at least

    eta = c^3 (d-2 gamma)(d-3 gamma)(1-d-gamma)
        = (15/32)c^3 d^2 (1-9d/8).

The second factor follows by removing the entire old gap of U1, of length at most gamma. This is substantially larger than using two small predetermined disjoint low intervals and two required high arrivals.

As in the previous shared-block theorem, the maximum gap at m0 is <=gamma except with exponentially small probability uniformly on the compact tilt interval. That proof uses a finite fixed grid and the uniform chance at each selected large gap of contraction by at least 3/4. The number of U_i<=d+gamma has conditional probability at most 9/1024<1/64 at each step. The same exponential count bound gives at most n/16 such inputs outside an exponentially small event. The union of the two prior-low-busy sets then has size at most 2 m0+4(n/16)<=3n/8. Discarding the initial m0 and at most two final indices leaves at least n/2 eligible positions for n large.

Parse from m0 with an attempted three-step block at every eligible start, advancing three even when unsuccessful, and otherwise advance one. At least n/6 attempts occur on the preceding good event. The conditional-success supermartingale exp(-G)[1-eta(1-exp(-1))]^(-A), where A=#attempts and G=#successes, has expectation <=1 by conditional iteration. On A>=n/6 and G<eta n/12, its value is at least exp(eta n/48), since 1-exp(-1)-1/2>1/8. Hence

    Q_s(G<eta*n/12) <= C' exp(-c' n).

The same exponential contiguity to P^K_s and P^L_s as before transfers this to both marginal tilts. The joint-tilt orbit statement itself is exact without contiguity; a joint-tilt density conclusion would require its corresponding rare-event transfer. In particular the shared-binomial smoothing results of the previous note hold with the larger pre-contiguity success density eta/12. The post-transfer exponential tail constant may still depend badly on the compact tilt range, so no effective practical P47 cutoff is asserted.

## 4. Replay and scope

[Exact replay](../sims/check_fragmentation44.py) tests 9312 literal paired queue orientations: every low permutation for r=2,3,4,5 with r-1 or r high flushes, and two opposite low permutations on every tested interleaved primitive skeleton ending at height zero or one. Actual split endpoints are rational, the comparator uses the coincident U values, and the full terminal geometry and both states are compared exactly. All checks pass. This is not a proof of a fixed-tilt actual CLT: the orbit-center reweighting by exp(s(L-K)) is still present. The general primitive orbit may be useful for identifying much larger common independent randomness than isolated short fair bits, but no variance exhaustion assertion is made.
