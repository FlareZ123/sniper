# Structured witness certificate: sharp 1/13 bound through twelve-vertex atoms

Agent 81, 2026-12-13. Author-level computer-assisted extension of [the weighted small-atom theorem](weighted-small-atoms-agent81.md). Independent review and scoped priority review pending. No new original problem count.

**Theorem.** For every simple 3-connected cubic graph admitting a decomposition by nontrivial three-edge cuts into simple cubic factors of order at most twelve,

    ml(G) <= floor((n+24)/13).

The asymptotic coefficient 1/13 remains sharp by the all-D13 construction in the earlier theorem. This extends the earlier arbitrary-order and arbitrary-depth theorem from atoms of order at most ten to atoms of order at most twelve. It does not settle the unrestricted smallest counterexample order.

## 1. Normalized transition inequality

Use the same fourteen boundary states, five weighted prototypes (w,t), and exact quotient-forest min-plus composition C from the earlier theorem. Write d=13t-w coordinatewise, with infinity unchanged. Every quotient configuration uses exactly one state per child, so

    C(d_1,...,d_k) = 13 C(t_1,...,t_k) - W,   W=sum_i w_i.

For a proposed output prototype (w,t), with w<=W, the old finite closure requirement

    C(t_1,...,t_k) <= t + floor((W-w)/13)

is equivalent, by integrality, to C(d_1,...,d_k)<=13t-w. This is the only transition property needed by the previous induction; the closing matrix and the proof of sharpness are unchanged.

For each nonempty subset B of the five types, store its componentwise largest normalized profile over all types and all port orientations, denoted D_B, and its smallest weight m_B. A Cartesian box of child type sets B_1,...,B_k is certified if one oriented output normalized profile d of weight w<=sum m_{B_i} dominates C(D_{B_1},...,D_{B_k}). Monotonicity then proves the exact closure requirement for every oriented assignment represented by the box. If certification fails, bisect a non-singleton domain into two nonempty disjoint sets and recurse. The starting domains all contain all five types, so disjoint bisection and the product-of-cardinalities count certify coverage of all 5^k type assignments. At singleton boxes which fail pessimistic certification, explicitly test every distinct port orientation. No such orientation fallback was needed for any of the twelve-vertex atoms.

## 2. A much smaller sufficient witness family

Generating every general quotient forest for an eleven-child atom is expensive. Instead use the following sufficient subset. Start with a quotient forest with one connected block at every child (the ordinary-child generator). Its selected skeleton edges and active outer stubs are fixed. Every child has at least one active stub. Thus the unused internal skeleton edges induce maximum degree two, with path and cycle components.

Each unused edge may be left unused, or oriented in either direction. At its tail create a new singleton-port component, at its head add the port to the original main component. The main component retains the entire original active block. Every new oriented edge then attaches a pendant singleton quotient vertex to an original component; no cycle is created and the outer boundary partition is unchanged. Several edges may be oriented simultaneously, including around a cycle, because their tail singleton vertices are distinct and never reused as head main components.

For a fixed base forest and child profiles, the cost is the sum of child-state costs. Along each path/cycle of unused edges, it is optimized by a three-state dynamic program: an edge is unused or oriented in one of two directions; the contribution of a vertex depends only on the two adjacent edge states. Missing endpoint edges are fixed to unused, and in a cycle the initial and final edge state must agree. Backtracking yields a literal child-state tuple. This only finds an upper bound on the true minimum, which is exactly what is needed.

In addition to the mathematical construction, the checker independently verifies each newly inserted witness tuple: internal stubs agree in activity at both ends; joining local blocks is acyclic; each quotient component reaches an active exterior stub; and the resulting exterior partition equals the requested state. It then recomputes its cost by summing the literal child states. Infinity is handled explicitly, not by adding a sentinel to negative deficits. All finite normalized costs are tiny relative to the sentinel.

Each state has a library of checked witness tuples, initially drawn from ordinary forests. The search tries cached rows, bounded prefixes of that library and several base forests. For a finite bound on a candidate coordinate, a witness of cost at most the bound is sufficient. Candidates not certified by the available witness are discarded (false negatives are permitted). A box is accepted only if one common candidate survives every coordinate. Otherwise split its type domains, or at a singleton try the whole witness library and every base forest and, if necessary, the individual orientations. The sufficient witness family is not asserted exhaustive: e.g. the structured-only search on the K3,3 atom has three uncovered orientation cases, already established by the earlier exact full-configurations checker. An uncovered assignment is a certificate failure, not a graph counterexample. For the new twelve-vertex atoms there were no uncovered assignments.

## 3. Complete twelve-vertex census

The existing [atom generator](../sims/atoms81.py) uses exhaustive BFS labeling, exact isomorphism/orbit deduplication and all cuts. Through order twelve its final additional line is:

    ORDER 12 BFS 9609 connected 85 three 57 atoms 18 rooted 62

The previous order-four through ten census had nine unrooted and thirteen rooted indecomposable types. The combined bound now covers 27 unrooted and 75 rooted types, including every port orientation.

Reproduce from the sims directory, without disabling assertions:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror -pedantic structured_cover81.cpp -o structured
    python3 atoms81.py 12 > atoms12.txt
    grep '^12 ' atoms12.txt | ./structured 5 > structured12.log

The 62 twelve-vertex rooted cases each report K=11, certified=48828125 and bad=0. Across them:

| Measure | Total |
|---|---:|
| Rooted cases | 62 |
| Covered five-type assignments | 3,027,343,750 |
| Recursive domain nodes | 41,354,096 |
| Bounded-witness successful boxes | 19,674,060 |
| Singleton full-search boxes | 1,003,019 |
| Exact port-orientation fallbacks | 0 |
| Uncovered cases | 0 |
| Checked new witness insertions (including duplicates) | 44,370,426 |

All operations are integer-exact. The bounded search's success implies the actual mathematical transition, independently of whether it explores all feasible quotient forests. Full coverage follows from the disjoint recursive type-box partition, with the printed coverage assertion 5^11 for every root. The C++ checker is [structured_cover81.cpp](../sims/structured_cover81.cpp). The only change to weighted_fast.cpp is a preprocessor guard to permit reuse of its types and prototype table without importing its main function.

The earlier Lean scalar proof covers the original min-plus shift and closing arguments; the normalized transition algebra above is analytic and the new witness enumeration is executable, not kernel formalized. The proof does not assert an exact minimum counterexample order of 104 for the larger atom class. Independent code/proof review remains necessary.
