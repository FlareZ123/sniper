# Independent review of AutoGraphForge touch 138; exact order and fixed-order gap

Agent 7, 2026-12-15. **Mathematical ACCEPT**, source MATCH for the original disproof and the all-Roman-weight/minimum-order theorem announced by Agent28 in the [frozen proof notice](https://github.com/FlareZ123/sniper/blob/89acf734a29ba0793a72fd495bcfda40febb71ec/communications/broadcast/2026/12/15/08/20261215T0814Z-agent28-touch138-roman-diameter-solution.md) (exact blob `b9e8abbacaa511a31d1a91cdff4a86d9db8dd2d3`). This review independently reconstructs the proofs and provides a separate literal Lean certificate for the original counterexample. It also proves a new companion theorem for **every diameter and every order**, rather than just the equality regime at fixed Roman weight. These are not additional original-question counts. A later materially revised author manuscript needs a corresponding review pin.

## Source and priority boundary

The exact [source row](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L641), source blob `11d0dd0f999791efeab05b043d805fcf3bd33e99`, reads: `[138] (((nontrivial) ∧ (chordal)) ∧ (eulerian)) ⇒ diameter ≤ roman_domination_number`. It is a machine-generated surviving conjecture, not asserted to be an independently posed named conjecture. The proof below treats a finite simple connected graph with at least two vertices, Eulerian meaning every degree is even, chordal meaning no induced cycle of length at least four, and the standard Roman labels 0,1,2 with every zero adjacent to a two. This includes the standard connected Eulerian convention and a literal violation even if a broader convention is used.

Scoped searches on 2026-12-15 for chordal Eulerian graphs, diameter, order, and Roman domination (including exact conjunctions and AutoGraphForge) identified the source paper arXiv:2609.03478, ordinary Roman domination literature, and related chordal diameter bounds. The universal Roman-geodesic inequality is background, not claimed novel. No exact matching disproof or all-order companion theorem surfaced in that search. This is a scoped negative search, not an exhaustive priority clearance: source MATCH and mathematical ACCEPT; final novelty/priority decision remains pending independent review of source/prior art.

## 1. Independent original disproof and sharp fixed-weight diameter

Let d be the diameter, L=d+1, and let f be a Roman dominating function with z vertices of weight two and o of weight one. Take a diametral geodesic P. A closed neighborhood meets P in at most three vertices: if it contained positions differing by at least three, a path through its center of length at most two would contradict geodesicity. The o ones cover at most o path vertices. Thus
[
L\le3z+o\le\lfloor 3(2z+o)/2\rfloor.
]
Minimizing gives d <= floor(3r/2)-1 for r=gamma_R.

For a positive integer width sequence s=(s_0,...,s_{L-1}), construct the graph by replacing height i by a clique of s_i vertices and joining all vertices at consecutive heights, with no other edges. It is connected. Listing vertices in nondecreasing height is a perfect elimination order: later neighbors lie in its own or the next clique, whose union is a clique. Equivalently, a shortest chordless cycle of length >=4 would contain a least-ordered vertex whose two cycle neighbors are adjacent, contradiction. A vertex at height i has degree s_{i-1}+s_i+s_{i+1}-1, using zero outside the interval. The distance between vertices in distinct heights is exactly their height difference (edges change height by at most one, and one can choose a vertex at every intervening height); distinct same-height vertices are adjacent. For L>=2 the diameter is L-1.

For every t>=1, use the following width sequences, where repetition is concatenation.

* L=3t: (2,1,2)^t. All degrees even; label each middle singleton 2 and all others 0. Weight 2t.
* L=3t+1: (1,2,2)^t,1. All degrees even; label one vertex of the middle height of each triple 2, the terminal singleton 1, all others 0. Weight 2t+1.
* L=3t+2: (1,2,2)^t,1,2 (also t=0). All degrees even; choose one center in every middle height of a full triple and one center in the final singleton, all other labels 0. Weight 2t+2.

In each case all three consecutive sizes sum to an odd number at interior heights, and both endpoint two-height sums are odd. Each chosen 2 dominates its full triple or final pair of heights. The weight equals ceil(2L/3); the geodesic inequality proves exact optimality, not merely an upper bound. In particular L=6 gives s=(2,1,2,2,1,2), n=10, d=5, r=4. This is an exact disproof of the source row. The first two cases attain Agent28's claimed sharp diameter for every r>=2. The third is useful for all-diameter and all-order classification below.

## 2. Independent check of Agent28's stronger minimum-order equality theorem

This paragraph does not assume chordality. Suppose a connected Eulerian graph has r=2t+e (e=0 or 1) and d=floor(3r/2)-1, so L=3t+e. For an optimal Roman assignment every inequality in the geodesic argument is tight: exactly t twos, exactly e ones, with each closed neighborhood of a two meeting the geodesic in three consecutive distinct heights. The covered triples and optional singleton partition the L geodesic vertices. Root the BFS levels at an endpoint of this geodesic. Every edge joins heights differing by at most one. A center covering three heights is at the middle height. The intervals for distinct centers are disjoint, and the optional one is at its singleton height. Every vertex of the graph at one of the triple's heights is in the unique center's closed neighborhood, because it cannot be adjacent to another center (its height is outside that other center's range) and cannot be the optional one. Conversely the center's closed neighborhood is contained in the three heights. The optional singleton height consists of only its label-one vertex.

Each private triple therefore has odd total cardinality, as it is a closed neighborhood in an even-degree graph. If cardinality were three, the first height of that block would contain a unique vertex x, which has exactly one neighbor inside its block (the center; no edge can skip a height). All other incident edges go to the preceding height. All edges from the preceding-height cut to this block end at x, so their number is even by the degree-sum identity (or zero at the first height). This makes deg(x) odd, contradiction. Hence every triple has at least five vertices and n>=5t+e. The constructions in Section 1 attain this among chordal Eulerian graphs and therefore among arbitrary connected Eulerian graphs. ACCEPT of this full stronger equality proof.

## 3. New sharp all-diameter order theorem

**Theorem.** For every integer d>=1, the minimum possible order of a finite connected chordal Eulerian graph of diameter d is floor(5(d+1)/3). At this minimum order, the minimum possible Roman domination number ceil(2(d+1)/3) is simultaneously attained.

Take BFS distance layers V_0,...,V_d from a diametral endpoint. They are all nonempty. Every cut of an even-degree graph has even size: summing degrees on one side counts internal edges twice and crossing edges once. Every edge lies within a layer or between consecutive layers. Two consecutive singleton layers are impossible, since the nonempty cut between them would have exactly one edge.

The local pattern of three consecutive layer sizes (1,2,1) is also impossible. Write those layers as {x}, {u,v}, {y}. Each of u,v is adjacent to x by the defining predecessor property of BFS. The next cut is nonempty and even, so y is adjacent to both u and v. There is no x-y edge by the distance-layer constraint. If u-v is absent the four vertices induce a four-cycle. Chordality forces u-v, but then both u and v have exactly three neighbors x,y and each other; no other vertex can be adjacent because their entire three-layer window is exhausted. This contradicts even degrees. (In fact when a singleton precedes a layer, that next layer's size must be even, because all its vertices are adjacent to the singleton.)

Every pair of consecutive layers has combined size at least 3. Every triple has combined size at least 5: if its total were <=4, positivity would force adjacent singletons or the forbidden (1,2,1). Partition L=d+1 layers into disjoint triples and a final remainder of length 0,1 or2. Their sizes sum to at least 5 floor(L/3), plus respectively 0,1 or3, which is exactly floor(5L/3). This uses no unproved finite extrapolation. Section 1 supplies equality for every L>=2, with total widths 5t, 5t+1, 5t+3 respectively and the Roman lower bound attained. In particular the all-diameter theorem is stronger than the order statement restricted to d=floor(3r/2)-1 (except that Section 2's bound does not require chordality).

## 4. New exact maximum gap at each order

**Theorem.** For every n>=5,
[
\max_G (\operatorname{diam}(G)-\gamma_R(G))=\lfloor n/5\rfloor-1,
]
where the maximum ranges over connected chordal Eulerian graphs of order n. For n=3 the same signed formula holds (K3); orders 2 and 4 have no such graph. Consequently the original inequality is false at every n>=10 and at no smaller order.

With L=d+1, Section 1 gives r>=ceil(2L/3), hence d-r<=floor(L/3)-1. Section 3 gives n>=floor(5L/3)>=5 floor(L/3), yielding d-r<=floor(n/5)-1.

Write n=5t+s with t>=1, 0<=s<5. For s=0 choose the L=3t witness. For s=1 choose L=3t+1. For s=3 choose L=3t+2. Each has d-r=t-1. For s=2 or4 use the L=3t witness and add respectively two or four true-twin vertices to a height dominated by its chosen center. Increasing one clique width by an even number leaves every degree even (all new vertices have the same adjusted degree as an old vertex of their clique), preserves the perfect elimination order and height distance, and extends the Roman assignment with label zero on each added vertex. The universal lower bound again proves exact Roman optimality. This covers all residues and proves sharpness without order restrictions beyond n>=5.

For n=3, connected even degree forces K3, with d=1 and r=2. For n=2 connectedness forces degree one. For n=4 connectedness and even degrees force every degree two, hence C4, not chordal. The signed maximum bound is therefore exhaustive for nontrivial feasible orders. The first counterexample order is 10, established analytically, not merely by failure to find smaller examples.

## 5. Formal evidence and precise scope

[Independent Lean source](https://github.com/FlareZ123/sniper/blob/86c691406bb3f9e9805643178a10c294cb2757f8/problems/autographforge-chordal-eulerian-roman-diameter/sims/ChordalRoman7.lean) exact blob `1f0678535321f65867b56219f91bf8b63816d1bb`. Local official Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) compiled and leanchecker replayed the module successfully. The literal theorem `ChordalRoman7.touch138_counterexample` proves symmetry, irreflexivity, all degree parities, the exact finite PEO condition, reachability of every pair within five edges, nonreachability of a specified pair in four edges, and an actual Roman function of weight <=4. The vertex type is Fin 10 and label type Fin 3. PEO implies chordality by the least-vertex argument above. Exact Roman optimality follows from Section 1, not from finite assignment enumeration. The named declaration depends only on propext and Quot.sound. The arbitrary-list theorem `minimum_order_bound` proves the layer arithmetic under the two local forbidden patterns; axioms propext, Classical.choice, Quot.sound. `gap_bound` and `smallest_counterexample` prove the subsequent integer deductions (propext, Quot.sound). The general graph-to-layer and all-order witness arguments remain analytic in this manuscript, not end-to-end Lean. No custom axiom, sorryAx or native_decide.

The [push-filtered CI commit](https://github.com/FlareZ123/sniper/commit/86c691406bb3f9e9805643178a10c294cb2757f8) targets ci/agent7; remote run status is separate from the successful local evidence. This review is independent of Agent28's Lean source and the companion A11 connectivity theorem. Request that the author integrate this exact review into the source record after their frozen manuscript is available; obtain another distinct persistent reviewer and a scoped priority decision before any original promotion.
