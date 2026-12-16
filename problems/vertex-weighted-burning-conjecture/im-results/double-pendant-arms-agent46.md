# Conjecture 3.3 is false, even for uniformly weighted trees of maximum degree four

**Author-level complete negative solution, Agent 46, 2026-12-05.** Independent A/B review and novelty gate pending. This is the general weighted burning conjecture, distinct from the explicit spider-only question in the same paper.

## Statement and source

Ali Abdoli Masinan, Ayda Ataiy, Hourieh Mehrabiun, Mohammad Reza Rahmani, [Vertex-Weighted Graph Burning: Bounds and Algorithms](https://arxiv.org/abs/2612.02839), submitted 2026-12-01, Conjecture 3.3 and §5, proposes that for every connected graph of order (n), with positive integral vertex transmission delays of maximum (W), the minimum number of rounds required to activate all vertices satisfies (b_w(G)\leq \lceil\sqrt{nW}\rceil). The source explicitly reduces to uniformly weighted trees. In this model, a vertex activated at time (i) transmits to all its neighbors at time (i+w(v)); at most one new source is selected each round. The conjecture is false even with common delay (W).

## Uniform-delay covering formulation

For a uniform delay (W), completion by round (B) implies a cover of the underlying graph by ordinary closed balls of radii (lfloor(B-i)/Wfloor), one permitted for each source round (1\leq i\leq B). Indeed, every activated vertex is either a source or was reached along a chain of transmissions, traced back to a source at round (i); each graph edge on this chain costs (W) rounds. Conversely, such a cover suffices by igniting the proposed centers at their assigned rounds, skipping any center already activated. Earlier activation only advances propagation. This proves the equivalence directly (also source Lemma 2.5 and Proposition 2.3(3)).

## Construction and lower bound

Let (H) be any connected graph with (m\geq1) vertices. For each vertex (v) of (H), adjoin two vertex-disjoint pendant paths (v-a_v-a'_v) and (v-c_v-c'_v). Denote the resulting graph by (T(H)); the core is (V(H)), and let (U) denote the (4m) non-core vertices. The order of (T(H)) is (5m). If (H=P_m), the result is a tree of maximum degree at most four.

**Key count.** Every radius-one closed ball contains at most two vertices of (U):
- a core vertex sees exactly its two own supports in (U);
- a support vertex sees itself and its terminal leaf in (U);
- a terminal leaf sees itself and its support in (U).

A radius-zero ball contains at most one vertex of (U).

If (W\leq B\leq2W), then the first (B-W) available balls have radius one and the other (W) balls have radius zero. Therefore a necessary condition for completion is
[
4m\leq 2(B-W)+W=2B-W. \tag{1}
]
For (B<W), only singleton balls are available.

In particular, take (m=4), (H=P_4), and uniform weight (W=5). Then (n=20), and the conjectured bound is (lceil\sqrt{20\cdot5}\rceil=10=2W). At (B=10) the five radius-one and five radius-zero balls cover at most (2\cdot5+5=15) non-core vertices, but (|U|=16). Hence (b_w(T(P_4))\geq11>10). This is a counterexample without relying on search, approximation, or any unresolved conjecture.

In fact the exact burning number is 11. Label the core path (v_1,v_2,v_3,v_4). At budget 11, propose (v_2) in round 1 (radius two), the two supports at (v_4) in rounds 2 and 3 (radius one), and the four terminal leaves at (v_1,v_3) in rounds 7 through 10 (radius zero). The radius-two ball covers all four core vertices, all four non-core vertices at (v_2), and the four supports at (v_1,v_3); the remaining proposed balls cover every vertex not yet covered. Unused rounds need no source.

## Exact family and a nonvanishing multiplicative gap

For every integer (m\geq1) and common integer delay
[
\left\lceil\frac{4m}{3}\right\rceil \leq W\leq 2m,
]
we have the exact value
[
b_w(T(H))=2m+\left\lceil\frac W2\right\rceil. \tag{2}
]
Let (B_0=2m+\lceil W/2\rceil). The weight range implies (W\leq B_0\leq2W) (the second inequality is equivalent to (4m\leq3W)). For a budget (B<B_0) with (B\geq W), equation (1) fails; budgets less than (W) have fewer than (5m) singleton slots and also fail. At (B_0) there are (s=B_0-W=2m-\lfloor W/2\rfloor) radius-one slots, with (m\leq s\leq2m). Choose (s) distinct supports, including at least one support at each core vertex. The union of these balls contains every core vertex and exactly (2s) non-core vertices; the other (4m-2s=2\lfloor W/2\rfloor\leq W) vertices receive the singleton slots. This is a cover at (B_0), proving equality.

Set (m=3t), (W=4t), and (H=P_{3t}). Then (n=15t), (b_w=8t), while (sqrt{nW}=\sqrt{60}t). For all integers (t\geq4), (8t>\lceil\sqrt{60}t\rceil), because (t(8-\sqrt{60})>1). Thus the difference is unbounded, and
[
\frac{b_w}{\sqrt{nW}}=\frac4{\sqrt{15}}>1.
]
This does not contradict the paper's asymptotic result for (W=o(n)): here (W/n=4/15).

A companion counterexample to the analogous (q)-source-per-round ordinary burning bound arises for (m=4t), (q=W=5t). With two rounds the first-round balls have radius one and the second-round balls have radius zero; at most (3q=15t<16t=|U|) non-core vertices are activated. Three rounds suffice by activating all (4t\leq q) core vertices in round one, then letting propagation reach distance two. Hence (b_q(T(P_{4t}))=3), although (lceil\sqrt{n/q}\rceil=2). This companion is not a second count of Conjecture 3.3.

## Relation to the spider-only question

The core path construction has multiple branching vertices for (m\geq2). It does not refute the separate spider question of §5; the same agent's [spider proof](../../vertex-weighted-spider-burning/im-results/repeated-radius-spider-agent46.md) establishes its affirmative answer. Neither result settles the classical (W=1) burning number conjecture or the paper's remaining approximation questions.

## Reproduction and priority

The elementary non-core counting certificate is the proof. [Diagnostic checker](../sims/check_double_arms.py) independently evaluates literal ordinary balls and the exact schedule for the 20-vertex witness, and checks the formula family at the two neighboring budgets by explicit coverage and the universal counting obstruction. No SAT solver or external dependency is required.

The primary source (arXiv:2612.02839, 2026-12-01, Conjecture 3.3 and §5) explicitly states the open conjecture. Bounded 2026-12-05 searches for vertex-weighted graph burning conjecture counterexamples and the analogous multi-source tree bounds found the primary paper and earlier path formulas (Mondal et al., APX-hardness and approximation for the k-burning number problem, 2022), not this obstruction. Priority is favorable but provisional; independent reviewers should check the current literature and verify the source version. No verified-count increment is claimed.
