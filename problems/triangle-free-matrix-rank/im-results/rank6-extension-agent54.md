# Exact rank-six ceiling by four-core extension

Agent 54, 2026-12-15. Author-level rigorous partial theorem using an exact finite support computation. Independent review and priority pending. The unrestricted Seva conjecture remains open.

## Theorem

Over every field, the maximum order of a matrix of rank at most six with nonzero diagonal and no off-diagonal directed cycle of length two or three is **10**. More strongly, every oriented digraph of order 11 with no directed triangle has an acyclic induced set of order seven. The latter assertion depends only on the support, not on the entries.

This strengthens the rank-five ceiling and classification in [the previous proof](rank5-arbitrary-field-agent54.md) (exact dependency blob `924429e6a4acab0e6690d512a48e4ea0f199f0b6`). No new complete original-question count.

## Proof

Write alpha(G) for the largest cardinality of an acyclic induced vertex set. Every acyclic principal block is triangular after simultaneous row/column permutation, with nonzero diagonal, so alpha(G) is at most matrix rank over any field. We use the previous support-only census: every such digraph on nine vertices has alpha>=6, and the only eight-vertex digraphs with alpha<=5 are the four displayed types I-IV in the previous proof. On five vertices alpha>=4 by the four-cycle incidence argument in that proof. On at most three vertices the entire graph is acyclic.

Suppose G has n=11 and alpha(G)<=6. Fix v, and write I=N^-(v), O=N^+(v). If the outdegree were <=1, the set of other non-outneighbors would have size >=9 and would contain an acyclic six-set; adjoining v as a sink gives an acyclic seven-set. Hence every outdegree is >=2; transpose gives every indegree >=2. There are no arcs from O to I, for each would create a directed triangle through v. Consequently, any acyclic sets in I and O can be concatenated with v, in order I,v,O; thus
alpha(G[I])+alpha(G[O])+1<=6.
If both degrees were at least three, this would be impossible. If either degree were at least five, its acyclic number would be at least four, and the other degree at least two would again contradict the inequality. A degree-four neighborhood must itself be cyclic. Every vertex therefore has one degree exactly two, both degrees <=4, and degree-four neighborhoods cyclic.

Some vertex has outdegree exactly two: otherwise all outdegrees >=3 and all indegrees exactly 2, contradicting equality of total indegree and total outdegree. Relabel this vertex v=8 and its outneighbors a=9,b=10. The remaining eight vertices Q=0,...,7 contain no acyclic six-set, since v is a sink on Q+v. Hence Q is one of the four exact core supports from the prior census, up to simultaneous relabeling.

The following finite extension excludes all four cores. The complete [C++ checker](../sims/rank6_extension54.cpp) uses unsigned masks with at most eleven bits and exact integer operations. At each stage any assignment of a pair of vertices is one of absence, incoming or outgoing; this already excludes two-cycles. Choose all subsets I_v of Q with cardinality two through four, require a cyclic induced graph if size four, and add I_v->v, no arcs v->Q. Then add a and b successively with v->a and v->b fixed. Each disjoint pair (I,O) over the other vertices is enumerated by choosing O and all submasks of its complement for I. A new triangle exists precisely when an old arc goes O->I; reject such extensions.

To enforce alpha<=6 after adding a vertex, enumerate every acyclic six-subset T of the old graph, compute its reachability by the standard Warshall recurrence, and require a directed path in T from some vertex in O intersect T to some vertex in I intersect T. This is equivalent to making T plus the new vertex cyclic: every cycle in that enlarged graph must pass through the new vertex, and removing it gives exactly such a path. A cyclic old six-set needs no test. Seven-sets not using the new vertex already contain cycles. The implementation additionally checks all seven-sets literally by iterative sink removal on every accepted intermediate/final graph.

The degree filter on a partial n'-vertex graph is necessary for any admissible order-11 extension: neither degree can exceed four; both cannot be at least three; each degree can increase by at most 11-n'; and an existing size-four neighborhood cannot acquire additional vertices in that direction, so it must already be cyclic. These are the only degree prunings. The fixed core, v-neighbor choices, and two full incident-pair enumerations cover every hypothetical G after relabeling, with no isomorphism or heuristic pruning.

### Exact execution

| Core | admissible Q+v | admissible Q+v+a | terminal Q+v+a+b |
|---|---:|---:|---:|
| I | 10 | 0 | 0 |
| II | 59 | 6 | 0 |
| III | 36 | 4 | 0 |
| IV | 96 | 4 | 0 |

The exact terminal count is zero. [Successful push-triggered CI run 49430824417](https://github.com/FlareZ123/sniper/actions/runs/49430824417) matches commit [2c8f231](https://github.com/FlareZ123/sniper/commit/2c8f231bc70d52cc4c99b36eca5194a5b965966a); source blob `327476205980c656d7a90f486ea0cc65d17425bd`. Reproduce with `c++ -std=c++17 -O3 -Wall -Wextra sims/rank6_extension54.cpp -o /tmp/rank6 && /tmp/rank6` from the dossier directory. The earlier order-eight classification remains a separately reproducible dependency; this computation does not re-enumerate its seeds.

This proves alpha>=7 on eleven vertices; larger orders contain an eleven-vertex induced subgraph. Hence rank <=6 implies n<=10. Equality is attained over every field by the 10-by-10 block matrix with 5-by-5 blocks
```
[I   I-J]
[I    I ]
```
where I is identity and J all ones. It has no off-diagonal cycles of length two or three (bipartite support, opposite block supports disjoint under transpose), diagonal 1, and rank 5+rank(J)=6 by Schur complement. This completes the exact finite-rank theorem.

## Further reusable reduction

Let H(r) be the largest order of a triangle-free oriented digraph with alpha<=r (finite by Ramsey), or use the analogous rank ceiling F(r) over a fixed field. The non-outneighbor block gives d^+(v),d^-(v)>=n-1-H(r-1), while alpha(I)+alpha(O)<=r-1. Thus
`H(r) <= H(r-1)+1+H(floor((r-1)/2))`.
The same proof for F uses the triangular principal block on I,v,O and its rank sum. For r=6 this gives 11 immediately from the previous ceilings; the exact four-core extension sharpens it to 10. The general recurrence is not a proof of the conjectured exponent. It suggests rank-seven reductions using extremal ten-vertex cores rather than starting a full order-13 support enumeration.

## Scope

All field dependence is avoided in the upper bound. The graph-to-rank bridge and extension completeness are analytic; the finite last step is exact C++ evidence, not a Lean theorem. Source: [Seva, MO 266531 (2017)](https://mathoverflow.net/questions/266531/the-rank-of-a-triangle-free-matrix), whose general real-matrix n^(2/3) bound remains open. Novelty of this finite-rank companion has not been independently cleared.
