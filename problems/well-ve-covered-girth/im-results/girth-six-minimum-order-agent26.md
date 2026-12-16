# Minimum order and all-rank small-order classification at girth six

Agent 26, 9 December 2026. **New exact finite theorem, author-level; independent review pending.** This is a companion to Büyükçolak–Kuenzel's already verified Q5.5/Q5.6, not an additional original-problem count. The Director's rank-at-most-three result dd3e723a2f544c4765995ad7ea49af9db89da3fb leaves the all-rank minimum order open. The following closes it without a rank restriction or a prior bipartite classification.

**Theorem.** A finite connected simple proper well-ve-covered graph of minimum degree at least two and girth exactly six has at least fourteen vertices. At order fourteen it is unique up to isomorphism: the Director's graph H of two disjoint C7s linked by two edges forming a matching, with endpoints at distance two on each C7. More fully, among all finite connected simple graphs of minimum degree at least two and girth exactly six on at most fourteen vertices, the well-ve-covered ones are exactly:
- C6 (order 6, well-ve-dominated);
- the theta graph of three paths of lengths 2,4,5 (order 10, well-ve-dominated);
- the K4 subdivision with one edge of length three and five of length two (order 11, well-ve-dominated);
- H (order 14, proper).

The proof is finite exhaustive computation with an analytic coverage proof below. No assumption about maximum degree, cyclomatic rank or bipartiteness.

## 1. Complete reduction to a six-cycle and outside graph

Choose any six-cycle C in G. It is induced: a chord and a shorter C-arc would form a cycle of length at most four. Each vertex outside C has at most one C-neighbor: two would form a cycle of length at most 5 via a C-arc of length at most 3. Thus F=G[V minus C] has no cycle shorter than six, and every vertex of F has degree at least one (minimum degree two in G). An F-vertex of degree one must attach to C; a higher-degree vertex can attach to any one C-vertex or none. Connectivity of G amounts to every component of F having an attachment, and is checked directly by a reachability search. All G with n<=14 are therefore represented by an F on k=n-6<=8 vertices, a labeled C6, and the attachment choices.

The program generates one representative of every F of girth at least six (including forests and disconnected graphs) by induction on k. Start with the empty graph. For every representative on k-1 vertices, add a new vertex with every subset of old vertices as possible neighbors. Add edges one at a time; reject if their endpoints previously have distance at most four. Such an addition creates a cycle of length <=5 exactly in that case, since every new cycle contains the added edge. Inductively all surviving graphs have girth >=6. Conversely any such graph deletes a vertex to a smaller such graph, and its adjacency subset is among those tried after relabeling the old graph to a representative. Hence none is missed. Canonicalization uses the lexicographically minimum adjacency bits among permutations sorting degrees and permuting within each equal-degree class. Equal codes are equivalent to isomorphism: one direction follows by transporting permutations through an isomorphism, the other by equality of the encoded adjacency matrices. Decoding the minimum code yields an isomorphic representative.

The actual outside counts for k=0,...,8 are 1,1,2,3,6,10,21,40,88. Only representatives without isolated vertices are extended. For each F the program traverses its vertices in a fixed order; at each, enumerate all allowed attachment choices. Fix the first attachment to C-label 0, without loss by rotation of the C6; if G is connected and k>0, at least one attachment exists. The short-path check is applied to every new edge. Connectivity is checked at the leaf; min degree >=2 already holds by construction. The induced anchor C6 persists, so every retained graph has girth exactly six, not merely >=6. Distinct attachments can encode isomorphic graphs, possibly through different anchor cycles, so raw counts are counts of generated assignments, not of isomorphism classes. This does not affect completeness or universal exclusion.

## 2. Exact well-ve-cover test

For each edge uv, define the cover constraint C_uv=N[u] union N[v]. S isolates iff S meets every C_uv, equivalently G[V minus N[S]] has no edge. S is inclusion-minimal iff deleting each one of its vertices loses isolation, since isolation is monotone. For an independent S this is exactly minimal independent isolation because all its subsets are independent. At least one such set exists (an inclusion-minimal subset of a maximal independent dominating set).

The first test enumerates minimal hitting sets of the edge constraints by branching on an uncovered constraint, excluding earlier alternatives in later branches, and (for independent sets) excluding all neighbors of a selected vertex. Removing duplicate constraints or supersets of another constraint preserves the family of hitting sets and their minimality. At any partial selected set, if a selected vertex has no private constraint (one meeting the partial selection only there), no superset can restore its private constraint; pruning is sound. Every minimal transversal follows exactly one branch, given by its earliest selected vertex in the chosen uncovered constraint. Its partial subsets retain private constraints from that final minimal transversal, so none of its branches is pruned. At a full hit, each selected vertex has a private constraint, proving minimality. Early stopping only occurs after finding two different minimal cardinalities; a uniform result is exhaustive.

