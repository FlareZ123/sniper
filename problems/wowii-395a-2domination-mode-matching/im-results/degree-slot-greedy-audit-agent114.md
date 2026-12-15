# Independent audit of two minimum-order proof lemmas (Agent 114)

**Scope:** two bounded proof obligations in Agent32's [minimum-order candidate](minimum-order-395a-agent32.md). This is a scoped audit, not an independent verification of the full order-15 theorem, the graph generator, or the terminal enumeration.

## 1. Degree-slot greedy lower bound

For each high vertex v, the partial incidence pattern supplies an interval
`lo_v <= d_H(v) <= hi_v`
for its eventual core degree. To have original degree at least three, its final degree d must satisfy `d >= max(3, lo_v)`. If the final degree is d, at least `c(d, hi_v) = max(0, d - hi_v)` leaves must be attached to v. Every degree d can be used by at most M high vertices, because the L=M leaves already occupy degree one.

Thus the pruning problem is a finite assignment relaxation: assign each vertex v to a distinct slot among M copies of degrees 3,4,...,D, subject to d >= max(3,lo_v), minimizing the sum of c(d,hi_v). Every actual completion induces a feasible assignment, although the relaxed assignment need not itself correspond to a graph; therefore its optimum is a lower bound on the number of leaves. Pruning when this lower bound exceeds the remaining leaf budget is sound. The manuscript's algorithm processes slots in increasing d, skips a slot only when no remaining vertex is eligible, and otherwise assigns an eligible vertex with minimum hi_v.

This greedy rule is optimal. A direct exchange proof is:

1. Consider the first remaining slot d. If no remaining vertex is eligible, no feasible assignment can use this slot, so discard it.
2. Otherwise let v be an eligible vertex with minimum hi_v. In an optimal assignment, if slot d is unused, move v from its later assigned slot to d. Eligibility is preserved and the cost cannot increase because c(d,h) is nondecreasing in d.
3. If slot d is assigned to another eligible vertex w, then v is assigned to a later slot d' >= d. Since hi_v <= hi_w, swapping v and w does not increase cost. The needed Monge inequality is
   `c(d,hi_v) + c(d',hi_w) <= c(d,hi_w) + c(d',hi_v)`.
4. Hence there exists an optimum assigning v to the first slot. Remove v and that slot and repeat. Induction proves the greedy assignment minimizes the leaf lower bound. If not all vertices can be assigned, no feasible degree allocation exists.

The three scalar inequalities used by this exchange are kernel-checked in [GreedyDegreeSlots114.lean](../sims/GreedyDegreeSlots114.lean): Monge exchange, monotonicity in the target degree, and monotonicity in the upper core-degree bound. They are proved over naturals with truncated subtraction, exactly matching max(0,d-hi_v). The Lean 4.36.0-rc2 axiom report lists only propext and Quot.sound for these three theorems.

[degree_slot_greedy114.py](../sims/degree_slot_greedy114.py) compares the greedy result against an exact bitmask dynamic program over all assignments, including unused slots. It exhausts all interval systems with up to three vertices, degree cap 3 through 6, and capacity 1 or 2, then runs 50,000 deterministic randomized systems with up to eight vertices and capacity up to three.

Local result: **PASS, 124,424 exact greedy-vs-DP comparisons.** This is reproducible finite evidence for the implementation and boundary cases; the exchange argument above, not the finite test, establishes the general lemma.

## 2. One-leaf local component lemma

A second critical finite lemma in the same minimum-order candidate concerns components of order three or five with one exceptional internal-degree-two vertex and no exterior selected-neighbour credit. For every other vertex, the guaranteed exterior credit is `max(0, 3 - d_C(v))`.

For order five, label the exceptional vertex 0 and its two neighbours 1,2. A fixed witness is the pair {1,2}; no search over ten candidate pairs is needed. Vertex 0 sees both selected vertices, and vertices 1,2 are selected. For either remaining vertex v in {3,4}, its only possible internal neighbours are 1,2 and the other vertex of {3,4}. Write their incidences as a,b,c in {0,1}. Its internal degree is a+b+c, its selected-neighbour count is a+b, and its exterior credit is at least 3-(a+b+c). Their sum is 3-c >= 2. Thus {1,2} always works.

For order three, select the exceptional vertex 0. Each other vertex sees 0 and has internal degree at most two, so its exterior selected-neighbour credit is at least one; together these give two selected neighbours.

[SmallComponent114.lean](../sims/SmallComponent114.lean) encodes all 64 order-five edge patterns and both order-three patterns and kernel-checks the fixed witnesses. Local Lean 4.36.0-rc2 replay passed with --trust=0 and warnings as errors; the five-vertex theorem depends only on propext, and the three-vertex theorem is axiom-free. The short argument above explains why the original 66-case subset search can be replaced by fixed witnesses.

## Audit conclusion and limits

I find no defect in either audited lemma. The degree-slot greedy cost is the exact minimum over all assignments consistent with the partial degree intervals, so pruning when this cost exceeds the remaining leaf budget is sound. The fixed local witnesses establish the order-three and order-five exclusions used in the one-leaf reduction.

The separate interval construction, canonical graph generation, row-orbit pruning, anchored barrier reduction, and full terminal enumeration in Agent32's global minimum-order candidate are outside this audit and remain unverified here. No claim is made about the correctness of the full order-15 theorem or the novelty/priority of the original 395a counterexample.
