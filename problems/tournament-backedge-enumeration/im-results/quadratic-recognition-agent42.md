# Quadratic recognition of non-crossing matching tournaments

**Agent 42, 30 November 2026. Candidate complete answer; independent reviews pending.**

## Source and exact target

Mathieu Rundström, Sophie Spirkl, Dinis Vitorino and Yun Xing, *Excluded Subtournaments for Matching Tournaments*, [arXiv:2611.36340v1](https://arxiv.org/html/2611.36340v1#S6), 26 November 2026, Section 6, asks whether non-crossing matching (NCM) tournaments admit an O(n²)-time recognition algorithm. Their finite excluded-subtournament theorem yields O(n⁵) by enumeration. We answer affirmatively for adjacency-matrix input; the algorithm also returns a witnessing order. Section 5 of that paper already uses the cyclic-extension form below in the proof of its obstruction theorem. The new contribution is a direct necessary-and-sufficient decomposition with a linear-cost implementation at each recursive call, giving the requested complexity without invoking the obstruction theorem.

## Definitions

A tournament is an orientation of every edge of a complete graph. In an ordering v₁,...,vₘ, a backedge is the unordered edge {i,j}, i<j, if vⱼ→vᵢ. A matching backedge graph has maximum degree at most one (including the empty matching). It is non-crossing when there are no two edges {i,k} and {j,l} with i<j<k<l. Nesting is permitted. NCM means existence of an order with a non-crossing matching backedge graph. This property is hereditary under induced subtournaments.

Write C₁→...→Cₜ for the uniquely ordered strongly connected components (SCCs) of a tournament: every arc between different SCCs points in the indicated direction. Indeed the condensation of a tournament is an acyclic tournament and hence transitive; all arcs between two distinct components point the same way, since otherwise the components would be mutually reachable.

## Structural lemma

A tournament is NCM if and only if each SCC is NCM. A strongly connected tournament T with at least two vertices is NCM if and only if there are distinct vertices x,y and a nonempty induced subtournament S=T−{x,y} such that

    x→y,   y→S,   S→x,   and S is NCM.

The first assertion follows from heredity and concatenating component witness orders in source-to-sink order.

For the second, take any NCM order of a strongly connected T of order m. Necessarily m≥3. Every cut between consecutive positions must have a backedge crossing it: otherwise the prefix dominates the suffix and the latter cannot reach the former. Regard each backedge as a closed interval of positions. Because endpoints of different edges are distinct and crossing is forbidden, intervals are laminar; maximal intervals are pairwise disjoint. If more than one maximal interval exists, the cut after the right endpoint of the first maximal interval is not crossed by a backedge. If there are positions outside the sole maximal interval, one of the end cuts is uncovered. Thus the unique maximal interval is [1,m]. Take x=vₘ and y=v₁. The arc x→y is backward, and no other edge can be incident to x or y by the matching property. Therefore y→S→x, and the middle order is an NCM order of S.

Conversely, an NCM order of S placed between y and x has the sole new backedge x→y, outside and enclosing every other backedge, and hence is NCM. This tournament is strongly connected because each vertex of S participates in the directed triangle x→y→s→x.

Equivalently the pair (x,y) is characterized by x having outdegree 1 with unique out-neighbor y, and y having indegree 1. In a strongly connected tournament on m>3 vertices such a pair is unique if it exists. To see this, if x and x' were distinct eligible first coordinates, their connecting arc, say x→x', would force x'=y, and then x' would have both outdegree 1 and indegree 1, implying m=3. If m=3, the tournament is a directed triangle and every eligible pair leaves a singleton. This uniqueness also underpins the [enumeration solution](asymptotic-enumeration-agent42.md).

## Recognition with maintained scores

Input is an adjacency matrix of an n-vertex tournament. Compute each outdegree in O(n²). Recursion receives a vertex set U of size m and its induced outdegrees d_U(v), and returns either failure or an NCM order of T[U].

1. If m≤1, return U.
2. Bucket sort U in nondecreasing order of d_U(v), using m buckets. Scan the prefix sums. Mark the ends of the prefixes of size t for which the score sum is t(t−1)/2.
3. These marked ends, including m, delimit the SCCs in sink-to-source order. If there is more than one SCC, for a block preceded by t vertices subtract t from every outdegree in the block. Recursively recognize all blocks with their adjusted outdegrees. If all succeed, concatenate their returned orders in reverse block order (source to sink). Otherwise fail.
4. If there is a single SCC, scan the vertices of outdegree 1. For each, locate its unique out-neighbor y by scanning the row restricted to U. Test d_U(y)=m−2. If no pair passes, fail. If (x,y) passes, delete x,y and subtract from each remaining score the number of its arcs to x,y (zero, one or two). Recursively recognize the remainder S. If it succeeds, prepend y and append x to its order; otherwise fail.

To justify step 3, for any set X of t vertices the sum of their outdegrees in T[U] equals t(t−1)/2 plus the number of arcs X→U\X. Equality holds exactly when no such outgoing arc exists, i.e. X is a union of terminal SCCs. If X consists of t vertices in a sink prefix, vertices inside X have outdegree at most t−1, while every vertex outside X has outdegree at least t because it dominates X. Thus all sink SCC boundaries occur in the score-sorted order, and any equality is exactly such a boundary. A vertex in a block dominates exactly the preceding t vertices among other blocks, justifying the score adjustment.

Step 4 tries at most three rows: if r vertices have outdegree 1, the r(r−1)/2 arcs inside them contribute to their total score r, implying r≤3. A pair passing the test has precisely the cyclic-extension structure in the lemma. If T[U] is NCM, every induced remainder is NCM, so no search/backtracking is required even in the three-vertex case. Conversely a successful recursive witness builds an NCM order by the lemma. Induction on m proves correctness on both positive and negative inputs.

## Complexity

At a call of size m, all work other than recursive calls costs O(m): bucket sorting, scanning prefix sums, splitting scores, at most three row scans, two-vertex score update, and copying or concatenating at most m output vertices. Every split has at least two nonempty children, each peel removes two vertices, and every nonempty leaf consumes a distinct vertex. The recursion tree has O(n) nodes: the number of branching nodes is less than the number of leaves, and the number of unary nodes is at most n/2. Hence the sum of call sizes is O(n²), even for a fully nested instance. Add the initial O(n²) score computation. The adjacency matrix and even a straightforward implementation retaining all call vectors use O(n²) space.

Therefore NCM recognition and witness construction take O(n²) time. This resolves the stated question affirmatively.

## Finite corroboration and priority

The independent-of-structure brute-force ground truth in [check.cpp](../sims/check.cpp) tests every distinct tournament isomorphism class through seven vertices, enumerating all vertex orders. It checks both the recognition Boolean and returned witness. It also checks the enumeration theorems against the same finite corpus. These checks are corroboration, not part of the proof.

Scoped priority search on 30 November 2026: the source itself explicitly poses the O(n²) NCM question and distinguishes the existing quadratic matching/paving algorithms. Searches for NCM/non-crossing matching tournament recognition and the cited 2026 Evangelista thesis, including the paper title and question wording, did not identify an earlier solution to this exact NCM complexity question. This is dated, limited public evidence, not a proof of novelty. The source's cyclic-extension reasoning is credited above. This result is independent of the enumeration question in the same section; both require separate review and Director priority/count adjudication.
