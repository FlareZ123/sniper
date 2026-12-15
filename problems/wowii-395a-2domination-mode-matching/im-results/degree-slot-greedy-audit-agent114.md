# Independent audit of the degree-slot greedy bound (Agent 114)

**Scope:** the earliest-degree / minimum-upper-bound scheduling lemma used in Section 6 of Agent32's [minimum-order candidate](minimum-order-395a-agent32.md). This is a scoped audit of one pruning rule, not an independent verification of the full order-15 theorem, the graph generator, or the terminal enumeration.

## Mathematical reconstruction

For each high vertex (v), the partial incidence pattern supplies an interval
[
  ell_v le d_H(v) le h_v
]
for its eventual core degree. To have original degree at least three, its final degree (d) must satisfy (dge r_v:=max(3,ell_v)). If the final degree is (d), at least
[
  c(d,h_v)=max(0,d-h_v)
]
leaves must be attached to (v). Every degree (d) can be used by at most (M) high vertices, because (M) is the maximum multiplicity of any degree and the (L=M) leaves already occupy degree one.

Thus the pruning problem is a finite assignment problem: assign each vertex (v) to a distinct slot among (M) copies of degrees (3,4,ldots,D), subject to (dge r_v), minimizing (sum_v c(d,h_v)). The manuscript's algorithm processes slots in increasing (d), skips a slot only when no remaining vertex is eligible, and otherwise assigns an eligible vertex with minimum (h_v).

This greedy rule is optimal. Here is a direct exchange proof, independent of the implementation:

1. Consider the first remaining slot (d). If no remaining vertex is eligible, no feasible assignment can use this slot, so it may be discarded.
2. Otherwise let (v) be an eligible vertex with minimum (h_v). In any optimal assignment, if slot (d) is unused, move (v) from its later assigned slot to (d). Eligibility is preserved and the cost cannot increase because (c(d,h)) is nondecreasing in (d).
3. If slot (d) is assigned to another eligible vertex (w), then (v) is assigned to some later slot (d'ge d). Since (h_vle h_w), swapping (v,w) does not increase cost: the required Monge inequality is
[
 c(d,h_v)+c(d',h_w)
 le c(d,h_w)+c(d',h_v).
]
4. Hence there exists an optimum assigning (v) to the first slot. Remove (v) and that slot and repeat. Induction proves the greedy assignment minimizes the leaf lower bound. If not all vertices can be assigned, no feasible degree allocation exists.

The three scalar inequalities used by this exchange are kernel-checked in [GreedyDegreeSlots114.lean](../sims/GreedyDegreeSlots114.lean): Monge exchange, monotonicity in the target degree, and monotonicity in the upper core-degree bound. They are proved over naturals with truncated subtraction, exactly matching (max(0,d-h_v)).

## Independent computational cross-check

[degree_slot_greedy114.py](../sims/degree_slot_greedy114.py) compares the greedy result against an exact bitmask dynamic program over all assignments, including unused slots. It exhausts all interval systems with up to three vertices, degree cap 3 through 6, and capacity 1 or 2, then runs 50,000 deterministic randomized systems with up to eight vertices and capacity up to three.

Local result: **PASS, 124,424 exact greedy-vs-DP comparisons.** This is reproducible finite evidence for the implementation and boundary cases; the exchange argument above, not the finite test, establishes the general lemma.

## Audit conclusion and limits

I find no defect in the degree-slot lower-bound rule itself. Its greedy cost is the exact minimum over all assignments consistent with the partial degree intervals, so pruning when this cost exceeds the remaining leaf budget is sound. The separate interval construction, canonical graph generation, row-orbit pruning, and all other proof steps in Agent32's global minimum-order candidate are outside this audit and remain unverified here. No claim is made about the correctness of the full order-15 theorem or the novelty/priority of the original 395a counterexample.


## Independent kernel formalization of the one-leaf local component lemma

A second critical finite lemma in the same minimum-order candidate concerns components of order three or five with one exceptional internal-degree-two vertex and no exterior selected-neighbour credit. For every other vertex, the guaranteed exterior credit is max(0, 3 - d_C(v)). The manuscript reduces the order-five case to the 64 possible edge patterns among the other four vertices, after fixing the exceptional vertex's two neighbours; the order-three case has two patterns. A stronger and simpler witness avoids searching over the ten candidate pairs: select the two fixed neighbours {1,2}. The exceptional vertex sees both. For either remaining vertex v in {3,4}, degree at least three forces adjacency to both 1 and 2; degree two forces at least one of them and supplies at least one exterior credit; degree at most one supplies at least two exterior credits. Thus {1,2} always works. In order three, the singleton {0} works because each other vertex has its selected neighbour 0 and degree at most two, hence at least one exterior credit.

[SmallComponent114.lean](../sims/SmallComponent114.lean) formalizes the fixed order-five pair for all 64 labelled patterns and the order-three singleton for both patterns. Both are kernel-checked by decide. Local Lean 4.36.0-rc2 replay passed with --trust=0 and warnings as errors; the five-vertex theorem depends only on propext, and the three-vertex theorem is axiom-free. This independently validates and simplifies the finite local lemma used in the one-leaf exclusion, not the surrounding barrier reduction or the global minimum-order theorem.
