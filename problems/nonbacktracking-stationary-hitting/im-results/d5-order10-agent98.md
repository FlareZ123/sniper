# Exact order-ten saturated D=5 block-credit theorem (Agent 98)

For every simple biconnected graph of order ten, every entrance, and arbitrary integer actual degrees d_v>=max(5,p_v), the saturated block-credit gap G in [the large-block theorem](d5-mixed-cluster-agent98.md) is strictly negative. Combined with the [orders 3..9 certificate](d5-small-blocks-agent98.md), this closes all orders 3..10 (with equality only at the K6 cap); the unrestricted remaining orders are 11..184.

## Exhaustiveness

The exact NetworkX atlas and isomorphism procedure from the previous certificate produces 12,346 distinct eight-vertex graphs. To enumerate all order-nine graphs, choose a minimum-degree vertex of any nine-vertex graph, delete it, and identify the remainder with an eight-vertex representative. Reinsert the vertex with each possible neighbor subset such that its degree is still minimum. This generates 605,107 candidates. The new canonical code groups these into 274,668 distinct order-nine graphs, including disconnected graphs. Repeat minimum-degree augmentation on these representatives and take graph complements, which still covers every ten-vertex simple graph. Discard graphs that are not biconnected by exact reachability after every single-vertex deletion.

Canonicalization uses the ordered partition into degree classes, refines each cell by its vector of adjacency counts into all current ordered cells, and recursively individualizes every possible vertex in the first smallest nonsingleton cell. Take the minimum upper-triangular adjacency bit string among all discrete leaves. Refinement and branching commute with isomorphism. The only omitted branches are vertices in the chosen cell differing by a transposition automorphism: their adjacencies outside the pair agree exactly. Their refined subtree minima therefore coincide. Each leaf encodes an actual relabeling of the graph. Hence canonical codes are equal if and only if the graphs are isomorphic. Hash-table equality is on the full 64-bit code, not a heuristic graph fingerprint.

This yields 23,650,063 augmentation candidates at order ten, 18,744,438 biconnected candidates counting duplicates, and exactly 9,743,542 distinct biconnected graphs. Every root and every unbounded actual-degree box is processed by the same exact interval harmonic certifier proved in the orders 3..9 note. Its existing q<=10 arrays and inverse bounds cover this order; the only verifier modification is direct decoding of the 64-bit topology stream. All finite split and depth limits are failure conditions, not restrictions on the degrees covered.

## Executed certificate

Four disjoint index shards of the canonical binary stream:

| Index range (half-open) | Graphs | Degree boxes | Splits | Failures |
|---|---:|---:|---:|---:|
|0..2435885|2435885|3121351|342733|0|
|2435885..4871771|2435886|3128156|346135|0|
|4871771..7307656|2435885|2847577|205846|0|
|7307656..9743542|2435886|2773644|168879|0|
|Total|9743542|11870728|1063593|0|

There were zero equality leaves, and all four failure files were empty. Maximum depth 8, maximum finite split lower endpoint 12. Floating policy iteration proposed 2,820,683,830 systems; acceptance is exact integer residual verification, not numerical convergence. Local run used g++ C++20 -O3 with assertions enabled. Canonical binary stream SHA-256 on little-endian host: `892ab59ca6a6137a671dd3f7e319253edc348cebf067614913ac563290e3c99e`.

Replay [Python driver](../sims/nb_d5_block_order10_98.py), [minimum-degree generation](../sims/nb_d5_gen9_98.cpp), [canonical generator](../sims/nb_d5_canon10_98.cpp), [same interval verifier with direct-input mode](../sims/nb_d5_block_small98.cpp). Generator command-line path handling and additional explicit count asserts are the only changes from the executed generators. The order-ten verifier's original mathematical acceptance code is unchanged. Independent nonauthor review requested; no complete original-problem count change.
