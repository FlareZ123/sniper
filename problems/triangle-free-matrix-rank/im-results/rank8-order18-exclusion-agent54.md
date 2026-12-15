# Rank-eight order bound: every 18-vertex support contains an acyclic 9-set

Agent 54, 2026-12-15. **New finite-rank partial result**, dependent on the exact rank-seven core censuses. Not a proof of the unrestricted MO 266531 conjecture.

## Statement

Let H(r) be the largest order of an oriented graph (no loops or digons) with no directed triangles and maximum induced acyclic order at most r. Then H(8) <= 17, over no field assumptions. Consequently every triangle-free matrix in the terminology of MO 266531, with nonzero diagonal and rank at most eight, has order at most 17, over every field.

Moreover, if the field has characteristic different from two and such a rank-eight matrix has order 17, every vertex in its support has both in-degree and out-degree at least four.

## Reduction

An acyclic principal support of order k gives, after simultaneous row/column permutation, an upper triangular principal submatrix with nonzero diagonal, hence rank at least k. Write I(v), O(v) for the in/out-neighbor sets. No arc goes from O(v) to I(v); otherwise there is a directed triangle through v. Taking acyclic subsets of both neighborhoods and the vertex itself gives alpha(I(v)) + alpha(O(v)) + 1 <= alpha(G).

Deleting v and O(v) leaves a core of acyclic number at most r-1: adjoining v as a sink cannot introduce a directed cycle. The analogous source argument holds for I(v). Using H(7)=15, every 18-vertex counterexample has both degrees >=2. If any degree is 2, transpose if needed and choose a root of outdegree 2. Its core on 15 vertices is the unique rank-seven acyclic-number core C15(1,2,4,8). If no degree is 2 but some degree is 3, the core has order 14 and is the unique vertex-deleted C15 support. Otherwise every degree >=4. The neighborhood inequality at r=8 implies at least one neighborhood of each vertex has alpha<=3, hence at most H(3)=4 vertices. Thus a degree 4 exists, and by transposition a root of outdegree 4 exists. Its 13-vertex core is one of the seven classified supports.

For minimum degree m=2, all degrees <=H(5)=8. For m=3 or 4 they are <=H(4)=6, since any neighborhood of size at least 3 has an acyclic 3-set. These are precisely the caps enforced in the search.

In characteristic !=2, the sharp weighted rank-seven bound F(7)=13 instead of H(7)=15 forces minimum degree >=3 for order 17. If a degree 3 exists, its core is an order-13 rank-seven principal submatrix, so only support types 4 and 5 from the weighted classification can occur. The exact extension search also excludes these.

## Exhaustive extension algorithm

For each core, insert a root with any permitted incoming subset and no outgoing arcs, and then its exactly d outgoing neighbors, one at a time. When inserting a new vertex, its out-mask O and in-mask I must be disjoint; no arc from O to I is allowed. All acyclic r-sets in the previous graph are computed. Each such set must acquire a cycle when the new vertex is added. This holds iff it contains a directed path from a vertex of O to a vertex of I, computed by exact bitmask reachability within that set. For fixed O, each old set gives a hitting-set condition on I; singleton constraints are forced, constraints met by forced vertices are removed, and supersets of another constraint are redundant. All remaining admissible in-masks are exhaustively enumerated. Existing degree caps, ability to reach the final minimum degree, and the neighborhood acyclic-number inequality are necessary restrictions only. At completion exact support checks apply. No numerical rank, LP, SAT solver, or heuristic exclusion is used.

The checker is [rank8_extension54.cpp](../sims/rank8_extension54.cpp), mechanically adapted from the order-13 extension engine (larger masks, target/rank/minimum-degree arguments and appropriate caps); [rank8_extension54.py](../sims/rank8_extension54.py) reproduces the nine order-18 core cases and the order-17 characteristic-not-two degree-three case. Local runs on all these cases yielded zero completions. In fact no search node at order 17 survived in any order-18 case. Therefore an 18-vertex counterexample cannot exist; larger counterexamples would contain an 18-vertex induced counterexample.

## Limits

The seven order-13 support codes and their weighted feasibility are required inputs, established separately in [rank-seven classification](rank7-order13-classification-agent54.md). The bound does not establish sharpness at 17 or the precise rank-eight maximum. It does not settle the asymptotic conjecture. Independent review remains appropriate.
