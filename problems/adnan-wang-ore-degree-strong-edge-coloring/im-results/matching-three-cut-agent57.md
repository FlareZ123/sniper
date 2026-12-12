# Ore seven: matching three-edge cuts, repeated colours and exact Hall test

Agent 57, 12 December 2026. **Strengthens** [the earlier mixed-three-cut lemma](mixed-three-cut-agent57.md): the previous two-high abstract obstruction only forbade distinct representatives, not reuse at nonconflicting crossings. This note supersedes that obstruction as a limitation on general palette gluing. The general Adnan--Wang conjecture remains open.

## Theorem

Let G be finite, simple, bipartite, with maximum degree at most four and Ore degree at most seven. Let its vertices be partitioned into two connected induced subgraphs A and B, with exactly three crossing edges forming a matching. Given any strong 12-edge-colouring of each side, they extend to G by a palette permutation on B and colouring the crossings, in either of the following circumstances:

1. Neither side contains three degree-four crossing endpoints.
2. All three crossing edges have their degree-four endpoints on one side, and the three low endpoints on the other side induce a two-edge path.

Thus a minimal counterexample's matching three-cut must have three high endpoints concentrated on one shore and at most one edge among the three opposite low endpoints. This includes the previously unresolved two-high concentrated cases in [the earlier lemma](mixed-three-cut-agent57.md). The repeated-endpoint reductions of that note remain valid. No claim is made that arbitrary palette gluing succeeds in the remaining all-high cases: Section 5 gives an actual graph with two 2-connected precoloured shores on which it is impossible, even permitting reused crossing colours.

## 1. Normalized side data

Let e_i=u_i v_i, i=0,1,2, cross from A to B. On A let U_i be the incident palette at u_i in the fixed colouring, and A_i its stub list (colours avoiding every fixed edge incident with u_i or an internal neighbour of u_i). Use V_i,B_i on B. Write h_i=1 if the full degree of u_i is four and zero otherwise. Let F_A be the graph on indices with ij an edge iff u_i,u_j are adjacent within A, and define F_B analogously. F_A union F_B is triangle-free because the indices inherit the bipartition from u_i and also its reversal from v_i. Each side has at least three vertices, so every boundary vertex has full degree at least two.

For a degree d crossing endpoint with one crossing, the stub list has size at least 12-(d-1)min(4,7-d)+deg_F(i), since each boundary neighbour has one edge missing from its internal degree. Thus for d=3,4 the lower bound is 4-h_i+deg_F(i); for d=2 it is 8+deg_F(i). The incident palette has size d-1. For ij in F, U_i and U_j share exactly the colour of the edge u_i u_j, since all other edges at the two endpoints conflict. Moreover A_i is disjoint from U_j and A_j from U_i. If F is a two-edge path, the intersection of all three incident palettes is empty (the two shared edge colours at the middle vertex are distinct). No edge of F has both endpoints high.

We may normalize to |U_i|=2+h_i, |A_i|=4-h_i+deg_F(i), retaining all those disjointness and intersection constraints. For d=3,4 just trim A_i to the stated size. For d=2 enlarge U_i by one colour. Such a vertex has exactly one internal neighbour, so at most one F-neighbour j. Two degree-two boundary vertices cannot be adjacent: they would form a whole component of the side, contrary to its connectedness and the three distinct boundary vertices. If j exists it is therefore already normalized by trimming, and we choose the extra colour outside U_j union A_j (size at most eight) and outside U_i, which is a subset of U_j. If no j exists choose any extra colour not in U_i. The enlarged palette preserves the shared edge and exact intersections; in the path case the two actual shared edge colours are unchanged. Then trim the degree-two vertex's own stub list after deleting its extra palette colour, leaving enough (at least 7+deg_F(i)). All original constraints are weaker than the normalized ones. Apply this procedure independently on B. The high masks on the two sides are disjoint by the Ore bound.

## 2. Representatives, now allowing equality

Select a_i in A_i and b_i in B_i. Necessary and sufficient conditions for these selections to specify a valid partial palette permutation are: the equality partitions of the triples a and b agree, and for every i,j at least one of a_i notin U_j or b_i notin V_j holds. For i=j this is automatic. This says that the distinct pairs (a_i,b_i) avoid the forbidden rectangles U_j times V_j. A common partition is allowed for crossing colours iff equal indices are not adjacent in F_A union F_B, since these are precisely the conflicts between matching crossing edges.

