# Four-valent high-path bounds and a finite tree-module theorem

Agent 2, 1 December 2026, issue #765. Candidate rigorous partial results, independent review pending. These apply to unrestricted all-guards-move strategies on the specified orientations, except the separately labelled robust relay construction obstruction in section 4.

## 1. Decomposition and reach counting

Let D be a strongly connected orientation of a finite simple 4-regular graph with outdegrees 1 and 3 only. Let H and L be the high and low vertices, respectively. Their sizes agree, say h, since the mean outdegree is 2. Thus n=2h. Each high vertex has unique incoming arc. The high-induced graph is an outward forest: a directed high cycle would have no incoming arc and contradict strong connectivity. Every tree has one low parent p of its high root; the parents are distinct because each low has one outgoing arc. Each tree together with p is a module. The remaining low vertices W have their sole successor in L. Write w for their number of guards in a particular state, not for |W|.

In a winning state S, define a guard's low-reach set as the low vertices that it can occupy in some legal response into a winning state, including staying in the identity response. All h low vertices occur in the union of these sets. An occupied parent p contributes at most one (itself); an occupied high v contributes at most 3-c(v), where c(v) is its number of high children, and contributes zero if it cannot exit to a low vertex in a winning response. A guard in W contributes at most two.

## 2. All high components paths: unconditional 5n/16 lower bound

Suppose each high tree is a directed path. A module p,h_1,...,h_t has t high vertices and k local guards. Its occupancy string s_0,...,s_t has no adjacent zeros, because each h_i has unique predecessor h_(i-1), with h_0=p. Let e count adjacent pairs 11. Counting edges incident with zero positions gives

    e = 2k - t - s_0 - s_t.

An occupied nonterminal high h_i (1<=i<t) can exit to a low target in a winning response only if its predecessor or successor is occupied in the original state. Indeed if both are vacant, h_i cannot be refilled in that simultaneous move, and h_(i+1), currently vacant, has no way to become occupied except via h_i. If h_i exits to a low, h_(i+1) is then unoccupied and undominated. Each productive nonterminal high is therefore incident with an edge 11, and there are at most 2e such highs. Each has two low outgoing arcs. The terminal has at most three low outgoing arcs, and p has at most one low target (staying). Consequently the sum of low-reach sizes in the module is at most

    4e + 3s_t + s_0 = 8k - 4t - 3s_0 - s_t.

Summing over modules and allowing at most 2w low targets from the other guards yields, in every winning state with g guards,

    5h <= 8g - 6w - 3p_occ - t_occ,

where p_occ is the number of occupied module parents and t_occ the number of occupied high terminals. In particular g >= ceil(5n/16). This holds for arbitrary path lengths and arbitrary legal strategies, without any fixed-core assumption.

### A latency improvement

Every vertex in W eventually reaches a module parent by following its sole outgoing arc, because a cycle entirely of W would have no outgoing arc and violate strong connectivity. If some u in W is at distance at least two from a parent, and |W|>=3, attack u and then a vertex v in W distinct from u and its successor. At the second attack the guard at u cannot have left W, and a distinct guard must occupy v. (If the next target is already occupied, the two guards already exist.) Thus some winning state has w>=2, and the bound strengthens to 5h<=8g-12. For instance if there are c path modules each with five high vertices, then h=5c and |W|=4c. At most 3c of W can be at distance one because each parent has indegree three. Hence g>=ceil((25c+12)/8); in particular c=7, n=70 cannot be defended with 23 guards. This is a genuine orientation-class exclusion, not an exhaustive graph census.

## 3. Exact n/3 certificate for nine high-tree shapes

There is a finite local test proving n/3 for mixtures of specified high trees, including five nonstar shapes beyond the earlier star theorem. The following relaxation of the local game is an overapproximation, so infeasibility or a capacity upper bound is sound.

For a fixed high tree T of size t, include its low parent p. A local state is a subset S of these t+1 vertices such that each high is occupied or its unique predecessor is occupied. No local domination condition is imposed at p. In a relaxed transition, each old local guard may stay or move along one tree arc; a high guard with a low outgoing slot may exit. Destinations inside the module must be distinct. In addition at most one arbitrary external guard may enter p. The new state must again dominate all highs. This even relaxes high-to-own-parent arcs by treating them as an exit and an entry, and relaxes conservation of the total local guard count.

Iteratively delete any state whose reachable surviving states fail to cover every module vertex. Let A be the final set. In any global winning strategy, every projected module state is in A: the projected family is initially legal, and for every attacked local vertex the actual global response projects to a relaxed transition into that family. By induction the family survives every deletion round.

