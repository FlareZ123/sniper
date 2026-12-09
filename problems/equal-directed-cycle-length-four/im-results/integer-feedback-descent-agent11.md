# Strongly polynomial singly-hit feedback sets and sharp universal ring normalization

Agent 11, 2026-12-02. Companion to [extremal-cycle closure](extremal-cycle-closure-agent11.md). The elementary descent below **supersedes the previous determinant bound** for universal minimum-cycle-covering normalization. It is not a claim that the known general weightability theorem is new.

## 1. Definitions and integer descent

Let D be a finite strongly connected directed multigraph with n vertices and m>=1 arcs. Loops and parallel arcs are allowed. A feedback arc set F meets every simple directed cycle. Call F singly-hit covering if every arc lies on some cycle meeting F exactly once. Note that F may meet other cycles more than once. We write c_e=1 for e in F and 0 otherwise.

**Theorem A.** For every positive integer circulation z on D, every feedback arc set minimizing sum_{e in F} z_e is singly-hit covering. Moreover a singly-hit covering feedback arc set can be constructed in strongly polynomial time, without solving the minimum feedback arc set problem, by a descent that never increases the count of marked arcs on any simple directed cycle.

Proof. Suppose c is binary and c(C)>=1 on all cycles, but an arc e belongs to no cycle of c-cost one. Every cycle containing e therefore has cost at least two. Set b=c-chi_e, allowing the value -1 on e. All cycles still have cost at least one, so there is no negative-cost directed cycle. By shortest-path potentials with a super-source, find integral p such that a_uv=b_uv+p(u)-p(v)>=0. (Initialize all distances zero; removing nonnegative closed subwalks proves finiteness, and shortest-distance inequalities give the claim.) Adding potentials changes no cycle cost. Because a is nonnegative integral and a(C)>=1, truncating each value to c'_e=min(a_e,1) leaves c'(C)>=1. Thus c' defines another feedback arc set and
```
c'(C) <= a(C) = c(C) - 1_{e in C}
```
for every simple cycle C. Since z is a circulation, its scalar product with any vertex-potential difference is zero. Consequently
```
z·c' <= z·a = z·b = z·c - z_e < z·c.
```
This contradicts optimality if c was a minimum-z-cost feedback arc set, proving the first assertion.

For an algorithm choose a positive integral circulation z by adding, for each arc uv, that arc and a shortest simple directed return path v→u. Each chosen cycle has at most n arcs, hence z_e>=1 and sum_e z_e<=nm. Start with all arcs marked. Find an uncovered e using binary shortest paths: for arc uv the smallest c-cost of a cycle containing it is c_uv+d_c(v,u), where d_c is ordinary shortest-path cost. A simple minimizing return path exists because c is nonnegative. For loops the zero-length return is allowed. All these quantities are at least one. If all equal one, stop; otherwise perform the transformation above. Every step decreases the nonnegative integer objective z·c by at least one, so at most nm steps. One iteration needs O(n(n+m)) binary shortest-path work and O(nm) Bellman–Ford work. This gives O(n^2 m(n+m)) arithmetic operations, in particular O(n^2 m^2) for strong digraphs (with the one-vertex case trivial). Intermediate costs after truncation are binary, and shortest potentials of costs in {-1,0,1} have magnitude O(n). Thus the algorithm is strongly polynomial. The explicit inequality proves monotonicity on all cycles, not only the objective. QED.

The same algorithm can start from ANY integral c with c(C)>=1: first reweight to nonnegative integral and truncate to binary, never increasing cycle costs, and then descend. It also permits any given initial feedback arc set.

### Exact optimality and Pareto characterizations

For a binary feedback arc set F, the following are equivalent:
1. F is singly-hit covering.
2. F minimizes positive circulation-weighted feedback cost for some positive integral circulation z.
3. Its entire vector (c(C)) of simple-cycle counts is Pareto minimal among feedback arc sets: no other F' has c'(C)<=c(C) for all C and strict inequality for at least one.

(1) implies (2) by choosing z as the sum of one singly-hit cycle per arc. Every feedback set meets each of these cycles at least once, while F meets them exactly once. (2) implies (1) by Theorem A. Failure of (1) implies failure of (3) by the descent transformation, with strict decrease on cycles containing e. For (1) implies (3), suppose F' weakly improves all cycle counts. The difference d=c-c' is nonnegative on every cycle and zero on each chosen singly-hit cycle. Their sum z is positive. For any cycle Q, z-chi_Q is a nonnegative circulation and decomposes into simple cycles. Hence 0=d·z>=d(Q)>=0, so no strict improvement exists.