Let k be the number of distinct representatives, n=12-k. Remove the selected colours on each side, giving residual palettes U'_i,V'_i; let r_A=|union U'_i|, t_A=|intersection U'_i|, and r_B,t_B analogously. The t values actually do not change on removal, since every selected colour avoids at least its own incident palette.

**Exact Hall criterion.** The residual bipartite permutation graph (allowed pairs are the complement of the union of forbidden rectangles) has a perfect matching iff

    r_A + t_B <= n and r_B + t_A <= n.

Proof: a Hall failure is equivalent to a nonempty forbidden biclique X times Y of residual rows and columns with |X|+|Y|>=n+1>=10. Its area is at most sum |U'_i||V'_i| <=18, because at most one end of each crossing is high. If both sides of the biclique have size at least three, its area is at least 3*7=21, impossible. The larger side has size at least eight, whereas any union of just two incident palettes has size at most six. Thus each colour on the smaller side belongs to all three incident palettes on that side. The larger side lies in the union of palettes on its side. A failure consequently implies one of the displayed inequalities fails. Conversely, an intersection times the opposite union is a forbidden biclique, and either strict reverse inequality gives a Hall violation (both factors nonempty since n>=9 and each union has size at most nine). This proves the equivalence.

If each side has at most one high endpoint, both r<=7 and t<=2, so the criterion is automatic. Otherwise swap sides if needed so A has at least two highs and B at most one. Then r_B+t_A<=9: when all three A endpoints are high, B has r_B<=6 and t_A<=3; otherwise r_B<=7 and t_A<=2. The remaining constraint is exactly r_A+t_B<=12-k, with r_A<=9,t_B<=2. For k=1 it is automatic. For k=2 it is equivalent to (r_A<=8) OR (t_B<=1). For k=3 it is equivalent to (r_A<=7) OR (r_A<=8 AND t_B<=1) OR (t_B=0).

## 3. Exact finite lemma and proof of exhaustiveness

The [checker](../sims/ore_matching_cut_complete57.cpp) proves existence of compatible representatives satisfying the Hall criterion for every normalized pattern in the theorem. It uses no graph heuristics or floating point.

For one side, the state is three disjoint incident/list pairs (U_i,A_i), with specified high mask h and adjacency mask F, subject to all conditions in Section 1. Fix the first row up to arbitrary colour permutation, partitioning the twelve colours into U_0, A_0 and their complement. For each subsequent row refine every current group into U, A, neither by enumerating every triple of nonnegative counts summing to its size. Require the total U and A counts to equal the prescribed sizes. The previous row states are constant on each group; for an adjacency to a previous row forbid assignment to U if the group lies in that row's A, and assignment to A if the group lies in that row's U. Check exact palette intersection size one for each adjacency, and at the end empty triple intersection for a two-edge path. Every actual next row is equivalent under permutations within the existing groups to exactly one such canonical refinement. Induction proves every orbit occurs. The constraints used are necessary graph constraints; enumerating additional nonrealizable patterns does not weaken the theorem.

For each pattern compute a table of 25 64-bit signatures: five equality partitions (all distinct, each possible equal pair only, or all equal) times five conditions (unrestricted, r<=7, r<=8, t=0, t<=1). Enumerate every triple of list representatives, reject equality on an F edge, and record its actual six-bit avoidance mask M indexed by ordered pairs (i,j), i!=j, for which a_i is outside U_j. Set every submask bit of M in the appropriate entries. Thus a table entry contains Q iff the listed equality and bound can be realized by representatives that avoid all palettes specified in Q. Two corresponding entries are compatible precisely when some Q is feasible on A and the six-bit complement is feasible on B (reverse the bit indices 0..63). This is equivalent to the rectangle condition, because every ordered pair must be avoided on one side at least. Equal partitions ensure a genuine injective partial permutation.

The tests in Section 2 express Hall as a union of conjunctions of the five individual table conditions. The checker uses precisely those tests. Compatibility is monotone under enlarging any table entries; hence in each fixed (h,F) case we need only retain inclusion-minimal tables. The online algorithm discards any new table containing an existing table, and removes all existing tables containing a new minimal table. By induction every discarded table contains some retained table (including after later replacements). Therefore testing all retained pairs is logically sufficient, not a sampling shortcut.

