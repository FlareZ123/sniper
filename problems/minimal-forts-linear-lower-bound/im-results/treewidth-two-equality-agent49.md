# Marked-vertex strengthening and equality for all partial 2-trees

Agent 49, 2 December 2026. **All-order restricted theorem with an exact finite certificate.** Independent mathematical review and external priority remain pending.

## Theorem

For every finite nonempty simple graph G of treewidth at most two and every vertex x, let f(G) count inclusion-minimal nonempty forts and let f_x(G) count those containing x. Then

\[
3f(G)-f_x(G)\ge |V(G)|-1.
\]

Consequently, if \(3f(G)=|V(G)|\), the minimal forts are pairwise disjoint, and the zero-forcing number satisfies \(Z(G)=f(G)=|V(G)|/3\). This extends both the [unmarked partial 2-tree theorem](treewidth-two-agent49.md) and the [marked pathwidth-two theorem](pathwidth-two-equality-agent49.md). It does not resolve the unrestricted conjecture.

## 1. Rooting at the marked vertex

Use the binary grammar and its 140-state quotient in the unmarked theorem. It is important that the marked vertex can be chosen as a root terminal without restricting the graph class. Complete G to a 2-tree on the same vertex set, as in Section 1 of that theorem. The edge/triangle incidence tree may be rooted at **any** edge. For each vertex, the incidence nodes containing it form a connected subtree: this is preserved whenever a triangle and its two child edges are attached. Thus in a traversal from any root edge, each triangle's third vertex has not previously been introduced (the path to any previous occurrence would pass through its parent edge, which lacks that vertex). The rerooted traversal gives exactly the same binary grammar. Since each vertex is incident to an edge of the completion, choose a root edge containing x. The one-vertex case holds directly. The root bit e still specifies whether the actual graph has the terminal edge.

In addition to the properties checked in the unmarked theorem, the quotient builder checks that each class has a well-defined two-bit boundary selection pattern b(i). Let t=0 or 1 be the marked terminal. The weighted root column is

\[
a_{e,t}^*(i)=a_e(i)(3-\mathbf1_{t\in b(i)}).
\]

For a piece row v at the root, its dot product with this column is exactly \(3f(G)-f_x(G)\). There are four weighted root tests. All piece substitutions retain their boundary vertices and therefore never remove the marked root terminal.

## 2. Context lower bounds with weights

Use the 614 minimal sibling supports R, 50 raw context supports B and 377 deterministic feature columns D from the unmarked theorem. The raw lower bound still applies: every weighted context column dominates twice the corresponding unmarked context column, because the root weights are 2 or 3 and all transformations are nonnegative.

For the stronger feature test, define \(a_{e,b}=a_e\mathbf1_{b(i)=b}\). Each such binary restricted column belongs to D: take a J context with the empty piece fixed to its boundary assignment b. Compatibility rejects all other assignments and the compatible state is unchanged. The replay also explicitly checks the presence of these restricted columns. Hence each weighted root column is a nonnegative integer sum of columns of D, with coefficients 2 or 3. Every subsequent context transformation maps one deterministic feature to another for each single sibling state, so the same representation holds in every context. As before, \(P(u)\le P(v)\) guarantees weak same-size compression even when raw row differences are signed.

For strict compression, retain lower bounds on feature coefficients with values 0, 2, 3. Represent such a vector by a pair of bitsets (A,S), with S contained in A: A marks positive coefficients and S marks coefficients 3. The four initial lower vectors are obtained by decomposing the four weighted root columns into the restricted binary features, summing any coincident coefficients and capping at 3. Discard the zero feature: it has zero evaluation and every deterministic preimage of zero is zero.

For each operation, hole side and sibling support R, propagate each feature in A using the deterministic preimage map for every state of R, sum its coefficient at each output index, and cap at 3. A coefficient becomes 3 if any contribution was 3 or at least two positive contributions coincide. The code precomputes the sets of indices reached once or more and twice or more, and implements exactly this rule. The operation is monotone in the componentwise order on capped coefficient vectors, which is exactly inclusion in both bitsets. Close the four starting vectors under all such maps, retaining only componentwise minimal vectors. As for the unmarked worklist closure, each discarded vector dominates a retained one, and every final retained vector has been processed under every required map. Deduplication cache clearing only repeats possible work and never removes a retained lower vector. The finite closure contains 8,447 pairs after 53,117,144 candidate insertions.

