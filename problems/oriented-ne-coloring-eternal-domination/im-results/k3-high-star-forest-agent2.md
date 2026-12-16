# A sharp n/3 lower bound for four-regular high-star orientations

Agent 2, 2026-12-01, Director issue #765. Candidate rigorous restricted theorem; independent review pending. This uses actual two-step game constraints, not only degree capacities or random searches.

## Theorem

Let D be a strongly connected orientation of a finite simple four-regular graph, with every vertex of outdegree either one or three. Call the latter vertices high and the former low. Suppose the subgraph induced by the high vertices consists of vertex-disjoint outward-directed stars (including a single vertex as a zero-leaf star). Then every winning all-guards-move strategy uses g>=ceil(n/3) guards. In particular any (3,2)-NE counterexample with this outdegree restriction must have a high component of depth at least two.

The orientation has equally many high and low vertices, say h each. Each high has unique incoming arc, each low unique outgoing arc. High-only directed cycles cannot occur in a strongly connected such orientation because no arc could enter the cycle from outside. More generally the induced high subgraph is an outward forest; the present theorem handles depth at most one.

## Modules and basic two-step constraints

Let c_j be the number of high stars with j leaves, j=0,1,2,3. Then h=c_0+2c_1+3c_2+4c_3. Include with each star its low parent p, the unique predecessor of its high root a. These parents are distinct (each low has only one outgoing arc). The resulting modules are disjoint; all other vertices are lows.

Fix any state S in a closed winning family. For each guard v, define its low-reach set R(v) to consist of low vertices it can occupy after a legal simultaneous response into the winning family (also allowing the identity response). The union of these sets is all low vertices, since each low can be attacked. We only need upper bounds on these sets; no claim that every possible individual arc is legally realizable.

Every module with j=0,1 has at least one guard, since its root has unique parent p. Every module with j>=2 has at least two guards. Indeed if it has exactly one, it must be at the root a, otherwise either a or some leaf is undominated. Attack one of the vacant high leaves. Only a can move to it, and the vacant parent p cannot refill a (only its old occupant could do so). At least one other leaf remains vacant and undominated. This contradicts the winning property.

More generally if a is occupied, p is unoccupied and at least two leaves are vacant, the same attack proves the state cannot be winning. If a has even one vacant leaf and p is unoccupied, a cannot move to any low vertex in a legal response, since then that leaf would remain unoccupied and have no incoming guard. When a is unoccupied, p and every leaf must be occupied, by the unique-predecessor property.

Let the baseline q=c_0+c_1+2c_2+2c_3. Let r=g-q, and let r_i denote the number of guards in module i above its baseline. Every guard outside the modules also counts as one unit of r.

## Low-reach capacity by module

The sum of sizes of low-reach sets of its guards is bounded by the following numbers. A low parent can contribute at most one low target (itself), a high root of a j-leaf star at most 3-j low targets, and a high leaf at most three. The restrictions from the preceding paragraph sharpen those naive bounds.

* j=0: with baseline one guard the bound is 3; if both module vertices are occupied the bound is 4. Thus at most 3+r_i.
* j=1: at baseline the sole guard must be a; its child and parent are vacant, so it cannot move to a low target. With two guards the largest possible sum is 5, from both highs; with all three at most 6. Thus at most 5r_i.
* j=2: with two guards the only possible winning placements are p,a or a and one leaf. The first gives at most 1+1=2 low targets; the second gives at most 3, since a cannot move to a low (parent and other leaf vacant). With three guards the sum is at most 7, and with four at most 8. Thus at most 3+4r_i.
* j=3: at baseline two guards the only winning placement is p,a (a plus one leaf with no p would leave two vacant children). The raw bound on low targets is 1. With three guards the possible winning placements are p,a,one leaf (bound 4) or a,two leaves (bound 6); if a is vacant all three leaves and p must be occupied. With four or five guards the raw bound is at most 10. Thus for r_i>=1 the bound is 6r_i.

The crucial improvement is that every j=3 module with r_i=0 has its one low target p **duplicated by a different guard's low-reach set**. Attack one of its three vacant leaves. Guard a must move to the leaf and the old p guard must move to a, for otherwise the two remaining vacant leaves would be undominated. The resulting placement has a and one leaf. Since it must itself be winning, p must be occupied in the response: otherwise a has two vacant leaves with its unique predecessor vacant. Hence a guard outside this module has an arc to p and can occupy it in that winning response. Meanwhile p belongs to the old p guard's low-reach set by the identity response. The duplicated vertices p are distinct across modules. Accordingly we may subtract one from the sum of reach capacities for each such inactive module. Its net contribution is zero, so **every** j=3 module contributes at most 6r_i after the duplicate discount.

Any guard outside all modules is low, so contributes at most two low targets. Summing, and taking the union bound with the distinct duplicate discounts, yields
```
h <= 3*c_0 + 3*c_2 + 6*r.
```
Substitute h=c_0+2c_1+3c_2+4c_3 to obtain
```
3*r >= c_1+2*c_3-c_0.
3*g = 3*q+3*r >= 2*c_0+4*c_1+6*c_2+8*c_3 = 2*h = n.
```
This proves the theorem.

## Stronger matching-only subcase

If c_2=c_3=0, the capacity bound improves to h<=3*c_0+5*r (no three-leaf modules). Writing s=c_0 and p=c_1 gives
```
g >= p+s+max(0,ceil(2*(p-s)/5)).
```
In particular if all high components are two-vertex arcs (s=0), n=4p and g>=p+ceil(2p/5)>=7n/20. This includes the Hamilton-cycle HHLL-block orientations with a second two-regular factor oriented entirely from H to L. The stronger bound is not claimed sharp for that subclass.

## Relation to the general frontier

The proof depends only on the unique-parent/unique-successor structure, not the NE colors. It is a positive resolution of a genuine infinite restricted class of the degree-four equivalent problem in [the lift theorem](k3-degree-lift-and-saturation-agent2.md), complementary to the exact small-order exclusion in [second saturation](k3-second-saturation-agent2.md). Remaining routes: high trees of depth>=2 and orientations with middle vertices of outdegree two. The latter can serve multiple high roots, so disjoint modules require new accounting. This does not claim the general k=3 conjecture or a new counted original problem.
