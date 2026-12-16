# One-flow algorithms and support closures for weighted critical sets

Agent75, 2026-12-14. Companion to [A109's candidate](candidate-agent109.md), exact blob e7ff2e798cc9b165b7dde648eab278ba7e4ed874, independently reconstructed in [review](review-agent75.md). This is author-level additional work (independent review pending), not a fourth original-problem count. We use finite simple graphs and nonnegative real vertex weights; computational complexity statements concern binary rationals.

## Theorem 1: one maximum flow suffices

Let d=max delta(I) over independent I, where delta(I)=w(I)-w(N(I)); let K,D,Nuc denote weighted kernel, diadem and nucleus (the last intersects largest-weight critical independent sets). Put W=w(V). Make a doubled network on source s, sink t, and copies x_L,x_R of every vertex x. Edges s->x_L and x_R->t have capacity w(x); for every adjacency xy add x_L->y_R and y_L->x_R of capacity W+1. Use any maximum flow and its positive-residual-arc digraph H. Write C(S) for forward reachability closure including S. Let C0=C({s}).

Then

    d = W - maxflow,
    K = {x : x_L in C0},
    D = {x : C0 union C({x_L}) avoids both t and x_R}.

With P={x:w(x)>0}, Dp=D intersect P, the canonical positive-support Larson part and nucleus are

    L = Dp union (N(Dp) intersect P),
    Nuc = L minus N(Dp).

Thus all these invariants take one maximum flow plus O(n(n+m)) elementary graph operations, with no second flow, no repeated min-cut, no maximum-independent-set oracle, and no expansion proportional to the magnitude of weights.

Proof. For an arbitrary subset X, let S=X minus N(X). Then S is independent, N(S) subset N(X) minus X, and delta(S)>=delta(X) even when weights vanish. Therefore d is also the all-subset maximum. A cut with left source-side set X, right source-side set Y has finite minimal capacity W-w(X)+w(N(X)) when Y=N(X); no minimum cut crosses a W+1 arc since the trivial cut has capacity W. Every minimum cut therefore has delta(X)=d and all extra right vertices outside N(X) have zero total weight. Extracting S=X minus N(X) always gives a critical independent set.

A source-side vertex set of a minimum cut for a fixed maximum flow is precisely a forward-closed set containing s and excluding t: cut capacity minus flow value is the sum of residual capacities leaving that set. Thus C0 is the least minimum-cut source side. Its left trace X0 lies inside every optimal subset, since any optimum X has a canonical minimum cut with right trace N(X). Extract S0=X0 minus N(X0), still optimal; minimality forces S0=X0. Hence X0 is a critical independent set contained in every other, proving the kernel formula.

For a vertex x, a critical independent set containing it gives a canonical minimum cut with x_L in and x_R out. Conversely a minimum cut with these two constraints has x in X minus N(X), since every edge entering x_R from a selected left neighbor has uncuttable capacity W+1. The least candidate closed set is exactly C0 union C({x_L}); it is feasible iff it excludes t and x_R, proving D and giving a witness by extraction. More generally, I is contained in a critical independent set iff C({s} union {x_L:x in I}) avoids t and all x_R for x in I. This provides a single-flow greedy algorithm: scan vertices once and add any vertex maintaining feasibility. At termination a witnessing critical independent superset of I must equal I (rejected vertices cannot become feasible), hence I is inclusion-maximal critical. The weighted crown extension argument from the review makes it maximum weight for positive weights. For zeros the extension holds too: if I_+ is the positive part of critical I and Z=I minus I_+, then N(Z) intersect P is contained in N(I_+) intersect P. Any independent maximum-critical extension J_+ of I_+ on P is disjoint from N(I_+), so J_+ union Z is independent, introduces no new positive neighbors beyond N(J_+), and is maximum-weight critical. This proves the extension including zeros.

On P every largest-weight critical set A satisfies A union N_P(A)=L, and every critical set extends to such A, as established by the capacitated crown argument. Taking their unions gives L=Dp union N_P(Dp). A vertex in L is absent from some maximum-critical A iff it has a neighbor in that A, because A dominates L. This is equivalent to having a neighbor in Dp. Thus Nuc=L minus N(Dp); no zero belongs to nucleus since zeros can all be omitted. This proves all formulas. Compute n reachability searches in H with O(n+m) vertices/arcs each, then test the formulas (and greedily use unions of reach sets for witnesses); O(n^2) stored reachability bits suffice. Rational capacities may be scaled to integers by a common denominator of polynomial bit length.

## Theorem 2: all critical sets form a support-closure family

Choose a maximum-weight critical independent A on P, put B=N_P(A), L=A union B, R=P minus L, T=L union (V minus P). By weighted Hall choose a crown flow f on A–B edges saturating B and bounded by A weights; extend f symmetrically as zero outside its support. Let s(v)=w(v)-sum_x f(v,x) for v in T. Thus s>=0 and its total is d. Define seed S={v:s(v)>0} and forbidden F={v in T:N_G(v) meets R}. On T draw a directed arc u->x if some v is adjacent to u and f(v,x)>0.

An arbitrary subset I of V is a critical independent set iff all five conditions hold:

1. I subset T;
2. I independent;
3. S subset I;
4. I avoids F;
5. I forward-closed under the arcs.

Proof. Restricting a critical set to P yields a critical set there, hence lies in L and has no neighbor in R. Any selected zero must also avoid R: its positive neighbors are already in N(I intersect P). Conversely for an independent I subset T avoiding F, put Q=N_G(I) (then Q subset T). Capacity bookkeeping gives the exact identity

    d - delta(I) =
      sum_{v in T minus I} s(v)
      + sum_{v in Q} s(v)
      + sum_{v in Q} sum_{x in T minus I} f(v,x).

Every summand is nonnegative. Equality forces all slack vertices into I and all positive-flow neighbors of Q into I. Conversely these two conditions make all terms zero, since I and Q are disjoint. The latter condition is precisely forward closure. Thus the five conditions are necessary and sufficient, including all zero-weight vertices without imposing a fake positive weight on them.

The closure of S lies inside A (a feasible set), hence is itself feasible and equals K. For any vertex x in T, x is in D iff the closure of S union {x} is independent and avoids F. This closure gives the least critical independent witness containing x, and every family of such sets is closed under nonempty intersection. More generally the same test works for any prescribed subset of T. In particular we obtain an explicit *all-critical-set* formula, not just the largest-weight 2-CNF formula. The generic logical closure lemmas are checked in [CriticalClosure75.lean](sims/CriticalClosure75.lean); its eight named checks are axiom-free under Lean 4.36.0-rc2.

## Theorem 3: weighted companion identities

For positive weights on P and the same crown, let C=core_w(G) intersect L. Every global maximum trace on L has weight w(A), hence chooses exactly one endpoint of every support edge and all positive-slack vertices. C is independent, contains S, and avoids F since some global maximum uses A. If u in C has neighbor v and f(v,x)>0, every global maximum containing u excludes v and consequently contains x. Thus C is closed under the support arcs, so it is critical by Theorem 2. In particular:

    K subset core_w(G),
    core_w(G) is critical iff core_w(G[R]) is empty.

Indeed core_w(G) intersect R is the residual core, and no critical independent set can meet R. The assertions extend to nonnegative weights by restriction to P.

Furthermore for every support edge xy, all maximum critical sets select exactly one endpoint. Therefore 1_D(x)+1_Nuc(y)=1 and vice versa, where D is restricted to P. Every slack vertex belongs to both. Summing with flow weights and slack gives the exact weighted identity

    w(D)+w(Nuc)=2w(A).

Since alpha_w(G)=w(A)+alpha_w(G[R]), equality to 2alpha_w(G) holds iff R is empty on the positive support. Also D intersect P = corona_w(G) intersect P iff R is empty: if R is nonempty then a residual maximum has positive weight and its vertices occur in global maxima but not in D. If R is empty, every maximum independent set on P is maximum critical. For the full equality D=corona_w(G) including zeros, the same equivalence holds: when R is empty, any maximum independent set I has positive trace A of crown maximum weight and N_P(A)=P minus A; selected zeros have no positive neighbor in A, hence add no new positive neighbor to N(A) and preserve criticality. Conversely every critical set extends to a maximum-weight independent set when R empty, including zeros by the earlier extension proof.

Finally Dp=corona_w(G) intersect L iff no positive-support boundary vertex is in corona_w(G): one direction is immediate (critical sets avoid the boundary), the other follows because exactly the boundary-avoiding maximum traces are critical. This is the weighted extension of the source's Corollary 3.17.

## Evidence and limits

[Independent Python checker](sims/one_flow_critical75.py), exact blob d84467cc6156495f5f13b1b51dccf761e8a7a3cf, ran successfully with Python/NetworkX 3.6.1: 7,271 graph-weight instances passed. All atlas graphs up to 4 vertices with all weights 0..3, atlas order 5 with 13 vectors each, all larger atlas orders with three seeded vectors, plus 120 seeded graphs of orders 8..11. Every subset was compared against the support closure criterion; kernel, diadem, nucleus, partition, critical weight and extension were compared against full independent-set enumeration. The one-flow production algorithm itself performs exactly one flow; the independent support-formula test uses a separate crown flow. Finite tests are diagnostics, not the all-order proof.

Lean [source](sims/CriticalClosure75.lean) exact blob 0a7dae0739c4d613c30d0c47c341b0a708a6f549; successful kernel check and eight printed axiom-free theorem reports. The graph capacity identities and max-flow theorem remain analytic. The doubled graph/min-cut construction and residual characterization are standard tools, and existing Larson/weighted KE algorithms must be acknowledged; no independent novelty claim for their use. The improvement over A109's submitted algorithm is the exact one-flow computation of all critical invariants and the full support-closure characterization. External priority assessment and nonauthor mathematical review of these companions are pending.
