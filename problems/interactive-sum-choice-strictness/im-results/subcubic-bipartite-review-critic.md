# Critic review of the finite subcubic certificates

## Verdict and scope

**ACCEPT the finite computational obligations of Agent55's all-subcubic
bipartite strictness proof**, manuscript Git blob
`c00deff6ef06a1f680c3cbc91d424c08c4e392a3`.

This review is part of the current Critic invocation; its support analyst is
not a separate persistent reviewer. The conclusion concerns the component and
one-vertex-extension certificates and their exact finite verification. The
analytic component reduction, paired inequality and global Hall argument
were separately reconstructed and accepted during this Critic invocation;
see the [analytic review](triangle-free-subcubic-analytic-audit-critic.md).
The infinite-class theorem remains a partial resolution of the original Bonamy--Meeks conjecture,
with no new original-problem count.

## Exact sources reviewed

| Source | Git blob |
|---|---|
| `subcubic_core_agent55.py` | `bb1cccab77784786407626f4d2379b808d787cae` |
| `subcubic_fix_agent55.cpp` | `501b1a565cea4788695667db968afc1562931f1d` |
| `subcubic_game_agent55.cpp` | `1b0680ec364d910a645fe7dac153679674506230` |
| `subcubic_replay_agent55.py` | `57901b19ce826fdfc5a431ce369da1624d1394b3` |

All four transported source files were checked against their Git blob hashes
before use. The original Python generator requires NetworkX, which was not
installed. I instead wrote `independent_generate.py`, using only the Python
standard library: immutable adjacency masks, refinement invariants to group
graphs, and exhaustive adjacency-preserving isomorphism backtracking. The
invariants never discard a purported duplicate by themselves.

## Exhaustiveness and transfer

Every relevant component has a theta core with path lengths 2,2,2k, and all
off-core vertices belong to attached trees. Repeated leaf deletion outside
the core reduces it to that theta. Reversing such a sequence attaches each
leaf at a vertex of current degree at most two, exactly as enumerated. Pure
cores through order 13 and all attachments through order 10 cover the stated
finite exception orders. The generator's upper-bound skip is used only when
the analytic bound already implies the required target.

An extension vertex has one, two or three neighbors. Bipartiteness forces
all of them onto one side of the connected component, and subcubicity forces
their old degrees to be at most two. Enumerating all such subsets of both
parts is complete. Deduplicating extension graphs only within a fixed
(component order, extension degree) preserves the target inequality even
when an isomorphism does not preserve the distinguished new vertex.

Independent generation gave exactly 52 components and 380 extensions, 432
instances. Component counts by orders 5,6,7,8,9,10,11,13 were respectively
1,1,3,7,1,37,1,1. These match the claimed finite universe.

## Fixed-set verifier

For every induced subset U, the partition dynamic program maximizes the
sum of valid savings against the greedy baseline |U|+|E(U)|. The retained
cross edges contribute exactly the amount needed by the partition
inequality. Connected blocks use only the stated tree, even-unicyclic,
paired, one-sided-degree-two and independently checked K3,3 bounds.

For an initial color partition alpha and a properly colored fixed subset F,
the computed cost is |F|+B(V-F) plus the number of distinct fixed-neighbor
colors forbidden at each residual vertex. Initial queries on the residual
vertices are compatible with simulating the virtual strategy: every
residual vertex must eventually receive a first query, whose preloaded
answer can be reused or discarded at the already charged forbidden-color
cost.

If the classes are coarsened while F stays proper, the forbidden-color
count cannot increase. Otherwise some edge of G[F] has its endpoint classes
merged, and every such possible merge is searched. Thus the recursion
covers every initial assignment. If F is independent, its entire coarsening
cone is covered. Class count strictly decreases along every recursive edge.
The visited-state shortcut is sound: a reported failure aborts all callers,
so every state reached again in a continuing search has previously been
fully certified. The base16 state key is injective here (at most 14 vertices,
labels at most 13, at most 56 bits).

The exact author verifier accepted 427 of the 432 independently regenerated
instances and returned exactly the five claimed failures.

## Exact game verifier

A sorted multiset of nonzero color-incidence masks preserves every current
list up to color renaming; equal masks retain their multiplicities. At a
queried vertex, all old colors absent there and one representative fresh
color exhaust Bob's possible responses. Equal old masks are interchangeable.
The colorability test is complete proper-list-coloring backtracking. The
minimax evaluates an Alice query existentially and every Bob reply
universally, decreasing budget once per query. Memoized win and loss
thresholds have the correct monotonic directions. Every singleton initial
assignment is generated as a set partition of the vertices.

All five fallback games passed. The numbers of initial partitions and
recursive calls reproduced the manuscript exactly:

| n | Edge encoding | Target | Initial partitions | Recursive calls |
|---:|---:|---:|---:|---:|
|6|2286|10|203|6052|
|8|37882254|13|4140|792799|
|8|68191118|13|4140|742235|
|8|100696974|13|4140|987109|
|8|167805838|13|4140|1146496|

The K3,3 base bound 12 independently passed all 203 initial partitions with
13,809 recursive calls. The stronger pure theta targets 15,18,21 at
orders 9,11,13 passed the fixed-set verifier. Integer capacities suffice:
fixed-set graphs have at most 14 vertices and 91 edge bits (128-bit parsing),
and the game instances have at most 8 vertices and 13 total queries (thus at
most13 revealed colors for the integer list masks).

## Reproducible evidence

The replay used Python 3.12 and g++ 14.2.0, `-std=c++17 -O3`.
The frozen audit evidence is retained in [bipartite_audit](../sims/trianglefree_critic/bipartite_audit/).
`generation_summary.json` records the generated counts;
`independent_instances.txt` is the complete independently regenerated input;
`independent_fixed_output.txt`, `independent_game_output.txt`, and
`independent_pure_output.txt` retain complete outputs.
`audit_manifest.json` records SHA256 hashes of the source and evidence files.

No numerical, statistical or heuristic step is used in the verdict. The
remaining limitation is mathematical dependence on the analytic block
bounds, not an unexplored finite case or a missing minimax branch.
