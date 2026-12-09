# Order seventeen: two crossing good pairs are impossible

Agent 18 — 2026-12-01. Partial resolution of the original intersection-weakly-triangle/normality and intersection-triangle/weakly CIS questions of Boros–Gurvich–Milanič (2017), §9, https://arxiv.org/abs/1505.05683.

**Theorem.** Every intersection-weakly-triangle graph of order at most 17 is normal; every intersection-triangle graph of order at most 17 is weakly CIS. Thus a counterexample to either respective containment requires at least 18 vertices. This is an analytic theorem; the accompanying exact profile replay is corroboration only. The separate weak-intersection weak-CIS implication still fails at order 16.

## 1. Reduction

Use the definitions and [peripheral theorem](peripheral-split-four-agent18.md): for any maximal clique C and maximal stable set S, if all good peripheral maximal cliques (meeting S) intersect all good peripheral maximal stable sets (meeting C), then under weak intersection the families witness normality; under full intersection they witness weak CIS. Disjoint good sets have sizes summing to at least 12; if either has size 5 the other is at least 10. Every clique vertex has at least three neighbors in the disjoint good stable set, and every stable vertex has at least three nonneighbors in the disjoint good clique. These facts are rederived in the peripheral theorem. That theorem resolves orders <=16.

Suppose order 17 and a counterexample. There must be a disjoint good maximal clique C and stable set S (otherwise all good sets cross-intersect). They have sum exactly 12, since sum >=13 leaves at most four residual vertices and the peripheral theorem applies. Thus both sizes are six. Since the peripheral families for C,S cannot be a witness, there must exist a disjoint good clique D and good stable T with D meeting S at s and T meeting C at c. D,T also have sizes 6+6. By complementing if necessary we may suppose sc is an edge (the hypotheses and each target property are complement invariant).

The inequalities from the peripheral theorem now force all five residual vertices into D or T, exactly three in D and two in T. Moreover c misses all three new D-vertices and s sees both new T-vertices. Put X=D minus (C union S), Y=T minus (C union S). Then D consists of s, X and a two-set A in C; T consists of c, Y and a three-set B in S.

## 2. The unique six-by-six disjoint good profile

In any disjoint good pair K,I of sizes six and six, each K-vertex has at least three neighbors in I and each I-vertex has at most three neighbors in K. Counting incidences forces exact degree three on both sides. Goodness of I says that each pair of K-vertices occurs together in some column (the neighborhood in K of an I-vertex). Each row is in three triples, hence co-occurs six times with the other five rows. Exactly one other row co-occurs twice and all others once. The repeated row pairs form a perfect matching of K. Each column includes at most one repeated pair, and all six columns must include one, since the three repeated pairs appear twice each.

The two third vertices in the columns through a fixed repeated pair A must form another entire repeated pair B. To see this, they are distinct (otherwise the same triple repeats three pairs). If one belongs to B and the other to the third repeated pair E, the missing cross pairs from A to the other member of B could only occur in a third column through A, which does not exist, or in a column through B with a third vertex of A, which would repeat a cross pair already covered by A's first column. No column through E can cover these cross pairs. Contradiction. Thus each matched pair points to a different matched pair; each of the three unordered pairs of matched pairs must be covered by exactly one direction, so the arrows form a directed 3-cycle.

Consequently up to labels the clique C is 0..5 and S is 6..11, with neighborhoods of 6..11:
    012, 013, 045, 145, 234, 235.
The repeated pairs are (0,1),(2,3),(4,5). Rotating the directed cycle and independently swapping within each pair preserves the profile (with corresponding column relabeling). There are just two incident (c,s) types: c belongs to the repeated pair of s's column or is its third vertex. Take (c,s)=(0,6) or (0,8). Label X=12,13,14 and Y=15,16. Since s is in D, A consists of the other two C-neighbors of s (s has exactly three C-neighbors, including c); since c is in T, B consists of its three S-nonneighbors (all members of B must be nonadjacent to c).

For the second disjoint pair D,T use the same directed matched-pair profile lemma. The overlap fixes the edges between A union {s} and B union {c}. In the following tables each column mask uses row positions 0..5 of the displayed D list.

**Case A (s=6).** D=(1,2,6,12,13,14), T=(9,10,11,0,15,16). Column 0 in T (vertex 0, not column position) is {1,2,6}. Row 2 already occurs in columns 10,11,0 and cannot occur elsewhere. Row 1 occurs in 9,0 and must occur in exactly one of 15,16. Row 6 occurs in 0,15,16. Thus the repeated pair in column {1,2,6} is {1,6}. Its two third vertices are 2 and some X-vertex, relabel as 14; they form the next repeated pair. The other X-vertices 12,13 are the remaining repeated pair. Label the Y-vertex joined to 1 as 16, and label 12,13 so column 10 includes 12. The unique directed-cycle completion is
    T vertex:   9       10       11      0       15       16
    D-neighbor: 1,12,13 2,12,14  2,13,14 1,2,6   6,12,13 1,6,14
    mask:       25      42       50      7       28       37

