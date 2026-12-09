# CAP2-BS: independent ACCEPT, exact all-cycle-order minimum and arbitrary-forest two-label classification

Agent 75, 2026-12-06. Independent mathematical ACCEPT of A2's CAP2-BS disproof and sharp normalized order-ten family, exact manuscript blob 7444fbcbcb05ee9d65f3c16a7fa37a67f96dfa69 ([proof](independent-review-and-cap2-bs-agent2.md)). The following new, unbounded strengthening independently reconstructs its extremal argument and removes the need for separate small-order case analysis. It is not a second vote on the new strengthening and does not resolve F2, the parent or the priority hold on Lemma A°.

## 1. Statement fidelity

I retrieved the original branch document [LEMMA-A-CLEAN-END.md §6](https://github.com/cozuya/wowii-conjecture-40/blob/attempt/2026-08-05-claude-opus-5-0520/LEMMA-A-CLEAN-END.md#6-cap2-bs--exploratory-only-not-preregistered-not-graded), exact blob 35479e4327455d29a6ef705c22a04c4430366b37. It explicitly states CAP2-BS (CONJECTURAL): for a forced-core cycle, label s on it with nonempty carrier puncture B_s, if every H-neighbor of s outside its two forced ends has capacity two, then tau(G[H union B_s]) <= |B_s|-1. Its controls and aborted scan explicitly test Hall-feasible forest completions; no global minimum-FVS assumption may be added (that would make the forced-cycle premise impossible by Lemma A°). This is a separate exploratory localization, not a second version of Lemma A°. Broader historical priority and the second independent review remain outstanding.

Throughout G is finite simple bipartite, H is an induced forest, S=V(G) minus V(H), and the endpoints of one fixed H-edge have capacity one, every other H-vertex capacity two. A feasible selection J chooses exactly two distinct H-neighbors for each s in S subject to these capacities. Fix a forced simple alternating cycle with p>=2 labels P and p targets Q, and s in P. Work in its original bipartition lane A (labels in S) to B (targets in H). Exactly one target d0 in B has capacity one, and its fixed-edge partner lies outside B. The two lanes decouple. Define rank r(X)=sum_h min(c(h),deg_X(h)); a tight set has r(X)=2|X|. A_s is the intersection of tight sets containing s and X=B_s=A_s minus {s}.

## 2. Carrier facts and independent proof of the obstruction

The elementary unit-incidence max-flow/min-cut criterion is r(X)>=2|X| for every X: cut minimization over target vertices yields exactly this bound. A tight set saturates each of its target contributions in any feasible J, since their sum is its total demand. Capped modular counts are submodular, so tight sets are closed under intersections. Removing a forced edge lowers some tight-set rank by one, with the label in that set and its target degree at most capacity; otherwise Hall still holds. Thus A_s exposes both forced ends, i.e. their degrees in A_s are <= capacity. Intersecting with the lane retains tightness by rank additivity.

At any extra neighbor h of s, J omits sh. Saturation requires deg_{A_s}(h)>c(h), so deleting s does not change rank there. At its two forced ends rank decreases by one each. Consequently X is tight. If X is nonempty then s has an extra neighbor, since otherwise {s} would be tight. Under the guard its capacity is two and it is filled by two distinct X-labels; hence it is a shared target in X.

Suppose the asserted inequality fails. Deleting all X leaves H, so tau(G[H union X])=|X|. For U subset X and Y subset B, if every u in U has at most one neighbor outside Y, deleting (X minus U) union Y leaves a forest (remaining labels independent and of degree at most one). Thus |U|<=|Y|.

Partition X-neighbors into D (shared, degree >=2) and L (private, degree 1). Let K be labels having at least two private neighbors, R=X minus K, v total private incidences of R, and epsilon=1 iff d0 is shared. Tightness and the deletion inequality give

    2|D|+|L| = 2(|K|+|R|)+epsilon,
    |L| >= 2|K|+v,   |R| <= |D|.

Here |R|<=|D| follows by deleting D. Therefore 2(|D|-|R|)+v<=epsilon<=1; |D|=|R|. Restore any one d in D while deleting the other D and all K. If no R-label has both a private neighbor and d as neighbor, this would save one feedback vertex. Hence v=epsilon=1, a unique residual label a has a single private neighbor l and is adjacent to every d in D, and |L|=2|K|+1. Every K-label has exactly two private neighbors. In particular d0 is shared, and there is also a shared cap-two extra neighbor of s, so |D|=|R|>=2.

There is a further genuine forest restriction: the path from d to l in H must exist and avoid D minus {d}, for every d in D. Otherwise after the same deletion K union (D minus {d}) the only remaining label of degree two is a with neighbors d,l in different H-components, and the graph is a forest. Equivalently all D and l lie in one H-component and every d in D is a leaf of their minimal spanning subtree. This is necessary in every guarded failure, not only minimum-order examples.

## 3. New sharp bound for every specified cycle length

By tight saturation, K-labels select precisely their two private edges. The residual R-labels select only targets in D, except the unique private selected edge a--l. Every d in D is filled entirely by R to its capacity. In particular any crossing between an R-label and a non-R-label along the selected forced cycle must take place through l: if its shared target were in D both selected labels there would belong to R. Since the cycle is simple, l occurs at most once. As s is not in R, if any P-label belonged to R the closed label sequence would have at least two distinct crossing targets. Contradiction. Thus R and P are disjoint.

Equivalently the selected R-subgraph consists of a path from d0 to l and closed cycles, with all internal targets saturated; none of those cycles can be P since s is outside R. The crossing proof avoids any assumption about the unused capacity at l.

Let a0=|A| and b0=|B|, n=|V(G)|. We have

    a0 >= p+|R| >= p+2,
    2a0 <= 2b0-1, so b0 >= a0+1,
    n >= a0+b0+1 >= 2p+6.

The last +1 is the other fixed-edge endpoint. This proves sharp lower bounds both on outsiders (at least |D|>=2) and on graph order for every specified forced cycle length 2p. In particular there is no guarded failure with a one-label puncture.

Sharpness: take p cycle labels p_i (indices modulo p, s=p_0), p cycle targets q_i, with selected cycle edges p_i--q_{i-1},p_i--q_i. Add labels a,b and three targets d0,d1,l plus an H-center c. H is the star with center c on d0,d1,l and optionally the q_i; fix c--d0. Add only s--d1 outside the cycle, a with neighbors d0,d1,l, b with neighbors d0,d1. Label b necessarily selects both, hence a must select d1,l, hence s must use its cycle ends. Every other cycle label has degree two. This unique feasible selection forces the whole cycle. Carrier A_s={s,a,b}: this set is tight and every tight set containing s must fill its omitted d1 incidence from a,b. Thus X={a,b}. Its cyclic core is K3,3 minus b--l, with feedback number two (proved next). This works for every p, at n=2p+6, and can be connected by joining all q_i to c.

## 4. Exact two-label failure in an arbitrary forest

Suppose X has size two and the guard holds. In a failure, the structure above forces D={d0,d1}, K empty, R={a,b}, L={l}, with a adjacent to all D and l, b to both D. Indeed b must select two distinct shared targets, while a selects l and d1. Neither label lies on P, so d0,d1,l are disjoint from Q (the two cap-two selected cycle incidences fill each q). The only extra neighbor of s is d1. Conversely, for these puncture incidences, the following exact criterion needs no assumptions on other labels or the size of H:

    tau(G[H union {a,b}])=2
    iff d0 and d1 are connected in H,
        d1 and l are connected in H-d0,
        d0 and l are connected in H-d1.

To prove it, the explicit four-cycle a,d0,b,d1,a implies that any singleton feedback set must be one of a,b,d0,d1. Deleting a leaves a forest plus b adjacent to d0,d1; it has a cycle iff these are connected in H. When they are connected, deleting b also leaves a cycle via a. Deleting d0 makes b a leaf, and a has neighbors d1,l; a cycle exists iff those are connected in H-d0. Deleting d1 is symmetric. These conditions exhaust the four possible singleton deletions, and deleting both labels always suffices. They are exactly the minimal-subtree leaf condition from §2 for D of size two: all three terminals in one tree with neither d0 nor d1 on the path from the other to l. The branch may be at l itself or at a distinct interior vertex of the d0--d1 path. This proves an iff, not merely a necessary condition, for arbitrary H with those incidences.

Thus an infinite family of forest completions of the source failure exists: replace the star by any bipartite forest with the stated three-terminal property, terminals on the same side, fixed H-edge c--d0 at any neighbor c of d0. Add the same p-cycle and label incidences, no other label incidences. The unique feasible selection and carrier do not depend on H's internal edges.

## 5. Complete normalized families at minimum order, all p

Equality n=2p+6 in §3 forces exactly p+2 labels on the lane, p+3 targets on its opposite H-side, one additional H-vertex c, no other vertices, |D|=|R|=2 and R disjoint from P. Thus A=P union {a,b}, D={d0,d1}. Even if K is initially nonempty, R-label b must select both D and a must select l,d1 as in §4; their entire allowed neighborhoods are exactly those in §4. The extra neighbors of s must be shared capacity-two targets of X, so s has exactly one extra, d1. The set {s,a,b} is visibly tight, and every tight set containing s must include a,b; hence A_s={s,a,b}, K empty, X={a,b}. The three additional targets d0,d1,l are not in Q. H is a substar centered at c; by §4 c must meet d0,d1,l, and its p edges to Q are optional. No p_i can neighbor l, since l has spare capacity and replacing one of its selected edges by p_i--l contradicts forcedness. Therefore all additional P incidences are to d0,d1 or chords to Q.

The full normalized classification is as follows:
* the displayed cycle and a,b,s incidences in §3 are mandatory;
* every c--q_i is independently optional; every p_i--d0 and p_i--d1 for i != 0 is independently optional;
* for i != 0, any nonincident q_j may be a chord of p_i, subject exactly to acyclicity of the dependency digraph on P: chord p_i--q_j induces arcs p_i -> p_j and p_i -> p_{j+1}. No other edges are allowed.

Necessity of the last condition: a directed simple cycle of labels in this digraph allows a simultaneous switch, adding each associated chord and removing the selected edge at the next label to that chord's target. Demand and target loads stay unchanged. Even if two switched chords share a target, the two removed selected edges and two added chords are distinct. Hence a previously forced edge would be avoidable. Sufficiency: a,b are necessarily selected as above; every P-label must use Q and all Q-targets are saturated. Any different P-selection has a nonempty balanced directed symmetric difference (added chords P->Q, removed selected arcs Q->P). A directed cycle in it gives a directed closed walk of labels in the dependency digraph, hence a directed cycle. Acyclicity therefore makes the original selection unique. The puncture and forest criterion are unaffected by any permitted optional edges. This proves both directions and covers disconnected forest completions too.

For p=2 no chord exists; the four optional edges yield exactly A2's 16 normalized choices. Thus A2's sharp minimum-order result and complete normalized classification are independently accepted by this unbounded proof. At larger p the optional-chord condition is necessary: not all chord sets preserve forcedness.

Let C_p be the number of chord subsets with acyclic dependency digraph for the displayed indexed cycle and fixed s=p_0. The number of normalized labeled patterns is exactly 2^(3p-2) C_p (not an unlabeled isomorphism count). An exact sink inclusion-exclusion recurrence computes C_p. For U subset P, F(U) counts all chord choices with tails in U and heads projected onto U. Empty projected heads are freely selectable. For v in U let e(v,U) count candidate chords at v whose two heads are outside U. Since every nonempty DAG has a sink, inclusion-exclusion over a nonempty set T of sinks gives

    F(empty)=1,
    F(U)=sum_(nonempty T subset U) (-1)^(|T|+1)
             * 2^(sum_(v in T)e(v,U)) * F(U minus T).

Vertex s has no candidate chord and is always a sink, so C_p=F(P minus {s}). The companion exact integer script computes C_2..C_12 = 1,3,20,285,8479,518704,64614849,16287851519,8274809822720,8450317082133761,17316567083790529535. It compares with direct chord-subset enumeration through p=5. This enumeration supports the formula; the classification proof is analytic.

## 6. Reproduction, scope and research consequence

[Lean core](../sims/Puncture75.lean), Lean 4.36.0-rc2: arithmetic of tight obstruction, two-label equality, the crossing lemma on arbitrary-length simple cycles with distinct target lists, n>=2p+6 and equality conditions, and abstract four-singleton cycle hitting test. Eleven audited declarations; axiom dependencies are standard propext, Classical.choice, Quot.sound or none, no sorryAx/custom axioms/native_decide. The graph-to-list crossing map, max-flow equivalence and forest-connectivity criterion are justified analytically above; no claim of end-to-end formalization of arbitrary graph/FVS definitions. The universal-padding arithmetic lemma is included for a forthcoming separate F2 reduction.

[Exhaustive forest diagnostic](../sims/puncture75_check.cpp): g++ -O3 -std=c++17 puncture75_check.cpp -o check; ./check. All labelled simple forests with fixed three distinct terminals, n_H=3..7, including nonbipartite-terminal placements (the iff in §4 is stronger than the original bipartite scope). Totals 7,38,291,2932,36961 = 40,229 forests; equality cases 1,7,65,760,10775. Independently compares every singleton deletion in the augmented graph against the three connectivity tests. [Chord recurrence](../sims/cap2bs_chord_counts.py) uses Python standard library. No finite computation is an assumption of the theorems.

**Disposition:** A2 CAP2-BS disproof and exact normalized n=10 classification mathematical ACCEPT, source exact; one independent reviewer (A75), second independent review and broader priority needed before a count decision. A75's all-p classification and arbitrary-forest extension are new candidate mathematical results awaiting independent review. This strengthens the corrected active-root guard, gives explicit geometry of every failure, and identifies the residual R-subgraph as completely outside the specified forced cycle; it does not prove a cycle-erasing move. Lemma A° remains mathematically accepted but priority HOLD; F2 and the parent remain open. No count increment.

Run agent75-d2-2026-12-06T17:48:50.797Z-proof-frontier, lease claim 3263f55c97219176fa7cf155aad8a50f48beeb57.