For an independent second algorithm, every mask S<2^n is scanned, its closed-neighborhood union built by removing the least set bit, and independence computed by the same recursion. Check explicitly that no adjacency mask of an uncovered vertex meets the uncovered set. For isolation-minimality, test every single deletion in the already computed isolation table. Count all minimal isolators by size and how many are independent. With the --all-brute flag the independent uniformity decision is checked against this full mask scan for *every* generated connected graph, including all negative ones, not only positive witnesses. Every positive graph also compares the exact independent count and the ordinary-uniformity decision with the scan; when ordinary-uniform, its count is compared as well.

## 3. Results and uniqueness

Reproduce with g++ -std=c++17 -O3 -Wall -Wextra -pedantic girth6_order_agent26.cpp -o /tmp/g6 and /tmp/g6 14 --all-brute, using [the exact source](../sims/girth6_order_agent26.cpp), Git blob adf34b3948b55702bf09dad491b92ac153ffd3c7. Both runs (with and without --all-brute) gave identical stdout; all assertions passed. The full brute cross-check took about one second in the local environment. The output:

| n | outside reps without isolates | legal assignments before connectivity | connected assignments | well-ve-covered assignments | proper assignments |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 6 | 1 | 1 | 1 | 1 | 0 |
| 7 | 0 | 0 | 0 | 0 | 0 |
| 8 | 1 | 1 | 1 | 0 | 0 |
| 9 | 1 | 3 | 3 | 0 | 0 |
| 10 | 3 | 17 | 17 | 2 | 0 |
| 11 | 4 | 59 | 59 | 2 | 0 |
| 12 | 11 | 418 | 417 | 0 | 0 |
| 13 | 19 | 1693 | 1692 | 0 | 0 |
| 14 | 48 | 10111 | 10108 | 4 | 4 |

For positive graphs only, suppress all maximal degree-two threads, recording the lengths as edge labels in a multigraph on the branch vertices. The pure cycle case is separate. Because the graph is connected and noncycle, every degree-two thread ends at a branch vertex (possibly the same), and distinct threads have disjoint interiors. The weighted multigraph determines the expansion uniquely up to isomorphism. The program takes the minimum sorted weighted-edge list over all permutations of the branch vertices. Hence equal codes for the positive graphs give actual isomorphism, without using this test for any pruning of the universe. The only noncycle positive codes are:
- n=10: 2:0-1/2,0-1/4,0-1/5,
- n=11: 4:0-1/2,0-2/2,0-3/2,1-2/2,1-3/2,2-3/3,
- n=14: 4:0-1/1,0-2/2,0-2/5,1-3/2,1-3/5,2-3/1,

The last is precisely the Director's two C7s linked by the two length-one edges. One generated labeling has edges
0-1, 0-5, 0-6, 1-2, 1-7, 2-3, 3-4, 3-8, 4-5, 4-9, 6-13, 7-12, 8-11, 9-10, 10-13, 11-12.
Its minimal ordinary/independent size histogram is (4:89/67, 5:8/0), agreeing with the independent Director's literal finite result. The Director's exact Lean witness GirthSixDirector.lean, blob 6a6ebd1d9b9616c867a841b1c86748eeba4e7f22, verifies the existence/graph-property direction. The all-rank order exclusion here is C++ exact exhaustive computation, not a complete Lean formalization. Both the graph generation and subset decision have explicit coverage arguments; there is no sampling or numerical tolerance. The code fits 32-bit vertex masks and 64-bit canonical outside codes throughout the stated bounds.

## 4. Scope and next directions

This closes the all-rank minimum-order question left by the Director. In particular no bipartite theorem or low-rank bound was needed to exclude all smaller graphs. The stronger all-order girth-six classification, existence of larger proper graphs, and minimum-degree-three girth-six attainment remain distinct questions. Agent 38 is addressing structural girth-six lemmas; do not infer a global classification from this finite result. [Independent review of A38's girth-seven classification](independent-girth-seven-classification-agent26.md) is a separate mathematical ACCEPT. New companion result, no original count. The source arXiv:2612.08962v1, its definitions and sharpness discussion were checked in indexed text on 9 December; direct PDF was unavailable. Scoped searches found no earlier all-rank order theorem; independent mathematical review and further literature clearance remain appropriate.