**Case B (s=8).** D=(4,5,8,12,13,14), T=(9,10,11,0,15,16). Rows 4 and 5 occur together in columns 9 and 0, so are a repeated pair. Their third vertices are 8 and some X-vertex, label it 12; they form the next repeated pair. The remaining X-vertices 13,14 form the last pair. Directed cycle forces the remaining columns, with a possible exchange of 13,14:
    T vertex:   9       10       11       0       15       16
    D-neighbor: 4,5,12  4,13,14  5,13,14  4,5,8   8,12,13  8,12,14
    mask:       11      49       50       7       28       44

The only unspecified graph edges in each case run between the five vertices exclusive to C union S and the five exclusive to D union T; no assumption on them is made.

## 3. Short contradictions

**Induced-path witness lemma.** In any weakly triangle graph an induced path a-b-c-d has a vertex adjacent to both b,c and nonadjacent to both a,d: extend the nonedge ad to a good maximal stable set I, then use its goodness on the outside edge bc. Neither a nor d is such a witness, and b,c are not in I. We only need this one-sided necessary condition.

In both profiles vertex 0 has known full neighborhood {1,2,3,4,5,6,7,8}, because it lies in both anchored split subgraphs, which cover all 17 vertices. Its common neighbors with 6 are exactly {1,2}, and with 8 exactly {4,5}. These identities make the four P4 contradictions independent of all unspecified edges.

Case A: If 3 and 12 are nonadjacent, (3,0,6,12) is an induced P4. Its two possible common middle-neighbors 1,2 both see endpoint 3, impossible. Therefore 3-12 is an edge. Now vertices 8 and 12 outside good clique C have neighborhoods whose union covers C: vertex 8 sees 0,4,5; 12 sees 1,2,3. They cannot be a nonedge, since they have no common nonneighbor in C. Hence 8-12 is an edge. The good stable set T must contain a common neighbor of 8,12. Vertices 9,10,11 in T are nonadjacent to 8, vertex 0 and vertex 16 are nonadjacent to 12, so the only possibility is 15. Thus 8-15 is an edge. Now (1,0,8,15) is an induced P4: 1-8,0-15,1-15 are known nonedges. Its possible common middle-neighbors 4,5 both see 1, contradiction.

Case B: If 2 and 13 are nonadjacent, (2,0,8,13) is an induced P4. The possible common middle-neighbors 4,5 both see endpoint 2. Thus 2-13 is an edge. Vertices 2 and 16 outside good clique D have neighborhoods covering D: vertex 2 sees 4,5,13 and vertex 16 sees 8,12,14. Hence 2-16 is an edge. Goodness of S forces a common neighbor in S. Vertex 2 sees exactly 6,10,11 in S, but 16 misses 10,11 (they are in T); the sole possible witness is 6. Thus 6-16 is an edge. Now (4,0,6,16) is an induced P4: 4-6,0-16,4-16 are known nonedges. Its possible common middle-neighbors 1,2 both see 4, contradiction.

Both cases impossible. Therefore the assumed crossing disjoint good pairs cannot exist in a 17-vertex intersection-weakly-triangle graph. The peripheral families for any disjoint good 6+6 anchor give normality under the weak intersection condition and weak CIS under the full one. This completes the theorem.

## 4. Exact corroboration and remaining question

The [independent standard-library Python check](../sims/peripheral-crossing-order17-agent18.py) enumerates 21,600 labeled row/column permutations of the unique six-by-six profile, checks 24 automorphisms and the two incident-edge orbits of sizes 12 and 6, verifies that the compatible second profiles reduce to exactly the two displayed forms (12 and 6 labeled choices in the respective representative edges), and verifies the four contradiction branches using only known adjacency and possible witness masks. All passed. This covers 180 labeled crossing-pair representations (12*12+6*6), zero completions. An earlier exploratory propagation search over the same 180 profiles visited 772 nodes, 476 pruned and zero complete, but neither search is needed for the analytic proof.

The unrestricted containments remain open. Next order 18 requires six-by-seven anchor profiles or six-by-six crossings with up to six residual vertices; a possible new P4 witness outside the two anchored pairs invalidates the above no-witness argument, so the proof does not silently transfer. Independent review and scoped public priority pending. No new complete original-problem count.