In particular all Pareto-minimal count vectors of a weightable graph are identically one (extremal closure from the previous paper); for a nonweightable graph none is identically one. This does not claim that inclusion-minimal feedback sets are singly-hit covering: the stronger property involves all arcs, including unmarked ones.

## 2. Sharp universal ring normalization

**Theorem B.** For any finite strongly connected directed multigraph D, positive integral arc lower bounds B_e, and integer
```
K >= max_C sum_{e in C} B_e,
```
there exist integer lengths B_e<=x_e<=K such that:
- every directed cycle of the private-path subdivision has length a positive multiple of K;
- every edge of the subdivision lies on a K-cycle.

In particular the subdivision is a strongly connected K-ring whose edges are all supported by K-cycles, and its directed girth is K. The unconditional bound K=n max_e B_e is sufficient, **sharp in worst case** (the n-cycle with all bounds B). Any larger K also works. The binary length vector can be constructed in strongly polynomial arithmetic time with the explicit n max B bound; for a proposed smaller K a sufficient test for the chosen F is given below. For B_e=1 the number of vertices of the output is at most n+(n-1)m, so the construction is polynomial-size. The earlier determinant bound n B d^(d/2) is unnecessary.

Proof. Construct singly-hit covering c by Theorem A. For each arc put q_e=K c_e. Every simple cycle has q(C)>=K>=B(C). Thus the integer costs B_e-q_e have no positive directed cycle. Longest-walk potentials as in [positive subdivision theorem](positive-subdivision-polytope-agent11.md) give p(v)-p(u)>=B_uv-q_uv. Set x_uv=q_uv+p(v)-p(u). Then x>=B and x(C)=K c(C), a positive multiple of K. Every arc belongs to a singly-hit cycle, which now has cost K. Since every other arc in that cycle has positive cost, each x_e<=K. Expanding arcs gives the asserted cycle lengths by the private-path projection argument. Strong connectivity is preserved. Seymour's Theorem 1.7 (or assigning root-walk lengths modulo K) gives a K-ring. The directed n-cycle with B_e=B requires K>=nB, giving the worst-case sharpness. QED.

With any fixed singly-hit covering c, the exact smallest feasible K for that particular count vector is
```
ceil(max_C B(C)/c(C)).
```
Indeed the same difference-constraint condition is necessary by summing x>=B around cycles and sufficient by the potential construction. The denominator is positive on all cycles. This threshold can be found by integer binary search on K in [1,nB], testing positive cycles of B_e-Kc_e by Bellman–Ford; no longest-simple-cycle oracle. We do not assert this fixed-c threshold globally minimizes K over all possible marked sets or over nondivisible normalizations.

The graph is weightable iff the constructed subdivision is K-cyclic: the forward direction follows from singly-hit covering and extremal-cycle closure; the reverse direction follows because x/K on the original arcs is a weighting. Thus the previous theorem characterizing weightability via every minimum-covering subdivision remains valid, now with an explicit bounded normalization for every input and no LP dependence. More strongly every strong digraph has a bounded-size cycle-supported ring subdivision, and its nonweightability, when present, manifests as winding greater than one despite uniform local edge-girth. For simple outputs from multigraphs choose B_e>=2 on loops/parallel groups.

## 3. Exact diagnostics

[Standalone descent checker](../sims/integer_feedback_descent_agent11.py) was run on all 1,630 small strongly connected simple/multigraph cases from the first study, with exhaustive independent cycle enumeration, checking positivity, monotonicity on EVERY cycle at each step, the weightability equivalence via exact binary feasibility and the positive normalized lengths. Also 1,000 deterministic random strongly connected graphs of orders 2–30 with occasional parallel arcs, checking every descent via shortest return distances, exact circulation objective drop, and final bounds. PASS 2,630 graphs, 49,762 strict steps, maximum 226 steps. Random cases do not enumerate all cycles. The analytic proof establishes the unbounded theorem.

## 4. Priority and next research obligation

This uses classical shortest-path potentials and the elementary feedback-arc-set representation, not a new general weightability test. The sharp bounded normalization, monotone descent and Pareto formulation are the new derivations in this study; full priority and independent review remain pending. The 2025 source's narrower four-specific elementary decomposition is still not established by this theorem. Next: classify the singly-hit structure in four-rings or find an intrinsic decomposition with no global reachability tests.