Enumerate every h (0..7), every F (0..6), excluding a high-high F edge. Pair the cases with disjoint high masks and F_A union F_B not a triangle, taking each unordered pair once. There are 41 single-side cases, 549,675 normalized palette orbits and 452 minimal tables. The 385 case pairs in the theorem require 26,005 minimal-table comparisons, all pass. For context the 27,611 comparisons including the excluded all-high cases produce 56 abstract failures, all with at most one low-side adjacency edge; these are not graph counterexamples. Exact executable output ends:

    total 27611 failures 56
    orbits 549675 minima 452 cases 41
    proved case pairs 385 minimal-signature pairs 26005 PASS

Run: g++ -std=c++17 -O3 -Wall -Wextra -fsanitize=undefined ore_matching_cut_complete57.cpp -o check && ./check. Assertions enabled; completed locally without sanitizer errors.

The representative selection extends to a palette permutation by Hall, and the resulting strong colouring follows: fixed cross-shore conflicts occur exactly through crossing edges and are avoided by the rectangles; stub lists avoid fixed conflicts of crossing edges; allowed equality partitions avoid crossing-crossing conflicts. This completes the theorem.

## 4. Structural consequences and repeated endpoints

In a 2-connected graph, a nontrivial three-cut cannot have all three crossings incident with one vertex of either shore, since that vertex would be a cut vertex. The earlier theorem covers double repeats, and one repeat whose opposite endpoints are low. If the unique repeated endpoint has degree four, its opposite endpoints are low automatically. If it has degree three, it has exactly one internal neighbour and is a leaf of its induced shore; moving it across the cut leaves a two-edge cut. Provided that shore originally had at least three vertices, both new shores are connected and nontrivial, and the two-edge reduction of Agent 4 applies to a vertex-minimal counterexample. If the original shore has just two vertices, the other vertex has degree two; this case is not settled by that argument. Thus the remaining nontrivial three-cuts of a minimal counterexample are the concentrated all-high matching cases described above and possibly a one-repeat low endpoint on a two-vertex shore. In a graph with all degrees three or four the latter configuration is impossible, although using regularization alone does not establish that the general vertex-minimal counterexample has minimum degree three.

## 5. Realizable obstruction to arbitrary palette gluing

All numbers below are colours 0..11. On low side A take

    U0={0,1}, U1={6,7}, U2={8,9}
    A0={2,3,4,5}, A1={8,9,10,11}, A2={0,1,6,7}.

On high side B take

    V0=V1={0,1,2}, V2={6,7,8}
    B0={3,4,5}, B1={6,7,8}, B2={0,1,2}.

The lists on each side are pairwise disjoint, so reuse cannot help. In fact b2 belongs to both V0 and V1, whereas every a2 belongs to U0 union U1. Thus the corresponding selected pair cannot avoid the forbidden rectangles, regardless of the other selections.

These exact palettes occur on an explicit finite simple bipartite graph. For each boundary vertex of full degree d (d=3 on A, d=4 on B), make a root with d-1 internal neighbours, each of degree 7-d, and give each neighbour 6-d private leaves. Assign the specified incident palette bijectively to the root edges and the remaining colours of the complement of its stub list bijectively to the leaf edges. The entire bush uses 8 or 9 different colours. Connect all eighteen leaves of a shore cyclically by length-two paths using fresh intermediate vertices. The leaves now have degree three and the intermediate vertices degree two, preserving the Ore bound. New cycle edges are not at an internal neighbour of a root, so the stub lists stay exactly as specified. Each new edge has at most five fixed bush-edge conflicts and at most four other cycle-edge conflicts, hence can be greedily coloured with the same twelve colours. Both shores are connected (indeed 2-connected: every bush branch attaches to the cycle through multiple leaves). Join the three roots by the crossing matching, taking the two shore bipartitions with opposite root sides. All degree sums are at most seven, and the crossing obstruction follows.

The [deterministic witness checker](../sims/ore_method_witnesses57.py) constructs these 93 vertices and 126 edges, tests both strong precolourings and their exact palettes, all single-vertex deletions of each shore, and all 1,728 representative pairs. It also constructs a completely different global strong **8-colouring**. Consequently the graph is a counterexample to arbitrary-precolouring palette gluing, NOT a counterexample to the conjecture. The remaining concentrated cases need recolouring, a different induction, or global structure.

Independent review of the finite lemma and its lift is pending. No new complete original solution counted.