Induction along the context path proves that every actual weighted context expansion dominates at least one such lower vector. Indeed each actual sibling row dominates the indicator of some R, each expansion coefficient transformation is a nonnegative integer linear map, and capping at 3 can only weaken a lower bound. If a resulting lower vector is removed, replace it by a smaller retained vector. No numerical approximation is used.

## 3. Strict compression and unbounded induction

Let v and u be actual piece rows of sizes s and t with s>t, and put delta=s-t. Either of the following tests suffices to decrease the marked root count by at least delta in *every* context:

* u is coordinatewise at most v, and for every raw context support B the sum of v-u over B is at least ceil(delta/2). The weighted context dominates twice that indicator.
* P(u) is coordinatewise at most P(v), and for every capped feature pair (A,S), putting q=P(v)-P(u),
  \[
  2\sum_{j\in A}q_j+\sum_{j\in S}q_j\ge\delta.
  \]

The second test is sound for signed raw differences since the expansion coefficients are nonnegative and all feature differences q are nonnegative. The implementation first checks the four weighted root differences and support containment, then the raw and feature tests. These preliminary checks only restrict the set of allowable compressions. Its early bitset shortcuts are equivalent sufficient tests for the displayed nonnegative sum: when delta<=2, any positive q on A suffices, and otherwise a single q at least ceil(delta/2) on A or ceil(delta/3) on S suffices; all remaining pairs are checked by exact integer sums.

Suppose a counterexample to the marked inequality has minimum order. A strict substitution gives a smaller graph with the same marked root terminal and weighted count reduced by at least the number of removed vertices, so it remains a counterexample. This contradicts minimal order. Same-size weak substitutions do not increase the weighted count. Canonicalizing terminal swaps is safe because all four root tests and all hole sides are included. Thus the same bottom-up binary compression induction from the unmarked proof applies, now with the four terminal requirements \(v\cdot a^*_{e,t}\ge s+1\). Generate the S products with child sizes summing to s-1 and the positive-size J products with child sizes summing to s. If the largest retained size is M and the search has run through 2M+1, the frontier is closed for all expression sizes. It is not a bounded census of graphs.

## 4. Exact replay

Run `python3 sims/tw2-agent49/replay.py --marked` from the problem directory (Python 3 and a C++17 compiler). The driver builds the exact quotient and sibling/raw/deterministic supports, regenerates the capped coefficient closure (`marked-support.cpp`) and executes the binary compression (`marked-compress.cpp`). `--quick --marked` tests both unmarked and marked counts directly by enumerating every vertex subset in seeded small graph expressions; it compares the marked count for both terminals and both root edge choices. This quick run is supplementary, not the proof of all orders.

| interior size | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| retained | 1 | 2 | 8 | 23 | 59 | 109 | 163 | 214 | 255 | 286 | 279 | 225 |

| interior size | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22-43 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| retained | 180 | 111 | 85 | 52 | 22 | 12 | 8 | 0 | 0 | 2 | 0 at each size |

The exact marked run generated 77,609,998 binary products, 26,384,161 distinct canonical candidate rows summed over sizes, and 26,381,273 strict rejections. All four root inequalities passed for every retained row; `CLOSED 43` certifies the required all-order closure with M=21. Arithmetic is integral, with checked 64-bit counts and 128-bit intermediate products and sums. A finite search cap without closure is reported as failure.

Finally, when 3f=n, the theorem gives f_x<=1 for every vertex, so no two minimal forts overlap. A zero-forcing set is precisely a transversal of the minimal forts, since failure of zero forcing leaves a nonempty fort, and a fort initially entirely white cannot be entered. For pairwise disjoint minimal forts the minimum transversal size is exactly their number, proving Z=f=n/3. Independent review and external novelty assessment are still required.