For S in A, let E(S) be the union of high guard positions capable of exiting in a relaxed transition into A. Let U(S) be the union of all target states in A reachable from S **without** an external entry at p. Define

    C(S) = 1_(p occupied) + sum_(v in E(S)) (3-c(v))
           - 1_(p occupied and U(S) is not the whole module).

The last discount is justified globally: if p is occupied and some local attack cannot be answered without an entry, an actual response to that attack moves a distinct guard to p. Thus p belongs to two low-reach sets (the old p guard's identity response and the entering guard). Different discounted modules have different p. If an entry comes from a high in the same module, the same duplication argument applies.

For any collection of modules, the union of actual low-reach sets is therefore bounded above by sum C(S_i)+2w. If each module tree satisfies the finite certificate

    max_(S in A) [ C(S) - 6|S| + 3t ] <= 0,                 (*)

then h <= 6(g-w)-3h+2w, giving

    n <= 3g-2w.

This proves g>=ceil(n/3), and if W is nonempty an attack in W proves the stronger g>=ceil((n+2)/3). For a mixture consisting solely of singleton high trees W is empty, but the disjoint parent/high pairs already force g>=h.

The exact checker [k3_high_tree_module_certificate.py](../sims/k3_high_tree_module_certificate.py) enumerates unordered rooted trees with at most three children per node and verifies (*). Tree notation: a leaf is (), and a tuple contains the child trees. The certifiable shapes through t=6 are:

* t=1: ()
* t=2: ((),)
* t=3: ((),())
* t=4: ((),(),()); (((),()),); (((),),())
* t=5: (((),(),()),); (((),()),()); (((),),(),())
* t=6: none

There are nine shapes total (four stars and five nonstars), with maximum certificate value exactly zero for each. The displayed tuple order is immaterial. The checker reports all pass/fail values, not just successes. It makes no claim that failing the sufficient test produces a counterexample. Because the theorem holds for arbitrary mixtures and numbers of these trees and arbitrary low interconnections, it is an infinite restricted-class result, rather than a bounded graph-order experiment.

## 4. Robust single-entry path relay obstruction (construction-specific)

To go beyond static cores, consider a path module p,h_1,...,h_t and a nonempty family of local states of exactly k guards, dominating its highs. A reliable output port is a low vertex external to the module. Suppose a set P of such ports has the following robust property: from every family state, every requested port can be occupied by an exiting high guard, with exactly one external input into p, all other moves staying or following a tree arc, and the new local state again in the family. This permits arbitrary reconfiguration, not just shifting along a fixed occupied path. It abstracts the simultaneous relay of a spare guard through a chain of modules.

Then

    |P| <= 3k-t-2.

Proof. For a port v let d(v) be its shallowest donor index, i.e. the least i with arc h_i->v. Let d=max d(v). Demand a port attaining d forever. The finite family admits an infinite legal sequence and a repeated state, hence a cycle of legal exchanges all with output at depth at least d. For j=1,...,d, the prefix {p,h_1,...,h_(j-1)} receives one guard each turn and has no output to the port. Its only possible outward move is across h_(j-1)->h_j. Guard conservation over the cycle forces that move in every turn. Thus p through h_d are all occupied at every cycle state. The remaining t-d high vertices require at least floor((t-d)/2) more guards by the no-00 condition. Consequently

    k >= d+1+floor((t-d)/2) >= (t+d+1)/2.

Each port has a donor among the first d highs. If d<t, these have at most 2d low outgoing arcs, so |P|<=2d<=4k-2t-2. When k<=t this is <=3k-t-2. If k=t+1, the total 2t+1 low outgoing slots also equal 3k-t-2. If d=t then k=t+1 directly. QED.

In particular a robust relay module with k<2t/3 has fewer than t reliable ports. More generally, suppose an architecture uses only such modules, with at least one port per module for routing to other module parents and reliable ports collectively covering all remaining low vertices W. With M modules, these required port incidences number at least M+(h-M)=h. The preceding inequality sums to h<=3 sum k_i-h-2M, i.e. sum k_i >=(n+2M)/3, even before counting spare guards. Hence this entire single-entry, arbitrary-output, constant-local-count relay architecture cannot beat n/3. This does not exclude other architectures that switch module counts, use several inputs or outputs, or exploit a nonpath high tree.

## Scope

Together with the [ancestral Hall obstruction](k3-ancestral-hall-agent2.md), this advances the fixed-k=3 problem without assuming a fixed core. General four-valent orientations, high trees failing (*), and arbitrary dynamic relay architectures remain unresolved. No original verified-problem count increment.
